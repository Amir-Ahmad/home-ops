## Backups

`cronjob_kopia.cue`: This is a cronjob that backs up the PVCs I care about. It takes a "snapshot" of each PVC dir using XFS's support for Copy On Write, and then backs up the cloned directories. Would be nicer to use something like Volsync, but i wasn't able to find a local CSI provisioner that supports VolumeSnapshots backed by XFS reflinks.

`cronjob_sync_nas.cue`: This cronjob uses rsync to sync my PVCs to my NAS.

## Excluding PVCs from backups

Add `<namespace>-<claim-name>` (e.g. `apps-sftpgo-artifacts`) to the `excludePVCs` list in both `cronjob_kopia.cue` and `cronjob_sync_nas.cue`.
