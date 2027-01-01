package kube

_values: {
	nodePathMap: [{
		node:  "DEFAULT_PATH_FOR_NON_LISTED_NODES"
		paths: ["/data/pvcs"]
	}]
	storageClass: {
		name: "hostpath-data"
		// Keep the immutable legacy pathPattern; v0.0.33+ expects a namespace/name/ prefix.
		annotations: allowUnsafePathPattern: "true"
		pathPattern: "{{ .PVC.Namespace }}-{{ .PVC.Name }}"
	}
}
