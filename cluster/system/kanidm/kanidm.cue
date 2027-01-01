package kube

app: (_appName): object: namespaced: Kanidm: kanidm: spec: {
	domain: "idm.\(globals.domainName)"

	replicaGroups: [{
		name:     "default"
		replicas: 1
	}]
	storage: volumeClaimTemplate: {
		metadata: name: "kanidm-data"
		spec: {
			// This needs to be repeated otherwise kaniop is not happy.
			resources: requests: storage: "2Gi"
			accessModes:      ["ReadWriteOnce"]
			storageClassName: globals.storageClass
		}
	}

	image: "kanidm/server:1.12.4"

	// Empty to allow all namespaces
	oauth2ClientNamespaceSelector: {}
}

for index in ["0"] {
	app: (_appName): object: namespaced: PersistentVolumeClaim: "kanidm-data-kanidm-default-\(index)": spec: {
		resources: requests: storage: "2Gi"
		accessModes:      ["ReadWriteOnce"]
		storageClassName: globals.storageClass
	}
}
