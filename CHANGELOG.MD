# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.6.0] - 2026-12-26

### Added

- Assign a name to a server in Settings > Servers
- Show a hint when the torrent list is empty but other users have torrents on the server

### Changed

- Android 7.0 or newer is now required

### Fixed

- Fix torrent details not loading when connected to Deluge 1.3
- Fix torrent list showing "Loading..." when no server is added

## [1.5.0] - 2026-11-22

### Added

- Edit saved server host, port, username and password from Settings > Servers

### Fixed

- Fix opening magnet links
- Fix connection recovery and torrent details not loading after reconnecting from a broken connection
- Fix incorrect disconnected/session-paused banner display
- Fix session state and free-space loading when sidebar is swiped open instead of opened by hamburger button
- Fix sort arrow visibility in light mode
- Fix one letter weekdays in timestamps in torrent detail screen

## [1.5.0-beta.2] - 2026-11-16

### Added

- Edit saved server host, port, username and password from Settings > Servers

## [1.5.0-beta.1] - 2026-11-15

### Added

- Add F-Droid listing metadata and screenshots

## [1.5.0-beta.0] - 2026-10-29

### Fixed
- Fix opening magnet links
- Fix connection recovery and torrent details not loading after reconnecting from a broken connection
- Fix incorrect disconnected/session-paused banner display
- Fix session state and free-space loading when sidebar is swiped open instead of opened by hamburger button
- Fix sort arrow visibility in light mode
- Fix one letter weekdays in timestamps in torrent detail screen

## [1.4.4] - 2026-09-25
### Added
- Show free disk space in sidebar
- Pause/Resume server session button in sidebar
- Show last seen complete in torrent details
- Show current sorting order in sort menu

### Fixed
- Fixes timeout issue with setting labels to more than one torrent at once
- Fix timeout issue when initially loading large number of torrents (>500) at startup
- Fix newly added torrent not showing up in the torrent list immediately
- Fix opening .torrent files not working correctly

## [1.4.3] - 2024-04-20
### Fixed
- Fix deluge 1 connection not working

## [1.4.1] - 2023-12-28
### Fixed
- Theme issue in F-Droid build

## [1.4.0] - 2023-12-25
### Added
- Remember entries in torrent path dialogs and display them in an auto complete list
- Dark mode setting for following system theme
- Monochrome app icon

### Fixed
- White window background color before theme loads in
- Missing notch near bottom app bar add icon
- Dark mode not using accent colors
- Flags not displaying because countryflags.io went down (F)

## [1.4.0-beta.2] - 2023-12-10
### Added
- Dark mode setting for following system theme

### Fixed
- Fix broken torrent list when trying to display queued torrents

## [1.4.0-beta.1] - 2023-09-16
### Fixed
- Fix broken session speed indicator
- Fix wrong text color for session speed indicator
- Fix home app bar theme color in selection mode

## [1.4.0-beta] - 2023-09-13
### Added
- Remember entries in torrent path dialogs and display them in an auto complete list

### Fixed
- White window background color before theme loads in
- Missing notch near bottom app bar add icon
- Dark mode not using accent colors
- Flags not displaying because countryflags.io went down (F)

## [1.3.0] - 2020-09-25
### Added
- Add torrents by infohash
- Trackers list in torrent details > options > trackers
- Add, delete and edit trackers in trackers list

### Fixed
- Simplified torrent delete confirmation dialog
- A bug where selcting 'No Label' filter and then opening, closing filter sheet without changing anything
would clear the torrent list until filter is manually changed again.

