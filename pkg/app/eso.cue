package app

import (
	"strings"
	eso_v1 "github.com/amir-ahmad/cue-k8s-modules/k8s-schema/pkg/external-secrets.io/v1"
)

#ExternalSecret: {
	#config: {
		// secret: metadata.name: k8s-secret-key: remoteReference
		// remoteReference: 1passwordItem/property (i.e. separated by /)
		secret: [string]: [string]: string
		secretStoreRef: {
			name: string
			kind: string
		}

		// ExternalSecret spec keyed by metadata.name
		spec: [string]: {...}
	}

	out: [
		for k, v in #config.secret {
			eso_v1.#ExternalSecret & {
				metadata: name: k
				spec: data: [
					for key, remote in v {
						secretKey: key
						remoteRef: {
							key:      strings.SplitN(remote, "/", 2)[0]
							property: strings.SplitN(remote, "/", 2)[1]
						}
					},
				]
				spec: {
					secretStoreRef:  #config.secretStoreRef
					refreshInterval: "12h"
				}

				if #config.spec[k] != _|_ {
					spec: #config.spec[k]
				}
			}
		},
	]
}
