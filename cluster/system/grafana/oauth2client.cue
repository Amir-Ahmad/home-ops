package kube

app: X=grafana: object: namespaced: KanidmOAuth2Client: grafana: spec: {
	displayname: X.name
	origin:      "https://\(_grafanaHost)"
	redirectUrl: [
		"https://\(_grafanaHost)/login/generic_oauth",
	]
	scopeMap: [{
		group:  "superadmins"
		scopes: ["openid", "profile", "email", "groups_name"]
	}]
	strictRedirectUrl: true
}
