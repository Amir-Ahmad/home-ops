package kube

app: (_appName): X={
	controller: "\(X.name)-db-migrations": {
		type: "Job"

		// Use ArgoCD hooks to run DB migrations before syncing the main app deployment.
		metadata: annotations: {
			"argocd.argoproj.io/hook":               "PreSync"
			"argocd.argoproj.io/hook-delete-policy": "BeforeHookCreation"
		}

		container: app: command: [
			"python",
			"manage.py",
			"migrate",
			"--noinput",
		]

		pod: spec: restartPolicy: "Never"
	}
}
