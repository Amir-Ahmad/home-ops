package kube

app: X=(_appName): object: namespaced: KanidmOAuth2Client: (_appName): spec: {
	displayname: X.name
	origin:      "https://\(_hostName)"
	redirectUrl: [
		"https://\(_hostName)/web/oidc/redirect",
	]
	scopeMap: [{
		group:  "superadmins"
		scopes: ["openid", "profile", "email"]
	}]
	claimMap: [{
		name:         "sftpgo_role"
		joinStrategy: "csv"
		valuesMap: [{
			group:  "superadmins"
			values: ["user"]
		}]
	}]

	strictRedirectUrl:   true
	preferShortUsername: true
}

app: (_appName): object: namespaced: KanidmOAuth2Client: (_adminClientName): spec: {
	displayname: _adminClientName
	origin:      "https://\(_adminHostName)"
	redirectUrl: [
		"https://\(_adminHostName)/web/oidc/redirect",
	]
	scopeMap: [{
		group:  "superadmins"
		scopes: ["openid", "profile", "email"]
	}]
	claimMap: [{
		name:         "sftpgo_role"
		joinStrategy: "csv"
		valuesMap: [{
			group:  "superadmins"
			values: ["admin"]
		}]
	}]

	strictRedirectUrl:   true
	preferShortUsername: true
}
