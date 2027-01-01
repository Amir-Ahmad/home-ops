package kube

_issuerName: "cilium-ca-issuer"

app: (_appName): object: namespaced: {
	Issuer: "cilium-selfsigned": spec: selfSigned: {}

	Certificate: "cilium-ca": spec: {
		isCA:       true
		commonName: "Cilium CA"
		secretName: "cilium-ca"
		issuerRef: {
			name: "cilium-selfsigned"
			kind: "Issuer"
		}
	}

	Issuer: (_issuerName): spec: ca: secretName: "cilium-ca"
}
