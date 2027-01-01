package v1beta1

#VMAuth: {
	_embeddedResource

	// APIVersion defines the versioned schema of this representation
	// of an object. Servers should convert recognized schemas to the
	// latest internal value, and may reject unrecognized values.
	// More info:
	// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
	apiVersion?: string

	// Kind is a string value representing the REST resource this
	// object represents. Servers may infer this from the endpoint
	// the client submits requests to. Cannot be updated. In
	// CamelCase. More info:
	// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
	kind?: string
	metadata?: {}

	// VMAuthSpec defines the desired state of VMAuth
	spec?: {
		// ParsingError contents error with context if operator was failed
		// to parse json object from kubernetes api server
		"-"?: string

		// Affinity If specified, the pod's scheduling constraints.
		affinity?: {
			...
		}

		// ConfigMaps is a list of ConfigMaps in the same namespace as the
		// VMAuth object, which shall be mounted into the VMAuth Pods.
		configMaps?: [...string]

		// Containers property allows to inject additions sidecars or to
		// patch existing containers. It can be useful for proxies,
		// backup, etc.
		containers?: [...{
			name!: _
			...
		}]

		// Specifies the DNS parameters of a pod. Parameters specified
		// here will be merged to the generated DNS configuration based
		// on DNSPolicy.
		dnsConfig?: {
			// A list of DNS name server IP addresses. This will be appended
			// to the base nameservers generated from DNSPolicy. Duplicated
			// nameservers will be removed.
			nameservers?: [...string]

			// A list of DNS resolver options. This will be merged with the
			// base options generated from DNSPolicy. Duplicated entries will
			// be removed. Resolution options given in Options will override
			// those that appear in the base DNSPolicy.
			options?: [...{
				// Required.
				name?:  string
				value?: string
			}]

			// A list of DNS search domains for host-name lookup. This will be
			// appended to the base search paths generated from DNSPolicy.
			// Duplicated search paths will be removed.
			searches?: [...string]
		}

		// DNSPolicy sets DNS policy for the pod
		dnsPolicy?: string

		// ExtraArgs that will be passed to VMAuth pod for example
		// remoteWrite.tmpDataPath: /tmp
		extraArgs?: [string]: string

		// ExtraEnvs that will be added to VMAuth pod
		extraEnvs?: [...{
			// Name of the environment variable. Must be a C_IDENTIFIER.
			name!: string

			// Variable references $(VAR_NAME) are expanded using the
			// previously defined environment variables in the container and
			// any service environment variables. If a variable cannot be
			// resolved, the reference in the input string will be unchanged.
			// Double $$ are reduced to a single $, which allows for escaping
			// the $(VAR_NAME) syntax: i.e. "$$(VAR_NAME)" will produce the
			// string literal "$(VAR_NAME)". Escaped references will never be
			// expanded, regardless of whether the variable exists or not.
			// Defaults to "".
			value?: string
			...
		}]

		// HostAliases provides mapping for ip and hostname, that would be
		// propagated to pod, cannot be used with HostNetwork.
		hostAliases?: [...{
			// Hostnames for the above IP address.
			hostnames?: [...string]

			// IP address of the host file entry.
			ip?: string
		}]

		// HostNetwork controls whether the pod may use the node network
		// namespace
		hostNetwork?: bool

		// Image - docker image settings for VMAuth if no specified
		// operator uses default config version
		image?: {
			// PullPolicy describes how to pull docker image
			pullPolicy?: string

			// Repository contains name of docker image + it's repository if
			// needed
			repository?: string

			// Tag contains desired docker image version
			tag?: string
		}

		// ImagePullSecrets An optional list of references to secrets in
		// the same namespace to use for pulling images from registries
		// see
		// https://kubernetes.io/docs/concepts/containers/images/#referring-to-an-imagepullsecrets-on-a-pod
		imagePullSecrets?: [...{
			// Name of the referent. More info:
			// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
			// TODO: Add other useful fields. apiVersion, kind, uid?
			name?: string
		}]

		// Ingress enables ingress configuration for VMAuth.
		ingress?: {
			// Annotations is an unstructured key value map stored with a
			// resource that may be set by external tools to store and
			// retrieve arbitrary metadata. They are not queryable and should
			// be preserved when modifying objects. More info:
			// https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations
			annotations?: [string]: string

			// ClassName defines ingress class name for VMAuth
			class_name?: string

			// ExtraRules - additional rules for ingress, must be checked for
			// correctness by user.
			extraRules?: [...{
				// Host is the fully qualified domain name of a network host, as
				// defined by RFC 3986. Note the following deviations from the
				// "host" part of the URI as defined in RFC 3986: 1. IPs are not
				// allowed. Currently an IngressRuleValue can only apply to the
				// IP in the Spec of the parent Ingress. 2. The `:` delimiter is
				// not respected because ports are not allowed. Currently the
				// port of an Ingress is implicitly :80 for http and :443 for
				// https. Both these may change in the future. Incoming requests
				// are matched against the host before the IngressRuleValue. If
				// the host is unspecified, the Ingress routes all traffic based
				// on the specified IngressRuleValue.
				// Host can be "precise" which is a domain name without the
				// terminating dot of a network host (e.g. "foo.bar.com") or
				// "wildcard", which is a domain name prefixed with a single
				// wildcard label (e.g. "*.foo.com"). The wildcard character '*'
				// must appear by itself as the first DNS label and matches only
				// a single label. You cannot have a wildcard label by itself
				// (e.g. Host == "*"). Requests will be matched against the Host
				// field in the following way: 1. If Host is precise, the request
				// matches this rule if the http host header is equal to Host. 2.
				// If Host is a wildcard, then the request matches this rule if
				// the http host header is to equal to the suffix (removing the
				// first label) of the wildcard rule.
				host?: string

				// HTTPIngressRuleValue is a list of http selectors pointing to
				// backends. In the example: http://<host>/<path>?<searchpart> ->
				// backend where where parts of the url correspond to RFC 3986,
				// this resource will be used to match against everything after
				// the last '/' and before the first '?' or '#'.
				http?: {
					// A collection of paths that map requests to backends.
					paths!: [...{
						// Backend defines the referenced service endpoint to which the
						// traffic will be forwarded to.
						backend!: {
							// Resource is an ObjectRef to another Kubernetes resource in the
							// namespace of the Ingress object. If resource is specified, a
							// service.Name and service.Port must not be specified. This is a
							// mutually exclusive setting with "Service".
							resource?: {
								// APIGroup is the group for the resource being referenced. If
								// APIGroup is not specified, the specified Kind must be in the
								// core API group. For any other third-party types, APIGroup is
								// required.
								apiGroup?: string

								// Kind is the type of resource being referenced
								kind!: string

								// Name is the name of resource being referenced
								name!: string
							}

							// Service references a Service as a Backend. This is a mutually
							// exclusive setting with "Resource".
							service?: {
								// Name is the referenced service. The service must exist in the
								// same namespace as the Ingress object.
								name!: string

								// Port of the referenced service. A port name or port number is
								// required for a IngressServiceBackend.
								port?: {
									// Name is the name of the port on the Service. This is a mutually
									// exclusive setting with "Number".
									name?: string

									// Number is the numerical port number (e.g. 80) on the Service.
									// This is a mutually exclusive setting with "Name".
									number?: int32 & int
								}
							}
						}

						// Path is matched against the path of an incoming request.
						// Currently it can contain characters disallowed from the
						// conventional "path" part of a URL as defined by RFC 3986.
						// Paths must begin with a '/' and must be present when using
						// PathType with value "Exact" or "Prefix".
						path?: string

						// PathType determines the interpretation of the Path matching.
						// PathType can be one of the following values: * Exact: Matches
						// the URL path exactly. * Prefix: Matches based on a URL path
						// prefix split by '/'. Matching is done on a path element by
						// element basis. A path element refers is the list of labels in
						// the path split by the '/' separator. A request is a match for
						// path p if every p is an element-wise prefix of p of the
						// request path. Note that if the last element of the path is a
						// substring of the last element in request path, it is not a
						// match (e.g. /foo/bar matches /foo/bar/baz, but does not match
						// /foo/barbaz). * ImplementationSpecific: Interpretation of the
						// Path matching is up to the IngressClass. Implementations can
						// treat this as a separate PathType or treat it identically to
						// Prefix or Exact path types. Implementations are required to
						// support all path types.
						pathType!: string
					}]
				}
			}]

			// ExtraTLS - additional TLS configuration for ingress must be
			// checked for correctness by user.
			extraTls?: [...{
				// Hosts are a list of hosts included in the TLS certificate. The
				// values in this list must match the name/s used in the
				// tlsSecret. Defaults to the wildcard host setting for the
				// loadbalancer controller fulfilling this Ingress, if left
				// unspecified.
				hosts?: [...string]

				// SecretName is the name of the secret used to terminate TLS
				// traffic on port 443. Field is left optional to allow TLS
				// routing based on SNI hostname alone. If the SNI host in a
				// listener conflicts with the "Host" header field used by an
				// IngressRule, the SNI host is used for termination and value of
				// the Host header is used for routing.
				secretName?: string
			}]

			// Host defines ingress host parameter for default rule It will be
			// used, only if TlsHosts is empty
			host?: string

			// Labels Map of string keys and values that can be used to
			// organize and categorize (scope and select) objects. May match
			// selectors of replication controllers and services. More info:
			// https://kubernetes.io/docs/concepts/overview/working-with-objects/labels
			labels?: [string]: string

			// Name must be unique within a namespace. Is required when
			// creating resources, although some resources may allow a client
			// to request the generation of an appropriate name
			// automatically. Name is primarily intended for creation
			// idempotence and configuration definition. Cannot be updated.
			// More info:
			// https://kubernetes.io/docs/concepts/overview/working-with-objects/names#names
			name?: string

			// TlsHosts configures TLS access for ingress, tlsSecretName must
			// be defined for it.
			tlsHosts?: [...string]

			// TlsSecretName defines secretname at the VMAuth namespace with
			// cert and key
			// https://kubernetes.io/docs/concepts/services-networking/ingress/#tls
			tlsSecretName?: string
		}

		// InitContainers allows adding initContainers to the pod
		// definition. Those can be used to e.g. fetch secrets for
		// injection into the vmSingle configuration from external
		// sources. Any errors during the execution of an initContainer
		// will lead to a restart of the Pod. More info:
		// https://kubernetes.io/docs/concepts/workloads/pods/init-containers/
		// Using initContainers for any use case other then secret
		// fetching is entirely outside the scope of what the maintainers
		// will support and by doing so, you accept that this behaviour
		// may break at any time without notice.
		initContainers?: [...{
			name!: _
			...
		}]

		// License allows to configure license key to be used for
		// enterprise features. Using license key is supported starting
		// from VictoriaMetrics v1.94.0. See:
		// https://docs.victoriametrics.com/enterprise.html
		license?: {
			// Enterprise license key. This flag is available only in
			// VictoriaMetrics enterprise. Documentation -
			// https://docs.victoriametrics.com/enterprise.html for more
			// information, visit
			// https://victoriametrics.com/products/enterprise/ . To request
			// a trial license, go to
			// https://victoriametrics.com/products/enterprise/trial/
			key?: string

			// KeyRef is reference to secret with license key for enterprise
			// features.
			keyRef?: {
				// The key of the secret to select from. Must be a valid secret
				// key.
				key!: string

				// Name of the referent. More info:
				// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
				// TODO: Add other useful fields. apiVersion, kind, uid?
				name?: string

				// Specify whether the Secret or its key must be defined
				optional?: bool
			}
		}

		// LivenessProbe that will be added CRD pod
		livenessProbe?: {
			...
		}

		// LogFormat for VMAuth to be configured with.
		logFormat?: "default" | "json"

		// LogLevel for victoria metrics single to be configured with.
		logLevel?: "INFO" | "WARN" | "ERROR" | "FATAL" | "PANIC"

		// NodeSelector Define which Nodes the Pods are scheduled on.
		nodeSelector?: [string]: string

		// PodDisruptionBudget created by operator
		podDisruptionBudget?: {
			// An eviction is allowed if at most "maxUnavailable" pods
			// selected by "selector" are unavailable after the eviction,
			// i.e. even in absence of the evicted pod. For example, one can
			// prevent all voluntary evictions by specifying 0. This is a
			// mutually exclusive setting with "minAvailable".
			maxUnavailable?: matchN(>=1, [int, string]) & (int | string)

			// An eviction is allowed if at least "minAvailable" pods selected
			// by "selector" will still be available after the eviction, i.e.
			// even in the absence of the evicted pod. So for example you can
			// prevent all voluntary evictions by specifying "100%".
			minAvailable?: matchN(>=1, [int, string]) & (int | string)

			// replaces default labels selector generated by operator it's
			// useful when you need to create custom budget
			selectorLabels?: [string]: string
		}

		// PodMetadata configures Labels and Annotations which are
		// propagated to the VMAuth pods.
		podMetadata?: {
			// Annotations is an unstructured key value map stored with a
			// resource that may be set by external tools to store and
			// retrieve arbitrary metadata. They are not queryable and should
			// be preserved when modifying objects. More info:
			// https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations
			annotations?: [string]: string

			// Labels Map of string keys and values that can be used to
			// organize and categorize (scope and select) objects. May match
			// selectors of replication controllers and services. More info:
			// https://kubernetes.io/docs/concepts/overview/working-with-objects/labels
			labels?: [string]: string

			// Name must be unique within a namespace. Is required when
			// creating resources, although some resources may allow a client
			// to request the generation of an appropriate name
			// automatically. Name is primarily intended for creation
			// idempotence and configuration definition. Cannot be updated.
			// More info:
			// https://kubernetes.io/docs/concepts/overview/working-with-objects/names#names
			name?: string
		}

		// PodSecurityPolicyName - defines name for podSecurityPolicy in
		// case of empty value, prefixedName will be used.
		podSecurityPolicyName?: string

		// Port listen port
		port?: string

		// PriorityClassName assigned to the Pods
		priorityClassName?: string

		// ReadinessGates defines pod readiness gates
		readinessGates?: [...{
			// ConditionType refers to a condition in the pod's condition list
			// with matching type.
			conditionType!: string
		}]

		// ReadinessProbe that will be added CRD pod
		readinessProbe?: {
			...
		}

		// ReplicaCount is the expected size of the VMAuth
		replicaCount?: int32 & int

		// Resources container resource request and limits,
		// https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
		// if not defined default resources from operator config will be
		// used
		resources?: {
			// Limits describes the maximum amount of compute resources
			// allowed. More info:
			// https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
			limits?: [string]: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")

			// Requests describes the minimum amount of compute resources
			// required. If Requests is omitted for a container, it defaults
			// to Limits if that is explicitly specified, otherwise to an
			// implementation-defined value. More info:
			// https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
			requests?: [string]: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")
		}

		// RuntimeClassName - defines runtime class for kubernetes pod.
		// https://kubernetes.io/docs/concepts/containers/runtime-class/
		runtimeClassName?: string

		// SchedulerName - defines kubernetes scheduler name
		schedulerName?: string

		// Secrets is a list of Secrets in the same namespace as the
		// VMAuth object, which shall be mounted into the VMAuth Pods.
		secrets?: [...string]

		// SecurityContext holds pod-level security attributes and common
		// container settings. This defaults to the default
		// PodSecurityContext.
		securityContext?: {
			...
		}

		// SelectAllByDefault changes default behavior for empty CRD
		// selectors, such userSelector. with selectAllByDefault: true
		// and empty userSelector and userNamespaceSelector Operator
		// selects all exist users with selectAllByDefault: false -
		// selects nothing
		selectAllByDefault?: bool

		// ServiceAccountName is the name of the ServiceAccount to use to
		// run the VMAuth Pods.
		serviceAccountName?: string

		// ServiceScrapeSpec that will be added to vmauth VMServiceScrape
		// spec
		serviceScrapeSpec?: {
			endpoints!: _
			...
		}

		// ServiceSpec that will be added to vmsingle service spec
		serviceSpec?: {
			// EmbeddedObjectMetadata defines objectMeta for additional
			// service.
			metadata?: {
				// Annotations is an unstructured key value map stored with a
				// resource that may be set by external tools to store and
				// retrieve arbitrary metadata. They are not queryable and should
				// be preserved when modifying objects. More info:
				// https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations
				annotations?: [string]: string

				// Labels Map of string keys and values that can be used to
				// organize and categorize (scope and select) objects. May match
				// selectors of replication controllers and services. More info:
				// https://kubernetes.io/docs/concepts/overview/working-with-objects/labels
				labels?: [string]: string

				// Name must be unique within a namespace. Is required when
				// creating resources, although some resources may allow a client
				// to request the generation of an appropriate name
				// automatically. Name is primarily intended for creation
				// idempotence and configuration definition. Cannot be updated.
				// More info:
				// https://kubernetes.io/docs/concepts/overview/working-with-objects/names#names
				name?: string
			}

			// ServiceSpec describes the attributes that a user creates on a
			// service. More info:
			// https://kubernetes.io/docs/concepts/services-networking/service/
			spec!: {
				...
			}
		}

		// StartupProbe that will be added to CRD pod
		startupProbe?: {
			...
		}

		// TerminationGracePeriodSeconds period for container graceful
		// termination
		terminationGracePeriodSeconds?: int64 & int

		// Tolerations If specified, the pod's tolerations.
		tolerations?: [...{
			// Effect indicates the taint effect to match. Empty means match
			// all taint effects. When specified, allowed values are
			// NoSchedule, PreferNoSchedule and NoExecute.
			effect?: string

			// Key is the taint key that the toleration applies to. Empty
			// means match all taint keys. If the key is empty, operator must
			// be Exists; this combination means to match all values and all
			// keys.
			key?: string

			// Operator represents a key's relationship to the value. Valid
			// operators are Exists and Equal. Defaults to Equal. Exists is
			// equivalent to wildcard for value, so that a pod can tolerate
			// all taints of a particular category.
			operator?: string

			// TolerationSeconds represents the period of time the toleration
			// (which must be of effect NoExecute, otherwise this field is
			// ignored) tolerates the taint. By default, it is not set, which
			// means tolerate the taint forever (do not evict). Zero and
			// negative values will be treated as 0 (evict immediately) by
			// the system.
			tolerationSeconds?: int64 & int

			// Value is the taint value the toleration matches to. If the
			// operator is Exists, the value should be empty, otherwise just
			// a regular string.
			value?: string
		}]

		// TopologySpreadConstraints embedded kubernetes pod configuration
		// option, controls how pods are spread across your cluster among
		// failure-domains such as regions, zones, nodes, and other
		// user-defined topology domains
		// https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/
		topologySpreadConstraints?: [...{
			maxSkew!:           _
			topologyKey!:       _
			whenUnsatisfiable!: _
			...
		}]

		// UnauthorizedAccessConfig configures access for un authorized
		// users
		unauthorizedAccessConfig?: [...{
			// IPFilters defines filter for src ip address enterprise only
			ip_filters?: {
				allow_list?: [...string]
				deny_list?: [...string]
			}

			// Paths src request paths
			src_paths?: [...string]

			// URLs defines url_prefix for dst routing
			url_prefix?: [...string]
		}]

		// UseStrictSecurity enables strict security mode for component it
		// restricts disk writes access uses non-root user out of the box
		// drops not needed security permissions
		useStrictSecurity?: bool

		// UserNamespaceSelector Namespaces to be selected for VMAuth
		// discovery. Works in combination with Selector.
		// NamespaceSelector nil - only objects at VMAuth namespace.
		// Selector nil - only objects at NamespaceSelector namespaces.
		// If both nil - behaviour controlled by selectAllByDefault
		userNamespaceSelector?: {
			// matchExpressions is a list of label selector requirements. The
			// requirements are ANDed.
			matchExpressions?: [...{
				// key is the label key that the selector applies to.
				key!: string

				// operator represents a key's relationship to a set of values.
				// Valid operators are In, NotIn, Exists and DoesNotExist.
				operator!: string

				// values is an array of string values. If the operator is In or
				// NotIn, the values array must be non-empty. If the operator is
				// Exists or DoesNotExist, the values array must be empty. This
				// array is replaced during a strategic merge patch.
				values?: [...string]
			}]

			// matchLabels is a map of {key,value} pairs. A single {key,value}
			// in the matchLabels map is equivalent to an element of
			// matchExpressions, whose key field is "key", the operator is
			// "In", and the values array contains only "value". The
			// requirements are ANDed.
			matchLabels?: [string]: string
		}

		// UserSelector defines VMUser to be selected for config file
		// generation. Works in combination with NamespaceSelector.
		// NamespaceSelector nil - only objects at VMAuth namespace. If
		// both nil - behaviour controlled by selectAllByDefault
		userSelector?: {
			// matchExpressions is a list of label selector requirements. The
			// requirements are ANDed.
			matchExpressions?: [...{
				// key is the label key that the selector applies to.
				key!: string

				// operator represents a key's relationship to a set of values.
				// Valid operators are In, NotIn, Exists and DoesNotExist.
				operator!: string

				// values is an array of string values. If the operator is In or
				// NotIn, the values array must be non-empty. If the operator is
				// Exists or DoesNotExist, the values array must be empty. This
				// array is replaced during a strategic merge patch.
				values?: [...string]
			}]

			// matchLabels is a map of {key,value} pairs. A single {key,value}
			// in the matchLabels map is equivalent to an element of
			// matchExpressions, whose key field is "key", the operator is
			// "In", and the values array contains only "value". The
			// requirements are ANDed.
			matchLabels?: [string]: string
		}

		// VolumeMounts allows configuration of additional VolumeMounts on
		// the output Deployment definition. VolumeMounts specified will
		// be appended to other VolumeMounts in the VMAuth container,
		// that are generated as a result of StorageSpec objects.
		volumeMounts?: [...{
			// Path within the container at which the volume should be
			// mounted. Must not contain ':'.
			mountPath!: string

			// mountPropagation determines how mounts are propagated from the
			// host to container and the other way around. When not set,
			// MountPropagationNone is used. This field is beta in 1.10.
			mountPropagation?: string

			// This must match the Name of a Volume.
			name!: string

			// Mounted read-only if true, read-write otherwise (false or
			// unspecified). Defaults to false.
			readOnly?: bool

			// Path within the volume from which the container's volume should
			// be mounted. Defaults to "" (volume's root).
			subPath?: string

			// Expanded path within the volume from which the container's
			// volume should be mounted. Behaves similarly to SubPath but
			// environment variable references $(VAR_NAME) are expanded using
			// the container's environment. Defaults to "" (volume's root).
			// SubPathExpr and SubPath are mutually exclusive.
			subPathExpr?: string
		}]

		// Volumes allows configuration of additional volumes on the
		// output deploy definition. Volumes specified will be appended
		// to other volumes that are generated as a result of StorageSpec
		// objects.
		volumes?: [...{
			name!: _
			...
		}]
	}

	// VMAuthStatus defines the observed state of VMAuth
	status?: {}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?: {
			...
		}
	}
	apiVersion: "operator.victoriametrics.com/v1beta1"
	kind:       "VMAuth"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
