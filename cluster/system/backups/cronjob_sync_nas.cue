package kube

import "strings"

// Skip high-churn and rebuildable PVCs, but keep the PostgreSQL logical dumps.
let excludePVCs = [
	"monitoring-server-volume-vls-victoria-logs-single-server-0",
	"databases-postgres-main-1",
	"databases-postgres-main-2",
	"media-recyclarr-config",
	"apps-karakeep-meilisearch",
	"apps-sftpgo-artifacts",
]

app: backups: X={
	common: namespace: "apps"

	// Anchor rsync exclusions at the transfer root, which contains pvcs/.
	configmap: "\(X.name)-scripts": data: nas_exclusions: strings.Join([
		for pvc in excludePVCs {"/pvcs/\(pvc)/"},
	], "\n")

	controller: "\(X.name)-pvc-sync": {
		// Daily at 2:00 AM
		spec: {
			schedule: "0 2 * * *"
		}

		pod: spec: restartPolicy: "Never"

		container: main: {
			image: "ghcr.io/amir-ahmad/rsync:0.1.1"
			command: [
				"/scripts/pvc_sync.sh",
			]

			env: {
				SRC_DIR:      "/data/pvcs"
				DEST_DIR:     "n54l:/storage/backups"
				DEST_USER:    "amir"
				SSH_KEY_PATH: "/sshkey"
			}

			// Some of the PVCs are read only to the container user, which is not consistent.
			// Using root ensures the container will have enough permission to read all PVCs.
			securityContext: runAsUser: 0
		}

		volume: data: {
			hostPath: {
				path: "/data/pvcs"
				type: "Directory"
			}
			mount: main: "/data/pvcs": readOnly: true
		}
		volume: snapshots: {
			hostPath: {
				path: "/data/snapshots"
				type: "Directory"
			}
			mount: main: "/data/snapshots": {}
		}

		volume: secrets: {
			secret: {
				secretName: "\(X.name)-ssh"
				// 0600 in octal
				defaultMode: 384
			}
			mount: main: "/sshkey": {
				subPath:  "sshkey"
				readOnly: true
			}
		}
	}
}
