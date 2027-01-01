@extern(embed)

package kube

import "strings"

_kopiaRepository: _ @embed(file=repository.config,type=json)

// We don't want to backup some PVCs which are listed here.
// naming: $namespace-$pvc, which matches the directory naming configured on local provisioner.
let excludePVCs = [
	"apps-sftpgo-artifacts",
	"apps-suwayomi-downloads",
	"apps-backups-cache",
	"monitoring-server-volume-vls-victoria-logs-single-server-0",
	"databases-postgres-main-1",
	"databases-postgres-main-2",
	"media-recyclarr-config",
]

app: backups: X={
	common: namespace: "apps"

	controller: "\(X.name)-kopia": {
		// Daily at 1:30 AM
		spec: schedule: "30 1 * * *"

		pod: spec: restartPolicy: "Never"

		container: main: {
			// gh issue for ghcr: https://github.com/kopia/kopia/issues/4266
			image: "kopia/kopia:0.22"
			command: [
				"/scripts/kopia_backup.sh",
			]

			env: {
				CLUSTER:               globals.cluster
				S3_ENDPOINT:           _kopiaRepository.storage.config.endpoint
				KOPIA_CACHE_DIRECTORY: "/cache"
				KOPIA_CONFIG_PATH:     "/repository.config"
				PVCS_DIR:              "/data/pvcs"
				EXCLUSIONS_FILE:       "/config/pvc_exclusions"
			}

			envSecret: KOPIA_PASSWORD: secret: X.name

			// Some of the PVCs are read only to the container user, which is not consistent.
			// Using root ensures the container will have enough permission to read all PVCs.
			securityContext: runAsUser: 0
		}

		volume: data: {
			hostPath: {
				path: "/data"
				type: "Directory"
			}
			mount: main: "/data": {}
		}

		volume: config: {
			configMap: name: X.name
			mount: main: "/config": {}
		}

		volume: cache: {
			persistentVolumeClaim: claimName: "kopia-cache"
			mount: main: "/cache": {}
		}

		volume: repository: {
			secret: secretName: "\(X.name)-kopia-repo"
			mount: main: "/repository.config": subPath: "repository.config"
		}
	}

	configmap: (X.name): data: {
		pvc_exclusions: strings.Join(excludePVCs, "\n")

		for pvc, rules in _kopiaIgnore {
			"\(pvc).kopiaignore": rules
		}
	}

	object: namespaced: PersistentVolumeClaim: "kopia-cache": spec: {
		resources: requests: storage: "1Gi"
		storageClassName: globals.storageClass
	}
}
