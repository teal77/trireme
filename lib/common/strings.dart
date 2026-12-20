/*
 * Trireme for Deluge - A Deluge thin client for Android.
 * Copyright (C) 2018  Aashrava Holla
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

class Strings {
  static String addServerTitle = "Add Server";
  static String addServerHostLabel = "Host";
  static String addServerPortLabel = "Port";
  static String addServerUsernameLabel = "Username";
  static String addServerPasswordLabel = "Password";
  static String addServerAddServerButtonText = "ADD SERVER";
  static String strSuccess = "Success!";
  static String addServerHostDetailsTitle = "Host";
  static String addServerCertDetailsTitle = "Certificate";
  static String addServerUserDetailsTitle = "User";
  static String addServerPublicKeyLabel = "Certificate SHA1 hash";
  static String addServerCertificateIssuer = "Issuer";
  static String addServerSaveCertificate = "Save certificate details (Optional)";
  static String addServerSaveCertificateInfo = "Connect only with this certificate, if the certificate changes on the server, connection will be refused";

  static String homeTitle = "Deluge";
  static String homeSelectAll = "Select all";
  static String homeInvertSelection = "Invert selection";
  static String homePauseTooltip = "Pause torrents";
  static String homeResumeTooltip = "Resume torrents";
  static String homeDeleteTooltip = "Remove torrents";
  static String homeDeleteTorrents = "Remove torrents";
  static String homeDeleteTorrentsAndData = "Remove with data";
  static String homeLabelTooltip = "Label torrents";
  static String homeAddServerSnackbarText = "Add a server";
  static String homeAddServerSnackbarAction = "ADD SERVER";
  static String homeNoServerEmptyText = "No servers added";
  static String homeLoadingEmptyText = "Loading...";
  static String homeNoTorrentsEmptyText = "No torrents";
  static String homeAddServerDrawerButtonText = "Add a server";
  static String homeSortTooltip = "Sort";
  static String homeSortByName = "Name";
  static String homeSortByStatus = "Status";
  static String homeSortByDateAdded = "Date Added";
  static String homeSortBySeedingTime = "Seeding time";
  static String homeSortByDownloadProgress = "Download Progress";
  static String homeSortByDownloadSpeed = "Download Speed";
  static String homeSortByUploadSpeed = "Upload Speed";
  static String homeSortByRatio = "Ratio";
  static String homeSortBySize = "Size";
  static String homeFilterTooltip = "Filter";
  static String homeFilterByStatus = "STATUS";
  static String homeFilterByLabel = "LABEL";
  static String homeFilterByTrackerHost = "TRACKER HOST";
  static String homeFilterNoLabel = "No Label";
  static String homeDeleteTorrentFailed = "Could not remove {} of the torrents";
  static String homeDeleteTorrentConfirmationText = "Are you sure you want to remove these torrents?";
  static String homeDeleteTorrentAndDataConfirmationText = "Are you sure you want to remove these torrents and delete their data?";
  static String homeDownloadSpeedTitle = "DOWNLOAD SPEED";
  static String homeUploadSpeedTitle = "UPLOAD SPEED";
  static String homePayloadSpeedLabel = "Payload";
  static String homeProtocolSpeedLabel = "Protocol";
  static String homeSpeedLimitTitle = "SPEED LIMIT";
  static String homeDisconnectedInfo = "Lost connection to daemon";
  static String strcRetry = "RETRY";
  static String homeSettings = "Settings";
  static String homeErrorCouldNotOpenFile = "Error trying to open the file";
  static String homeAddTorrentByFile = "File";
  static String homeAddTorrentByUrl = "Link";
  static String homeAddTorrentByInfoHash = "Infohash";
  static String homeSessionPaused = "Session paused";
  static String homeResumeSession = "RESUME";

  static String addTorrentTitle = "Add Torrent";
  static String addTorrentUrlHint = "Enter torrent URL";
  static String addTorrentInfohashHint = "Enter torrent infohash";
  static String addTorrentMagnet = "Magnet";
  static String addTorrentInfohash = "infohash";
  static String addTorrentLocationSubHeader = "Location";
  static String addTorrentDownloadPath = "Download path";
  static String addTorrentMoveCompleted = "Move after completion";
  static String addTorrentMoveCompletedPath = "Move completed path";
  static String addTorrentBandwidthSubHeader = "Bandwidth";
  static String addTorrentMaxDownloadSpeed = "Maximum download speed";
  static String addTorrentMaxUploadSpeed = "Maximum upload speed";
  static String addTorrentMaxConnections = "Maximum connections";
  static String addTorrentMaxUploadSlots = "Maximum upload slots";
  static String addTorrentGeneralSubHeader = "General";
  static String addTorrentAddPaused = "Add in paused state";
  static String addTorrentPrioritiseFirstLast = "Prioritise first and last pieces";
  static String addTorrentPrioritiseFirstLastInfo = "Download file metadata first, helps to stream a video file before it has been completely downloaded";
  static String addTorrentDownloadPathTitle = "Set download path";
  static String addTorrentMoveCompletedPathTitle = "Set move completed path";
  static String addTorrentSelectDownloadSpeedTitle = "Set dowload speed limit";
  static String addTorrentDownloadSpeedHint = "Download speed in kB/s";
  static String addTorrentSelectUploadSpeedTitle = "Set upload speed limit";
  static String addTorrentUploadSpeedHint = "Upload speed in kB/s";
  static String strOr = "Or";
  static String addTorrentFile = "Select torrent file";

  static String detailTabDetails = "DETAILS";
  static String detailTabFiles = "FILES";
  static String detailTabPeers = "PEERS";
  static String detailTabOptions = "OPTIONS";
  static String detailDetailsSubHeader = "DETAILS";
  static String detailHashLabel = "Hash:";
  static String detailNameLabel = "Name:";
  static String detailPathLabel = "Path:";
  static String detailFilesLabel = "Files:";
  static String detailIsPrivateLabel = "Private:";
  static String detailCommentLabel = "Comment:";
  static String detailCompletedLabel = "Completed:";
  static String detailSeedingTime = "Seeding time:";
  static String detailLastSeenComplete = "Last seen complete:";
  static String detailNeverSeenComplete = "Never";
  static String detailStatusSubHeader = "STATUS";
  static String detailRatioLabel = "Ratio";
  static String detailUp = "Up";
  static String detailDown = "Down";
  static String detailSeeds = "Seeds";
  static String detailPeers = "Peers";
  static String detailConnected = "connected";
  static String detailSizeSubHeader = "SIZE";
  static String detailTotalSizeLabel = "Total:";
  static String detailWantedSizeLabel = "Wanted:";
  static String detailDoneSizeLabel = "Done:";
  static String detailPeerSubHeader = "PEERS";
  static String detailTrackerSubHeader = "TRACKER";
  static String detailResumeTorrentTooltip = "Resume torrent";
  static String detailPauseTorrentTooltip = "Pause torrent";
  static String detailDeleteTorrentTooltip = "Remove torrent";
  static String detailLabelTorrentTooltip = "Label torrent";
  static String detailRecheckStorageTooltip = "Recheck torrent";
  static String detailUpdateTrackersTooltip = "Update trackers";
  static String detailMoveStorageTooltip = "Move storage";
  static String detailDeleteTorrentWithDataLabel = "Remove with data";
  static String detailDeleteTorrentLabel = "Remove torrent";
  static String detailDeleteConfirmationText = "Are you sure you want to remove this torrent?";
  static String detailDeleteDeleteData = "Delete data";
  static String detailDeleteDataConfirmationText = "Are you sure you want to remove this torrent and delete its files?";
  static String detailDeleteTorrentFailedText = "Could not remove torrent";
  static String detailMoveStorageFailedText = "Could not move storage";
  static String detailMoveStorageDialogTitle = "Set storage path";
  static String detailNoLabel = "No label";
  static String detailRenameDialogTitle = "Rename";
  static String detailFileSelectAllTooltip = "Select all";
  static String detailFileDoNotDownload = "Do not download";
  static String detailFileNormal = "Normal";
  static String detailFileHigh = "High";
  static String detailFileHighest = "Highest";
  static String detailFileMixed = "Mixed";
  static String detailFileSortByName = "Name";
  static String detailFileSortBySize = "Size";
  static String detailFileSortByPriority = "Priority";
  static String detailFileSortByProgress = "Progress";

  static String strYes = "Yes";
  static String strNo = "No";
  static String strcYes = "YES";
  static String strcNo = "NO";
  static String strcSave = "SAVE";
  static String strcCancel = "CANCEL";

  static String detailBandwidthLabel = "Bandwidth";
  static String detailQueueLabel = "Queue";
  static String detailGeneralLabel = "General";
  static String detailMaxDownloadSpeed = "Maximum download speed";
  static String detailMaxUploadSpeed = "Maximum upload speed";
  static String detailMaxConnections = "Maximum allowed connections";
  static String detailMaxUploadSlots = "Maximum upload slots";
  static String detailOptionUnsetText = "Same as global";
  static String detailOptionsAutoManagedLabel = "Auto managed";
  static String detailOptionsAutoManagedSubtitle = "Allow Deluge to automatically manage this torrent's queueing";
  static String detailOptionsStopAtRatio = "Stop seeding at ratio";
  static String detailOptionsStopRatio = "Stop ratio";
  static String detailOptionsRemoveAtRatio = "Remove at ratio";
  static String detailOptionsMoveCompleted = "Move completed";
  static String detailOptionsMoveCompletedPath = "Move completed path";
  static String detailOptionsPrioritiseFirstLast = "Prioritise first last";
  static String detailOptionsTrackers = "Trackers";
  static String detailOptionsResetLabel = "RESET";
  static String strOk = "OK";
  static String detailMaxDownloadSpeedTitle = "Set max download speed";
  static String detailMaxUploadSpeedTitle = "Set max upload speed";
  static String detailOptionKbpsLabel = "kB/s";
  static String detailOptionMbpsLabel = "MB/s";
  static String detailOptionGbpsLabel = "GB/s";
  static String detailMaxConnectionTitle = "Set max connections";
  static String detailMaxUploadSlotsTitle = "Set max upload slots";
  static String detailStopRatioTitle = "Set stop ratio";
  static String detailMoveCompletedPath = "Move completed path";

  static String trackerTitle = "Trackers";
  static String trackerUrlDialogTitle = "Add tracker";
  static String trackerEditUrlDialogTitle = "Edit tracker";

  static String settingsTitle = "Settings";
  static String settingsServers = "Servers";
  static String settingsServersInfo = "View, Edit, Remove servers";
  static String settingsServerDetails = "Server details";
  static String settingsServerName = "Name";
  static String settingsServerNameNotSet = "Not set";
  static String settingsServerConnection = "Connection";
  static String settingsServerCredentials = "Credentials";
  static String settingsEditServer = "Edit Server";
  static String settingsDeleteServerTooltip = "Delete server";
  static String settingsCertSaved = "Certificate saved";
  static String settingsDeletingConnectedServer = "Cannot delete this server because it is being used";
  static String settingsAppearance = "Appearance";
  static String settingsAppThemeColor = "App theme color";
  static String settingsDarkMode = "Dark Mode";
  static String settingsDarkModeSystem = "Follow system";
  static String settingsDarkModeAlwaysLight = "Always light";
  static String settingsDarkModeAlwaysDark = "Always dark";
  static String settingsByteSizeStyle = "Byte size unit";
  static String settingsKibibytes = "Kibibytes (KiB, MiB, GiB)";
  static String settingsKibibytesInfo = "1024 based";
  static String settingsKilobytes = "Kilobytes (KB, MB, GB)";
  static String settingsKilobytesInfo = "1000 based";
}
