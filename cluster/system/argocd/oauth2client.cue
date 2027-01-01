package kube

app: X=argocd: object: namespaced: KanidmOAuth2Client: argocd: spec: {
	displayname: X.name
	origin:      "https://\(_hostName)"
	redirectUrl: [
		"https://\(_hostName)/auth/callback",
	]
	scopeMap: [{
		group:  "superadmins"
		scopes: ["openid", "profile", "email", "groups_name"]
	}]
	strictRedirectUrl: true
}
