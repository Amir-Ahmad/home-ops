package kube

app: (_appName): object: namespaced: VMRule: general: spec: groups: [{
	name: "general.rules"
	rules: [{
		alert: "KubePodCrashLooping"
		annotations: {
			description: "Pod {{ $labels.namespace }}/{{ $labels.pod }} ({{ $labels.container }}) is in waiting state (reason: \"CrashLoopBackOff\")."
			runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubepodcrashlooping"
			summary:     "Pod is crash looping."
		}
		expr: "max(max_over_time(kube_pod_container_status_waiting_reason{reason=\"CrashLoopBackOff\", job=\"kube-state-metrics\", namespace=~\".*\"}[5m])) by (namespace, pod, container, cluster) >= 1"
		for:  "10m"
		labels: severity: "warning"
	}, {
		alert: "KubePodNotReady"
		annotations: {
			description: "Pod {{ $labels.namespace }}/{{ $labels.pod }} has been in a non-ready state for longer than 15 minutes."
			runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubepodnotready"
			summary:     "Pod has been in a non-ready state for more than 15 minutes."
		}
		expr: """
			sum by (namespace, pod, cluster) (
			max by(namespace, pod, cluster) (
				kube_pod_status_phase{job=\"kube-state-metrics\", namespace=~\".*\", phase=~\"Pending|Unknown|Failed\"}
			) * on(namespace, pod, cluster) group_left(owner_kind) topk by(namespace, pod, cluster) (
				1, max by(namespace, pod, owner_kind, cluster) (kube_pod_owner{owner_kind!=\"Job\"})
			)
			) > 0
			"""
		for: "15m"
		labels: severity: "warning"
	}, {
		alert: "KubeContainerWaiting"
		annotations: {
			description: "pod/{{ $labels.pod }} in namespace {{ $labels.namespace }} on container {{ $labels.container}} has been in waiting state for longer than 1 hour."
			runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubecontainerwaiting"
			summary:     "Pod container waiting longer than 1 hour"
		}
		expr: "sum by (namespace, pod, container, cluster) (kube_pod_container_status_waiting_reason{job=\"kube-state-metrics\", namespace=~\".*\"}) > 0"
		for:  "1h"
		labels: severity: "warning"
	}, {
		alert: "KubeJobNotCompleted"
		annotations: {
			description: "Job {{ $labels.namespace }}/{{ $labels.job_name }} is taking more than {{ \"43200\" | humanizeDuration }} to complete."
			runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubejobnotcompleted"
			summary:     "Job did not complete in time"
		}
		expr: """
			time() - max by(namespace, job_name, cluster) (kube_job_status_start_time{job=\"kube-state-metrics\", namespace=~\".*\"}
			and
			kube_job_status_active{job=\"kube-state-metrics\", namespace=~\".*\"} > 0) > 43200
			"""

		labels: severity: "warning"
	}, {
		alert: "KubeJobFailed"
		annotations: {
			description: "Job {{ $labels.namespace }}/{{ $labels.job_name }} failed to complete. Removing failed job after investigation should clear this alert."
			runbook_url: "https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubejobfailed"
			summary:     "Job failed to complete."
		}
		expr: "max(kube_job_failed{job=\"kube-state-metrics\", namespace=~\".*\"}) by(namespace, job_name, cluster) > 0"
		for:  "15m"
		labels: severity: "warning"
	}, {
		alert: "KubeContainerOOM"
		annotations: {
			description: "Container {{ $labels.container }}  in {{ $labels.namespace }}/{{ $labels.pod }} was OOMKilled. Consider increasing limits.memory."
			summary:     "Container was OOMKilled."
		}
		expr: "sum by (namespace, pod, container) (max_over_time(kube_pod_container_status_last_terminated_reason{job=\"kube-state-metrics\", reason=\"OOMKilled\"}[5m])) > 0"
		for:  "15m"
		labels: severity: "warning"
	}]
}]
