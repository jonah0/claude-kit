---
name: android
description: How to build, test and release an Android app here cheaply, plus hard-won traps (Maven 429s in cloud, emulator boot timeouts on GitHub runners, Robolectric repos, RemoteViews crashes on older APIs, flaky perf gates). Load before touching an Android app folder, its Gradle build, or its CI workflows. Delete this skill from repos with no Android app.
---

# Android

This skill adds to the `github-ci` skill and [traps](../../rules/traps.md). The app's folder is listed in [project.md](../../project.md#areas-and-roles).

## CI and releases

- **`main` push**: build, JVM and Robolectric tests, release APK. No emulator.
- **PR**: nothing, unless it has a device label (`device-tests-<api>`, one emulator job each). Create these labels with the first Android CI workflow and list them in project.md. They're the standing exception to the label list.
- **`workflow_dispatch`**: chosen API levels. Benchmarks run by hand, with the lead's go-ahead.
- **One device run per release.** Add the label on its own (why: the `github-ci` skill). No APKs as workflow artifacts.
- **Version code = run number** (`ORG_GRADLE_PROJECT_*`). With a committed debug signing key, each build installs over the last one, and the rolling `latest` release is the owner's install link. Replace the key before any store or public release.

## Testing ladder

Start with the cheapest and climb only as needed.

1. Pure logic (under 1 s).
2. Robolectric + Roborazzi JVM screenshots (about 25 s): most of the coverage. **Look at the PNGs.**
3. GitHub emulator jobs, only for: the R8 release build, real System UI (notifications, the shade), OS policy (foreground services, permission dialogs, process death), accessibility services, StrictMode, and the lowest supported API.
4. A local software emulator, as a last resort: slow to boot and uses every CPU.
5. The owner's phone: haptics, sound, feel, overlays, Do Not Disturb, the lock screen. Always list these checks for the owner.

## Traps

- **Dependency 429s (cloud)**: Maven Central rate-limits the proxy → put Google's mirror `maven-central.storage-download.googleapis.com/maven2/` first, **and** set it as `robolectric.dependency.repo.url` (Robolectric bypasses Gradle).
- **The first build takes minutes (cloud)**: cold jars → start it in the background at once, and turn on `org.gradle.caching` and the configuration cache.
- **No emulator in cloud** (no `/dev/kvm`) → run JVM tests in the session and emulators on GitHub.
- **"Timeout waiting for emulator to boot", mistaken for an outage**: the runner lacks disk for the data partition (`FATAL | Not enough space to create userdata partition`) → pass `-partition-size 4096` and add a free-disk step (`docker image prune -af`, print `df`). The action's `disk-size` input does **not** fix it.
- **The app is gone at screenshot time**: `connectedAndroidTest` uninstalls it → `leaveApksInstalledAfterRun=true`, and fail loudly with `pidof`.
- **An emulator script stops at the first failure**: each line runs in its own shell → append `|| touch <flag>`, collect the artifacts, check the flags last.
- **Gradle hangs after benchmarks** → call `adb shell am instrument` directly.
- **A flaky startup-time gate**: runner noise nearly doubles the median for the same code → take the fastest of 5, with one retry batch.
- **Absurd emulator performance numbers**: the GPU is software → use budgets only to catch regressions (about 1.5× the first baseline). Never quote them as phone numbers.
- **Another app's "isn't responding" dialog fails the run** (Play services) → choose Wait for your app, Close for others.
- **A crash on the owner's phone that never shows in CI**: an older Android rejects a `RemoteViews` call that newer ones allow, and CI ran mostly new APIs → test the lowest API, and check reflective `RemoteViews` calls against the oldest framework jar.
- **A new first-open screen broke the device tests** → grant permissions before launch.
- **Deduping by commit SHA reran a third of the runs** → dedupe by content key ([ci-workflows](../../rules/ci-workflows.md#efficiency)).
- **AVD snapshot cache or `aosp_atd` images**: no gain, and too little disk → skip them.
- **The launcher icon vanished**: switching activity-alias icons is destructive → never toggle icons as a side effect.
- **Store launch**: keep the store's launch requirements in an issue, and read it before promising a launch.
