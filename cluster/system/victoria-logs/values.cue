package kube

_values: {
	vector: {
		enabled: true
		customConfig: sources: k8s: {
			type: "kubernetes_logs"
			namespace_annotation_fields: namespace_labels: ""
			pod_annotation_fields: {
				container_id:       ""
				container_image:    "container_image"
				container_image_id: "container_image_id"
				container_name:     "container"
				pod_annotations:    ""
				pod_ip:             "pod_ip"
				pod_ips:            ""
				pod_labels:         "pod_labels"
				pod_name:           "pod"
				pod_namespace:      "namespace"
				pod_node_name:      "node"
				pod_owner:          "pod_owner"
				pod_uid:            ""
			}
			node_annotation_fields: node_labels: ""
		}

		customConfig: transforms: parser: {
			type:   "remap"
			inputs: ["k8s"]
			source: """
				.log = parse_json(.message) ?? .message
				del(.message)

				if exists(.pod_labels."controller-revision-hash") {
					del(.pod_labels."controller-revision-hash")
				}
				if exists(.pod_labels."pod-template-hash") {
					del(.pod_labels."pod-template-hash")
				}

				.app = .pod_labels."app" || .pod_labels."app.kubernetes.io/name"
				if is_null(.app) {
					del(.app)
				}

				"""
		}

		customConfig: sinks: vlogs: request: headers: {
			"VL-Time-Field":    "timestamp"
			"VL-Stream-Fields": "stream,app,pod,container,namespace"
			"VL-Msg-Field":     "message,msg,_msg,log.msg,log.message,log.log_message,log"
			AccountID:          "0"
			ProjectID:          "0"
		}
	}

	server: {
		retentionPeriod:         "90d"
		retentionDiskSpaceUsage: "30GiB"

		persistentVolume: {
			enabled:          true
			storageClassName: globals.storageClass
			size:             "30Gi"
		}
	}
}
