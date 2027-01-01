package bootstrap

argoapp: bootstrap: {
	path: "bootstrap"
	if cluster == "h0" {
		metadata: annotations: "argocd.argoproj.io/manifest-generate-paths": ".;/pkg;/cue.mod"
	}
	env: TAG: "cluster=\(cluster)"
}
