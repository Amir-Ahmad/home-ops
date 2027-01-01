package config

Common: {
	email:        string
	alexEmail:    string
	postgresPort: 5432
	defaultSecretStoreRef: {
		name: string | *"op-connect"
		kind: string | *"ClusterSecretStore"
	}
}
