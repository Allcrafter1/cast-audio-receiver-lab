# syntax=docker/dockerfile:1.7

# Native amd64/arm64 builds use the same sources and package versions, with
# separately verified native assets and wheel hashes for each target.
FROM rust:1.98-bookworm AS vibecast-builder
ARG VIBECAST_REPOSITORY=https://github.com/Allcrafter1/vibecast.git
ARG VIBECAST_COMMIT=83ba470158189de3bc223701decdc4c502d47644
COPY patches/vibecast-0.8.0.dev2-current.patch /tmp/vibecast-current.patch
COPY patches/vibecast-media-queue.patch /tmp/vibecast-media-queue.patch
RUN apt-get update \
    && apt-get install -y --no-install-recommends clang cmake git \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
RUN git clone --filter=blob:none "${VIBECAST_REPOSITORY}" . \
    && git checkout --detach "${VIBECAST_COMMIT}" \
    && git apply --check /tmp/vibecast-current.patch \
    && git apply /tmp/vibecast-current.patch \
    && git apply /tmp/vibecast-media-queue.patch
RUN cargo build --locked --release -p vibecast-cli

FROM python:3.15-slim-bookworm AS python-builder
WORKDIR /src
COPY config/container-build-cp315.lock.txt /tmp/build-requirements.txt
RUN python -c 'import sys; assert sys.version_info[:2] == (3, 15), "Python image and reviewed cp315 locks disagree; update wheel/source inventories together"' \
    && python -m pip install --no-cache-dir --disable-pip-version-check \
      --require-hashes -r /tmp/build-requirements.txt
COPY pyproject.toml README.md LICENSE LICENSING.md ./
COPY THIRD_PARTY_NOTICES.md ./
COPY licenses/ ./licenses/
COPY src/ ./src/
RUN python -m pip wheel --no-deps --no-build-isolation --wheel-dir /tmp/wheels .

FROM debian:bookworm-slim AS airplay-fetch
ARG TARGETARCH
ARG CLIAIRPLAY_VERSION=v0.5.9
ARG CLIAIRPLAY_SHA256=affa85c5b3edff370f7c08f921d6a3095444acbc10579a3d12713e3b1ebe0425
ARG CLIAIRPLAY_ARM64_SHA256=37fcc7dc59e4878f465afd2520923baefeb2c9b761c29f4d7fe5b2815bb3b354
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*
RUN case "$TARGETARCH" in \
      amd64) airplay_asset=cliairplay-linux-x86_64; airplay_sha="$CLIAIRPLAY_SHA256" ;; \
      arm64) airplay_asset=cliairplay-linux-aarch64; airplay_sha="$CLIAIRPLAY_ARM64_SHA256" ;; \
      *) echo "Unsupported target architecture" >&2; exit 1 ;; \
    esac \
    && curl --fail --location --proto '=https' --tlsv1.2 \
      "https://github.com/music-assistant/airplay-cli/releases/download/${CLIAIRPLAY_VERSION}/${airplay_asset}" \
      --output /tmp/cliairplay \
    && echo "${airplay_sha}  /tmp/cliairplay" | sha256sum --check --strict \
    && chmod 0755 /tmp/cliairplay

FROM python:3.15-slim-bookworm
ARG TARGETARCH
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates ffmpeg libstdc++6 libssl3 mpv tini \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/cast-audio-receiver
COPY config/container-linux-*-cp315.lock.txt /tmp/runtime-locks/
RUN python -c 'import sys; assert sys.version_info[:2] == (3, 15), "Python image and reviewed cp315 locks disagree; update wheel/source inventories together"' \
    && case "$TARGETARCH" in \
      amd64) wheel_arch=x86_64 ;; \
      arm64) wheel_arch=aarch64 ;; \
      *) echo "Unsupported target architecture" >&2; exit 1 ;; \
    esac \
    && python -m pip install --no-cache-dir --disable-pip-version-check \
      --only-binary=:all: --require-hashes -r "/tmp/runtime-locks/container-linux-${wheel_arch}-cp315.lock.txt"
COPY --from=python-builder /tmp/wheels/cast_audio_receiver_lab-*.whl /tmp/
RUN python -m pip install --no-cache-dir --disable-pip-version-check \
      --no-deps /tmp/cast_audio_receiver_lab-*.whl \
    && python -m pip check
COPY --from=vibecast-builder /src/target/release/vibecast /usr/local/bin/vibecast
COPY --from=airplay-fetch /tmp/cliairplay /usr/local/bin/cliairplay
COPY tests/test_mpv_integration.py /tmp/cast-build-tests/test_mpv_integration.py
COPY tests/test_dlna_media.py /tmp/cast-build-tests/test_dlna_media.py
RUN python -m unittest discover -s /tmp/cast-build-tests -p 'test_*.py' -v \
    && cliairplay --check
COPY LICENSE LICENSING.md THIRD_PARTY_NOTICES.md /usr/share/doc/cast-audio-receiver/
COPY licenses/ /usr/share/doc/cast-audio-receiver/licenses/
RUN dpkg-query -W > /usr/share/doc/cast-audio-receiver/debian-packages.txt \
    && ffmpeg -version > /usr/share/doc/cast-audio-receiver/ffmpeg-build.txt \
    && mpv --version > /usr/share/doc/cast-audio-receiver/mpv-build.txt
RUN groupadd --gid 1000 cast-audio \
    && useradd --uid 1000 --gid 1000 --create-home --shell /usr/sbin/nologin cast-audio \
    && mkdir -p /data/private && chown -R 1000:1000 /data
ENV HOME=/home/cast-audio
# Release metadata must not invalidate dependency installation/build layers.
ARG BUILD_VERSION=0.8.0-dev2
ARG BUILD_ARCH=${TARGETARCH}
LABEL org.opencontainers.image.title="Cast Audio Receiver Lab"
LABEL org.opencontainers.image.description="Experimental Cast audio receiver with modular local and AirPlay outputs"
LABEL org.opencontainers.image.licenses="NOASSERTION"
LABEL io.cast-audio-receiver.project-license="MPL-2.0"
LABEL org.opencontainers.image.source="https://github.com/Allcrafter1/cast-audio-receiver-lab"
LABEL io.hass.version="${BUILD_VERSION}"
LABEL io.hass.type="app"
LABEL io.hass.arch="${BUILD_ARCH}"
VOLUME ["/data"]
EXPOSE 8008 8009 8788
ENTRYPOINT ["/usr/bin/tini", "--", "cast-audio-bootstrap"]
