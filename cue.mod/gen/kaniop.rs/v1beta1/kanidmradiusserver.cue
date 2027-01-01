package v1beta1

import (
	"list"
	"strings"
	"time"
)

#KanidmRadiusServer: {
	_embeddedResource

	// An independently deployed Kanidm-backed RADIUS authentication endpoint.
	//
	// RADIUS user credentials are managed inside Kanidm by each account, not in
	// this resource. The operator creates one dedicated read-only service account,
	// config Secret, Deployment and UDP Service per resource.
	spec!: {
		// Affinity is a group of affinity scheduling rules.
		affinity?: null | {
			// Describes node affinity scheduling rules for the pod.
			nodeAffinity?: {
				// The scheduler will prefer to schedule pods to nodes that satisfy the affinity
				// expressions specified by this field, but it may choose a node that violates
				// one or more of the expressions. The node that is most preferred is the one
				// with the greatest sum of weights, i.e. for each node that meets all of the
				// scheduling requirements (resource request, requiredDuringScheduling affinity
				// expressions, etc.), compute a sum by iterating through the elements of this
				// field and adding "weight" to the sum if the node matches the corresponding
				// matchExpressions; the node(s) with the highest sum are the most preferred.
				preferredDuringSchedulingIgnoredDuringExecution?: [...{
					// A node selector term, associated with the corresponding weight.
					preference!: {
						// A list of node selector requirements by node's labels.
						matchExpressions?: [...{
							// The label key that the selector applies to.
							key!: string

							// Represents a key's relationship to a set of values. Valid operators are In,
							// NotIn, Exists, DoesNotExist. Gt, and Lt.
							operator!: string

							// An array of string values. If the operator is In or NotIn, the values array
							// must be non-empty. If the operator is Exists or DoesNotExist, the values
							// array must be empty. If the operator is Gt or Lt, the values array must have
							// a single element, which will be interpreted as an integer. This array is
							// replaced during a strategic merge patch.
							values?: [...string]
						}]

						// A list of node selector requirements by node's fields.
						matchFields?: [...{
							// The label key that the selector applies to.
							key!: string

							// Represents a key's relationship to a set of values. Valid operators are In,
							// NotIn, Exists, DoesNotExist. Gt, and Lt.
							operator!: string

							// An array of string values. If the operator is In or NotIn, the values array
							// must be non-empty. If the operator is Exists or DoesNotExist, the values
							// array must be empty. If the operator is Gt or Lt, the values array must have
							// a single element, which will be interpreted as an integer. This array is
							// replaced during a strategic merge patch.
							values?: [...string]
						}]
					}

					// Weight associated with matching the corresponding nodeSelectorTerm, in the range 1-100.
					weight!: int32 & int
				}]

				// If the affinity requirements specified by this field are not met at
				// scheduling time, the pod will not be scheduled onto the node. If the
				// affinity requirements specified by this field cease to be met at some point
				// during pod execution (e.g. due to an update), the system may or may not try
				// to eventually evict the pod from its node.
				requiredDuringSchedulingIgnoredDuringExecution?: {
					// Required. A list of node selector terms. The terms are ORed.
					nodeSelectorTerms!: [...{
						// A list of node selector requirements by node's labels.
						matchExpressions?: [...{
							// The label key that the selector applies to.
							key!: string

							// Represents a key's relationship to a set of values. Valid operators are In,
							// NotIn, Exists, DoesNotExist. Gt, and Lt.
							operator!: string

							// An array of string values. If the operator is In or NotIn, the values array
							// must be non-empty. If the operator is Exists or DoesNotExist, the values
							// array must be empty. If the operator is Gt or Lt, the values array must have
							// a single element, which will be interpreted as an integer. This array is
							// replaced during a strategic merge patch.
							values?: [...string]
						}]

						// A list of node selector requirements by node's fields.
						matchFields?: [...{
							// The label key that the selector applies to.
							key!: string

							// Represents a key's relationship to a set of values. Valid operators are In,
							// NotIn, Exists, DoesNotExist. Gt, and Lt.
							operator!: string

							// An array of string values. If the operator is In or NotIn, the values array
							// must be non-empty. If the operator is Exists or DoesNotExist, the values
							// array must be empty. If the operator is Gt or Lt, the values array must have
							// a single element, which will be interpreted as an integer. This array is
							// replaced during a strategic merge patch.
							values?: [...string]
						}]
					}]
				}
			}

			// Describes pod affinity scheduling rules (e.g. co-locate this pod in the same
			// node, zone, etc. as some other pod(s)).
			podAffinity?: {
				// The scheduler will prefer to schedule pods to nodes that satisfy the affinity
				// expressions specified by this field, but it may choose a node that violates
				// one or more of the expressions. The node that is most preferred is the one
				// with the greatest sum of weights, i.e. for each node that meets all of the
				// scheduling requirements (resource request, requiredDuringScheduling affinity
				// expressions, etc.), compute a sum by iterating through the elements of this
				// field and adding "weight" to the sum if the node has pods which matches the
				// corresponding podAffinityTerm; the node(s) with the highest sum are the most
				// preferred.
				preferredDuringSchedulingIgnoredDuringExecution?: [...{
					// Required. A pod affinity term, associated with the corresponding weight.
					podAffinityTerm!: {
						// A label query over a set of resources, in this case pods. If it's null, this
						// PodAffinityTerm matches with no Pods.
						labelSelector?: {
							// matchExpressions is a list of label selector requirements. The requirements are ANDed.
							matchExpressions?: [...{
								// key is the label key that the selector applies to.
								key!: string

								// operator represents a key's relationship to a set of values. Valid operators
								// are In, NotIn, Exists and DoesNotExist.
								operator!: string

								// values is an array of string values. If the operator is In or NotIn, the
								// values array must be non-empty. If the operator is Exists or DoesNotExist,
								// the values array must be empty. This array is replaced during a strategic
								// merge patch.
								values?: [...string]
							}]

							// matchLabels is a map of {key,value} pairs. A single {key,value} in the
							// matchLabels map is equivalent to an element of matchExpressions, whose key
							// field is "key", the operator is "In", and the values array contains only
							// "value". The requirements are ANDed.
							matchLabels?: [string]: string
						}

						// MatchLabelKeys is a set of pod label keys to select which pods will be taken
						// into consideration. The keys are used to lookup values from the incoming pod
						// labels, those key-value labels are merged with `labelSelector` as `key in
						// (value)` to select the group of existing pods which pods will be taken into
						// consideration for the incoming pod's pod (anti) affinity. Keys that don't
						// exist in the incoming pod labels will be ignored. The default value is
						// empty. The same key is forbidden to exist in both matchLabelKeys and
						// labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't
						// set. This is a beta field and requires enabling MatchLabelKeysInPodAffinity
						// feature gate (enabled by default).
						matchLabelKeys?: [...string]

						// MismatchLabelKeys is a set of pod label keys to select which pods will be
						// taken into consideration. The keys are used to lookup values from the
						// incoming pod labels, those key-value labels are merged with `labelSelector`
						// as `key notin (value)` to select the group of existing pods which pods will
						// be taken into consideration for the incoming pod's pod (anti) affinity. Keys
						// that don't exist in the incoming pod labels will be ignored. The default
						// value is empty. The same key is forbidden to exist in both mismatchLabelKeys
						// and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector
						// isn't set. This is a beta field and requires enabling
						// MatchLabelKeysInPodAffinity feature gate (enabled by default).
						mismatchLabelKeys?: [...string]

						// A label query over the set of namespaces that the term applies to. The term
						// is applied to the union of the namespaces selected by this field and the
						// ones listed in the namespaces field. null selector and null or empty
						// namespaces list means "this pod's namespace". An empty selector ({}) matches
						// all namespaces.
						namespaceSelector?: {
							// matchExpressions is a list of label selector requirements. The requirements are ANDed.
							matchExpressions?: [...{
								// key is the label key that the selector applies to.
								key!: string

								// operator represents a key's relationship to a set of values. Valid operators
								// are In, NotIn, Exists and DoesNotExist.
								operator!: string

								// values is an array of string values. If the operator is In or NotIn, the
								// values array must be non-empty. If the operator is Exists or DoesNotExist,
								// the values array must be empty. This array is replaced during a strategic
								// merge patch.
								values?: [...string]
							}]

							// matchLabels is a map of {key,value} pairs. A single {key,value} in the
							// matchLabels map is equivalent to an element of matchExpressions, whose key
							// field is "key", the operator is "In", and the values array contains only
							// "value". The requirements are ANDed.
							matchLabels?: [string]: string
						}

						// namespaces specifies a static list of namespace names that the term applies
						// to. The term is applied to the union of the namespaces listed in this field
						// and the ones selected by namespaceSelector. null or empty namespaces list
						// and null namespaceSelector means "this pod's namespace".
						namespaces?: [...string]

						// This pod should be co-located (affinity) or not co-located (anti-affinity)
						// with the pods matching the labelSelector in the specified namespaces, where
						// co-located is defined as running on a node whose value of the label with key
						// topologyKey matches that of any node on which any of the selected pods is
						// running. Empty topologyKey is not allowed.
						topologyKey!: string
					}

					// weight associated with matching the corresponding podAffinityTerm, in the range 1-100.
					weight!: int32 & int
				}]

				// If the affinity requirements specified by this field are not met at
				// scheduling time, the pod will not be scheduled onto the node. If the
				// affinity requirements specified by this field cease to be met at some point
				// during pod execution (e.g. due to a pod label update), the system may or may
				// not try to eventually evict the pod from its node. When there are multiple
				// elements, the lists of nodes corresponding to each podAffinityTerm are
				// intersected, i.e. all terms must be satisfied.
				requiredDuringSchedulingIgnoredDuringExecution?: [...{
					// A label query over a set of resources, in this case pods. If it's null, this
					// PodAffinityTerm matches with no Pods.
					labelSelector?: {
						// matchExpressions is a list of label selector requirements. The requirements are ANDed.
						matchExpressions?: [...{
							// key is the label key that the selector applies to.
							key!: string

							// operator represents a key's relationship to a set of values. Valid operators
							// are In, NotIn, Exists and DoesNotExist.
							operator!: string

							// values is an array of string values. If the operator is In or NotIn, the
							// values array must be non-empty. If the operator is Exists or DoesNotExist,
							// the values array must be empty. This array is replaced during a strategic
							// merge patch.
							values?: [...string]
						}]

						// matchLabels is a map of {key,value} pairs. A single {key,value} in the
						// matchLabels map is equivalent to an element of matchExpressions, whose key
						// field is "key", the operator is "In", and the values array contains only
						// "value". The requirements are ANDed.
						matchLabels?: [string]: string
					}

					// MatchLabelKeys is a set of pod label keys to select which pods will be taken
					// into consideration. The keys are used to lookup values from the incoming pod
					// labels, those key-value labels are merged with `labelSelector` as `key in
					// (value)` to select the group of existing pods which pods will be taken into
					// consideration for the incoming pod's pod (anti) affinity. Keys that don't
					// exist in the incoming pod labels will be ignored. The default value is
					// empty. The same key is forbidden to exist in both matchLabelKeys and
					// labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't
					// set. This is a beta field and requires enabling MatchLabelKeysInPodAffinity
					// feature gate (enabled by default).
					matchLabelKeys?: [...string]

					// MismatchLabelKeys is a set of pod label keys to select which pods will be
					// taken into consideration. The keys are used to lookup values from the
					// incoming pod labels, those key-value labels are merged with `labelSelector`
					// as `key notin (value)` to select the group of existing pods which pods will
					// be taken into consideration for the incoming pod's pod (anti) affinity. Keys
					// that don't exist in the incoming pod labels will be ignored. The default
					// value is empty. The same key is forbidden to exist in both mismatchLabelKeys
					// and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector
					// isn't set. This is a beta field and requires enabling
					// MatchLabelKeysInPodAffinity feature gate (enabled by default).
					mismatchLabelKeys?: [...string]

					// A label query over the set of namespaces that the term applies to. The term
					// is applied to the union of the namespaces selected by this field and the
					// ones listed in the namespaces field. null selector and null or empty
					// namespaces list means "this pod's namespace". An empty selector ({}) matches
					// all namespaces.
					namespaceSelector?: {
						// matchExpressions is a list of label selector requirements. The requirements are ANDed.
						matchExpressions?: [...{
							// key is the label key that the selector applies to.
							key!: string

							// operator represents a key's relationship to a set of values. Valid operators
							// are In, NotIn, Exists and DoesNotExist.
							operator!: string

							// values is an array of string values. If the operator is In or NotIn, the
							// values array must be non-empty. If the operator is Exists or DoesNotExist,
							// the values array must be empty. This array is replaced during a strategic
							// merge patch.
							values?: [...string]
						}]

						// matchLabels is a map of {key,value} pairs. A single {key,value} in the
						// matchLabels map is equivalent to an element of matchExpressions, whose key
						// field is "key", the operator is "In", and the values array contains only
						// "value". The requirements are ANDed.
						matchLabels?: [string]: string
					}

					// namespaces specifies a static list of namespace names that the term applies
					// to. The term is applied to the union of the namespaces listed in this field
					// and the ones selected by namespaceSelector. null or empty namespaces list
					// and null namespaceSelector means "this pod's namespace".
					namespaces?: [...string]

					// This pod should be co-located (affinity) or not co-located (anti-affinity)
					// with the pods matching the labelSelector in the specified namespaces, where
					// co-located is defined as running on a node whose value of the label with key
					// topologyKey matches that of any node on which any of the selected pods is
					// running. Empty topologyKey is not allowed.
					topologyKey!: string
				}]
			}

			// Describes pod anti-affinity scheduling rules (e.g. avoid putting this pod in
			// the same node, zone, etc. as some other pod(s)).
			podAntiAffinity?: {
				// The scheduler will prefer to schedule pods to nodes that satisfy the
				// anti-affinity expressions specified by this field, but it may choose a node
				// that violates one or more of the expressions. The node that is most
				// preferred is the one with the greatest sum of weights, i.e. for each node
				// that meets all of the scheduling requirements (resource request,
				// requiredDuringScheduling anti-affinity expressions, etc.), compute a sum by
				// iterating through the elements of this field and adding "weight" to the sum
				// if the node has pods which matches the corresponding podAffinityTerm; the
				// node(s) with the highest sum are the most preferred.
				preferredDuringSchedulingIgnoredDuringExecution?: [...{
					// Required. A pod affinity term, associated with the corresponding weight.
					podAffinityTerm!: {
						// A label query over a set of resources, in this case pods. If it's null, this
						// PodAffinityTerm matches with no Pods.
						labelSelector?: {
							// matchExpressions is a list of label selector requirements. The requirements are ANDed.
							matchExpressions?: [...{
								// key is the label key that the selector applies to.
								key!: string

								// operator represents a key's relationship to a set of values. Valid operators
								// are In, NotIn, Exists and DoesNotExist.
								operator!: string

								// values is an array of string values. If the operator is In or NotIn, the
								// values array must be non-empty. If the operator is Exists or DoesNotExist,
								// the values array must be empty. This array is replaced during a strategic
								// merge patch.
								values?: [...string]
							}]

							// matchLabels is a map of {key,value} pairs. A single {key,value} in the
							// matchLabels map is equivalent to an element of matchExpressions, whose key
							// field is "key", the operator is "In", and the values array contains only
							// "value". The requirements are ANDed.
							matchLabels?: [string]: string
						}

						// MatchLabelKeys is a set of pod label keys to select which pods will be taken
						// into consideration. The keys are used to lookup values from the incoming pod
						// labels, those key-value labels are merged with `labelSelector` as `key in
						// (value)` to select the group of existing pods which pods will be taken into
						// consideration for the incoming pod's pod (anti) affinity. Keys that don't
						// exist in the incoming pod labels will be ignored. The default value is
						// empty. The same key is forbidden to exist in both matchLabelKeys and
						// labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't
						// set. This is a beta field and requires enabling MatchLabelKeysInPodAffinity
						// feature gate (enabled by default).
						matchLabelKeys?: [...string]

						// MismatchLabelKeys is a set of pod label keys to select which pods will be
						// taken into consideration. The keys are used to lookup values from the
						// incoming pod labels, those key-value labels are merged with `labelSelector`
						// as `key notin (value)` to select the group of existing pods which pods will
						// be taken into consideration for the incoming pod's pod (anti) affinity. Keys
						// that don't exist in the incoming pod labels will be ignored. The default
						// value is empty. The same key is forbidden to exist in both mismatchLabelKeys
						// and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector
						// isn't set. This is a beta field and requires enabling
						// MatchLabelKeysInPodAffinity feature gate (enabled by default).
						mismatchLabelKeys?: [...string]

						// A label query over the set of namespaces that the term applies to. The term
						// is applied to the union of the namespaces selected by this field and the
						// ones listed in the namespaces field. null selector and null or empty
						// namespaces list means "this pod's namespace". An empty selector ({}) matches
						// all namespaces.
						namespaceSelector?: {
							// matchExpressions is a list of label selector requirements. The requirements are ANDed.
							matchExpressions?: [...{
								// key is the label key that the selector applies to.
								key!: string

								// operator represents a key's relationship to a set of values. Valid operators
								// are In, NotIn, Exists and DoesNotExist.
								operator!: string

								// values is an array of string values. If the operator is In or NotIn, the
								// values array must be non-empty. If the operator is Exists or DoesNotExist,
								// the values array must be empty. This array is replaced during a strategic
								// merge patch.
								values?: [...string]
							}]

							// matchLabels is a map of {key,value} pairs. A single {key,value} in the
							// matchLabels map is equivalent to an element of matchExpressions, whose key
							// field is "key", the operator is "In", and the values array contains only
							// "value". The requirements are ANDed.
							matchLabels?: [string]: string
						}

						// namespaces specifies a static list of namespace names that the term applies
						// to. The term is applied to the union of the namespaces listed in this field
						// and the ones selected by namespaceSelector. null or empty namespaces list
						// and null namespaceSelector means "this pod's namespace".
						namespaces?: [...string]

						// This pod should be co-located (affinity) or not co-located (anti-affinity)
						// with the pods matching the labelSelector in the specified namespaces, where
						// co-located is defined as running on a node whose value of the label with key
						// topologyKey matches that of any node on which any of the selected pods is
						// running. Empty topologyKey is not allowed.
						topologyKey!: string
					}

					// weight associated with matching the corresponding podAffinityTerm, in the range 1-100.
					weight!: int32 & int
				}]

				// If the anti-affinity requirements specified by this field are not met at
				// scheduling time, the pod will not be scheduled onto the node. If the
				// anti-affinity requirements specified by this field cease to be met at some
				// point during pod execution (e.g. due to a pod label update), the system may
				// or may not try to eventually evict the pod from its node. When there are
				// multiple elements, the lists of nodes corresponding to each podAffinityTerm
				// are intersected, i.e. all terms must be satisfied.
				requiredDuringSchedulingIgnoredDuringExecution?: [...{
					// A label query over a set of resources, in this case pods. If it's null, this
					// PodAffinityTerm matches with no Pods.
					labelSelector?: {
						// matchExpressions is a list of label selector requirements. The requirements are ANDed.
						matchExpressions?: [...{
							// key is the label key that the selector applies to.
							key!: string

							// operator represents a key's relationship to a set of values. Valid operators
							// are In, NotIn, Exists and DoesNotExist.
							operator!: string

							// values is an array of string values. If the operator is In or NotIn, the
							// values array must be non-empty. If the operator is Exists or DoesNotExist,
							// the values array must be empty. This array is replaced during a strategic
							// merge patch.
							values?: [...string]
						}]

						// matchLabels is a map of {key,value} pairs. A single {key,value} in the
						// matchLabels map is equivalent to an element of matchExpressions, whose key
						// field is "key", the operator is "In", and the values array contains only
						// "value". The requirements are ANDed.
						matchLabels?: [string]: string
					}

					// MatchLabelKeys is a set of pod label keys to select which pods will be taken
					// into consideration. The keys are used to lookup values from the incoming pod
					// labels, those key-value labels are merged with `labelSelector` as `key in
					// (value)` to select the group of existing pods which pods will be taken into
					// consideration for the incoming pod's pod (anti) affinity. Keys that don't
					// exist in the incoming pod labels will be ignored. The default value is
					// empty. The same key is forbidden to exist in both matchLabelKeys and
					// labelSelector. Also, matchLabelKeys cannot be set when labelSelector isn't
					// set. This is a beta field and requires enabling MatchLabelKeysInPodAffinity
					// feature gate (enabled by default).
					matchLabelKeys?: [...string]

					// MismatchLabelKeys is a set of pod label keys to select which pods will be
					// taken into consideration. The keys are used to lookup values from the
					// incoming pod labels, those key-value labels are merged with `labelSelector`
					// as `key notin (value)` to select the group of existing pods which pods will
					// be taken into consideration for the incoming pod's pod (anti) affinity. Keys
					// that don't exist in the incoming pod labels will be ignored. The default
					// value is empty. The same key is forbidden to exist in both mismatchLabelKeys
					// and labelSelector. Also, mismatchLabelKeys cannot be set when labelSelector
					// isn't set. This is a beta field and requires enabling
					// MatchLabelKeysInPodAffinity feature gate (enabled by default).
					mismatchLabelKeys?: [...string]

					// A label query over the set of namespaces that the term applies to. The term
					// is applied to the union of the namespaces selected by this field and the
					// ones listed in the namespaces field. null selector and null or empty
					// namespaces list means "this pod's namespace". An empty selector ({}) matches
					// all namespaces.
					namespaceSelector?: {
						// matchExpressions is a list of label selector requirements. The requirements are ANDed.
						matchExpressions?: [...{
							// key is the label key that the selector applies to.
							key!: string

							// operator represents a key's relationship to a set of values. Valid operators
							// are In, NotIn, Exists and DoesNotExist.
							operator!: string

							// values is an array of string values. If the operator is In or NotIn, the
							// values array must be non-empty. If the operator is Exists or DoesNotExist,
							// the values array must be empty. This array is replaced during a strategic
							// merge patch.
							values?: [...string]
						}]

						// matchLabels is a map of {key,value} pairs. A single {key,value} in the
						// matchLabels map is equivalent to an element of matchExpressions, whose key
						// field is "key", the operator is "In", and the values array contains only
						// "value". The requirements are ANDed.
						matchLabels?: [string]: string
					}

					// namespaces specifies a static list of namespace names that the term applies
					// to. The term is applied to the union of the namespaces listed in this field
					// and the ones selected by namespaceSelector. null or empty namespaces list
					// and null namespaceSelector means "this pod's namespace".
					namespaces?: [...string]

					// This pod should be co-located (affinity) or not co-located (anti-affinity)
					// with the pods matching the labelSelector in the specified namespaces, where
					// co-located is defined as running on a node whose value of the label with key
					// topologyKey matches that of any node on which any of the selected pods is
					// running. Empty topologyKey is not allowed.
					topologyKey!: string
				}]
			}
		}

		// Authorization groups and VLAN mapping. At least one required group must
		// be present to avoid inadvertently permitting all Kanidm users.
		authorization!: {
			// Fallback VLAN for permitted users. Valid production VLAN range: 1..4094.
			defaultVlan?: int32 & int

			// Optional per-group VLAN mappings, independent of authorization groups.
			groupVlans?: list.MaxItems(100) & [...{
				// Kanidm group SPN to map to a VLAN.
				group!: strings.MaxRunes(
					253,
				)
				vlan!: int32 & int
			}]

			// Users must belong to at least one of these Kanidm groups.
			requiredGroups!: list.MaxItems(100) & [...strings.MaxRunes(
				253,
			)]
		}

		// Allowed NAS clients. Never put the RADIUS shared secret in the CRD:
		// only references to same-namespace Kubernetes Secret keys are accepted.
		clients!: list.MaxItems(100) & [...{
			// IPv4/IPv6 address or nonzero CIDR identifying the connecting NAS.
			ipaddr!: string

			// FreeRADIUS client name; safe ASCII letters, numbers, dash, underscore.
			name!: strings.MaxRunes(
				63,
			)

			// Reference to a same-namespace Secret key. Values are validated again
			// after reading to prevent injection into FreeRADIUS clients.conf.
			sharedSecretRef!: {
				key!:  string
				name!: string
			}
		}]

		// Optional RADIUS component image override, independent from the Kanidm
		// server image. Required if the Kanidm image uses a digest or an unknown
		// registry. Do not inherit the server image digest.
		image?: null | string

		// Target Kanidm cluster. Cross-namespace access is subject to the
		// referenced Kanidm namespace selector. Immutable after creation.
		kanidmRef!: {
			name!: string

			// For cross-namespace resources. Reference Kanidm namespace. If omitted, the namespace of the
			// resource will be used.
			namespace?: null | string
		}

		// Optional CA bundle for outbound Kanidm HTTPS certificate verification.
		// Verification of TLS hostnames and certificates always remains enabled.
		kanidmTls?: null | {
			// Reference to a CA bundle for the Kanidm HTTPS endpoint. The operator
			// never disables hostname or certificate validation.
			caBundleRef?: null | {
				// Key containing the PEM-encoded CA certificates.
				key!: string

				// Source type: ConfigMap (default) or Secret.
				kind?: "ConfigMap" | "Secret"

				// Name of the ConfigMap or Secret containing the CA bundle.
				name!: string
			}
		}

		// Optional scheduling controls.
		nodeSelector?: null | {[string]: string}

		// User-managed EAP certificate and key. Required by upstream bootstrap.
		radiusTls!: {
			// Optional key in the same Secret containing the trusted EAP CA.
			caKey?: null | string

			// Key containing the PEM certificate chain, defaults to tls.crt.
			certKey?: string

			// Key containing the matching PEM private key, defaults to tls.key.
			privateKeyKey?: string

			// Same-namespace Secret with EAP server certificate and private key.
			secretRef!: name!: string
		}

		// Number of RADIUS replicas, at least one. Defaults to two.
		replicas?: int32 & int

		// Resource requests and limits for the official RADIUS container.
		resources?: null | {
			// Claims lists the names of resources, defined in spec.resourceClaims, that are
			// used by this container.
			//
			// This is an alpha field and requires enabling the DynamicResourceAllocation feature gate.
			//
			// This field is immutable. It can only be set for containers.
			claims?: [...{
				// Name must match the name of one entry in pod.spec.resourceClaims of the Pod
				// where this field is used. It makes that resource available inside a
				// container.
				name!: string

				// Request is the name chosen for a request in the referenced claim. If empty,
				// everything from the claim is made available, otherwise only the result of
				// this request.
				request?: string
			}]

			// Limits describes the maximum amount of compute resources allowed. More info:
			// https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
			limits?: [string]: int | string

			// Requests describes the minimum amount of compute resources required. If
			// Requests is omitted for a container, it defaults to Limits if that is
			// explicitly specified, otherwise to an implementation-defined value. Requests
			// cannot exceed Limits. More info:
			// https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
			requests?: [string]: int | string
		}

		// UDP Service endpoint; defaults to ClusterIP:1812.
		service?: {
			// Annotations to place on the Service (for cloud load balancers).
			annotations?: [string]: string

			// Cluster or Local. Only allowed for NodePort and LoadBalancer Services:
			// the CRD rejects it on a ClusterIP Service, as Kubernetes does.
			externalTrafficPolicy?: null | string

			// Exposed UDP Service port, defaults to 1812.
			port?: int32 & int

			// ClusterIP, NodePort or LoadBalancer. Defaults to ClusterIP.
			type?: string
		}

		// Periodic API token rotation (disabled unless explicitly enabled). When
		// enabled, the token is replaced after `periodDays` (default 90, accepted
		// range 1 to 365) and new tokens expire after twice that period.
		tokenRotation?: {
			// Enable automatic secret rotation. Defaults to false (opt-in).
			enabled?: bool

			// Rotation period in days. Secrets will be rotated when they are older than this period.
			// Defaults to 90 days.
			periodDays?: int & >=0
		}
		tolerations?: null | [...{
			// Effect indicates the taint effect to match. Empty means match all taint
			// effects. When specified, allowed values are NoSchedule, PreferNoSchedule and
			// NoExecute.
			effect?: string

			// Key is the taint key that the toleration applies to. Empty means match all
			// taint keys. If the key is empty, operator must be Exists; this combination
			// means to match all values and all keys.
			key?: string

			// Operator represents a key's relationship to the value. Valid operators are
			// Exists and Equal. Defaults to Equal. Exists is equivalent to wildcard for
			// value, so that a pod can tolerate all taints of a particular category.
			operator?: string

			// TolerationSeconds represents the period of time the toleration (which must be
			// of effect NoExecute, otherwise this field is ignored) tolerates the taint.
			// By default, it is not set, which means tolerate the taint forever (do not
			// evict). Zero and negative values will be treated as 0 (evict immediately) by
			// the system.
			tolerationSeconds?: int64 & int

			// Value is the taint value the toleration matches to. If the operator is
			// Exists, the value should be empty, otherwise just a regular string.
			value?: string
		}]
		topologySpreadConstraints?: null | [...{
			// LabelSelector is used to find matching pods. Pods that match this label
			// selector are counted to determine the number of pods in their corresponding
			// topology domain.
			labelSelector?: {
				// matchExpressions is a list of label selector requirements. The requirements are ANDed.
				matchExpressions?: [...{
					// key is the label key that the selector applies to.
					key!: string

					// operator represents a key's relationship to a set of values. Valid operators
					// are In, NotIn, Exists and DoesNotExist.
					operator!: string

					// values is an array of string values. If the operator is In or NotIn, the
					// values array must be non-empty. If the operator is Exists or DoesNotExist,
					// the values array must be empty. This array is replaced during a strategic
					// merge patch.
					values?: [...string]
				}]

				// matchLabels is a map of {key,value} pairs. A single {key,value} in the
				// matchLabels map is equivalent to an element of matchExpressions, whose key
				// field is "key", the operator is "In", and the values array contains only
				// "value". The requirements are ANDed.
				matchLabels?: [string]: string
			}

			// MatchLabelKeys is a set of pod label keys to select the pods over which
			// spreading will be calculated. The keys are used to lookup values from the
			// incoming pod labels, those key-value labels are ANDed with labelSelector to
			// select the group of existing pods over which spreading will be calculated
			// for the incoming pod. The same key is forbidden to exist in both
			// MatchLabelKeys and LabelSelector. MatchLabelKeys cannot be set when
			// LabelSelector isn't set. Keys that don't exist in the incoming pod labels
			// will be ignored. A null or empty list means only match against
			// labelSelector.
			//
			// This is a beta field and requires the MatchLabelKeysInPodTopologySpread
			// feature gate to be enabled (enabled by default).
			matchLabelKeys?: [...string]

			// MaxSkew describes the degree to which pods may be unevenly distributed. When
			// `whenUnsatisfiable=DoNotSchedule`, it is the maximum permitted difference
			// between the number of matching pods in the target topology and the global
			// minimum. The global minimum is the minimum number of matching pods in an
			// eligible domain or zero if the number of eligible domains is less than
			// MinDomains. For example, in a 3-zone cluster, MaxSkew is set to 1, and pods
			// with the same labelSelector spread as 2/2/1: In this case, the global
			// minimum is 1. | zone1 | zone2 | zone3 | | P P | P P | P | - if MaxSkew is 1,
			// incoming pod can only be scheduled to zone3 to become 2/2/2; scheduling it
			// onto zone1(zone2) would make the ActualSkew(3-1) on zone1(zone2) violate
			// MaxSkew(1). - if MaxSkew is 2, incoming pod can be scheduled onto any zone.
			// When `whenUnsatisfiable=ScheduleAnyway`, it is used to give higher
			// precedence to topologies that satisfy it. It's a required field. Default
			// value is 1 and 0 is not allowed.
			maxSkew!: int32 & int

			// MinDomains indicates a minimum number of eligible domains. When the number of
			// eligible domains with matching topology keys is less than minDomains, Pod
			// Topology Spread treats "global minimum" as 0, and then the calculation of
			// Skew is performed. And when the number of eligible domains with matching
			// topology keys equals or greater than minDomains, this value has no effect on
			// scheduling. As a result, when the number of eligible domains is less than
			// minDomains, scheduler won't schedule more than maxSkew Pods to those
			// domains. If value is nil, the constraint behaves as if MinDomains is equal
			// to 1. Valid values are integers greater than 0. When value is not nil,
			// WhenUnsatisfiable must be DoNotSchedule.
			//
			// For example, in a 3-zone cluster, MaxSkew is set to 2, MinDomains is set to 5
			// and pods with the same labelSelector spread as 2/2/2: | zone1 | zone2 |
			// zone3 | | P P | P P | P P | The number of domains is less than
			// 5(MinDomains), so "global minimum" is treated as 0. In this situation, new
			// pod with the same labelSelector cannot be scheduled, because computed skew
			// will be 3(3 - 0) if new Pod is scheduled to any of the three zones, it will
			// violate MaxSkew.
			minDomains?: int32 & int

			// NodeAffinityPolicy indicates how we will treat Pod's
			// nodeAffinity/nodeSelector when calculating pod topology spread skew. Options
			// are: - Honor: only nodes matching nodeAffinity/nodeSelector are included in
			// the calculations. - Ignore: nodeAffinity/nodeSelector are ignored. All nodes
			// are included in the calculations.
			//
			// If this value is nil, the behavior is equivalent to the Honor policy. This is
			// a beta-level feature default enabled by the
			// NodeInclusionPolicyInPodTopologySpread feature flag.
			nodeAffinityPolicy?: string

			// NodeTaintsPolicy indicates how we will treat node taints when calculating pod
			// topology spread skew. Options are: - Honor: nodes without taints, along with
			// tainted nodes for which the incoming pod has a toleration, are included. -
			// Ignore: node taints are ignored. All nodes are included.
			//
			// If this value is nil, the behavior is equivalent to the Ignore policy. This
			// is a beta-level feature default enabled by the
			// NodeInclusionPolicyInPodTopologySpread feature flag.
			nodeTaintsPolicy?: string

			// TopologyKey is the key of node labels. Nodes that have a label with this key
			// and identical values are considered to be in the same topology. We consider
			// each <key, value> as a "bucket", and try to put balanced number of pods into
			// each bucket. We define a domain as a particular instance of a topology.
			// Also, we define an eligible domain as a domain whose nodes meet the
			// requirements of nodeAffinityPolicy and nodeTaintsPolicy. e.g. If TopologyKey
			// is "kubernetes.io/hostname", each Node is a domain of that topology. And, if
			// TopologyKey is "topology.kubernetes.io/zone", each zone is a domain of that
			// topology. It's a required field.
			topologyKey!: string

			// WhenUnsatisfiable indicates how to deal with a pod if it doesn't satisfy the
			// spread constraint. - DoNotSchedule (default) tells the scheduler not to
			// schedule it. - ScheduleAnyway tells the scheduler to schedule the pod in any
			// location,
			// but giving higher precedence to topologies that would help reduce the
			// skew.
			// A constraint is considered "Unsatisfiable" for an incoming pod if and only if
			// every possible node assignment for that pod would violate "MaxSkew" on some
			// topology. For example, in a 3-zone cluster, MaxSkew is set to 1, and pods
			// with the same labelSelector spread as 3/1/1: | zone1 | zone2 | zone3 | | P P
			// P | P | P | If WhenUnsatisfiable is set to DoNotSchedule, incoming pod can
			// only be scheduled to zone2(zone3) to become 3/2/1(3/1/2) as ActualSkew(2-1)
			// on zone2(zone3) satisfies MaxSkew(1). In other words, the cluster can still
			// be imbalanced, but scheduler won't make it *more* imbalanced. It's a
			// required field.
			whenUnsatisfiable!: string
		}]
	}

	// Observed state, recomputed from Kanidm and Kubernetes on every reconcile.
	//
	// Status is a report and cache only: the controller never reads it to decide
	// what to do, so losing it changes nothing. It carries token **ids** only,
	// never token values or NAS secrets.
	status?: null | {
		// `IdentityReady`, `ConfigurationReady`, `Available`, `Exposed` and
		// `Rotating`; all five are always present.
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

		// Immutable config Secret the Deployment template mounts.
		configSecretName?: null | string
		deploymentName?:   null | string

		// Address clients should use, `host:port` of the Service (shown as the
		// `Endpoint` print column): the cluster IP for `ClusterIP`, `*:<nodePort>`
		// (any node address) for `NodePort`, and the load balancer address for
		// `LoadBalancer`. Absent until an address is assigned.
		endpoint?:           null | string
		observedGeneration?: null | int64 & int

		// True when the identity and configuration are ready, the rollout is
		// complete and available, and the Service is exposed.
		ready?:         bool
		readyReplicas?: null | int32 & int

		// Desired replicas of the Deployment.
		replicas?: null | int32 & int

		// Tokens still on the account but no longer current; revoked once no
		// pod, ReplicaSet or template uses them. Informational only.
		retiringTokenIds?: [...string]
		serviceName?:      null | string

		// Id of the Kanidm API token the Deployment template runs with.
		tokenId?: null | string

		// When Kanidm issued the current token.
		tokenIssuedAt?: null | time.Time
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?:   {...}
	}
	apiVersion: "kaniop.rs/v1beta1"
	kind:       "KanidmRadiusServer"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
