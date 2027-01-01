package argoapp

argoapp: "postgres-backup": {
	path:     "cluster/system/databases/postgres-backup"
	clusters: ["h0", "s0"]
}
