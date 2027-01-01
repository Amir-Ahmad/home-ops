package v1alpha1

import "time"

#KanidmBackupRepository: {
	_embeddedResource
	spec!: {
		// Authentication configuration for writer, reader, and deleter roles. These
		// fields are mutable and can be updated to rotate credentials.
		authentication!: {
			deleter!: {
				secretRef?:        null | {name!: string}
				workloadIdentity?: null | {audience?: null | string}
			}
			reader!: {
				secretRef?:        null | {name!: string}
				workloadIdentity?: null | {audience?: null | string}
			}
			writer!: {
				secretRef?:        null | {name!: string}
				workloadIdentity?: null | {audience?: null | string}
			}
		}

		// Encryption configuration for backup payloads. Supports provider-managed SSE (providerManaged),
		// provider KMS SSE (providerKms), and client-side envelope encryption
		// (clientSide). When absent, no encryption is applied.
		// This field is mutable, but once a backup has been created with a given
		// encryption configuration, the mode, keyId, and keyRef sub-fields become
		// immutable.
		encryption?: null | {
			keyId?: null | string
			keyRef?: null | {
				// Key in the Secret containing the 32-byte KEK, raw or base64-encoded.
				key?: string

				// Name of the Secret containing the client-side key encryption key (KEK).
				name!: string
			}
			mode!: "providerManaged" | "providerKms" | "clientSide"
		}

		// Transport limits and safety retention. This field is mutable.
		limits?: null | {
			maxConcurrentParts?:        int & >=0
			maxDownloadBytesPerSecond?: null | int & >=0
			maxUploadBytesPerSecond?:   null | int & >=0
			safetyBackupMinRetention?:  string
		}

		// S3-compatible storage configuration. The bucket, prefix, and endpoint fields
		// are immutable after the repository has been used.
		s3!: {
			// S3 bucket name. Must not be empty.
			//
			// This field is immutable after the repository has been used. To use a
			// different bucket, delete this Repository and create a new one.
			bucket!: string

			// Reference to a same-namespace ConfigMap containing a PEM-encoded CA bundle.
			caBundleRef?: null | {
				// Key in the ConfigMap containing a PEM-encoded CA bundle.
				key!: string

				// Name of the ConfigMap containing trusted CA certificates.
				name!: string
			}

			// S3 endpoint URL. Must use HTTPS unless insecure is enabled.
			//
			// This field is immutable after the repository has been used. To use a
			// different endpoint, delete this Repository and create a new one.
			endpoint!: string

			// Use path-style addressing (http://endpoint/bucket) instead of
			// virtual-hosted-style (http://bucket.endpoint).
			forcePathStyle?: bool

			// Allow HTTP endpoints. Not recommended for production use.
			insecure?: bool

			// Prefix within the bucket. Must not contain path traversal segments (..).
			//
			// This field is immutable after the repository has been used. To use a
			// different prefix, delete this Repository and create a new one.
			prefix!: string

			// AWS region. Required for all S3-compatible providers.
			region!: string
		}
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
		observedGeneration?: null | int64 & int

		// Permanently locks the encryption identity once backup transport can start or
		// an existing backup is observed. None preserves fail-closed legacy status.
		usageStarted?: null | bool
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kaniop.rs/v1alpha1"
	kind:       "KanidmBackupRepository"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
