@extern(embed)

package kube

app: backups: X={
	common: namespace: "apps"

	controller: [string]: {
		type: "CronJob"
		spec: concurrencyPolicy: "Forbid"

		// Mount scripts on all cronjobs
		volume: scripts: {
			configMap: {
				name: "\(X.name)-scripts"
				// Mount scripts as executable
				defaultMode: 493
			}
			mount: main: "/scripts": {}
		}
	}

	configmap: "\(X.name)-scripts": data: {
		"kopia_backup.sh": _ @embed(file=kopia_backup.sh,type=text)
		"pvc_sync.sh":     _ @embed(file=pvc_sync.sh,type=text)
	}
}
