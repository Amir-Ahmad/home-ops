package kube

app: X=(_appName): object: namespaced: KanidmOAuth2Client: (_appName): spec: {
	displayname: X.name
	origin:      "https://\(_hostName)"
	redirectUrl: [
		"https://\(_hostName)/api/auth/callback/custom",
	]
	scopeMap: [{
		group:  "superadmins"
		scopes: ["openid", "profile", "email"]
	}]
	strictRedirectUrl:   true
	preferShortUsername: true

	// ES256 is not supported: https://github.com/karakeep-app/karakeep/issues/516
	jwtLegacyCryptoEnable: true
}
