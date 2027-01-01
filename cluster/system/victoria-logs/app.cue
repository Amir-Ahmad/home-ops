package kube

app: "victoria-logs": X={
	common: namespace: "monitoring"

	ingress: (X.name): {
		x: auth: "kanidm"
		hostnames:   ["vmlogs.\(globals.domainName)"]
		serviceName: "vls-victoria-logs-single-server"
		servicePort: 9428
	}
}
