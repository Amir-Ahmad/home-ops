package kube

_patch: Deployment: "argocd-repo-server": spec: template: spec: repoServerSpec

let repoServerSpec = {
	volumes: [{
		name: "sops-age"
		secret: secretName: "argocd-additional-secrets"
	}, {
		name:     "tmp-dir"
		emptyDir: {}
	}]
	containers: [{
		name:    "kogen"
		command: ["/var/run/argocd/argocd-cmp-server"]
		image:   "ghcr.io/amir-ahmad/kogen:v0.4.0"
		volumeMounts: [{
			mountPath: "/var/run/argocd"
			name:      "var-files"
		}, {
			mountPath: "/home/argocd/cmp-server/plugins"
			name:      "plugins"
		}, {
			mountPath: "/sops-age/key"
			name:      "sops-age"
			subPath:   "age.agekey"
		}, {
			mountPath: "/tmp"
			name:      "tmp-dir"
		}]
		env: [{
			name:  "SOPS_AGE_KEY_FILE"
			value: "/sops-age/key"
		}, {
			name:  "CUE_REGISTRY"
			value: "github.com/amir-ahmad=ghcr.io"
		}]
		securityContext: {
			runAsNonRoot: true
			runAsUser:    999
		}
		resources: {
			limits: memory: "1000Mi"
			requests: {
				cpu:    "350m"
				memory: "250Mi"
			}
		}

	}]
}
