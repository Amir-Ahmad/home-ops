package kube

import "strings"

_db_file: *"" | string @tag(db_file)
_db_name: *"" | string @tag(db_name)

app: "postgres-restore": X={
	common: namespace: "databases"

	let _jobName = "postgres-restore-\(strings.Replace(_db_name, "_", "-", -1))"

	controller: (_jobName): {
		type: "Job"
		container: main: {
			image: "docker.io/prodrigestivill/postgres-backup-local:18"

			let restoreCommand = """
				dropdb --force --if-exists '\(_db_name)'
				zcat '\(_db_file)' | psql --dbname='postgres'

				"""

			command: [
				"/bin/bash",
				"-euc",
				restoreCommand,
			]

			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			env: PGHOST: globals.postgresHostname
			envSecret: PGUSER: secret:     X.name
			envSecret: PGPASSWORD: secret: X.name
		}

		volume: backups: {
			hostPath: {
				path: "\(globals.appsPath)/postgres-backup"
				type: "Directory"
			}
			mount: main: "/backups": {}
		}
	}

	x: externalsecret: (X.name): POSTGRES_USER:     "k8s-postgres-admin/username"
	x: externalsecret: (X.name): POSTGRES_PASSWORD: "k8s-postgres-admin/credential"
}
