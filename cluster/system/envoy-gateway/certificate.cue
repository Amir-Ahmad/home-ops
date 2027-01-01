package kube

app: (_appName): object: namespaced: Certificate: (_defaultCertSecretName): spec: {
	secretName: _defaultCertSecretName
	issuerRef: {
		name: "letsencrypt-production"
		kind: "ClusterIssuer"
	}
	commonName: globals.domainName
	dnsNames: [
		globals.domainName,
		"*.\(globals.domainName)",
	]
}
