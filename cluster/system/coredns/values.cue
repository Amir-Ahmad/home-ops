package kube

_values: {
	image: tag: "1.15.0"

	let forwardValue = [
		if globals.cluster == "h0" {
			". 192.0.2.1 /etc/resolv.conf"
		},
		". /etc/resolv.conf",
	][0]

	// this is taken from coredns default values
	// The only change is the forward in h0 to support local dns.
	servers: [{
		zones: [{
			zone:    "."
			use_tcp: true
		}]
		port: 53
		plugins: [{
			name: "errors"
		}, {
			// Serves a /health endpoint on :8080, required for livenessProbe
			name:        "health"
			configBlock: "lameduck 10s"
		}, {

			// Serves a /ready endpoint on :8181, required for readinessProbe
			name: "ready"
		}, {
			// Required to query kubernetes API for data
			name:       "kubernetes"
			parameters: "cluster.local in-addr.arpa ip6.arpa"
			configBlock: """
				pods insecure
				fallthrough in-addr.arpa ip6.arpa
				ttl 30
				"""
		}, {

			// Serves a /metrics endpoint on :9153, required for serviceMonitor
			name:       "prometheus"
			parameters: "0.0.0.0:9153"
		}, {
			name:       "forward"
			parameters: forwardValue
		}, {
			name:       "cache"
			parameters: 30
		}, {
			name: "loop"
		}, {
			name: "reload"
		}, {
			name: "loadbalance"
		}]
	}]

	service: {
		name:      "kube-dns"
		clusterIP: "10.43.0.10"
	}
}
