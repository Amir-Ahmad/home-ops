package kube

app: (_appName): object: namespaced: KanidmOAuth2Client: k8s: spec: {
	displayname: "k8s"
	origin:      "https://idm.\(globals.domainName)"
	redirectUrl: [
		"http://localhost:8000",
		"http://localhost:18000",
	]
	scopeMap: [{
		group:  "superadmins"
		scopes: ["openid", "profile", "email", "groups_name"]
	}]
	strictRedirectUrl:      true
	allowLocalhostRedirect: true
	public:                 true
	preferShortUsername:    true
}
