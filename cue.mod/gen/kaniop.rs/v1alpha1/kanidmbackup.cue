package v1alpha1

import "time"

#KanidmBackup: {
	_embeddedResource
	spec!: {
		backupId!: string
		kanidmRef!: {
			name!: string
			uid!:  string
		}
		manifestKey!: string
		repositoryRef!: name!: string
	}
	status?: null | {
		conditions?: [...{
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
		consistency?:        null | string
		createdAt?:          null | string
		imageDigest?:        null | string
		kanidmVersion?:      null | string
		observedGeneration?: null | int64 & int
		payloadSha256?:      null | string
		phase?:              "Discovering" | "Ready" | "Deleting" | "Deleted" | "Invalid"
		reason?:             null | string
		sizeBytes?:          null | int & >=0
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kaniop.rs/v1alpha1"
	kind:       "KanidmBackup"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
