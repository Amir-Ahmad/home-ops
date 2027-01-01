package v1alpha1

import (
	"list"
	"strings"
)

#JITAccessPolicy: {
	_embeddedResource

	// APIVersion defines the versioned schema of this representation of an object.
	// Servers should convert recognized schemas to the latest internal value, and
	// may reject unrecognized values.
	// More info:
	// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
	apiVersion?: string

	// Kind is a string value representing the REST resource this object represents.
	// Servers may infer this from the endpoint the client submits requests to.
	// Cannot be updated.
	// In CamelCase.
	// More info:
	// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
	kind?:     string
	metadata?: {}
	spec!: {
		approval!: {
			// AllowedMinutes lists the timed approval options in minutes. Omit to allow only one-time approval.
			allowedMinutes?: list.MaxItems(5) & [...int32 & int & <=2880 & >=1]

			// ApprovalGatewayRef resolves in the proxy namespace.
			approvalGatewayRef?: name!: strings.MinRunes(
				1,
			)
			mode!: "Auto" | "Manual"
		}

		// ExecutionServiceAccount references an existing account whose RBAC determines the policy's scope.
		executionServiceAccount!: {
			name!: strings.MinRunes(
				1,
			)
			namespace!: strings.MinRunes(
				1,
			)
		}
		subjects!: list.MinItems(1) & [...{
			name!: strings.MinRunes(
				1,
			)
			namespace!: strings.MinRunes(
				1,
			)
		}]
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kube-jit.amir-ahmad.github.io/v1alpha1"
	kind:       "JITAccessPolicy"
	metadata!: {
		name!:      string
		namespace?: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
