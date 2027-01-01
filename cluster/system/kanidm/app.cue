package kube

import (
	kaniop_v1beta1 "kaniop.rs/v1beta1"
)

_appName: "kanidm"

app: (_appName): {
	common: namespace: _appName

	object: namespaced: Kanidm: [string]:              kaniop_v1beta1.#Kanidm
	object: namespaced: KanidmOAuth2Client: [string]:  kaniop_v1beta1.#KanidmOAuth2Client
	object: namespaced: KanidmPersonAccount: [string]: kaniop_v1beta1.#KanidmPersonAccount
	object: namespaced: KanidmGroup: [string]:         kaniop_v1beta1.#KanidmGroup

	object: clusterscoped: Namespace: kanidm: metadata: labels: "gateway-enabled": "true"
}
