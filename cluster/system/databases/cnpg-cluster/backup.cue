package kube

app: (_appName): object: namespaced: ScheduledBackup: "\(_clusterName)": spec: {
	cluster: name: _clusterName
	schedule:             "@weekly"
	backupOwnerReference: "self"
	immediate:            true
	method:               "plugin"
	pluginConfiguration: name: "barman-cloud.cloudnative-pg.io"
}
