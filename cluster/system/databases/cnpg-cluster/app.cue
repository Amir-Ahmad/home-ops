package kube

import (
	cnpg_v1 "postgresql.cnpg.io/v1"
	barman_v1 "barmancloud.cnpg.io/v1"
)

_appName: "cnpg-cluster"

app: (_appName): {
	common: namespace: "databases"

	object: namespaced: Cluster: [string]:         cnpg_v1.#Cluster
	object: namespaced: Backup: [string]:          cnpg_v1.#Backup
	object: namespaced: ScheduledBackup: [string]: cnpg_v1.#ScheduledBackup
	object: namespaced: ObjectStore: [string]:     barman_v1.#ObjectStore
}
