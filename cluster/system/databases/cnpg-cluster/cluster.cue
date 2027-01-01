package kube

_clusterName: "postgres-main"
let _superadminSecret = "cnpg-superadmin"

app: (_appName): {
	x: externalsecret: (_superadminSecret): username: "k8s-postgres-admin/username"
	x: externalsecret: (_superadminSecret): password: "k8s-postgres-admin/credential"

	object: namespaced: Cluster: (_clusterName): spec: {
		instances:             2
		imageName:             "ghcr.io/cloudnative-pg/postgresql:18.1"
		primaryUpdateStrategy: "unsupervised"
		storage: {
			size:         "30Gi"
			storageClass: globals.storageClass
		}
		enableSuperuserAccess: true
		superuserSecret: name: _superadminSecret

		plugins: [{
			name:          "barman-cloud.cloudnative-pg.io"
			isWALArchiver: true
			parameters: {
				serverName:       "\(globals.cluster)-v6"
				barmanObjectName: "ovh"
			}
		}]

		bootstrap: recovery: {
			source: "origin"
			// Recover directly to the specified backup
			recoveryTarget: {
				backupID:        "20260131T032215"
				targetImmediate: true
			}
		}

		externalClusters: [{
			name: "origin"
			plugin: {
				name: "barman-cloud.cloudnative-pg.io"
				parameters: {
					serverName:       "\(globals.cluster)-v4"
					barmanObjectName: "ovh"
				}
			}
		}]

	}
}
