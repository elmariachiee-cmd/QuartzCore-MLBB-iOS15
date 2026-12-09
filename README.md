# QuartzCore MLBB Optimizer

A small, conservative rootless Theos tweak template for a jailbroken iPhone 7
running iOS 15.8.8 (Dopamine).

## What it does

- Loads only into the Mobile Legends app bundle (`com.mobile.legends`).
- Clamps `CADisplayLink` requests above 60 FPS to 60 FPS.
- Leaves requests at 60 FPS or below unchanged.

## Important limitations

This does **not** increase GPU performance, unlock higher FPS, guarantee
smoother gameplay, or change Mobile Legends graphics settings. The iPhone 7
display is 60 Hz, so requesting more than 60 FPS cannot make the panel show
more than 60 unique frames per second. The clamp may have no visible effect
if the game already requests 60 FPS or less.

The tweak intentionally avoids private APIs, game memory modification,
anti-cheat bypasses, and global animation changes. Test at your own risk.
Remove the package if the game crashes or behaves unexpectedly.

## Build requirements

- Theos
- A macOS or Linux build environment configured for Theos
- iPhoneOS SDK available to Theos
- Rootless jailbreak environment (Dopamine)

## Build

```sh
make clean
make package
```

The Debian package will be created in `.theos/packages/`.

## Install

Transfer the generated `.deb` to the iPhone and install it with your
preferred package manager, then respring or reboot userspace if required.

## Verify the app bundle identifier

The filter uses `com.mobile.legends`. Confirm the installed app's actual
bundle identifier before building. If it differs, replace that value in
`QuartzCoreMLBB.plist`.

## Uninstall

Remove **QuartzCore MLBB Optimizer** from your package manager and respring.

## Disclaimer

Unofficial community project. Not affiliated with Moonton or Apple.
