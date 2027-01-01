package kube

_values: {
	namespaceOverride: "monitoring"
	service: port: 9100
	defaultArgs: [
		"--collector.filesystem.mount-points-exclude=^/(dev|proc|sys|var/lib/kubelet/.+|run/k3s/containerd/.+)($|/)",
	]
	extraArgs: [
		if globals.cluster == "s0" {
			"--collector.textfile.directory=/textexports"
		},
	]
	extraHostVolumeMounts: [
		if globals.cluster == "s0" {
			name:      "textexports"
			hostPath:  "\(globals.appsPath)/cron-text-exporter"
			mountPath: "/textexports"
			readOnly:  true
		},
	]

	resources: {
		limits: memory: "100Mi"
		requests: {
			cpu:    "10m"
			memory: "25Mi"
		}
	}
}
