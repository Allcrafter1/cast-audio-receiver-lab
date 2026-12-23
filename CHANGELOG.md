# Changelog

## Unreleased — media queues and Audiobookshelf

- Accept a LOAD carrying `queueData` in the Default Media Receiver: start entry
  and position, entries with metadata and duration in the status, automatic
  advance and QUEUE_UPDATE jumps. QUEUE_LOAD, repeat and shuffle stay rejected.
- Register Audiobookshelf's Cast application ID `FD1F76C5` on the same logic.
  Playback speed other than 1x is not implemented.
- Negotiate Cast protocol version 3 and join chunked messages. Android senders
  otherwise drop a LOAD above 64 KiB, about 100 queue items.
- Clear the previous artist and album on AirPlay receivers when the new item has
  none, as with audiobooks.
- Let AirPlay's FFmpeg input reconnect to remote HTTP sources, which close the
  connection during a long pause.

## 0.8.0.dev2 — 2026-11-08

- Register TuneIn Radio Pro's separate Cast application ID `8DD9AEA2` alongside
  TuneIn Free (`12F05308`). Google's public registry points both to the same
  official receiver, so they share the existing live-radio implementation.
- Extend the isolated Cast test with app selection and availability checks.
  Premium content and a physical Pro-app test are not established by this fix.

## 0.8.0.dev1 — 2026-11-08

- Announce every output as two stable Cast endpoints: the normal audio receiver
  keeps its configured name, while a YouTube-only video endpoint adds (YT).
  Both identities share one player, session owner, queue, volume and output.
- Add working regular-YouTube casting without turning the normal speaker into a
  TV. Preserve YouTube Music behavior, desktop/mobile reconnect, controller
  takeover, queue navigation, audio-track selection and replay after natural EOF.
- Add the dedicated TuneIn receiver, including native sender autostart, station
  resolution, metadata, playback controls and volume synchronization.
- Replace the unsafe launch-volume restore with one common policy for all
  outputs: adopt a readable, non-zero and unmuted physical level; otherwise
  start at 25% and unmuted. Keep later changes synchronized in both directions.
- Expand direct Sonos support with metadata and artwork, shared relay/transcode
  handling for unsupported or local sources, RenderingControl volume/mute
  events and a guarded polling fallback. Physical direct-Sonos acceptance is
  still pending; contributor-tested Sonos-over-AirPlay remains supported.
- Harden local mpv, AirPlay and DLNA lifecycle, seek, cancellation, metadata,
  feedback and cleanup paths. Update AirPlay CLI to 0.5.9 with verified amd64
  and ARM64 artifacts, rebuilt source evidence and native container checks.
- Publish the complete maintained Vibecast frontend source, preserve exact
  source reconstruction and third-party notices, and add release guards that
  keep Python images aligned with reviewed wheel locks.
- Update installation, compatibility, architecture, testing and maintenance
  documentation for the combined release. CI covers Python 3.11–3.15; the
  container uses reviewed CPython 3.15 wheels for amd64 and ARM64.

## Unreleased — upstream maintenance review

- Prepare AirPlay CLI 0.5.9 for both Linux architectures with verified release
  hashes, rebuilt source artifact and native protocol tests. Physical playback
  acceptance remains separate; no running installation is changed by this PR.
- Reject Python base-image changes that disagree with the reviewed CPython
  wheel ABI. PR #19 itself remains invalid because it combines Python 3.15 with
  CPython 3.12 locks; the complete 3.15 migration is included above instead.
- Track the last reviewed Vibecast upstream commit separately from historical
  build provenance; record the independent audio-fork source prerelease.

## 0.7.0-dev3 — candidate, not published

- Restart the current title at zero when YouTube sends Play after natural EOF.
  Reuse the existing repeat path; preserve pause/resume, Music loop modes and
  session ownership. Clear stale EOF queue waits before cached replay.
- Name the video endpoint `<output name> (YT)` across all output backends; keep
  the audio name and both IDs unchanged. Use the selected endpoint name in app
  context while retaining canonical shared storage and playback.
- Review the reported disconnect without suppressing explicit Android CLOSE
  messages: available logs do not establish a receiver defect.

## 0.7.0-dev2 — candidate, not published

- Give every desktop-managed audio output a stable YouTube-only video alias,
  retaining its original speaker identity for Music and other Cast apps. Both
  endpoints share the same player, session/takeover logic, settings and volume.
- Partition app-subtype discovery and availability; suppress the alias's general
  Cast PTR. Preserve explicit legacy launches on the original endpoint so the
  new search policy does not itself reject previously saved browser routes.
- Align compact UUID spelling in mDNS and Cast DEVICE_INFO without changing
  persisted IDs. Share connection-ID allocation, certificate rotation and
  endpoint cleanup; test cross-endpoint replacement and stale commands.
- Include the previously integrated PR #16/#17 volume, metadata, Sonos event
  fallback and common transcoding work, TuneIn/autostart and accepted YouTube
  playback/reconnect corrections in one cumulative, hash-locked source patch.
- Build and install the candidate on Audio Lab Laptop with complete runtime
  hash verification and rollback. Keep Android real-decoder observations,
  contributor hardware reports and outstanding acceptance distinct in TESTING.
  No public image, GitHub PR merge or Home Assistant store update is performed.

## Unreleased — speaker discovery and PR #18 review

- Add a research-only, 25-profile capability matrix covering all four PR #18
  announcement layers, with silent isolated receiver/probe helpers. Reconstruct
  historical speaker profiles and audit the installed GMS/YouTube/Music icon
  and selection code. Record authorized Android UI observations separately
  from real audio acceptance; no product TV option is added.
  Complete 50 app/profile comparisons and 16 same-device observations: full
  PR #18 accepts media with TV artwork in both apps; conflicting profiles do
  not establish stable speaker presentation. Preserve original raw observations
  and add explicit visual/XML corrections for controller/cropped-icon cases.
- Add app-specific DNS-SD subtype discovery from the shared application
  registry, retaining one stable speaker instance/daemon and `ca=199428`.
  Fix subtype replies when the base PTR is already cached; announce and
  withdraw all supported subtype PTRs together. Preserve playback, Music,
  reconnect and ownership behavior.
- Vendor the narrowly patched `mdns-sd` 0.20.1 with its original Apache-2.0 OR
  MIT licences and archive checksum. Independently reconstruct all 136 source
  inputs, including 22 vendor files, from the ordered eight-patch recipe.
- Activate private candidate `0.7.0.dev1+local.20261108.mdnsapps` on the test
  laptop: 341 library tests, the SDK doctest, 36 dependency tests and 14 silent
  binary checks pass. Verify the loaded executable, all 28 Python files, both
  routes and speaker identities; retain the previous container for rollback.
  LAN lookups now resolve both speakers through the base service and the
  YouTube/Music subtypes. Phone retest confirms both apps list the speakers and
  Music plays; ordinary YouTube selection still fails and temporarily removes
  its entries. Reliable ordinary-YouTube casting remains unresolved.

- Add bounded debug diagnostics for Android pre-launch investigation: app
  availability results and sender SDK/platform classification. Private
  `ytandroiddiag` candidate verified on test laptop, then rolled back to the
  controls candidate for comparison; no protocol/playback change.
  Android app playback remains unresolved; owner accepts current web behavior
  and confirms Music still works.

- Add an ordinary-YouTube-only selection/audio follow-up: honor explicit
  `setPlaylist/VIDEO_ADDED`, prefer original native audio and implement exact
  `setAudioTrack` with pause/position preservation and failure/cancellation
  protection. Keep Music queue guards/resolver behavior and existing reconnect,
  ownership, volume and speaker identity. 338 library tests + SDK doctest pass;
  physical acceptance and Android listing remain unverified.
- Activate private controls/audio candidate `0.7.0.dev1+local.20261108.ytcontrols`
  on the test laptop; verify loaded binary, 28 Python files, both routes and
  speaker identities. Preserve the preceding container for rollback; HA unchanged.
- Correct Android probe attribution: GMS traffic may be from YouTube Music and
  does not prove discovery by the ordinary YouTube app.

- Follow-up investigation confirms all YouTube Music paths work for the owner;
  ordinary YouTube remains unresolved. Separate Android filtering from web
  handoff and retain the speaker identity and existing controller ownership.
- Isolate persistent app state by receiver in the shared core, retaining it
  across relaunch/restart. Preserve ambiguous legacy shared data without copying
  one receiver identity into multiple outputs.
- Correct Lounge discovery association: announce on bind/rebind, answer
  `getDiscoveryDeviceId`, and do not echo its acknowledgement.
- Explicitly terminate the old cloud channel on Stop/takeover, with a bounded
  timeout. Channel termination does not revoke old-screen credentials or clear
  a browser's cached device. The legacy web cache conflict remains open.
- Activate private lifecycle candidate `0.7.0.dev1+local.20261107.ytlifecycle`
  on the test laptop, with loaded binary/28 Python files and audio-only profiles
  verified; retain the preceding container for rollback.
- Validate the lifecycle follow-up with 332 Rust tests, the SDK doctest and
  14 silent release-binary checks. Real ordinary-YouTube acceptance is unverified;
  test results do not turn the earlier partial improvement into a completed fix.

- Keep the audio-speaker identity (`199428`, no video output). Make Eureka and
  streaming display defaults consistently false when runtime configuration is
  absent or partial; managed installs must not depend on a manual TOML copy.
- Report app availability from the registered providers instead of claiming
  support for every app. Remove a diagnostic HTTP probe from MDX startup.
- Preserve the Lounge screen for the same connected owner's explicit app
  relaunch, avoiding one ordinary-YouTube screen-rotation/cache conflict. Keep fresh screens
  for actual ownership changes, different apps and missing continuity. Preserve
  the existing YTM/mobile reconnect, grace and multisocket ownership decisions.
- Cancel and join the previous Lounge worker before same-owner rebinding;
  cover interrupted cleanup and rejected/transient rebinds with regressions.
- Audit the actually loaded laptop binary, installed Python assets and separate
  Home Assistant versions. The latest TuneIn patch changes no discovery code.
- Record historical identity decisions, the contributor's specific Android /
  Sonos AirPlay test and the confirmed legacy YouTube screen-cache conflict in
  `docs/youtube-discovery-pr18.md`. Existing stale browser caches and Android
  listing remain separate acceptance boundaries; no TV identity is enabled.
- Initially build locally and activate private test candidate
  `0.7.0.dev1+local.20261107.pr18` on the existing laptop, with its predecessor
  retained for rollback. All 313 scoped Rust tests and 14 silent Cast/bridge
  checks pass. Actual loaded binary, 28 Python assets and speaker capabilities
  are verified; repeated stock YouTube playback acceptance remains pending.

## Unreleased — TuneIn Radio receiver

- Add a dedicated TuneIn Cast application (`12F05308`) for live radio, including
  TuneIn station resolution, initial station artwork/metadata and standard Cast
  playback/volume controls. Direct HTTP(S) loads remain available in this app.
- Start native TuneIn stations immediately at the live edge, including sender
  handoffs with elapsed time and `autoplay=false`. Explicit Pause/Stop still
  take precedence; direct URL loads preserve their requested timing/autoplay.
- Keep TuneIn credentials in memory and omit them from returned media metadata
  and diagnostics. Existing YouTube and Default Media Receiver providers remain
  independently registered. Validation and remaining sender acceptance are
  recorded in `docs/tunein-receiver.md`; this is not a published release.

## Unreleased — shared startup volume and Sonos integration (PRs #16 / #17)

- Adopt the actual output volume at Cast startup where readable; use 25%,
  unmuted, for zero/mute/unreadable outputs. Preserve deliberate later changes,
  including before the first track, and fail playback if safe setup fails.
- Apply the policy across outputs, preserving revision-based feedback ordering.
  The development command backend rejects unsupported volume control.
- Handle SoCo DIDL metadata errors with title-only fallback. Ensure relay cleanup
  errors still retire playback state for Sonos and DLNA, remove temporary media,
  and retain failed HTTP cleanup for retry.
- Integrate zero00zero’s Sonos metadata and bounded shared-relay transcoding,
  including Opus/WebM → MP3. Compatible remote media/radio remains direct.
- Prefer Sonos RenderingControl events with renewal, polling fallback and a
  silence watchdog; retain volume monitoring after natural end until Stop.
- Distinguish contributor-confirmed Sonos AirPlay use from the still-unverified
  direct Sonos hardware path. Add startup, event lifecycle and real conversion
  tests. Included in the private laptop integration candidate; no public release
  or direct Sonos hardware acceptance is claimed.

## Unreleased — playback cache and YouTube Music Web volume

- Keep Lounge feedback HTTP requests from blocking playback transitions or
  incoming controls; send current snapshots instead of a stale status backlog,
  including after reconnect. Preserve load/finish/error transitions under load.
- Correct backward seek priority and allow new range demand to interrupt a
  waiting origin header response. Use finer internal cache blocks while keeping
  large upstream HTTP requests; reset stale speed evidence on explicit seeks.
- Report mpv seek/startup as buffering until decoder restart. If a local-cache
  seek stays blocked, reopen the same cache URL once after one second, preserving
  pause intent and cancelling on newer controls. No additional YouTube retry.
- Prioritize actual seek/resume range requests over an unrelated slow prefix
  download in the shared audio cache. Preserve partial bytes and the recovery
  budget, keep sequential requests large, and guard competing/cancelled readers.
  Add safe format/URL-characteristic diagnostics to distinguish source slowness
  from local cache scheduling; the underlying source slowdown is still under
  investigation and laptop acceptance of this cache change is pending.

- Compensate YouTube Music Web's extra volume curve for positively identified
  desktop web controllers, including matching Cast and Lounge feedback. Keep
  Home Assistant, mobile senders and ordinary YouTube on their existing scale.
- Reject delayed volume acknowledgements from older commands without dropping
  playback updates or current physical-device controls. This applies across
  the Python output adapters; legacy player clients remain compatible.
- Coalesce YouTube Music Web's Lounge volume confirmations after a short quiet
  period, avoiding intermediate HTTP feedback during dragging without delaying
  audio changes, playback controls or mobile feedback.
- Expose the default-enabled correction through per-output App settings in the
  management UI, backed by the receiver's existing typed settings store.
- Document the remaining YTM Web slider-drag defect, also reproduced by the user
  on an original Cast receiver. A temporary browser-side drag guard was confirmed
  effective; receiver feedback changes alone do not fix this website behavior.
  The optional helper is not injected or installed automatically.
- Automated validation and laptop acceptance are tracked in `docs/WORKING-PLAN.md`;
  this section does not indicate a published or live-confirmed release.
## 0.7.0.dev1 — resilient YouTube sessions and Home Assistant controls

- Preserve an active YouTube Music session for up to 60 seconds after an
  unexpected Cast network loss. Mobile/iPad multi-socket reconnects retain
  playback and queue state; explicit Stop/Close and a genuine controller
  replacement remain immediate.
- Make sender ownership deterministic across desktop, phone and iPad. A real
  takeover removes the displaced controller, while passive Home Assistant and
  status observers cannot seize ownership or keep controlling the session.
- Add complete Cast controls from Home Assistant: Play, Pause, Stop, Seek,
  volume, mute, Next and Previous. Track navigation uses the real YouTube Music
  Lounge queue, including while feedback is reconnecting or temporarily stalled.
- Resolve exact neighbouring queue items with video-scoped CTT and opaque
  InnerTube context. Reuse a valid prepared item, but never let a failed
  anonymous prefetch poison a later credential-backed selection.
- Carry yt-dlp media URLs together with required allowlisted request headers
  through the local cache, proxy and refresh paths. CTTs, cookies and signed
  URLs remain session-only, redacted and are never persisted.
- Keep progressive loading demand-driven and recovery bounded to two fresh-media
  rounds. Preserve position/pause state and isolate terminal failures to the
  affected title instead of skipping or poisoning following songs.
- Freeze the accepted frontend as
  `patches/vibecast-0.7.0.dev1-current.patch` over public base `83ba470`, with
  an exact SHA-256 lock and offline vendored-source build in the release gate.
- Laptop-receiver acceptance passed with YouTube Music Desktop, mobile and iPad,
  including age-restricted titles, seek, Repeat One, queue navigation,
  controller handover, reconnect and Home Assistant controls. AirPlay, DLNA and
  Sonos output implementations are otherwise unchanged.
- The product remains MPL-2.0. Vibecast remains MIT and all existing third-party
  licences and notices remain attached to their respective components.
- Credit ffindog for the iOS reconnect reproduction and narrower PR proposal,
  and ffindog/patrickkfkan's MIT projects as behavioural protocol references.
  The released implementation is independent; no source was imported from them.

## 0.6.0.dev29 — legacy AirPlay return-channel compatibility

- Suspected Yamaha feedback fix, not yet hardware-confirmed. Investigation is
  paused at the user's request pending their next receiver test.
- Use a full-width 64-bit DACP identity consistently in legacy RAOP RTSP and
  DNS-SD advertisements; retain existing AirPlay 2 pairing identities.
- Complete legacy DACP TXT metadata and add shared, redacted diagnostics for
  callback readiness, registration failure, rejected requests and received
  volume/playback controls.
- Exercise real mDNS discovery and callback HTTP traffic; add an optional
  wire test using the pinned native sender's actual RTSP headers.
- User confirmed the dev28 onset fix on Yamaha RX-V673. This follow-up addresses
  return-channel compatibility; Yamaha callback acceptance still needs testing.

## 0.6.0.dev28 — DACP feedback and buffered AirPlay startup

- Add a session-scoped DACP HTTP listener and matching mDNS advertisement,
  bound to the receiver-facing interface. Validate receiver address and the
  per-transport Active-Remote token; remove the service on teardown.
- Propagate absolute receiver volume as state without a SET_PARAMETER echo.
  Route receiver transport/queue controls through the Cast player bridge;
  handle relative volume and mute requests locally with state feedback.
- Gate native START on new-track PCM readiness, abort on decoder/transport
  failure, and supply legacy RAOP with a future audible time incorporating its
  reported latency. Retain AirPlay 2's own scheduler. Delay PLAYING/position
  advancement until the acknowledged audible time; cancel on teardown.
- Include all unreleased dev27 frontend work without changing its hash-locked
  source snapshot. No new runtime dependencies or SpotConnect modifications.

## 0.6.0.dev27 — video-scoped YouTube credential transfer

- Preserve a sender-provided YouTube `ctt` only for the selected video and the
  active Lounge session. Forward it to InnerTube as
  `context.user.credentialTransferTokens` with `VIDEO` scope.
- Resolve credential-bound playback directly from that InnerTube response
  instead of waiting for or replacing it with anonymous `yt-dlp` output.
- Carry the same credential through bounded retry, repeat and signed-URL
  refresh. Clear it on title navigation, Stop and controller takeover; never
  persist or log its value.
- Prevent anonymous prefetch and same-selection coalescing from discarding or
  reusing the wrong credential context. Add request-shape, redaction, lifecycle,
  refresh and resolver regressions.
- Version the complete post-dev26 maintained frontend as a hash-locked snapshot
  over the published dev26 commit. The matching local Git commit is retained for
  review; it is not represented as a public upstream commit.

## 0.6.0.dev26 — exclusive YouTube controllers and checked playback fallback

- Restore exclusive YouTube Music sender takeover. A new active controller
  displaces the previous one; passive status observers cannot steal ownership
  or stop playback. Invalidate stale MDX replies when Lounge ownership changes.
- Notify the displaced browser that its Cast route ended. When LAUNCH replaces
  an app, announce removal before the new session, fixing first-attempt return
  from mobile to desktop. Keep explicit owner-stop behavior.
- Handle the desktop `previous` command and preserve newer track selections
  when delayed playlist additions arrive.
- Retain usable playback when one metadata/extraction path fails, and check
  mobile-web fallback formats before handing URLs to the player. Prevent
  unusable fallback URLs from causing repeated player-load recovery. Preserve
  direct HLS manifest handling outside the progressive current-title cache.
- Desktop/mobile playback and switching were accepted on the test receiver.
  Successful primary resolutions measured about 2.0–2.3 seconds after external
  throttling subsided; this is not a guarantee or a rate-limit bypass.
- Existing MPL-2.0 project licensing and third-party notices are unchanged;
  the updated Vibecast fork remains MIT-licensed.

## 0.6.0.dev25 — correlated desktop MDX status

- Echo the optional `requestId` from YouTube's `getMdxSessionStatus` request in
  the matching `mdxSessionStatus` response. YouTube Music Desktop uses that
  correlation before pairing its Lounge controller and submitting a playlist;
  without it the session can look connected while Play remains ineffective.
- Extend the MDX regression to assert the correlated request and response.

## 0.6.0.dev24 — desktop YouTube Music MDX bootstrap

- Answer the explicit YouTube MDX `getMdxSessionStatus` request with the
  session's Lounge screen and device identity. Chromium desktop establishes the
  app transport and sends this request before it submits a playlist; leaving it
  unhandled made the Cast connection appear successful while Play did nothing.
- Keep the existing connect-time MDX status for mobile senders, using the same
  bounded wait for the Lounge identity on both paths.

## 0.6.0.dev23 — desktop YouTube Music Cast launch

- Address `RECEIVER_STATUS` command replies directly to the requesting Cast
  sender instead of using a wildcard destination. Chromium can now correlate
  its `LAUNCH` response, read the new `transportId`, connect to the YouTube MDX
  app transport and submit playback. Mobile senders that tolerated the old
  wildcard response retain the same flow.
- Keep platform observers current with a separate unsolicited status update,
  without leaving a duplicate correlated response queued for the requester.
  Apply the same request/reply rule to receiver STOP and volume commands.

## 0.6.0.dev22 — resilient YouTube playback, current-title cache and MPL 2.0

- Route direct Cast/output Play through YouTube recovery as well as Lounge Play;
  do not optimistically report playback before recovery. Log safe metadata HTTP
  status/category diagnostics and skip immediate retries for HTTP 429.

- Also retry transient HTTP/extractor failure before decoder LOAD (including
  repeat stream renewal), and retain the failed selection for manual Play.
  An empty decoder after resolver STOP cannot falsely report PLAYING/PAUSED.

- Retry an initial YouTube playback failure once with freshly resolved media,
  retaining position/pause; Play after a terminal failure performs a real reload.
  Bound retries and cancel obsolete work on Stop/disconnect/new selection.
- Preserve decoder errors instead of claiming PLAYING after unpause; report
  YouTube errors separately from normal completion.
- Use default dual-stack Cast/Eureka listeners when supported, matching IPv6
  discovery.
- Fetch the current title on demand in sparse 128-KiB blocks instead of eagerly
  downloading the whole object. Retain loaded regions for seek/repeat, bound
  local mpv readahead and loopback TCP buffering, and fetch a seek target directly.
- Cache up to 32 MiB of the current progressive YouTube audio in RAM for local
  mpv/AirPlay decoders; play while downloading, serve local byte-range seeks,
  repeat one fully cached title without renewed source resolution, discard on
  replacement/Stop/session teardown. No playlist archive; oversized/unknown-size
  media and manifests retain streaming behavior.
- Allow up to ten seconds for YouTube to reattach after an unexpected Cast
  control-socket loss, then stop playback automatically. Explicit Close and Stop
  remain immediate, so disconnecting remains a reliable way to stop playback.
- Relicense original project files from GPL-3.0-or-later to MPL-2.0 after a
  repository/history provenance audit. Preserve Vibecast/patches as MIT,
  Chromium's schema as BSD-3-Clause, `airplay-cli` as GPLv3 and every other
  component's own terms. Shanocast remains an unlicensed research/format
  reference; no Shanocast source, patch or authentication table is shipped.
  Releases through dev21 keep their original GPL-3.0-or-later grant.

## 0.6.0.dev21 — AirPlay diagnostics

- Pass the configured Add-on log level through the runtime and speaker manager
  to every output adapter. `DEBUG` now enables AirPlay adapter diagnostics in
  the normal Add-on log instead of leaving them only in a private route log.
- Add structured, redacted AirPlay lifecycle diagnostics for cold/warm starts,
  FLUSH acknowledgements and fallback stages, sender error/HTTP codes, decoder
  warnings and exit state, decoded versus expected duration, PCM closure and
  audible completion. Do not expose media URLs, metadata, device addresses,
  credentials or unrestricted native-helper output in the shared log.
- Abort a FLUSH wait immediately when the sender reports a structured error and
  preserve safe startup failure codes in the player error. This improves
  recovery timing and makes the next user reproduction distinguish source
  truncation, duration mismatch, transport failure and reconnect failure.

## Unreleased — release tooling

- Add an explicit Release App workflow for checked native image/source builds,
  public readback, App-version promotion and release/source-asset publication.
- Reuse architecture-separated BuildKit and pin-keyed source-build caches;
  move version labels after dependency layers. Keep all release verification gates.
- Document old-test-repository versus public-App identity and scoped migration.

## 0.6.0.dev20 — bilingual interface and ARM64 pre-release

- Add a Deutsch/English switch at the top right. Translate headings, controls,
  status, discovery results, confirmation dialogs and errors. Remember the
  browser-local choice; preserve drafts and discovered targets when switching.
- Use browser language initially (German or English fallback). Switching still
  works when browser storage is unavailable, including embedded HA views.
- Add native ARM64 and x86_64 image build/test jobs, architecture-specific pinned
  AirPlay assets and Python wheel hashes, and downloadable OCI review artifacts.
- Publish the versioned multiarch image only after both native runtime checks;
  promote the HA App to dev20 for amd64/aarch64 after public-image verification
  and the selected x86_64 receiver update. CI/review alone never publishes.
- Includes the dev19 Repeat fixes below. ARM64 physical speaker testing remains
  open; native build/runtime tests are not broader hardware certification.

## 0.6.0.dev19 — YouTube Music repeat

- Speed up repeat-one by reusing the current resolved stream description for
  up to ten minutes, avoiding another YouTube/yt-dlp lookup while preserving
  next-title preparation. No audio download cache or extra resolver process.
  Old entries fall back to normal resolution; Stop clears the cached entry.

- Advertise Lounge multi-state repeat support so the sender can enable its
  repeat button. Accept and report Off, One and All, including the sender's
  initial mode when casting an existing playlist.
- Restart the current title on natural completion in One mode; wrap the queue
  in All mode. Manual Next still advances in One mode. Reuse ordinary playlist
  loading and cancellation; changing the mode alone does not reload audio.
- Add protocol, queue-boundary and asynchronous EOF/control regression tests.
  Physical sender acceptance is recorded separately in `docs/youtube-repeat.md`.

## 0.6.0.dev18 — initial-release installation candidate

- First container start can acquire the separately distributed, release-pinned
  bundle when no explicit local override or existing private bundle is present.
  Later restarts work offline; existing files and invalid explicit paths never
  trigger an implicit replacement. No keys are embedded in code or images.
- Add a manually triggered, version-tagged GHCR build with SBOM/provenance and
  recorded image digest. Package visibility and anonymous install are separate
  checks, not inferred from a successful image push.
- Retain Deno and V8 attribution alongside the source-delivery inventories.

## 0.6.0.dev17 — release-preparation candidate (not deployed)

- Assemble and rebuild a standalone native AirPlay source archive without Git
  or downloads; include pinned component manifest, notices and shared build
  recipe. Test deterministic exports and rejection/cleanup behavior.
- Stage the separate bundle and hash-pinned manifest in a private draft release;
  verify authenticated download integrity. No public/default acquisition yet.
- Verify private OCI artifact descriptors, SBOM/provenance subjects and all blob
  hashes. Keep runtime/hardware acceptance separate from build integrity.
- Vendor and offline-build the pinned Rust frontend sources in a manual review
  workflow; collect hash-verified sdists for all 31 Python runtime dependencies
  without executing package build hooks. Retain archives in the private draft.

- Add Home Assistant icon/logo derived from the existing speaker SVG, with
  reviewed binary export pins and app-store README/changelog. Branding is live
  in the private HA store without changing its dev16 playback runtime.
- Verify an isolated AirPlay source build with corrected OpenSSL and rebuilt
  native archives; preserve the currently tested upstream runtime executable.

- Add repeatable native-source evidence checks for the upstream OpenSSL gitlink
  mismatch, without replacing the tested AirPlay binary.
- Check reachable Git history as well as isolated source exports in CI; include
  regressions for private material present only in an older commit. These checks
  are bounded safeguards, not automatic permission to publish.

- Keep DLNA preloaded media ready while the renderer reports STOPPED; do not
  confuse autoplay=false with cancellation. On explicit Play, report buffering
  until the renderer confirms playback. Add a regression test.
- Record successful user YT Music/DLNA acceptance for dev16 and retain concrete
  native-source, clean-export and distribution gates before publication.

## 0.6.0.dev16 — DLNA discovery and local media compatibility

- Add bounded SSDP renderer discovery and disabled import in the management UI,
  using the existing async-upnp-client dependency. Detect existing targets.
- Handle UPnP failures without crashing/re-registering the Cast speaker. Wait
  for real transport feedback before reporting PLAYING; bound initial buffering.
- Add DLNA-only local HTTP file serving with correct HEAD/byte-range support.
  HTTPS, loopback sources and incompatible audio types use bounded FFmpeg
  preparation; copy supported formats, otherwise encode MP3. Direct compatible
  HTTP playback remains unchanged. This fallback buffers a finite item first;
  it adds startup latency and does not support infinite live conversion.
- Physical Samsung test: converted WebM/Opus from Cast through HA to MP3, reached
  actual TV playback and clean stop. User subsequently confirmed YT Music works.
- Add relay HTTP/cancellation/conversion, discovery/import and error regression
  tests. Real FFmpeg conversion is also tested inside the container build.

## 0.6.0.dev15 — DLNA endpoint correction

- Allow correcting a DLNA description URL without deleting/recreating the Cast
  speaker. Explain that a full UPnP description URL, not a bare IP, is required.
- Validate edited routes against duplicate target rules; reject invalid target
  updates without changing saved configuration.
- Retry initial UPnP discovery after failed initialization rather than caching a
  partially initialized profile. Add regression tests.
- Physical Samsung control/discovery succeeds at its advertised XML URL.
  Actual playback and source-format compatibility remain separate test gates.

## 0.6.0.dev14 — HA audio and ingress correction

- Enable Supervisor audio mapping and provide a real non-login UID/GID 1000
  account with a writable home for PulseAudio clients. Verified on HA using a
  synthetic silent Cast stream; mpv feeds the physical analog stereo sink.
- Preserve same-origin cookies for HA Ingress requests, while keeping direct
  LAN management login-free. Disable request caching and explain expired or
  rejected ingress sessions. Add executed JavaScript request-helper regression.
- Full Python suite: 222 tests, 9 environment skips. Audible playback and
  embedded-browser user acceptance remain manual checks.

## 0.6.0.dev13 — private review candidate

- Fix old-mpv `loadfile` argument compatibility without retrying unrelated
  playback failures; clear buffering gates on command errors. Add a real silent
  decoder test to the container build.
- Prevent queued player notifications from replaying a pre-seek snapshot or
  crossing a WebSocket reconnection. Physical YT Music UI acceptance remains a
  separate check.
- Group DLNA/Sonos controls independently and verify mobile/desktop layout.
- Default the maintained frontend bridge to loopback and disable the inherited
  browser player in normal builds; retain an explicit development Cargo feature.
  Pin and apply the review overlay in both OCI and CI builds.
- Update airplay-cli to verified v0.5.4, retain v0.5.3 rollback pins, pass upstream
  tests and the physical reference-RAOP persistent-control/recovery test.
- Rewrite project identity/provenance documentation; package third-party notices
  in wheels/images and record Debian/FFmpeg/mpv build versions. Correct stale
  libraop/OpenSSL notice evidence without claiming a complete source-rights audit.
- Prepare bounded, explicit hash-pinned bundle artifact acquisition with atomic
  private import and synthetic rejection tests. No real bundle publication,
  automatic download URL or signing identity is introduced.
- Build/update the private HA App successfully; verify ingress/LAN health,
  closed LAN bridge, restart and preserved speaker identities. This is not a
  public release or universal hardware-compatibility claim.

## 0.6.0.dev12 — supervised and versioned modular runtime

- Add one deterministic supervisor for the Rust frontend and Python speaker
  manager, with readiness ordering and bounded process-group shutdown.
- Centralize shipped outputs in a small static registry; no dynamic plugin ABI.
- Add player protocol v2 with typed output-origin controls. Play, pause, stop,
  seek and volume enter canonical state handling; next/previous also reach the
  active YouTube Lounge session.
- Add allowlist-only `/health`, `/status` and `/api/support` operational APIs.
- Add opt-in direct-pull DLNA and Sonos output adapters behind the same registry.
  Their control/state logic is covered with simulated devices; physical-device
  and source-format interoperability are explicitly still unverified.
- Move the standalone Python Cast/DIAL receiver into an explicitly historical
  research package excluded from the normal wheel.
- Add a pinned amd64 OCI build recipe, thin Home Assistant add-on preview,
  dependency-update CI and upstream release monitoring. These are development
  packaging assets, not yet a published or hardware-accepted release.
- Publish the maintained Vibecast source on a dedicated fork branch and build
  from its immutable commit; retain the complete upstream patch as a verified
  fallback. Home Assistant now separates its dynamically allocated ingress
  listener from the user-configurable trusted-LAN management port.
- Hash-lock the complete CPython 3.12 amd64 container runtime and isolated wheel
  build tools; verify an offline install, package imports and clean installed
  entrypoints. Add a root-only state bootstrap that prepares only the App's
  dedicated directories and drops permanently to UID/GID 1000 before runtime.
- Add a reproducible, secret-free local HA test-repository exporter and a
  replaceable read-only certificate input through `/share`.
- Validate a real Home Assistant OS/Supervisor source build, start, ingress,
  LAN health endpoint, restart and persistent route identity. The final private
  773-window certificate bundle was then imported through `/share` without
  embedding it in the image; hardware AirPlay and update/rollback remain open.
- Add an allowlisted, text-only public-source exporter with a complete hash
  manifest. Its fresh export excludes private state/artifacts and passes the
  full suite. A private GitHub staging repository now exercises real CI without
  declaring the project publicly released.
- Python suite: 201 tests complete successfully with 20 environment-dependent
  skips in the current development environment. Targeted
  Rust gate: 110 tests pass with one explicit live-network probe ignored.

## 0.6.0.dev11 — processed Cast/Home Assistant artwork

- Background square-cover delivery through the existing manager HTTP service;
  bounded URL cache, shared converter policy, and original-image fallback.
- Add a narrow artwork-only bridge report, guarded by session/source identity,
  without altering playback state, position or queue.
- Add cache, cancellation, HTTP and Rust regressions plus an opt-in real
  Cast/mpv/FFmpeg artwork test. See docs/artwork-dev11.md for limitations.
- Close the reported song distortion as user-confirmed intentional source audio.

## 0.6.0.dev10 — AirPlay buffering intent and artwork reuse

- Preserve play intent across repeated seeks during buffering; preserve pause
  requested before the transport reports started. Both regressions fail on dev9.
- Reuse the single prepared cover for an unchanged URL within a transport;
  rebuild if absent or changed, and clear reuse state on transport teardown.
- Audio distortion remains unconfirmed: historical logs show a source connection
  reset and truncated decoding, not proof of a cover-induced audio defect.

## 0.6.0.dev9 — lossless artwork crop pipeline

- Generalize artwork preparation into `prepare_square_artwork`, shared by
  output adapters and future Cast/Home Assistant image serving.
- Decode/crop to a lossless PNG intermediate and JPEG-encode only once at the
  final bounded output. This removes the avoidable double-JPEG softness while
  retaining conservative embedded-letterbox detection and the 512px/1MiB cap.
- Use Lanczos resampling when a larger source must be reduced to the 512px cap.
- AirPlay now uses the shared converter; no playback or transport changes.
- Manager dev9 is deployed with the existing three routes and the Rust frontend
  left untouched; receiver rendering still needs manual confirmation.

## 0.6.0.dev8 — higher-quality shared artwork encoding

- Use FFmpeg JPEG quantizer 2 for both initial square artwork and the optional
  embedded-border refinement, within the existing 512px/1MiB bounds.
- Keep the crop policy in the shared artwork module; no playback or decoder
  changes. The source image's actual detail still limits maximum quality.

## 0.6.0.dev7 — conservative embedded-cover crop

- Refine existing square AirPlay artwork when the source itself contains
  symmetric black letterbox bands and colored side padding.
- Keep original artwork on ambiguous/dark/asymmetric images or bounded conversion
  failure; no playback-path dependency or new package.
- Add synthetic and real saved-cover regression checks. Cast/Home Assistant still
  receive original URLs pending a separate shared image endpoint.
- Deployed as the Python manager dev7 with existing route state preserved; active
  Cast frontend remains dev6.

## Post-dev6 tooling (no runtime change)

- Preserve support inventory when a requested binary is missing or unreadable;
  report fixed-label errors without private paths. Regression tested.
- Extend silent DMR tests with stalled HTTP load replacement and stop/relaunch;
  all18 checks pass on deployed dev6 without changing receiver behavior.

## 0.6.0.dev6 — audio category and installation verification

- Correct explicit audio MIME types from VIDEO to AUDIO in loading/resolved
  Cast media status; preserve the previous fallback for ambiguous containers.
  Reproduced on dev5; 30 core tests and17 silent real-decoder checks pass,
  including LIVE control policy. Complete source snapshot and dev5 rollback.
  Deployed with unchanged routes; live management browser check passes.
- Add a CPython3.13 Linux x86_64 wheel hash lock; fresh offline installation,
  pip check and all137 installed-package tests pass. Live dependencies unchanged.

## 0.6.0.dev5 — DMR music metadata

- Preserve sender metadata type, artist and album through normalized Cast status
  and the external-player boundary; keep legacy YouTube/provider behavior.
- Forward supplied music artist/album to AirPlay's existing metadata fields.
- Silent real-mpv regression reproduces loss on dev4 and passes on dev5; all14
  integration checks pass. 138 Rust tests and134 Python tests pass on Linux.
- Complete snapshot/source lock, installed-wheel test and live UI verification;
  deployed with unchanged routes/bundle and retained dev4 rollback.

## 0.6.0.dev4 — square AirPlay artwork and resource diagnostics

- Center-crop AirPlay covers to 1:1, maximum 512px without upscaling or padding.
  Cast/HA still receive original artwork URLs; their normalization remains open.
- Add real FFmpeg synthetic-image regressions and read-only Linux process-tree
  RSS/PSS/interval-CPU sampling without commands, environment or media history.
- Include management's aiohttp version in the support inventory.
- Refresh platform application status on app-channel CLOSE; reproduced with a
  failing regression before the fix. 135 Rust tests pass; one live probe ignored.
- Add silent real-decoder DMR fixtures; 13 integration cases pass. 129 Python
  tests pass on Linux. Complete current Rust patch/source lock reconstructs all
  109 build inputs; dev4 deployed with rollback and existing routes preserved.

## 0.6.0.dev3 — terminal status and speaker management

- Add terminal Cast media status before app teardown; regression reproduced and
  fixed. Broadcast refreshed receiver state after connection loss.
- Add field-presence diagnostics for generic media LOAD without source URLs.
- Add speaker deletion, duplicate-local creation prevention and SVG favicon.
- Preserve existing configurations and refresh lists across browsers.
- 121 Python tests and live UI checks pass; HA/YT status acceptance remains open.

## 0.6.0.dev2 — direct LAN management

- Remove management login/token backend and frontend completely.
- Listen on all IPv4 interfaces by default; load speaker list on page open.
- Migrate existing Laptop/AirPlay routes into persistent manager ownership with
  unchanged IDs and target, fixing the empty speaker list.

## 0.6.0.dev1 — speaker management (not deployed)

- Add optional aiohttp management service and plain HTML/JS speaker UI.
- Persist stable route IDs, independent names and private target config atomically.
- Explicit disabled imports, duplicate protection, isolated adapter supervision.
- Token/Host/Origin checks, loopback-only configurable port, bounded bodies and CSP.
- Add eleven config/process/API tests and tested dependency constraints.
- Existing live0.5.0 playback remains unchanged; real migration/HA packaging pending.
- Allow explicitly selected private-LAN test binding without a token (`--no-auth`).

## Unreleased — reproducible source preparation

- Record user acceptance of0.5.0 YouTube Music regression.
- Add read-only Rust build-source inventory/comparison and3 tests.
- Recover five already-deployed changes missing from local source; no runtime
  behavior change. Add complete0.5.0 patch, source lock and reconstruction guide.
- Fresh checkout reproduces109 build-input hashes; compiler selection documented.
  Full environment/bit-identical reproducibility and release audit remain open.
- Fresh-source tests exposed an existing installation-ID first-start race.
  Candidate uses existing bounded retry on initial parse failure; regression
  added.133 Rust tests pass,1 opt-in live probe ignored. Not deployed yet.
- 107 Python tests pass locally;1 optional bridge test skipped locally.

## 0.5.0 — initial active Default Media Receiver

- Add CC1AD845 HTTP(S) single-item LOAD provider; retain original URLs, metadata,
  initial position and autoplay. No yt-dlp request for direct audio URLs.
- Reject unsupported queue loads and live seeking explicitly.
- Opt-in isolated test through real mpv and Redmi RAOP passes initial paused
  position, paused seek, play/pause, bidirectional volume status, natural EOF,
  HTTP404, recovery, receiver STOP, relaunch and app disconnect.
- Fix adapter exit on abnormal bridge WebSocket closure. Regression fails before
  fix and passes afterward: old playback stopped and same identity re-registered.
- Correct live-seek regression to supply required mediaSessionId and assert the
  specific live-seek rejection, rather than merely a generic parse failure.
- 104 Python tests pass locally with1 bridge-extra test skipped; that real
  WebSocket regression passes on Linux with the bridge dependency installed.
- DMR frontend deployed; stock-sender/HA acceptance remains pending. Existing
  private credentials unchanged. No certificate material included in snapshot.

## Unreleased — collection recovery and publication preparation

- Prepare active Rust Default Media Receiver provider for single HTTP(S) LOAD;
  preserve metadata/start/autoplay and reject invalid URLs/timing.
- Explicitly reject unsupported DMR QUEUE_LOAD; disable unsupported LIVE seek.
- Add provider and core regression coverage; not yet deployed or sender-tested.
- DMR-1 snapshot:47 Rust provider/core/platform tests and43 YouTube tests pass
  (one opt-in live test ignored). No external dependency upgrade.
- Offline/locked release build succeeded; old binary retained for rollback.
  Running frontend not restarted; direct-URL decoder acceptance remains open.

- Audit distinct TLS certificates/time windows and repeatability for one date.
- Bound reference-app readiness polling; separate time-restored/readiness events.
- Keep unlocked USB phone awake during collection with restoration; retain guards.
- Add duplicate/key-count diagnostics and read-only support version/hash inventory.
- Draft maintenance, DMR integration and AI-assisted project-origin documentation;
  record publication/credits/UI/HA requirements. No GitHub or community post.
- 104 local tests pass. Runtime AirPlay remains user-confirmed0.4.9.

## 0.4.9 — persistent AirPlay transport

- Keep cliairplay/PCM stdin alive on load and seek; replace only the decoder.
- Await FLUSH acknowledgement; discard any buffered Python write tail with a
  second barrier. Reconnect on dead transport or bounded flush/drain failure.
- Detect natural completion from decoded PCM count and transport elapsed time;
  tail silence permits clock progress without closing stdin. Pause gates finish.
- Isolate old startup/EOF events and transport failures from the next track.
- Add --airplay-reconnect-on-load rollback and explicit physical test utility.
- 100 local tests pass; first Redmi test retained one connection across pause,
  paused seek, next, natural completion and short remainder. YT Music test pending.
- 24 staged Linux tests pass. Physical dead-helper recovery also passed;
  persistent mode deployed to Audio Lab AirPlay, rollback remains available.

## 0.4.8 — AirPlay progress, artwork and truncated-stream guard

- Refresh progress/duration after audio readiness and every two seconds; update
  on pause/play. Upstream RAOP ignores progress before streaming starts.
- Fetch HTTPS artwork asynchronously through existing FFmpeg into a bounded
  temporary JPEG; cancel/reap helper on track replacement. No new dependency.
- Count PCM output; short/empty streams cannot report FINISHED merely because
  FFmpeg exits zero. Log duration, decoded seconds and safe error categories.
- Report unexpected sender exits/PCM pipe failures instead of false playback.
- 91 local tests pass; physical receiver acceptance pending.

## 0.4.7 — AirPlay end-of-track and transition feedback

- Forward decoded input EOF to cliairplay and translate its drained EOF to
  FINISHED, guarded against teardown EOF; decoder failure remains ERROR.
- Freeze requested position in BUFFERING during load/seek until START ack.
- Send PROGRESS with DURATION and after START; avoid relabeling the old stream.
- 88 local tests pass. Hardware queue advance/progress acceptance pending.

## 0.4.6 — AirPlay pipeline teardown (2026-09-13)

- Drain decoder output during shutdown to prevent backpressure deadlocks on skip.
- Bound termination waits; send terminal STOP on pipeline replacement.
- Add real-process cleanup/reuse regression; 86 local tests pass.
- User confirms initial Cast-to-AirPlay audio and fast play/pause; artwork,
  progress and skip/reconnect acceptance remain open.

## 0.4.5 — first audible RAOP reference test (2026-09-13)

- Correct --txt to one argv argument and pass RAOP capability flags separately.
- Confirm missing et triggered an upstream crash; advertised et=0,1 connects
  successfully without rebuilding the upstream binary.
- User confirmed direct test tone on Redmi AirReceiver RAOP6000. Separate
  Audio Lab AirPlay Cast route started for full-path testing; laptop unchanged.
-85 tests pass. Full Cast playback/control/EOF and7000 mode remain unverified.

## 0.4.4 — AirPlay external-player wiring (2026-09-13)

- Add explicit AirPlay JSON route to the active Vibecast player adapter; reuse
  existing cliairplay/FFmpeg backend. Target-derived IDs survive Cast renaming.
- Clean partial/cancelled pipeline starts, respect mute at startup, contain
  backend RuntimeError and shut backend down on adapter exit.
- Hide pairing fields from repr and omit raw upstream diagnostics from logs.
- Add configuration/lifecycle tests and hardware acceptance checklist. No live
  output switch and no claim of physical AirPlay end-to-end acceptance.
- 84 Python tests pass locally; nine bridge tests pass in isolated Linux staging.
  Pin/provision agreed cliairplay v0.5.3 x86_64 with release digest verification,
  license/notices and successful binary self-test; no global installation.

## Certificate collection safety and confirmed offline playback (2026-09-13)

- User confirmed Linux receiver connection/playback with the offline identity.
- Add resumable sequential collection, private immutable checkpoints, exact
  coverage-end scheduling, identity/gap checks and stop-on-first-failure behavior.
- Add exclusive per-phone pilot lock and clean up USB forwarding on UI-restore
  failure. Keep the phone-local clock/network restoration watchdog.
- 14 certificate/collection tests pass, including synthetic resume, failed-pilot
  coverage protection and power/thermal guards. Initial live collection/resume
  passed; six contiguous windows through Sep24 installed and locally probed.
- Narrow app-generation boundary to Dec6,2030. Start independent collection toward
  that boundary with private checkpoints; multi-year coverage is not yet complete.

## Offline certificate generation and acceptance test (2026-09-13)

- Implement bounded offline USB pilot and reversible omission of cks2 cache only.
- Obtain new current, next and Jan2027 TLS windows; offline device identity differs
  from online identity; user confirmed real YouTube Music connection and playback.
- Add validated private manifest merger and five tests. Deploy two-window test
  bundle Sep12–16 on Linux; retain original manifest for rollback.
- Record unsuccessful Dec2032 handshake probe; do not promise multi-year coverage.

## Certificate pilot: explicit receiver start (2026-09-13)

- Require UI Ready To Cast, pressing the actual START button after app restart.
- Add optional nonsecret native-call/time observation and bounded PID polling.
- Confirm unchanged TLS window even after explicit Start with future app time;
  keep installed manifest unchanged and restore phone after each attempt.

## Certificate-window pilot (2026-09-13)

- Add bounded Android date pilot with normal restoration and phone-local watchdog.
- Re-capture current material and test two future dates, including reversible
  Cast-config isolation; all return the existing Sep12–14 window.
- Reject insufficient future validity; do not replace working runtime bundle.
- Record restored phone state and actual intermediate expiry (December2032).

## Controls-17 diagnostic cleanup (2026-09-13)

- Record Nest Audio reproduction; stop special handling of extreme-speed selection.
- Remove temporary selection POST timing; move verbose command/selection traces
  to DEBUG and avoid building diagnostic JSON at normal INFO level.
- Retain test-only regression coverage and queue handling; no playback change.
- Audit existing certificate rotation; add synthetic validity-boundary, gap and
  clock-rollback coverage without changing real clocks or credentials.

## Controls-16.1 regression boundary (2026-09-13)

- Add state/feedback regression for repeated index1 queue insertions across
  playback start, followed by an explicit selection; 43 YouTube tests pass.
- Record user-confirmed ~1s UI pacing workaround and bounded reference-comparison
  experiment. No runtime behavior change or timing-based suppression.

## Controls-16 queue-addition selection guard (2026-09-13)

- Identify delayed VIDEO_ADDED events displacing the last PLAYLIST_SET selection.
- Preserve current selection for additions to the same queue when its slot stays
  unchanged; retain queue enrichment and correct nowPlaying feedback.
- Keep explicit selections and ambiguous cases unchanged. Add regression cases
  for delayed additions, reselection, loading and unmatched queue identities.
- Record the user's permanent five-title manual test order.

## Controls-15 event correlation preparation (2026-09-13)

- Record rapid-only reproduction and the limit of arrival-order cancellation.
- Add allowlisted event-kind/count and outgoing selection/ack diagnostics.
- Prepare stale-update guard location and regression criteria; no speculative
  event filtering or playback behavior change.

## Controls-14 selection interpretation diagnostics (2026-09-13)

- Analyze rapid-selection logs: final parsed selection matches actual load in
  inspected burst; original selection fields are insufficiently logged to assign cause.
- Log allowlisted videoId/eventVideoId/currentIndex alongside parsed selection
  and incoming sequence; add explicit final commit diagnostics. No selection rule change.
- Test mismatch visibility and exclusion of unrelated credential/event fields.
- Record confirmed queue/session behavior and sender-disabled loading controls.

## Controls-13 interruptible selection (2026-09-13)

- Receive new selections and controls while resolving audio. New selection drops
  obsolete resolution; retain pending seek/pause intent and duplicate coalescing.
- Reuse matching next-item preparation; preserve extractor format checks/options.
- Replace blocking extractor with Tokio-owned child, process-group cancellation,
  35-second timeout and asynchronous reaping. No persistent worker/pool.
- Add controlled A/B/C, prefetch, Stop/disconnect tests and Linux process-tree
  cancellation/timeout tests. Isolate the stale DASH fixture test from live yt-dlp
  and align it with the already-existing audio metadata behavior.

## Scope and readiness audit after Controls-12 (2026-09-13)

- Record user-confirmed Android hardware volume feedback.
- Prioritize YouTube Music and Default Media Receiver; native alternatives first
  for other services. Add persistent collaboration rules in AGENTS.md.
- Promote future-window TLS coverage/rotation to required pre-AirPlay milestone.
- Specify cancellation refactor and queue regression criteria; implementation
  awaits agreement because command and subprocess coordination must change.

## Controls-12 platform volume subscription (2026-09-13)

- Keep receiver-0 and app-session subscriptions independently: app CONNECT no
  longer suppresses device volume broadcasts for the same sender ID.
- Publish device status when volume changes through the media namespace too.
- Add an active-session volume regression that times out on Controls-11.
- Reconcile the working plan: explicitly restore newest-selection cancellation;
  defer worker/pool, format racing, shared probe stream and metadata consolidation.

## Controls-11 volume feedback and persistence (2026-09-13)

- Replace hardcoded YouTube Lounge volume replies with actual receiver level/mute.
- Forward optional backend volume/mute reports through the player bridge and
  synchronize receiver, media coordinator and YouTube session state.
- Persist volume per receiver with atomic file replacement; restore on launch.
  A saved zero level becomes 10% and unmuted when starting a new session only.
- Preserve Audio-10 queue preparation and format checks. Live sender UI test pending.
- Architecture/resource trade-offs recorded in docs/architecture-review-11.md.

## Audio-10 transition dispatch (2026-09-12)

- Allow same-queue next-index setPlaylist to consume prepared media; previous Next-only handling missed the sender's actual command.
- Dispatch local incoming commands before awaiting outbound status HTTP ACK, after updating internal state.
- Add selection regression tests, structural diagnostics and measured transition notes.

## Audio-9 next-item preparation (2026-09-12)

- Measure extractor steps; forced AAC did not improve the slow title.
- Prepare one next queue item per session and reuse on Next with bounded age;
  discard obsolete preparation and retain normal resolution on misses/errors.
- Preserve new-queue selection behavior and format checks.
- Add TTL/cancellation tests and explicit receiver-to-YT-Music feedback test plan.

## Audio-8 parallel resolution (2026-09-12)

- Overlap metadata retrieval with checked audio extraction instead of running both sequentially.
- Log metadata/audio/total resolution times without media URLs.
- Add an opt-in live resolver probe; keep format validation, queue coalescing and player behavior intact.

## Controls-7 pending selection coalescing (2026-09-12)

- Normalize repeated selection of the same pending title/index/start position into a queue update before feedback and playback dispatch.
- Preserve queue changes without triggering a second resolution/load; keep new titles, changed start positions and post-load replays intact.
- Add focused Rust regression coverage and docs/WORKING-PLAN.md. Loading-time optimization follows live duplicate-start verification.
- Persist cumulative Lounge changes in patches/vibecast-lounge-controls-7-snapshot.patch (snapshot, not additive to older Lounge patches).

## Audio-6 format availability check (2026-09-12)

- Reproduced the title-specific load failure as HTTP 403 at the media URL.
- Enable yt-dlp's upstream format availability probe before returning an audio URL.
- Preserve queue, seek and session behavior; document tests and remaining limits in docs/title-qXCwga3LUO0.md.

## Controls-5 diagnostic iteration (2026-09-12)

- Trace new-queue load requests and mpv completion/error events without signed URLs.
- Clear pending load/seek feedback gates after a playback error; regression test added.
- Document observed paired loads and successful eight-second decode of last stream.
- Double-start root cause and last live failure remain under investigation.

The project uses semantic versioning while the protocol and configuration
interfaces are still experimental.

## Unreleased

- Add one deployment guide for Home Assistant, OCI and native Linux; make the
  required private certificate input and fail-closed startup behavior explicit,
  and update the development runbook to the dev12 supervisor lifecycle.
- Pass the first clean-source GitHub CI matrix across Python 3.11--3.13, runtime
  wheel inspection, targeted Rust tests and a `linux/amd64` container build.
- Validate one real midnight certificate-window rotation in the running Home
  Assistant App: TLS/device-auth/discovery state rotated without restart and the
  receiver continued accepting Cast connections.
- Exercise the scheduled upstream watcher end-to-end; it detected the new
  airplay-cli v0.5.4 release and opened a review issue without changing the
  tested v0.5.3 runtime pin.

- Controls-4 experiment: associate sessions with their LAUNCH connection and
  stop them when that connection closes, independent of lingering subscribers.
  Reset Lounge state to BUFFERING/0 on Next and suppress old playback reports
  until the replacement player's BUFFERING report arrives. Two-sender takeover
  and actual sender disconnect still require live verification.
  ERROR/CANCELLED releases the pending-load status gate as well; see
  docs/session-controls-4.md for the intended ownership semantics.

- Controls-3: preserve play/pause intent across buffering feedback; ignore old
  position/pause events during media replacement and seeking. Activate player
  command/load diagnostics (without signed URLs). Duplicate starts and sender
  disconnect cleanup are not yet established as fixed.

- Controls-2: retain YouTube long-poll requests across position reports to avoid
  starving incoming controls; coalesce repeated position-only player events.
  Reopen media at a start offset when mpv rejects an in-place seek. Stop audio
  on player-bridge disconnect and recognize Lounge stop/stopVideo commands.
  Sender disconnect cleanup and volume feedback remain under investigation.

- Controls-1: add optional mpv JSON IPC backend for actual seeking, pause,
  volume/mute and decoder-reported position/EOF. Forward Cast receiver-level
  volume to the player. Advance the YouTube queue once on transition to FINISHED.
  Local event tests and a remote muted synthetic audio test passed; sender
  verification remains pending. Lounge's hardcoded volume response and track
  resolution latency still need further work.

- HLS-2: fix deployed extractor selection: use project yt-dlp 2026.08.19 with
  EJS/Deno rather than system yt-dlp 2025.04.30. Both actual failing sender tracks
  now resolve and decode completely in standalone checks. Pin tested extractor
  dependencies and record the required runtime PATH.

- HLS-1 experiment: decode a complete 213.043-second track via yt-dlp HLS and
  direct FFmpeg input; switch the trial resolver to bounded external resolution
  and correct HLS MIME. Add {start_time} to player templates and regression tests
  for failed transport versus successful EOF. See docs/audio-debug-2026-09-12.md.

- Diagnose false track completion after HTTP 403: the experimental shell
  pipeline ignored curl's exit status. Enable pipefail in the deployed command
  and preserve transport failures in the Python playback wrapper.
- Full-track audio remains unverified: a first byte range can succeed while
  later ranges and open-ended requests fail. Previous range probes did not
  establish that the resolver or Premium session handling works.

## 0.4.3 - 2026-09-12

- Capture a single current AirReceiver TLS window on a user-owned rooted
  Android test device. Verify the active TLS key and both SHA-1/SHA-256
  certificate-only signatures before writing a private Vibecast manifest.
- Deploy and probe the captured bundle on the Linux audio receiver; document
  the Galaxy A50 result and the intermediate certificate's earlier expiry.

- Confirm via a second independent AirReceiver 5.1.7 installation that the
  Google Cast device certificate and native library are identical; document the
  separate embedded RSA key and exclude it as the live Cast identity.

- Add a read-only Cast CRL checker for rejecting revoked device-auth bundles
  before deployment.

- Add a read-only APK diagnostic utility for locating direct integer status-code
  constants; document the unsuccessful verbose-log capture and restore settings.

- Add an optional diagnostic patch logging requested Cast auth algorithms and
  nonce length, without logging nonce contents or credentials.

## 0.4.2 - 2026-09-12

- Align Cast GET_DEVICE_INFO capabilities with the audio-only mDNS advertisement;
  the upstream response still advertised video output (4101).

- Correct the auth diagnostic: distinguish challenge-nonce binding, returned-nonce
  binding and certificate-only signatures; explicitly report that trust-chain
  validation has not been performed. A successful signature check does not
  establish sender acceptance or prove another identity has been revoked.

## 0.4.1 - 2026-09-12

- Match the observed Nest Audio mDNS and Eureka audio capability profile.
- Keep ShanoCast replay responses CRL-free unless their bundle embeds one.

## 0.4.0 - 2026-09-12

### Added

- Adopt Vibecast as the pinned native CastV2 and YouTube frontend.
- Add a verified Shanocast replay-table to Vibecast bundle importer.
- Add the Linux external-player adapter with stable naming and state feedback.

### Changed

- Advertise the patched frontend as an audio receiver instead of a display.
- known AirConnect-generated RAOP targets are marked and excluded from
  automatic discovery by default to prevent bridge feedback loops

## 0.3.1 - 2026-09-12

### Added

- bounded `_raop._tcp` and `_airplay._tcp` discovery command
- merging of the two advertisements by stable device ID
- an end-to-end development Cast sender for protocol and local-audio smoke tests

## 0.3.0 - 2026-09-12

### Added

- `cliairplay` output adapter for RAOP, AirPlay 2 compatibility mode and native
  AirPlay 2
- FFmpeg URL-to-PCM pipeline with configurable AirPlay queue depth
- protocol-neutral media metadata model and AirPlay metadata forwarding
- parsing of cliairplay lifecycle and remote-control events
- shared Cast runtime state across simultaneous sender connections
- unsolicited receiver/media status broadcasts after backend changes
- persistent Cast device ID in the state directory
- GPL-3.0-or-later project license declaration

### Changed

- YouTube Music now uses the same MDX status path as the regular YouTube app
- YouTube Lounge resolves metadata before loading an output

### Known limitations

- stock Cast senders still require a configured device-auth provider
- AirPlay discovery, pairing UI and warm seek/track changes are not complete
- hardware AirPlay output has not yet been exercised in this release

## 0.2.0 - 2026-09-11

- audio-only Cast advertisement and CastV2 receiver/media protocol baseline
- pluggable device authentication boundary
- experimental YouTube DIAL/Lounge receiver
- null and external-command audio backends
