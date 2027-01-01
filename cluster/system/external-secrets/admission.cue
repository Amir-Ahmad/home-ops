package kube

app: "external-secrets": {
	let policy = "restrict-external-secrets-writes"
	object: clusterscoped: ValidatingAdmissionPolicy: (policy): spec: {
		failurePolicy: "Fail"
		// Match primary resources only, not /status updates.
		matchConstraints: resourceRules: [{
			apiGroups:   ["external-secrets.io", "generators.external-secrets.io"]
			apiVersions: ["*"]
			resources:   ["*"]
			operations:  ["CREATE", "UPDATE", "DELETE"]
		}]
		// ESO manages generator state and updates finalizers on the main resource.
		// Argo CD deletes hooks in the foreground. Let GC finish those deletions.
		validations: [{
			expression: """
				request.userInfo.username in [
				  'system:admin',
				  'https://idm.foo.net/oauth2/openid/k8s#amir',
				  'system:serviceaccount:argocd:argocd-application-controller'
				] || (
				  request.userInfo.username == 'system:serviceaccount:kube-system:generic-garbage-collector' &&
				  request.operation == 'UPDATE' && has(oldObject.metadata.deletionTimestamp) &&
				  object.spec == oldObject.spec &&
				  'foregroundDeletion' in oldObject.metadata.finalizers &&
				  (has(object.metadata.finalizers) ? object.metadata.finalizers : []) ==
				    oldObject.metadata.finalizers.filter(f, f != 'foregroundDeletion')
				) || (
				  request.userInfo.username == 'system:serviceaccount:external-secrets:external-secrets' && (
				    (request.resource.group == 'generators.external-secrets.io' && request.resource.resource == 'generatorstates') ||
				    (request.operation == 'UPDATE' && request.resource.group == 'external-secrets.io' && object.spec == oldObject.spec)
				  )
				)
				"""
			message: "Only admins and Argo CD may manage External Secrets configuration."
		}]
	}

	object: clusterscoped: ValidatingAdmissionPolicyBinding: (policy): spec: {
		policyName:        policy
		validationActions: ["Deny"]
	}
}
