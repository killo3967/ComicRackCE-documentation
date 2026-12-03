[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.Backup`

- Types: 3 of 3 in the namespace

<a id="t-backupmanager"></a>
### `BackupManager` - class : DisposableObject

- `public new BackupManager(BackupManagerOptions options, SystemPaths paths, String configFile, String defaultListsFile, String defaultIconPackagesPath)`
- `public Boolean IsBackupActive` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void RunBackup(optional Boolean useQueue)`

<a id="t-backupmanageroptions"></a>
### `BackupManagerOptions` - class

- `public new BackupManagerOptions()`
- `public Int32 BackupsToKeep` (get/set)
- `public Boolean IncludeAllAlternateConfigs` (get/set)
- `public String Location` (get/set)
- `public Boolean OnExit` (get/set)
- `public Boolean OnStartup` (get/set)
- `public BackupOptions Options` (get/set)

<a id="t-backupoptions"></a>
### `BackupOptions` - enum

**Values** (11):

- None, Database, Config, ComicRackINI, DefaultLists, Scripts, Resources, CustomThumbnails,
  Full, Cache, FullWithCache

---

[Back to the menu](../README.md)
