@extern(embed)

package kube

app: paseo: X={
	let daemon = X.controller.paseo.container.app
	let config = "paseo-tools"

	// After editing tools/mise.toml, run `mise lock -p linux-x64,linux-arm64` in tools/.
	configmap: (config): {
		rollControllers: [X.name]
		data: {
			"mise.toml": _ @embed(file=tools/mise.toml,type=text)
			"mise.lock": _ @embed(file=tools/mise.lock,type=text)
		}
	}

	// Both workloads use the shims installed on the shared home PVC.
	for name in [X.name, "paseo-agent-config"] {
		controller: (name): volume: tools: {
			configMap: name: config
			mount: app: "/etc/mise": readOnly: true
		}
	}

	controller: (X.name): {
		initContainer: install: {
			image:           daemon.image
			harden:          daemon.harden
			securityContext: daemon.securityContext
			command:         ["/usr/local/bin/mise", "install", "--locked"]
		}
		volume: home: mount: install: "/home/paseo": {}
		volume: tools: mount: install: "/etc/mise": readOnly: true
	}
}
