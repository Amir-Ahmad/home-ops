package kube

_values: {
	enableIPv4Masquerade: false
	ipam: {
		mode: "multi-pool"
		operator: autoCreateCiliumPodIPPools: {
			default: ipv4: {
				cidrs:    ["10.0.0.0/16"]
				maskSize: 24
			}
			// The media is used for media pods, they can communicate to the nas.
			media: ipv4: {
				cidrs:    ["10.1.0.0/16"]
				maskSize: 24
			}
			// The privileged pool has higher network access.
			privileged: ipv4: {
				cidrs:    ["10.2.0.0/16"]
				maskSize: 24
			}
		}
	}
	kubeProxyReplacement:  true
	k8sServiceHost:        "192.0.2.10"
	k8sServicePort:        6443
	routingMode:           "native"
	ipv4NativeRoutingCIDR: "10.0.0.0/14"
	autoDirectNodeRoutes:  true

	operator: replicas: 1

	hubble: tls: auto: {
		method: "certmanager"
		certManagerIssuerRef: {
			group: "cert-manager.io"
			kind:  "Issuer"
			name:  _issuerName
		}
	}
}
