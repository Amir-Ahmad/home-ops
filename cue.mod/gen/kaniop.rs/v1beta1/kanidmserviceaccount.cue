package v1beta1

import "time"

#KanidmServiceAccount: {
	_embeddedResource

	// A service account represents a non-human account in Kanidm used for programmatic access and
	// integrations. Service accounts can have API tokens generated and associated with them for
	// identification and granting extended access rights. These accounts are managed by delegated
	// administrators and can have expiry times and other auditing information attached.
	// More info:
	// https://kanidm.github.io/kanidm/master/accounts/service_accounts.html
	spec!: {
		// Automatic rotation configuration for API tokens. When enabled, the operator will rotate
		// API tokens periodically by destroying and recreating them. This results in new token values
		// being written to their associated Kubernetes secrets.
		apiTokenRotation?: null | {
			// Enable automatic secret rotation. Defaults to false (opt-in).
			enabled?: bool

			// Rotation period in days. Secrets will be rotated when they are older than this period.
			// Defaults to 90 days.
			periodDays?: int & >=0
		}

		// API tokens to be associated with the service account. If omitted, no tokens will be
		// associated. If specified, the operator will ensure that the tokens exist with the
		// specified attributes. If the tokens already exist, they will be updated to match the
		// specified attributes. If the tokens are removed from the spec, they will be deleted from
		// the service account.
		apiTokens?: null | [...{
			// An optional rfc3339 time of the format "YYYY-MM-DDTHH:MM:SS+TZ",
			// "2020-09-25T11:22:02+10:00". After this time the api token will no longer be valid.
			expiry?: null | time.Time

			// A string describing the token. This is not used to identify the token, it is only for human
			// description of the tokens purpose.
			label!: string

			// The purpose of the API token.
			purpose?: "readonly" | "readwrite"

			// The name of the Kubernetes secret where the token value is stored.
			// **WARNING**: A change to this field will result in a token rotation.
			secretName?: null | string
		}]

		// Automatic rotation configuration for the credentials secret. Only applies when
		// generate_credentials is true. When enabled, the operator will regenerate the password
		// periodically based on the configured rotation period.
		credentialsRotation?: null | {
			// Enable automatic secret rotation. Defaults to false (opt-in).
			enabled?: bool

			// Rotation period in days. Secrets will be rotated when they are older than this period.
			// Defaults to 90 days.
			periodDays?: int & >=0
		}

		// Whether to generate credentials for the service account. If true, the operator will create
		// a Kubernetes secret containing the service account's password. If false, no secret
		// will be created. Defaults to false.
		// Secret name: `{{ name }}-kanidm-service-account-credentials`
		generateCredentials?: bool

		// The name of the entity in Kanidm. If not specified, the Kubernetes resource name is used.
		// Use this field to manage Kanidm entities with names that don't conform to Kubernetes naming rules
		// (e.g., entities with underscores like `idm_admin` or `idm_all_persons`).
		// This field is immutable and cannot be changed after creation.
		kanidmName?: null | string

		// KanidmRef is a reference to a Kanidm object in the same cluster. It is used to specify where
		// the object is stored.
		kanidmRef!: {
			name!: string

			// For cross-namespace resources. Reference Kanidm namespace. If omitted, the namespace of the
			// resource will be used.
			namespace?: null | string
		}

		// POSIX attributes for the service account. When specified, the operator will activate them.
		// If omitted, the operator retains the attributes in the database but ceases to manage them.
		posixAttributes?: null | {
			// The group ID number (GID) for the person account. In Kanidm there is no difference between
			// a UID and a GID number.
			//
			// If omitted, Kanidm will generate it automatically.
			//
			// More info:
			// https://kanidm.github.io/kanidm/stable/accounts/posix_accounts_and_groups.html#uid-and-gid-numbers
			gidnumber?: null | int & >=0

			// The login shell for the person account.
			//
			// This sets the default shell that will be used when the user logs in via SSH or other
			// mechanisms that require a shell. Common values include /bin/bash, /bin/zsh, /bin/sh.
			loginshell?: null | string
		}

		// Attributes that personally identify a service account.
		//
		// The attributes defined here are set by the operator. If you want to manage those attributes
		// from the database, do not set them here.
		// Additionally, if you unset them here, they will be kept in the database.
		serviceAccountAttributes!: {
			// Set an accounts expiry time.
			//
			// If omitted, the account will not expire.
			accountExpire?: null | time.Time

			// Set an account valid from time.
			//
			// If omitted, the account will be valid from the time of creation.
			accountValidFrom?: null | time.Time

			// Set the display name for the service account.
			displayname!: string

			// Name/spn of a group or account that have entry manager rights over this service account.
			entryManagedBy!: string

			// Set the mail address, can be set multiple times for multiple addresses. The first listed
			// mail address is the 'primary'.
			mail?: null | [...string]
		}
	}

	// Most recent observed status of the Kanidm Service Account. Read-only.
	// More info:
	// https://github.com/kubernetes/community/blob/master/devel/sig-architecture/api-conventions.md#spec-and-status
	status?: null | {
		apiTokens!: [...{
			// Time is a wrapper around time.Time which supports correct marshaling to YAML
			// and JSON. Wrappers are provided for many of the factory methods that the
			// time package offers.
			expiry?:     null | time.Time
			label!:      string
			purpose?:    "readonly" | "readwrite"
			secretName?: null | string

			// The unique identifier for this API token in Kanidm, used for management operations.
			tokenId!: string
		}]
		conditions?: null | [...{
			// lastTransitionTime is the last time the condition transitioned from one
			// status to another. This should be when the underlying condition changed. If
			// that is not known, then using the time when the API field changed is
			// acceptable.
			lastTransitionTime!: time.Time

			// message is a human readable message indicating details about the transition.
			// This may be an empty string.
			message!: string

			// observedGeneration represents the .metadata.generation that the condition was
			// set based upon. For instance, if .metadata.generation is currently 12, but
			// the .status.conditions[x].observedGeneration is 9, the condition is out of
			// date with respect to the current state of the instance.
			observedGeneration?: int64 & int

			// reason contains a programmatic identifier indicating the reason for the
			// condition's last transition. Producers of specific condition types may
			// define expected values and meanings for this field, and whether the values
			// are considered a guaranteed API. The value should be a CamelCase string.
			// This field may not be empty.
			reason!: string

			// status of the condition, one of True, False, Unknown.
			status!: string

			// type of condition in CamelCase or in foo.example.com/CamelCase.
			type!: string
		}]
		credentialsSecret?: null | string
		gid?:               null | int & >=0
		kanidmRef!:         string
		ready!:             bool
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kaniop.rs/v1beta1"
	kind:       "KanidmServiceAccount"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
