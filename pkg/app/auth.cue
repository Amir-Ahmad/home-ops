package app

import (
	"k8s-server.internal/pkg/config"

	kaniop_v1beta1 "kaniop.rs/v1beta1"
	envoy_v1alpha1 "gateway.envoyproxy.io/v1alpha1"
)

// #KanidmOIDCResources creates resources needed for kanidm oidc auth on HTTPRoutes.
#KanidmOIDCResources: {
	#config: {
		ingressName!:      string
		ingressNamespace!: string
		ingressHostname!:  string
		globalDomain!:     string
		kanidm!: {
			groups!:      [...string]
			clientName!:  string
			displayName!: string
		}
	}

	let _kanidm = #config.kanidm

	out: [
		kaniop_v1beta1.#KanidmOAuth2Client & {
			metadata: name: _kanidm.clientName
			spec: {
				displayname: _kanidm.displayName
				origin:      "https://\(#config.ingressHostname)"
				redirectUrl: [
					"https://\(#config.ingressHostname)/oauth2/callback",
				]
				scopeMap: [for g in _kanidm.groups {
					group:  g
					scopes: ["openid", "profile", "email", "groups_name"]
				}]
				// Envoy Gateway reads the OIDC secret from this fixed key.
				secretKeyAliases: clientSecret: ["client-secret"]
				preferShortUsername: true
				strictRedirectUrl:   true
			}
		},
		envoy_v1alpha1.#SecurityPolicy & {
			metadata: name: #config.ingressName
			spec: {
				targetRefs: [{
					group: "gateway.networking.k8s.io"
					kind:  "HTTPRoute"
					name:  #config.ingressName
				}]
				oidc: {
					provider: issuer: "https://idm.\(#config.globalDomain)/oauth2/openid/\(_kanidm.clientName)"
					clientID: _kanidm.clientName
					clientSecret: name: "\(_kanidm.clientName)-kanidm-oauth2-credentials"
					redirectURL: "https://\(#config.ingressHostname)/oauth2/callback"
					logoutPath:  "/logout"

					// Concurrent refreshes can invalidate the session. Return 401 for
					// background requests instead of piling up OAuth callback cookies.
					// https://github.com/envoyproxy/envoy/issues/49631
					denyRedirect: headers: [{
						name:  "Sec-Fetch-Mode"
						type:  "RegularExpression"
						value: "cors|no-cors|same-origin"
					}]
					csrfTokenTTL:    "120s"
					codeVerifierTTL: "120s"
				}
			}
		},
	]
}

#HeaderAuthResources: {
	#config: ingressName!: string

	let secretName = "\(#config.ingressName)-header-auth"

	out: [
		envoy_v1alpha1.#SecurityPolicy & {
			metadata: name: #config.ingressName
			spec: {
				targetRefs: [{
					group: "gateway.networking.k8s.io"
					kind:  "HTTPRoute"
					name:  #config.ingressName
				}]
				apiKeyAuth: {
					credentialRefs: [{
						group: ""
						kind:  "Secret"
						name:  "\(#config.ingressName)-header-auth"
					}]
					extractFrom: [{
						// Use the cloudflare client secret so we don't need to send multiple headers.
						headers: ["CF-Access-Client-Secret"]
					}]
				}
			}
		},
		for obj in (#ExternalSecret & {
			#config: secret: (secretName): client_id: "cf-media-service-token/client_secret"
			#config: secretStoreRef: config.Common.defaultSecretStoreRef
		}).out {
			obj
		},
	]
}
