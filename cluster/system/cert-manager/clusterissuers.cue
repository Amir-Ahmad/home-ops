package kube

app: "cert-manager": object: clusterscoped: ClusterIssuer: [string]: spec: acme: {
	email: globals.email
	solvers: [{
		dns01: cloudflare: {
			email: globals.email
			apiTokenSecretRef: {
				name: "cloudflare-token"
				key:  "token"
			}
		}
		selector: dnsZones: [globals.domainName]
	}]
}

app: "cert-manager": object: clusterscoped: ClusterIssuer: {
	"letsencrypt-production": spec: acme: {
		server: "https://acme-v02.api.letsencrypt.org/directory"
		privateKeySecretRef: name: "letsencrypt-production"
	}

	"letsencrypt-staging": spec: acme: {
		server: "https://acme-staging-v02.api.letsencrypt.org/directory"
		privateKeySecretRef: name: "letsencrypt-staging"
	}
}
