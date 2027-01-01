package kube

import "encoding/yaml"

_patch: ConfigMap: "argocd-cmd-params-cm": data: "server.insecure": "true"

_patch: ConfigMap: "argocd-rbac-cm": data: {
	"policy.default": ""
	"policy.csv": """
		g, superadmins, role:admin
		"""
}

let _kanidmOIDC = {
	name:                     "kanidm"
	issuer:                   "https://idm.\(globals.domainName)/oauth2/openid/argocd"
	clientID:                 "argocd"
	cliClientID:              "argocd-cli"
	clientSecret:             "$argocd-oidc-secret:oidc.kanidm.clientSecret"
	requestedScopes:          ["openid", "profile", "email", "groups_name"]
	enableUserInfoGroups:     true
	userInfoPath:             "/userinfo"
	enablePKCEAuthentication: true
}

_patch: ConfigMap: "argocd-cm": data: {
	"oidc.config":            yaml.Marshal(_kanidmOIDC)
	url:                      "https://argocd.\(globals.domainName)"
	"timeout.reconciliation": "900s"
}
