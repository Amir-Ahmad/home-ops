package v1beta1

import "time"

#KanidmRestore: {
	_embeddedResource
	spec!: {
		restoreImage!: string
		safetyBackup?: null | {
			// Reference to the KanidmBackupRepository used for the pre-restore safety backup.
			repositoryRef?: null | {name!: string}

			// Skip the mandatory safety backup. Requires break-glass annotations.
			skip?: bool
		}
		source!: {
			// Remote cataloged backup reference. Mutually exclusive with `local`.
			backupRef?: null | {
				// Name of a KanidmBackup resource in the same namespace representing a committed remote backup.
				name!: string
			}

			// Local file source. Mutually exclusive with `backupRef`.
			local?: null | {
				// Basename of a local scheduled backup below /data/backups. Paths and traversal are rejected.
				fileName!: string
			}
		}
		targetRef!: {
			name!: string
			uid!:  string
		}
	}
	status?: null | {
		certificatesCleared?: bool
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
		databaseMutationStarted?: bool
		message?:                 null | string
		observedGeneration?:      null | int64 & int
		observedTargetUid?:       null | string
		originalReplicas?: [...{
			group!:    string
			replicas!: int32 & int
		}]
		phase?: "Pending" |
			"Validating" |
			"Quiescing" |
			"SafetyBackup" |
			"PreparingSource" |
			"RestoringPrimary" |
			"Verifying" |
			"RebuildingReplicas" |
			"Resuming" |
			"Completed" |
			"Failed"
		phaseTimestamps?: [string]: string
		replicasCleared?:              bool
		restoreJobName?:               null | string
		safetyBackupExpectedBackupId?: null | string
		safetyBackupJobName?:          null | string
		safetyBackupManifestKey?:      null | string
		safetyBackupPayloadSha256?:    null | string
		safetyBackupRef?:              null | string
		sourcePrepJobName?:            null | string
		verifyJobName?:                null | string
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kaniop.rs/v1beta1"
	kind:       "KanidmRestore"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
