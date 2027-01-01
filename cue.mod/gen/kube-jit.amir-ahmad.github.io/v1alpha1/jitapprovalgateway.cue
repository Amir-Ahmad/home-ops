package v1alpha1

import (
	"struct"
	"list"
)

#JITApprovalGateway: {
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

	// GatewaySpec selects exactly one provider by its configuration key.
	spec!: struct.MaxFields(
		1,
	) & struct.MinFields(
		1,
	) & {
		telegram?: {
			approverIDs!: list.MinItems(1) & [...int64 & int]

			// BotTokenSecretRef selects the bot token from a Secret in the gateway namespace.
			botTokenSecretRef!: {
				// key is the key of the secret to select from. Must be a valid secret key.
				key!: string

				// name of the referent.
				// This field is effectively required, but due to backwards compatibility is
				// allowed to be empty. Instances of this type with an empty value here are
				// almost certainly wrong.
				// More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
				name?: string

				// optional specifies whether the Secret or its key must be defined
				optional?: bool
			}
			chatID!: int64 & int
		}
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kube-jit.amir-ahmad.github.io/v1alpha1"
	kind:       "JITApprovalGateway"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
