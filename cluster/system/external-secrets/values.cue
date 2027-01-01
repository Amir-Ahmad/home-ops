package kube

_values: {
	if globals.cluster == "h0" {
		// Keep ESO writes out of the built-in edit and admin roles.
		rbac: {
			aggregateToEdit:  false
			aggregateToAdmin: false
		}
	}

	// Disable some resources that i currently don't use.
	crds: {
		createClusterExternalSecret: false
		createClusterGenerator:      false
		createClusterPushSecret:     false
	}
	processClusterExternalSecret: false
	processClusterPushSecret:     false
	processClusterGenerator:      false

	// TODO: Revise these.
	resources: requests: {
		cpu:    "25m"
		memory: "32Mi"
	}

	webhook: create:        false
	certController: create: false
}
