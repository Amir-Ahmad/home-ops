@extern(embed)

package kube

app: recyclarr: X={
	common: namespace: "media"

	controller: (X.name): {
		x: networkPolicy: {}

		type: "CronJob"

		spec: schedule:          "0 0 * * *"
		spec: concurrencyPolicy: "Forbid"

		pod: spec: restartPolicy: "Never"

		container: app: {
			image: "ghcr.io/recyclarr/recyclarr:9.2.0"

			args: ["recyclarr", "sync", "--log"]

			harden: true
			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			envSecret: {
				RADARR_API_KEY: secret: X.name
				SONARR_API_KEY: secret: X.name
			}
		}

		volume: config: {
			persistentVolumeClaim: claimName: "\(X.name)-config"
			mount: app: "/config": {}
		}

		volume: configfile: {
			configMap: name: X.name
			mount: app: "/config/recyclarr.yml": {
				subPath:  "recyclarr.yml"
				readOnly: true
			}
		}
	}

	object: namespaced: PersistentVolumeClaim: "\(X.name)-config": spec: {
		resources: requests: storage: "1Gi"
		storageClassName: globals.storageClass
	}

	configmap: (X.name): data: {
		"recyclarr.yml": _ @embed(file=recyclarr.yml,type=text)
	}

	x: externalsecret: (X.name): RADARR_API_KEY: "radarr/api_key"
	x: externalsecret: (X.name): SONARR_API_KEY: "sonarr/api_key"
}
