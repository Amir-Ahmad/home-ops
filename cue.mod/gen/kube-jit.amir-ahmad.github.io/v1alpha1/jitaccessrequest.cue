package v1alpha1

import (
	"list"
	"strings"
	"time"
)

#JITAccessRequest: {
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

	// RequestSpec records the operation without storing credentials or request bodies.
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

		// ServiceAccount identifies an account by exact namespace and name.
		caller!: {
			name!: strings.MinRunes(
				1,
			)
			namespace!: strings.MinRunes(
				1,
			)
		}

		// CallerUID is the authenticated ServiceAccount UID from TokenReview.
		callerUID!: strings.MinRunes(
			1,
		)

		// ServiceAccount identifies an account by exact namespace and name.
		executionServiceAccount!: {
			name!: strings.MinRunes(
				1,
			)
			namespace!: strings.MinRunes(
				1,
			)
		}

		// ExpiresAt is the deadline for a decision, not the end of a timed grant.
		expiresAt!: time.Time
		method!:    string
		path!:      string

		// PolicyRef pins a decision to one revision of one policy.
		policyRef!: {
			generation!: int64 & int
			name!: strings.MinRunes(
				1,
			)

			// UID is a type that holds unique ID values, including UUIDs. Because we
			// don't ONLY use UUIDs, this is an alias to string. Being a type captures
			// intent and helps make sure that UIDs and names do not get conflated.
			uid!: string
		}

		// RequestSHA256 covers method, request URI, forwarded operation headers and exact body bytes.
		requestSHA256!: =~"^[a-f0-9]{64}$"
		verb!:          string
	}
	status?: {
		// ApproverID is a provider-qualified identity, for example telegram:44.
		approverID?: string
		decidedAt?:  time.Time

		// An empty decision is pending. Only ApprovedTimed grants access beyond this request.
		decision?: "ApprovedOnce" | "ApprovedTimed" | "Denied" | "Expired"

		// PromptReceipt binds callbacks to one delivered prompt. IDs are opaque to the
		// controller and must not contain credentials.
		prompt?: {
			accountID?:     string
			destinationID?: string
			messageID!: strings.MinRunes(
				1,
			)
			provider!: strings.MinRunes(
				1,
			)
		}

		// ValidUntil is the exclusive end of a timed grant.
		validUntil?: time.Time
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kube-jit.amir-ahmad.github.io/v1alpha1"
	kind:       "JITAccessRequest"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
