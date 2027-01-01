package kube

app: backups: X={
	common: namespace: "apps"

	controller: "\(X.name)-kopia-maintenance": {
		// 2:00 AM on Sundays
		spec: schedule: "0 2 * * 0"

		pod: spec: {
			restartPolicy: "Never"
			hostname:      globals.cluster
		}

		container: main: {
			// gh issue for ghcr: https://github.com/kopia/kopia/issues/4266
			image: "kopia/kopia:0.22"
			args: [
				"maintenance",
				"run",
				"--full",
			]

			env: {
				KOPIA_CACHE_DIRECTORY: "/cache"
				KOPIA_CONFIG_PATH:     "/repository.config"
			}

			envSecret: KOPIA_PASSWORD: secret: X.name
		}

		volume: cache: {
			persistentVolumeClaim: claimName: "kopia-cache"
			mount: main: "/cache": {}
		}

		volume: repository: {
			secret: secretName: "\(X.name)-kopia-repo"
			mount: main: "/repository.config": subPath: "repository.config"
		}
	}
}
