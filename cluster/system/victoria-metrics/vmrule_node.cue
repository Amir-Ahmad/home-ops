package kube

app: (_appName): object: namespaced: VMRule: node: {
	let main_filesystems = "(/data|/)"

	spec: groups: [{
		name: "node.rules"
		rules: [{
			alert: "NodeFilesystemAlmostOutOfSpace"
			annotations: {
				description: "Filesystem on {{ $labels.device }}, mounted on {{ $labels.mountpoint }}, at {{ $labels.instance }} has only {{ printf \"%.2f\" $value }}% available space left."
				runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/node/nodefilesystemalmostoutofspace"
				summary:     "Filesystem has less than 10% space left."
			}
			expr: ##"""
				max(
				node_filesystem_avail_bytes{job="prometheus-node-exporter",fstype!="",mountpoint=~"\##(main_filesystems)"} / node_filesystem_size_bytes{job="prometheus-node-exporter",fstype!="",mountpoint=~"\##(main_filesystems)"} * 100 < 10
				and
				node_filesystem_readonly{job="prometheus-node-exporter",fstype!="",mountpoint=~"\##(main_filesystems)"} == 0
				) by (device, mountpoint, instance)
				"""##

			for: "15m"
			labels: severity: "warning"
		}, {
			alert: "NodeFilesystemAlmostOutOfSpace"
			annotations: {
				description: "Filesystem on {{ $labels.device }}, mounted on {{ $labels.mountpoint }}, at {{ $labels.instance }} has only {{ printf \"%.2f\" $value }}% available space left."
				runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/node/nodefilesystemalmostoutofspace"
				summary:     "Filesystem has less than 5% space left."
			}
			expr: ##"""
				max(
				node_filesystem_avail_bytes{job="prometheus-node-exporter",fstype!="",mountpoint=~"\##(main_filesystems)"} / node_filesystem_size_bytes{job="prometheus-node-exporter",fstype!="",mountpoint=~"\##(main_filesystems)"} * 100 < 5
				and
				node_filesystem_readonly{job="prometheus-node-exporter",fstype!="",mountpoint=~"\##(main_filesystems)"} == 0
				) by (device, mountpoint, instance)
				"""##

			for: "10m"
			labels: severity: "critical"
		}, {
			alert: "NodeFilesystemAlmostOutOfFiles"
			annotations: {
				description: "Filesystem on {{ $labels.device }}, mounted on {{ $labels.mountpoint }}, at {{ $labels.instance }} has only {{ printf \"%.2f\" $value }}% available inodes left."
				runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/node/nodefilesystemalmostoutoffiles"
				summary:     "Filesystem has less than 5% inodes left."
			}
			expr: ##"""
				max(
				node_filesystem_files_free{job="prometheus-node-exporter",fstype!="",mountpoint!=""} / node_filesystem_files{job="prometheus-node-exporter",fstype!="",mountpoint!=""} * 100 < 5
				and
				node_filesystem_readonly{job="prometheus-node-exporter",fstype!="",mountpoint!=""} == 0
				) by (device, mountpoint, instance)
				"""##

			for: "1h"
			labels: severity: "warning"
		}, {
			alert: "NodeFileDescriptorLimit"
			annotations: {
				description: "File descriptors limit at {{ $labels.instance }} is currently at {{ printf \"%.2f\" $value }}%."
				runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/node/nodefiledescriptorlimit"
				summary:     "Kernel is predicted to exhaust file descriptors limit soon."
			}
			expr: ##"""
				max(
				node_filefd_allocated{job="prometheus-node-exporter"} * 100 / node_filefd_maximum{job="prometheus-node-exporter"} > 90
				) by (instance)
				"""##

			for: "15m"
			labels: severity: "critical"
		}, {
			alert: "NodeCPUHighUsage"
			annotations: {
				description: """
					CPU usage at {{ $labels.instance }} has been above 90% for the last 15 minutes, is currently at {{ printf \"%.2f\" $value }}%.
					"""

				runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/node/nodecpuhighusage"
				summary:     "High CPU usage."
			}
			expr: "sum by (instance) (avg without (cpu) (rate(node_cpu_seconds_total{job=\"prometheus-node-exporter\", mode!=\"idle\"}[2m]))) * 100 > 90"
			for:  "15m"
			labels: severity: "info"
		}, {
			alert: "NodeSystemSaturation"
			annotations: {
				description: """
					System load per core at {{ $labels.instance }} has been above 2 for the last 15 minutes, is currently at {{ printf \"%.2f\" $value }}.
					This might indicate this instance resources saturation and can cause it becoming unresponsive.

					"""

				runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/node/nodesystemsaturation"
				summary:     "System saturated, load per core is very high."
			}
			expr: ##"""
				max by (instance) (node_load1{job="prometheus-node-exporter"}
				/ count without (cpu, mode) (node_cpu_seconds_total{job="prometheus-node-exporter", mode="idle"}) > 2)
				"""##

			for: "15m"
			labels: severity: "warning"
		}, {
			alert: "NodeMemoryHighUtilization"
			annotations: {
				description: """
					Memory is filling up at {{ $labels.instance }}, has been above 90% for the last 15 minutes, is currently at {{ printf \"%.2f\" $value }}%.

					"""

				runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/node/nodememoryhighutilization"
				summary:     "Host is running out of memory."
			}
			expr: "max by (instance) (100 - (node_memory_MemAvailable_bytes{job=\"prometheus-node-exporter\"} / node_memory_MemTotal_bytes{job=\"prometheus-node-exporter\"} * 100) > 90)"
			for:  "15m"
			labels: severity: "warning"
		}, {
			alert: "NodeDiskIOSaturation"
			annotations: {
				description: """
					Disk IO queue (aqu-sq) is high on {{ $labels.device }} at {{ $labels.instance }}, has been above 10 for the last 15 minutes, is currently at {{ printf \"%.2f\" $value }}.
					This symptom might indicate disk saturation.

					"""

				runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/node/nodediskiosaturation"
				summary:     "Disk IO queue is high."
			}
			expr: "sum by (device, instance) (rate(node_disk_io_time_weighted_seconds_total{job=\"prometheus-node-exporter\", device=~\"(/dev/)?(mmcblk.p.+|nvme.+|rbd.+|sd.+|vd.+|xvd.+|dm-.+|md.+|dasd.+)\"}[5m])) > 10"
			for:  "15m"
			labels: severity: "warning"
		}]
	}]
}
