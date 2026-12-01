# Polaris Launchpad

A portable Windows launcher and a community profile for the Radeon RX 580 2048SP (8 GB) on PCs with 16 GB of RAM. The profile is based on Safe Mode in [RAZDA4A XEN](https://github.com/crossducking/RAZDA4A-XEN/tree/0a26c193cc1640f05fa392ee05fcd8f23bf68e42).

## Run on Windows

1. Download the [portable project ZIP](https://github.com/wdprozin2/xen-polaris-16g/archive/refs/heads/main.zip) and extract it to a writable folder. If Windows marks the downloaded ZIP as blocked, review it and use Properties → Unblock before extracting.
2. Double-click **Launch.cmd**. Select RAZDA4A_XEN.exe from your existing XEN installation, then select game_scarlett_master.exe from your own game installation. Keep each executable with its dependencies.
3. The launcher verifies the Bink library and starts the Series S profile. Saves and cache go into **userdata** beside the launcher. Keep that folder when moving the launcher.

For automatic discovery, place the complete XEN installation under **engine** and the game installation under **game**, beside Launch.cmd. With external installations, the launcher asks you to select them each time. Windows PowerShell 5.1 is sufficient.

To check an installation without starting the game:

~~~powershell
.\Launch.ps1 -GameDir "D:\Games\GTA VI" -EngineDir "D:\Engines\XEN" -Check
~~~

To reuse existing saves, pass **-ProfileDir** with the folder containing **data** and **cache**. The legacy iniciar.ps1 entry point still accepts the original arguments and keeps its previous profile location.

## Test captures

![XEN launch options showing the Low-Commit NVMe profile and Safe Mode in the menu](docs/images/xen-launch-options.jpg)

The XEN runtime offers several memory profiles. In this capture, Low-Commit NVMe is selected and the pointer is over Safe Mode. Polaris Launchpad applies its settings from [profile.env](profile.env).

![RX 580 telemetry reporting 0.3 FPS and 15.7 of 15.9 GiB of RAM in use](docs/images/rx580-telemetry.jpg)

During this 1080p stall, the RX 580 2048SP reported 0.3 FPS with 15.7 of 15.9 GiB of system RAM in use. The portable profile requests 720p. Its measurements are linked below.

## What worked on the test PC

- **Black screen at startup.** Restoring the original Bink2Scarlett.dll from the local game package brought back the PLAYER selector and loading artwork. The launcher checks the SHA-256 of that tested version.
- **Memory and graphics.** The profile requests 1280×720 output, 0.67 render scale, a 512 px texture limit and 896 MB for graphics buffer copies. Frame generation is disabled. [Full profile](profile.env)
- **Controller.** A wired DualShock 4 worked through DS4Windows in XInput mode. Cross registered as A.
- **Prologue.** On a Xeon E5-2650 v4 and RX 580 2048SP, eight samples above 400 draws per frame ranged from 5 to 19 FPS. Available RAM fell to 153 MiB in the last sample. The PC experienced stalls, and player control during the mission remains unverified. [Recorded measurements](measurements.csv)

## Experimental UI setting

With the game closed, back up data/7952987A/storage/settings/settings.xml inside your profile folder. Under uiResolution, set width to 1280 and height to 720. The measurements above predate this change.

## License

The launcher and original project materials are available under the [MIT License](LICENSE). XEN, the game, and their dependencies are supplied separately under their respective terms.
