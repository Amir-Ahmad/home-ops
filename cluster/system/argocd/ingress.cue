package kube

_hostName: "argocd.\(globals.domainName)"

app: argocd: {
	ingress: [string]: {
		x: auth: "disabled"
		serviceName: "argocd-server"
	}

	ingress: "argocd-server-http": {
		hostnames:   [_hostName]
		servicePort: 80
	}
}
