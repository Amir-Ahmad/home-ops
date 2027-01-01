package kube

app: (_appName): X={
	controller: "\(X.name)-celery": {
		type: "Deployment"

		// Embedded Beat must have only one scheduler, including during upgrades.
		spec: {
			replicas: 1
			strategy: type: "Recreate"
		}

		container: app: {
			command: [
				"celery",
				"--app",
				"config",
				"worker",
				"--beat",
				"--loglevel",
				"INFO",
				"--without-mingle",
				"--without-gossip",
			]

			resources: {
				requests: memory: "200Mi"
				limits: memory:   "600Mi"
			}
		}
	}
}
