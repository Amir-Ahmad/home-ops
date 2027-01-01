package v1beta1

import "time"

#KanidmGroup: {
	_embeddedResource

	// Groups are a collection of other entities that exist within Kanidm.
	// More info:
	// https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#spec-and-status
	spec!: {
		// Account policy settings for the group.
		//
		// When set, the operator will enable account policy on this group and configure the specified
		// settings. Account policy defines security requirements that accounts must meet when they are
		// members of this group.
		//
		// When an account is affected by multiple policies, the strictest component from each policy
		// is applied.
		//
		// More info: https://kanidm.github.io/kanidm/stable/accounts/account_policy.html
		accountPolicy?: null | {
			// Allow authenticating with the primary account password when logging in via LDAP.
			// If both an LDAP and primary password are specified, Kanidm will only accept the LDAP
			// password.
			allowPrimaryCredFallback?: null | bool

			// Maximum length in seconds that an authentication session may exist for.
			// After this time, the user must reauthenticate.
			//
			// This value provides a difficult balance - forcing frequent re-authentications can frustrate
			// and annoy users. However extremely long sessions allow a stolen or disclosed session
			// token/device to read data for an extended period.
			authSessionExpiry?: null | int & >=0

			// Minimum security strength of credentials that may be assigned to accounts affected by this
			// policy. In order from weakest to strongest: any < mfa < passkey < attested_passkey.
			//
			// `attested_passkey` requires configuring `webauthnAttestationCaList`.
			credentialTypeMinimum?: null | "any" | "mfa" | "passkey" | "attested_passkey"

			// Maximum number of filter tests allowed in a search operation.
			limitSearchMaxFilterTest?: null | int & >=0

			// Maximum number of results returned from a search operation.
			limitSearchMaxResults?: null | int & >=0

			// Minimum length for passwords (if they are allowed by credential_type_minimum).
			passwordMinimumLength?: null | int & >=0

			// Maximum length in seconds that privileges will exist after reauthentication for a read/write
			// session. After this time, the session returns to read-only mode.
			//
			// Maximum allowed value is 3600 (1 hour).
			privilegeExpiry?: null | int & >=0

			// WebAuthn attestation CA list. This is the list of certificate authorities and device AAGUIDs
			// that must be used by members of this policy. This allows limiting devices to specific models.
			//
			// Generate this list using `fido-mds-tool` from the webauthn-rs project.
			//
			// More info:
			// https://kanidm.github.io/kanidm/stable/accounts/account_policy.html#setting-webauthn-attestation-ca-lists
			webauthnAttestationCaList?: null | string
		}

		// Set the group's description in Kanidm. If omitted, Kaniop does not manage it.
		// Set to an empty string to clear the existing description.
		description?: null | string

		// Optional name/spn of a group or account that have entry manager rights over this group.
		entryManagedBy?: null | string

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

		// Set the exact list of mail addresses that this group is associated with. The first mail
		// address in the list is the `primary` and the remainder are aliases. Setting an empty list
		// will clear the mail attribute.
		mail?: null | [...string]

		// Name or SPN of group members. Set the exact list of members that this group should contain,
		// removing any not listed in the set operation.
		// If you want to manage members from the database, do not set them here.
		members?: null | [...string]

		// POSIX attributes for the group account. When specified, the operator will activate them.
		// If omitted, the operator retains the attributes in the database but ceases to manage them.
		posixAttributes?: null | {
			// The group ID number (GID) for the group account.
			//
			// If omitted, Kanidm will generate it automatically.
			gidnumber?: null | int & >=0
		}
	}

	// Most recent observed status of the Kanidm Group. Read-only.
	//
	// More info:
	// https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#spec-and-status
	status?: null | {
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
		gid?:       null | int & >=0
		kanidmRef!: string
		ready!:     bool
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kaniop.rs/v1beta1"
	kind:       "KanidmGroup"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
