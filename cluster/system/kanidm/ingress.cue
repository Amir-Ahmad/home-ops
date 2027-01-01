package kube

app: X=(_appName): {
	ingress: (X.name): {
		x: auth: "disabled"
		hostnames:   ["idm.\(globals.domainName)"]
		serviceName: "kanidm"
		servicePort: 8443
	}

	object: namespaced: Issuer: "self-signed": spec: selfSigned: {}

	object: namespaced: Certificate: "kanidm-tls": spec: {
		dnsNames: [
			"kanidm",
			"kanidm.\(_appName)",
			"kanidm.\(_appName).svc.cluster.local",
		]
		issuerRef: name: "self-signed"
		secretName: "kanidm-tls"
	}

	// Traffic to kanidm must use TLS
	object: namespaced: BackendTLSPolicy: "kanidm-backend-tls": spec: {
		targetRefs: [{
			group:       ""
			kind:        "Service"
			name:        "kanidm"
			sectionName: "https"
		}]
		validation: {
			caCertificateRefs: [{
				group: ""
				kind:  "Secret"
				name:  "kanidm-tls"
			}]
			hostname: "kanidm.\(_appName).svc.cluster.local"
		}
	}
}
