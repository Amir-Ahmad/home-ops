package kube

app: (_appName): {
	ingress: "vmalert-victoria": {
		x: auth: "kanidm"
		x: kanidm: clientName: "vmalert"
		hostnames:   ["vmalert.\(globals.domainName)"]
		serviceName: "vmalert-victoria"
		servicePort: 8080
	}

	ingress: "vmalertmanager-victoria": {
		x: auth: "kanidm"
		x: kanidm: clientName: "vmalertmanager"
		hostnames:   ["vmalertmanager.\(globals.domainName)"]
		serviceName: "vmalertmanager-victoria"
		servicePort: 9093
	}

	ingress: "vmsingle-victoria": {
		x: auth: "kanidm"
		x: kanidm: clientName: "vmsingle"
		hostnames:   ["vmsingle.\(globals.domainName)"]
		serviceName: "vmsingle-victoria"
		servicePort: 8429
	}
}
