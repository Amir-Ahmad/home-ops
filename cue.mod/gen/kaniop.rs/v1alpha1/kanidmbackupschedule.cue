package v1alpha1

import "time"

#KanidmBackupSchedule: {
	_embeddedResource
	spec!: {
		// Concurrency policy. Must be 'Forbid'.
		concurrencyPolicy?: string

		// Random jitter in seconds added to the schedule to avoid thundering herd.
		jitterSeconds?: null | int & >=0

		// Reference to the Kanidm instance to back up. Only one KanidmBackupSchedule
		// may target a given Kanidm at a time.
		//
		// This field is immutable after creation. To target a different Kanidm, delete
		// this Schedule and create a new one.
		// Existing Backup CRs and remote S3 data are not affected by Schedule deletion.
		kanidmRef!: name!: string

		// Number of local backup versions to retain on the Kanidm PVC under /data/backups.
		//
		// Minimum 2: with a single version Kanidm deletes each backup file when it
		// writes the next one, before the
		// transport sidecar can upload it.
		localVersions?: int & >=0

		// Reference to the KanidmBackupRepository where backups will be stored.
		//
		// This field is immutable after creation. To use a different repository, delete
		// this Schedule and create a new one.
		// Existing Backup CRs and remote S3 data are not affected by Schedule deletion.
		repositoryRef!: name!: string

		// Retention policy for remote backups in the repository. Applied at discovery
		// time based on the current Schedule spec.
		//
		// This field is immutable after creation. To change retention policy, delete
		// this Schedule and create a new one.
		// Existing Backup CRs and remote S3 data are not affected by Schedule deletion;
		// retention is applied at discovery
		// time based on the current Schedule spec.
		retention?: null | {
			daily?:    int & >=0
			keepLast?: int & >=0
			minAge?:   string
			monthly?:  int & >=0
			weekly?:   int & >=0
		}

		// Cron schedule for Kanidm's online backup. Kaniop renders this into Kanidm's
		// [online_backup] configuration.
		//
		// Accepts 5 fields (min hour dom month dow), 6 fields (sec min hour dom month
		// dow), 7 fields (with year) or a
		// shorthand such as `@daily`. The expression must match at least one future
		// date: Kanidm refuses to start with a
		// schedule that never fires (for example `0 0 31 2 *`), so such schedules are rejected.
		//
		// This field is immutable after creation. To change the schedule, delete this
		// KanidmBackupSchedule and create a new one.
		// Existing Backup CRs and remote S3 data are not affected by Schedule deletion.
		//
		// The online backup transport is experimental (see TransportExperimental
		// condition). Kanidm has no documented
		// completion contract; Kaniop does not report production backup success based
		// on file stability heuristics alone.
		schedule!: string

		// Suspend the backup schedule. When true, Kaniop pauses the online backup
		// configuration on the Kanidm primary.
		// This field is mutable and can be changed at any time.
		suspend?: bool

		// Time zone for the cron schedule. Defaults to UTC.
		timeZone?: string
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
		discovery?: null | {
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
			lastDiscoveredCount?:    null | int & >=0
			lastError?:              null | string
			lastScanTime?:           null | string
			lastSuccessfulScanTime?: null | string
		}
		lastDiscoveredBackupRef?:  null | string
		lastSuccessfulBackupTime?: null | string
		observedGeneration?:       null | int64 & int
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kaniop.rs/v1alpha1"
	kind:       "KanidmBackupSchedule"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
