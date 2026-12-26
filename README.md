<img src="logo.svg" width="128" alt="">

# SkerrySDR

A radio receiver for Windows 10 and 11 (64-bit). It works with an RTL-SDR dongle, an SDRplay, or other people's radios over the internet through SpyServer. With no radio at all, try the built-in demo.

## [Download SkerrySDR](https://github.com/2M0RGU/SkerrySDR-download/raw/main/SkerrySDR-Installer.exe)

![SkerrySDR's main window](screenshot.png)

## To install it

1. Download the file and open it. Windows warns you because it isn't signed: choose **More info**, then **Run anyway**.
2. Wait a minute or two. The first time, it needs the internet.
3. In **Settings**, choose your radio, or the demo.

An RTL-SDR also needs its driver, once: run [Zadig](https://zadig.akeo.ie), choose Options, then List All Devices, pick "Bulk-In, Interface (Interface 0)" and install WinUSB. An SDRplay needs the [SDRplay API](https://www.sdrplay.com/api/).

To update, download it again and run it over the top. To remove it, use Settings, then Apps, in Windows.

## What it does

- FM, AM, SSB and CW, with a spectrum and waterfall
- DMR, D-STAR, Fusion and P25 speech
- SafetyNET (Inmarsat-C) safety messages from satellite, with an L-band aerial
- NAVTEX, weather charts, ships, aircraft, FT8, SSTV, APRS and many others
- For radio amateurs: a repeater finder, live DX, SOTA and POTA spots, and satellite passes
- Noise reduction, and a notch for whistles
- A time machine: click a call on the waterfall that you missed, and hear it
- A rescue map, with an alarm for distress calls and beacons, and an email to you if you want one (a hobby aid: never rely on it for safety)
- An Auto button that chooses the mode for you, by frequency and then by listening
- A distress scan of 121.5 MHz, 406 MHz, AIS and DSC
- Five scan banks, and dual and tri watch
- Recording, memories and maps

It only receives, apart from sending SSTV pictures through a connected amateur transceiver. The rules on what you may listen to differ between countries, so check yours.

## Thanks

SkerrySDR is based on [AuRX](https://github.com/Ray-GM0OTB/AuRX) by GM0OTB. Most of the code is his work and his copyright. The speech codecs are a translation of [mbelib](https://github.com/szechyjs/mbelib), whose author warns that they may be covered by patents. The RTL-SDR driver is from [rtl-sdr-blog](https://github.com/rtlsdrblog/rtl-sdr-blog), under the GNU General Public License.

Version 20261226.1545. SHA-256 of the installer: `3bee2f16f44644be6e981455281874da2539bca859a3c3a6f0ea6e34f3e15c1b`
