package bootstrap

argoapp: apps: {
	path: "cluster"
	// Regenerate manifests for top level app of apps when any argoapp.cue changes.
	if cluster == "h0" {
		metadata: annotations: "argocd.argoproj.io/manifest-generate-paths": "argoapp.cue;*/argoapp.cue;*/*/argoapp.cue;*/*/*/argoapp.cue;/pkg;/cue.mod"
	}
	env: PACKAGE: "argoapp"
	env: TAG:     "cluster=\(cluster)"
}
