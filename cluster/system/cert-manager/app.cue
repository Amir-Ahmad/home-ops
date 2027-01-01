package kube

app: "cert-manager": X={
	common: namespace: X.name

	x: externalsecret: "cloudflare-token": token: "cloudflare-api/token"
}
