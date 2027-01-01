package kube

import (
	"encoding/yaml"
	"list"
)

kogen: "victoria-logs": spec: {
	helm: [{
		releaseName: "vls"
		repository:  "oci://ghcr.io/victoriametrics/helm-charts/victoria-logs-single"
		chartName:   "victoria-logs-single"
		namespace:   "monitoring"
		version:     "0.13.16"
		values:      _values
	}]

	// Chart 0.11.32 used component instead of app. Keep the immutable
	// StatefulSet selector and let the Service match both old and new pods.
	kustomize: patches: list.Concat([[for resource, selector in {
		StatefulSet: "/spec/selector/matchLabels"
		Service:     "/spec/selector"
	} {
		target: {
			kind: resource
			name: "vls-victoria-logs-single-server"
		}
		patch: yaml.Marshal([{
			op:   "move"
			from: "\(selector)/app"
			path: "\(selector)/app.kubernetes.io~1component"
		}])
	}], [{
		target: {
			kind: "DaemonSet"
			name: "vls-vector"
		}
		patch: yaml.Marshal({
			kind: "noop"
			metadata: name: "noop"
			spec: template: spec: containers: [{
				name: "vector"
				resources: {
					requests: {
						cpu:    "10m"
						memory: "160Mi"
					}
					limits: memory: "1Gi"
				}
			}]
		})
	}]])
}
