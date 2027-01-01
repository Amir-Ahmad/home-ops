package argoapp

// Workaround as selectableFields is not supported by our old k8s yet.
// https://github.com/external-secrets/external-secrets/issues/5353
// TODO: Remove after k8s upgrade to 1.30+.
argoapp: "external-secrets": {
	spec: ignoreDifferences: [
		{
			group: "apiextensions.k8s.io"
			kind:  "CustomResourceDefinition"
			name:  "externalsecrets.external-secrets.io"
			jqPathExpressions: [
				".spec.versions[].selectableFields",
			]
		},
	]
	clusters: "all"
}
