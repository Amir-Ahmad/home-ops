package kube

import "strings"

let dbList = [
	for db in ["prowlarr_main", "prowlarr_log", "sonarr_main", "sonarr_log", "radarr_main", "radarr_log", "scryer", "yamtrack"] if globals.cluster == "h0" {
		db
	},
	for db in ["autobrr_amir", "autobrr_sam"] if globals.cluster == "s0" {
		db
	},
]

app: "postgres-backup": X={
	common: namespace: "databases"

	controller: (X.name): {
		type: "CronJob"

		spec: {
			concurrencyPolicy: "Forbid"
			schedule:          "30 0 * * *"
		}

		pod: spec: restartPolicy: "Never"

		container: main: {
			image: "docker.io/prodrigestivill/postgres-backup-local:18"
			command: [
				"/backup.sh",
			]

			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			env: {
				POSTGRES_HOST: globals.postgresHostname
				POSTGRES_DB:   strings.Join(dbList, ",")
				// include command to create database and compress with zstd.
				// uncompress with zstd -d "file"
				POSTGRES_EXTRA_OPTS: "-Z zstd --create"
			}

			envSecret: POSTGRES_USER: secret:     X.name
			envSecret: POSTGRES_PASSWORD: secret: X.name
		}

		if globals.cluster == "s0" {
			volume: backups: {
				hostPath: {
					path: "\(globals.appsPath)/\(X.name)"
					type: "DirectoryOrCreate"
				}
				mount: main: "/backups": {}
				mount: init: "/backups": {}
			}
		}

		if globals.cluster == "h0" {
			volume: config: {
				persistentVolumeClaim: claimName: X.name
				mount: main: "/backups": {}
			}
		}
	}

	if globals.cluster == "h0" {
		object: namespaced: PersistentVolumeClaim: (X.name): spec: {
			resources: requests: storage: "10Gi"
			storageClassName: globals.storageClass
		}
	}

	x: externalsecret: (X.name): POSTGRES_USER:     "k8s-postgres-admin/username"
	x: externalsecret: (X.name): POSTGRES_PASSWORD: "k8s-postgres-admin/credential"
}
