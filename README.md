# ReVanced YouTube playback fix: videos stop, buffer or freeze after 1 minute

**Unofficial, temporary fix for YouTube ReVanced 20.40.45 when videos do not start, or stop after about 45–60 seconds.** It is a patch bundle (`.rvp`) you add to ReVanced Manager with one link. No PC and no root needed.

🇮🇹 [Istruzioni in italiano](README.it.md)

> Not affiliated with or endorsed by ReVanced. As soon as ReVanced publishes a release newer than v6.2.1 that includes [!7018](https://gitlab.com/ReVanced/revanced-patches/-/merge_requests/7018), use the official one instead.

## Is this your problem?

- Videos play for about a minute (45–60 seconds), then buffer forever or freeze.
- Videos do not start, while thumbnails, search and previews work.
- The official YouTube app works on the same phone.
- Changing the client in *Spoof video streams* (visionOS, Android VR, Android Studio…), clearing the cache, or reinstalling does not help.
- Logs show HTTP 403 for `videoplayback`, or `400 Precondition check failed`.
- You use ReVanced Patches v6.2.1 or older.

## Install

1. **Add the patches.** In ReVanced Manager open **Patches** → **+** → add from URL, and paste:

   ```
   https://raw.githubusercontent.com/Scappe/revanced-youtube-playback-fix/main/patches.json
   ```

   Or download [the `.rvp` file](https://github.com/Scappe/revanced-youtube-playback-fix/raw/main/patches-6.2.1-playbackfix.2.rvp) and add it from local storage.
2. **Allow changing the selection.** In Settings → **Advanced**, turn on **Allow changing patch selection and options**.
3. **Patch YouTube 20.40.45 again.** You need the original APK (not a bundle, not the already patched app). In **Select patches**, use **Deselect all except YouTube playback fix**. You should see **61** patches. If you see 122, the official patches are selected too: deselect them.
4. **Check one setting.** In YouTube ReVanced: Settings → ReVanced → Miscellaneous → Spoof video streams → **Default client: visionOS**. Restart the app.

Keep GmsCore (microG) at 0.3.13.3.250932 or newer. This repository does not provide a patched YouTube APK.

## Why it happens and what changed

YouTube cuts off the streams of some spoofed clients after about a minute (HTTP 403), and rejects the old visionOS client version for some visitors (HTTP 400). ReVanced Patches v6.2.1 does not handle either case.

This bundle is the official `dev` branch at commit [`23d8c667f`](https://gitlab.com/ReVanced/revanced-patches/-/commit/23d8c667f) (21 December 2026) plus:

| Change | Author | Upstream status on 30 December 2026 |
|---|---|---|
| [!7005](https://gitlab.com/ReVanced/revanced-patches/-/merge_requests/7005) Skip clients whose streams are cut off | RATR2 | merged into `dev`, not released |
| [!7006](https://gitlab.com/ReVanced/revanced-patches/-/merge_requests/7006) Fetch missing streams on demand | RATR2 | merged into `dev`, not released |
| [!7018](https://gitlab.com/ReVanced/revanced-patches/-/merge_requests/7018) visionOS client 0.1 → 1.02 | PixelcrafterEXE | open |
| [!7002](https://gitlab.com/ReVanced/revanced-patches/-/merge_requests/7002) visionOS as default client, skip the Onesie request (partial) | dipamala | open |

Faycalraghibi first described this combination in [revanced-manager#3601](https://github.com/ReVanced/revanced-manager/issues/3601). All credit for the code goes to the authors above and the ReVanced project.

## What has been tested

- One user report so far: Samsung Galaxy S25 Plus, not rooted, YouTube 20.40.45. Playback appears to work. This was with the first build, which has the same code and different bundle details.
- The bundle loads with the patcher version used by ReVanced Manager 2.6.0 and has the same 61 YouTube patches as v6.2.1.
- 15 test requests per client version, sent from a server: visionOS 1.02 returned complete streams 13 times and cut-off streams twice, with no HTTP 400. The old 0.1 returned complete streams 11 times.
- Not tested: YouTube Music, other YouTube versions, livestreams, other apps in the bundle.

YouTube can change its behaviour at any time, so some videos may still stop. If this works or fails for you, [open an issue](https://github.com/Scappe/revanced-youtube-playback-fix/issues) with your phone model, YouTube version and the minute at which it stops. Please do not report problems with this build to ReVanced.

## FAQ

**Why does YouTube ReVanced stop after 1 minute?** YouTube's servers refuse the rest of the stream for the client that ReVanced imitates. If the official YouTube app plays normally on the same phone, the cause is usually not your connection, battery settings or GmsCore.

**Does this fix "Could not connect to announcements provider"?** No. That message only concerns ReVanced announcements and does not affect playback. You can turn it off with *Show ReVanced announcements*.

**The app does not install because of a conflict.** The new app was signed with a different key. Uninstall YouTube ReVanced and install again. Leave GmsCore and the original YouTube app alone.

**Is there an official fix?** Not in a release as of 30 December 2026. Follow [!7018](https://gitlab.com/ReVanced/revanced-patches/-/merge_requests/7018).

## Build it yourself

`build/build.sh` compiles everything from the official sources, and `build/playback-fix.patch` contains every change made on top of `dev`. You need JDK 17 and the Android SDK (platforms 34 and 36). Hashes are in `SHA256SUMS`; your own build will have a different hash because the manifest contains the build time.

The bundle and these pages were made with the help of an AI tool (Claude Code). License: [GPLv3](LICENSE), same as ReVanced Patches.
