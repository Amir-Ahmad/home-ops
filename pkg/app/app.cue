package app

import (
	"k8s-server.internal/pkg/config"

	pkg_app "github.com/amir-ahmad/cue-k8s-modules/app"
	kaniop_v1beta1 "kaniop.rs/v1beta1"
	envoy_v1alpha1 "gateway.envoyproxy.io/v1alpha1"
	cert_v1 "cert-manager.io/v1"
	cnpg_v1 "postgresql.cnpg.io/v1"
	jit_v1alpha1 "kube-jit.amir-ahmad.github.io/v1alpha1"
)

#AppMap: {
	#config: cluster: config.#Cluster

	out: [Name=string]: C={
		name: string | *Name

		common: labels: app:    C.name
		common: podLabels: app: C.name

		// set some defaults that are specific to me - 1 replica, syd
		controller: [string]: X={
			if X.type == "Deployment" || X.type == "StatefulSet" {
				spec: replicas: int | *1
			}
			container: [string]: env: TZ: string | *"Australia/Sydney"

			x: pginit?: dbName: string
			x: networkPolicy?: #NetworkPolicyConfig

			if x.pginit != _|_ {
				initContainer: "init-db": {
					image: "ghcr.io/home-operations/postgres-init:18"
					name:  "init-db"

					harden: true
					securityContext: runAsUser: 65534

					envFrom: [{secretRef: name: "\(C.name)-pginit"}]
					env: INIT_POSTGRES_HOST:   #config.cluster.postgresHostname
					env: INIT_POSTGRES_DBNAME: x.pginit.dbName
				}
			}
		}

		object: namespaced: PersistentVolumeClaim: [string]: spec: accessModes: [...string] | *["ReadWriteOnce"]
		object: namespaced: Certificate: [string]: cert_v1.#Certificate
		object: namespaced: Issuer: [string]:      cert_v1.#Issuer
		object: namespaced: KanidmOAuth2Client: [string]: kaniop_v1beta1.#KanidmOAuth2Client & {
			spec: kanidmRef: {
				name:      "kanidm"
				namespace: "kanidm"
			}
		}
		object: namespaced: SecurityPolicy: [string]: envoy_v1alpha1.#SecurityPolicy
		object: namespaced: Database: [string]:       cnpg_v1.#Database

		object: namespaced: JITApprovalGateway: [string]: jit_v1alpha1.#JITApprovalGateway

		object: clusterscoped: ClusterIssuer: [string]:   cert_v1.#ClusterIssuer
		object: clusterscoped: JITAccessPolicy: [string]: jit_v1alpha1.#JITAccessPolicy

		if #config.cluster.enableNetworkPolicies {
			for k, cont in controller if cont.x.networkPolicy != _|_ {
				object: namespaced: NetworkPolicy: (k): {
					metadata: namespace: cont.metadata.namespace
					spec: podSelector: matchLabels: cont.selectorLabels
					spec: (#IngressPolicy & {#config: cont.x.networkPolicy}).out
				}
			}
		}

		for _, cont in controller if cont.x.pginit != _|_ {
			x: externalsecret: "\(C.name)-pginit": INIT_POSTGRES_USER:       "\(C.name)/postgres_user"
			x: externalsecret: "\(C.name)-pginit": INIT_POSTGRES_PASS:       "\(C.name)/postgres_password"
			x: externalsecret: "\(C.name)-pginit": INIT_POSTGRES_SUPER_PASS: "k8s-postgres-admin/credential"
		}

		// externalsecret: metadata.name: k8s-secret-key: remoteReference
		// remoteReference: 1passwordItem/property (i.e. separated by /)
		x: externalsecret: [string]: [string]: string

		x: externalsecretSpec: [string]: {...}

		for obj in (#ExternalSecret & {#config: {secret: x.externalsecret, spec: x.externalsecretSpec, secretStoreRef: config.Common.defaultSecretStoreRef}}).out {
			object: namespaced: "\(obj.kind)": "\(obj.metadata.name)": obj
		}

		// Set the default secretStore on all externalsecrets in the app.
		object: namespaced: ExternalSecret: [string]: spec: secretStoreRef: config.Common.defaultSecretStoreRef

		let domainName = #config.cluster.domainName

		ingress: [string]: X={
			type:        _ | *"HTTPRoute"
			hostnames:   [...string] | *["\(C.name).\(domainName)"]
			serviceName: string | *C.name

			x: {
				auth!: "authelia" | "disabled" | "kanidm" | "header"

				if auth == "kanidm" {
					kanidm: {
						groups:      [...string] | *["superadmins"]
						clientName:  string | *C.name
						displayName: string | *clientName
					}
				}
			}

			if X.type == "HTTPRoute" {
				spec: {
					parentRefs: [{
						name:      "eg"
						namespace: "envoy-gateway"
						kind:      "Gateway"
					}]
					hostnames: X.hostnames
				}

				if x.auth == "authelia" {
					metadata: labels: "auth-type": "authelia"
				}
			}
		}

		for k, v in ingress {
			if v.x.auth == "kanidm" {
				for obj in (#KanidmOIDCResources & {
					#config: {
						if len(v.hostnames) > 1 {
							ingressHostname: error("multiple hostnames not supported for kanidm oidc ingress auth")
						}
						ingressName:      k
						ingressNamespace: v.metadata.namespace
						// Use the hostname by default but fall back to app.domainname when not set.
						ingressHostname: *v.hostnames[0] | "\(C.name).\(domainName)"
						globalDomain:    domainName
						kanidm:          v.x.kanidm
					}
				}).out {
					object: namespaced: "\(obj.kind)": "\(obj.metadata.name)": obj
				}
			}

			if v.x.auth == "header" {
				for obj in (#HeaderAuthResources & {#config: ingressName: k}).out {
					object: namespaced: "\(obj.kind)": "\(obj.metadata.name)": obj
				}
			}
		}
	} & pkg_app.#AppConfig
}
