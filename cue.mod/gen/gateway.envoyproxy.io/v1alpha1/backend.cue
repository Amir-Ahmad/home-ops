package v1alpha1

import (
	"list"
	"strings"
	"time"
)

#Backend: {
	_embeddedResource

	// APIVersion defines the versioned schema of this representation
	// of an object.
	// Servers should convert recognized schemas to the latest
	// internal value, and
	// may reject unrecognized values.
	// More info:
	// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
	apiVersion?: string

	// Kind is a string value representing the REST resource this
	// object represents.
	// Servers may infer this from the endpoint the client submits
	// requests to.
	// Cannot be updated.
	// In CamelCase.
	// More info:
	// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
	kind?: string
	metadata?: {}

	// Spec defines the desired state of Backend.
	spec!: {
		// AppProtocols defines the application protocols to be supported
		// when connecting to the backend.
		appProtocols?: [..."gateway.envoyproxy.io/h2c" | "gateway.envoyproxy.io/ws" | "gateway.envoyproxy.io/wss"]

		// Endpoints defines the endpoints to be used when connecting to
		// the backend.
		endpoints?: list.MaxItems(64) & [...{
			// FQDN defines a FQDN endpoint
			fqdn?: {
				// Hostname defines the FQDN hostname of the backend endpoint.
				hostname!: strings.MaxRunes(
						253) & strings.MinRunes(
						1) & =~"^[a-z0-9]([-a-z0-9]*[a-z0-9])?(\\.[a-z0-9]([-a-z0-9]*[a-z0-9])?)*$"

				// Port defines the port of the backend endpoint.
				port!: int32 & int & <=65535 & >=0
			}

			// Hostname defines an optional hostname for the backend endpoint.
			hostname?: strings.MaxRunes(
					253) & strings.MinRunes(
					1) & =~"^[a-z0-9]([-a-z0-9]*[a-z0-9])?(\\.[a-z0-9]([-a-z0-9]*[a-z0-9])?)*$"

			// IP defines an IP endpoint. Supports both IPv4 and IPv6
			// addresses.
			ip?: {
				// Address defines the IP address of the backend endpoint.
				// Supports both IPv4 and IPv6 addresses.
				address!: strings.MaxRunes(
						45) & strings.MinRunes(
						3) & =~"^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$|^(([0-9a-fA-F]{1,4}:){1,7}[0-9a-fA-F]{1,4}|::|(([0-9a-fA-F]{1,4}:){0,5})?(:[0-9a-fA-F]{1,4}){1,2})$"

				// Port defines the port of the backend endpoint.
				port!: int32 & int & <=65535 & >=0
			}

			// Unix defines the unix domain socket endpoint
			unix?: {
				// Path defines the unix domain socket path of the backend
				// endpoint.
				// The path length must not exceed 108 characters.
				path!: string
			}

			// Zone defines the service zone of the backend endpoint.
			zone?: string
		}] & [_, ...]

		// Fallback indicates whether the backend is designated as a
		// fallback.
		// It is highly recommended to configure active or passive health
		// checks to ensure that failover can be detected
		// when the active backends become unhealthy and to automatically
		// readjust once the primary backends are healthy again.
		// The overprovisioning factor is set to 1.4, meaning the fallback
		// backends will only start receiving traffic when
		// the health of the active backends falls below 72%.
		fallback?: bool

		// TLS defines the TLS settings for the backend.
		// If TLS is specified here and a BackendTLSPolicy is also
		// configured for the backend, the final TLS settings will
		// be a merge of both configurations. In case of overlapping
		// fields, the values defined in the BackendTLSPolicy will
		// take precedence.
		tls?: {
			// CACertificateRefs contains one or more references to Kubernetes
			// objects that
			// contain TLS certificates of the Certificate Authorities that
			// can be used
			// as a trust anchor to validate the certificates presented by the
			// backend.
			//
			// A single reference to a Kubernetes ConfigMap or a Kubernetes
			// Secret,
			// with the CA certificate in a key named `ca.crt` is currently
			// supported.
			//
			// If CACertificateRefs is empty or unspecified, then
			// WellKnownCACertificates must be
			// specified. Only one of CACertificateRefs or
			// WellKnownCACertificates may be specified,
			// not both.
			caCertificateRefs?: list.MaxItems(8) & [...{
				// Group is the group of the referent. For example,
				// "gateway.networking.k8s.io".
				// When unspecified or empty string, core API group is inferred.
				group!: strings.MaxRunes(
					253) & =~"^$|^[a-z0-9]([-a-z0-9]*[a-z0-9])?(\\.[a-z0-9]([-a-z0-9]*[a-z0-9])?)*$"

				// Kind is kind of the referent. For example "HTTPRoute" or
				// "Service".
				kind!: strings.MaxRunes(
					63) & strings.MinRunes(
					1) & =~"^[a-zA-Z]([-a-zA-Z0-9]*[a-zA-Z0-9])?$"

				// Name is the name of the referent.
				name!: strings.MaxRunes(
					253) & strings.MinRunes(
					1)
			}]

			// InsecureSkipVerify indicates whether the upstream's certificate
			// verification
			// should be skipped. Defaults to "false".
			insecureSkipVerify?: bool

			// WellKnownCACertificates specifies whether system CA
			// certificates may be used in
			// the TLS handshake between the gateway and backend pod.
			//
			// If WellKnownCACertificates is unspecified or empty (""), then
			// CACertificateRefs
			// must be specified with at least one entry for a valid
			// configuration. Only one of
			// CACertificateRefs or WellKnownCACertificates may be specified,
			// not both.
			wellKnownCACertificates?: "System"
		}

		// Type defines the type of the backend. Defaults to "Endpoints"
		type?: "Endpoints" | "DynamicResolver"
	}

	// Status defines the current status of Backend.
	status?: {
		// Conditions describe the current conditions of the Backend.
		conditions?: list.MaxItems(8) & [...{
			// lastTransitionTime is the last time the condition transitioned
			// from one status to another.
			// This should be when the underlying condition changed. If that
			// is not known, then using the time when the API field changed
			// is acceptable.
			lastTransitionTime!: time.Time

			// message is a human readable message indicating details about
			// the transition.
			// This may be an empty string.
			message!: strings.MaxRunes(
					32768)

			// observedGeneration represents the .metadata.generation that the
			// condition was set based upon.
			// For instance, if .metadata.generation is currently 12, but the
			// .status.conditions[x].observedGeneration is 9, the condition
			// is out of date
			// with respect to the current state of the instance.
			observedGeneration?: int64 & int & >=0

			// reason contains a programmatic identifier indicating the reason
			// for the condition's last transition.
			// Producers of specific condition types may define expected
			// values and meanings for this field,
			// and whether the values are considered a guaranteed API.
			// The value should be a CamelCase string.
			// This field may not be empty.
			reason!: strings.MaxRunes(
					1024) & strings.MinRunes(
					1) & =~"^[A-Za-z]([A-Za-z0-9_,:]*[A-Za-z0-9_])?$"

			// status of the condition, one of True, False, Unknown.
			status!: "True" | "False" | "Unknown"

			// type of condition in CamelCase or in foo.example.com/CamelCase.
			type!: strings.MaxRunes(
				316) & =~"^([a-z0-9]([-a-z0-9]*[a-z0-9])?(\\.[a-z0-9]([-a-z0-9]*[a-z0-9])?)*/)?(([A-Za-z0-9][-A-Za-z0-9_.]*)?[A-Za-z0-9])$"
		}]
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?: {
			...
		}
	}
	apiVersion: "gateway.envoyproxy.io/v1alpha1"
	kind:       "Backend"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
