package config

#Cluster: {
	name:                  string
	domainName:            string
	domainDn:              string // Domain LDAP DN
	appsPath:              string
	downloadsPath:         string
	enableNetworkPolicies: bool | *false
	// Default storage class
	storageClass:     string
	postgresHostname: string | *"postgres-main.databases.svc.cluster.local"
}

Clusters: [X=string]: #Cluster & {name: X}

Clusters: s0: {
	storageClass:  "lvm-ext4"
	appsPath:      "/opt/apps"
	downloadsPath: "/data/downloads"
}

Clusters: h0: {
	enableNetworkPolicies: true
	storageClass:          "hostpath-data"
	appsPath:              "/data/apps"
	downloadsPath:         "/data/downloads"
	postgresHostname:      "postgres-main-rw.databases.svc.cluster.local"
}
