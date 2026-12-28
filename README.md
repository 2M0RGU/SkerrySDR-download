<img src="logo.svg" width="128" alt="">

# SkerrySDR

By 2M0RGU.

A radio receiver for Windows 10 and 11 (64-bit). It works with an RTL-SDR dongle, an SDRplay, or other people's radios over the internet through SpyServer. With no radio at all, try the built-in demo.

## [Download SkerrySDR](https://github.com/2M0RGU/SkerrySDR-download/raw/main/SkerrySDR-Installer.exe)

![SkerrySDR's main window](screenshot.png)

**On a Mac:** [download the Mac version](https://github.com/2M0RGU/SkerrySDR-download/raw/main/SkerrySDR-Mac.dmg). It is an early version, for macOS 13 or later, with an Apple or Intel chip. See [On a Mac](#on-a-mac).

## To install it on Windows

1. Download the file and open it. Windows warns you because it isn't signed: choose **More info**, then **Run anyway**.
2. Wait a minute or two. The first time, it needs the internet.
3. In **Settings**, choose your radio, or the demo.

An RTL-SDR also needs its driver, once: run [Zadig](https://zadig.akeo.ie), choose Options, then List All Devices, pick "Bulk-In, Interface (Interface 0)" and install WinUSB. An SDRplay needs the [SDRplay API](https://www.sdrplay.com/api/).

To update, download it again and run it over the top. To remove it, use Settings, then Apps, in Windows.

## On a Mac

1. Open the file you downloaded, and drag SkerrySDR onto the Applications folder.
2. Open SkerrySDR from Applications. macOS says it can't check it, because it isn't signed by a registered Apple developer. Press **Done**, not **Move to Bin**.
3. Open **System Settings**, then **Privacy & Security**, scroll down to the line about SkerrySDR and press **Open Anyway**.
4. The first time, it sets itself up. That takes a few minutes and needs the internet.

An RTL-SDR dongle needs no driver, but it does need macOS 15 on an Apple chip, or macOS 14 on Intel. An SDRplay needs the [SDRplay API](https://www.sdrplay.com/api/). The file "Read me first" in the download says how to remove it.

## What it does

- FM, AM, SSB and CW, with a spectrum and waterfall
- DMR, D-STAR, Fusion and P25 speech
- SafetyNET (Inmarsat-C) safety messages from satellite, with an L-band aerial
- NAVTEX, weather charts, ships, aircraft, FT8, SSTV, APRS and many others
- For radio amateurs: a repeater finder, live DX, SOTA and POTA spots, and satellite passes
- Noise reduction, and a notch for whistles
- A time machine: click a call on the waterfall that you missed, and hear it
- A warning, by email too if you like, when the radio stops hearing
- Tells you when there is a newer version
- Two radios at once: a second dongle, or a SpyServer
- An SDRplay RSP on another computer, through SDRconnect
- Aircraft and ships from your own FR24 or MarineTraffic receiver, on the same map
- A rescue map, with an alarm for distress calls and beacons, and an email to you if you want one (a hobby aid: never rely on it for safety)
- An Auto button that chooses the mode for you, by frequency and then by listening
- A distress scan of 121.5 MHz, 406 MHz, AIS and DSC
- Five scan banks: three for your own channels, one with the UK marine channels and one with Scottish aviation. Also dual and tri watch
- In the UK, check that you are entitled to listen before using the marine and aviation banks
- Recording, memories and maps

It only receives, apart from sending SSTV pictures through a connected amateur transceiver. The rules on what you may listen to differ between countries, so check yours.

## Thanks

SkerrySDR began as a modified copy of [AuRX](https://github.com/Ray-GM0OTB/AuRX) by GM0OTB. Much of the code is his work and his copyright, used with his permission. The speech codecs are a translation of [mbelib](https://github.com/szechyjs/mbelib), whose author warns that they may be covered by patents. The RTL-SDR driver is from [rtl-sdr-blog](https://github.com/rtlsdrblog/rtl-sdr-blog), under the GNU General Public License. M17 and FreeDV use [Codec 2](https://github.com/drowe67/codec2), under the GNU Lesser General Public License 2.1.

## On a Raspberry Pi, for an iPad or phone

For a Raspberry Pi 4 or 5 with 64-bit Raspberry Pi OS (Bookworm or later). On the Pi, one line at a time:

```
curl -fLO https://github.com/2M0RGU/SkerrySDR-download/raw/main/install-pi.sh
bash install-pi.sh
```

It asks you to choose a password, sets SkerrySDR to start with the Pi, and tells you the address to open. Run the same two lines to update. It works on your home network, or from anywhere over a private network such as Tailscale. Don't forward its port on your router.

## Version

Version 20261228.1130. SHA-256 of the installer: `8d8367e70326affc30beda544963443c2acb4f4b07fed0bc11e5955ff8aa6478`

New in this version: a map of the repeaters you hear, an alert when a band opens, a 24-hour chart of busy channels, the DMR talker's name beside the frequency, and ship names on DSC calls (Ham, Heard map and Activity).
