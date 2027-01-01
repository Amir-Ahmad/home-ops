@extern(embed)

package kube

app: paseo: X={
	let daemon = X.controller.paseo.container.app
	_script: _ @embed(file=agent-config.sh,type=text)

	for name in [X.name, "paseo-agent-config"] {
		controller: (name): container: app: env: DOTGEN_VAR_CONTEXT: "home"
	}

	controller: "paseo-agent-config": {
		type: "CronJob"
		spec: {
			schedule:          "0 3 * * *"
			timeZone:          "Australia/Sydney"
			concurrencyPolicy: "Forbid"
		}
		pod: spec: {
			restartPolicy:                "Never"
			automountServiceAccountToken: false
			securityContext: fsGroup: 1000
		}
		container: app: {
			image:           daemon.image
			harden:          daemon.harden
			securityContext: daemon.securityContext
			envSecret: GITLAB_TOKEN: daemon.envSecret.GITLAB_TOKEN
			command: ["/bin/sh", "-c", _script]
		}
		volume: home: {
			persistentVolumeClaim: claimName: "paseo-home"
			mount: app: "/home/paseo": {}
		}
	}
}
