package v1beta1

#VMSingle: {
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

	// VMSingleSpec defines the desired state of VMSingle
	spec?: {
		// Affinity If specified, the pod's scheduling constraints.
		affinity?: {
			...
		}

		// ConfigMaps is a list of ConfigMaps in the same namespace as the
		// VMSingle object, which shall be mounted into the VMSingle
		// Pods.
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

		// ExtraArgs that will be passed to VMSingle pod for example
		// remoteWrite.tmpDataPath: /tmp
		extraArgs?: [string]: string

		// ExtraEnvs that will be added to VMSingle pod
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

		// Image - docker image settings for VMSingle if no specified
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

		// InsertPorts - additional listen ports for data ingestion.
		insertPorts?: {
			// GraphitePort listen port
			graphitePort?: string

			// InfluxPort listen port
			influxPort?: string

			// OpenTSDBHTTPPort for http connections.
			openTSDBHTTPPort?: string

			// OpenTSDBPort for tcp and udp listen
			openTSDBPort?: string
		}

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

		// LogFormat for VMSingle to be configured with.
		logFormat?: "default" | "json"

		// LogLevel for victoria metrics single to be configured with.
		logLevel?: "INFO" | "WARN" | "ERROR" | "FATAL" | "PANIC"

		// NodeSelector Define which Nodes the Pods are scheduled on.
		nodeSelector?: [string]: string

		// PodMetadata configures Labels and Annotations which are
		// propagated to the VMSingle pods.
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

		// RemovePvcAfterDelete - if true, controller adds ownership to
		// pvc and after VMSingle objest deletion - pvc will be garbage
		// collected by controller manager
		removePvcAfterDelete?: bool

		// ReplicaCount is the expected size of the VMSingle it can be 0
		// or 1 if you need more - use vm cluster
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

		// RetentionPeriod for the stored metrics Note VictoriaMetrics has
		// data/ and indexdb/ folders metrics from data/ removed
		// eventually as soon as partition leaves retention period
		// reverse index data at indexdb rotates once at the half of
		// configured retention period
		// https://docs.victoriametrics.com/Single-server-VictoriaMetrics.html#retention
		retentionPeriod!: string

		// RuntimeClassName - defines runtime class for kubernetes pod.
		// https://kubernetes.io/docs/concepts/containers/runtime-class/
		runtimeClassName?: string

		// SchedulerName - defines kubernetes scheduler name
		schedulerName?: string

		// Secrets is a list of Secrets in the same namespace as the
		// VMSingle object, which shall be mounted into the VMSingle
		// Pods.
		secrets?: [...string]

		// SecurityContext holds pod-level security attributes and common
		// container settings. This defaults to the default
		// PodSecurityContext.
		securityContext?: {
			...
		}

		// ServiceAccountName is the name of the ServiceAccount to use to
		// run the VMSingle Pods.
		serviceAccountName?: string

		// ServiceScrapeSpec that will be added to vmsingle
		// VMServiceScrape spec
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

		// Storage is the definition of how storage will be used by the
		// VMSingle by default it`s empty dir
		storage?: {
			// accessModes contains the desired access modes the volume should
			// have. More info:
			// https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes-1
			accessModes?: [...string]

			// dataSource field can be used to specify either: * An existing
			// VolumeSnapshot object (snapshot.storage.k8s.io/VolumeSnapshot)
			// * An existing PVC (PersistentVolumeClaim) If the provisioner
			// or an external controller can support the specified data
			// source, it will create a new volume based on the contents of
			// the specified data source. If the AnyVolumeDataSource feature
			// gate is enabled, this field will always have the same contents
			// as the DataSourceRef field.
			dataSource?: {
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

			// dataSourceRef specifies the object from which to populate the
			// volume with data, if a non-empty volume is desired. This may
			// be any local object from a non-empty API group (non core
			// object) or a PersistentVolumeClaim object. When this field is
			// specified, volume binding will only succeed if the type of the
			// specified object matches some installed volume populator or
			// dynamic provisioner. This field will replace the functionality
			// of the DataSource field and as such if both fields are
			// non-empty, they must have the same value. For backwards
			// compatibility, both fields (DataSource and DataSourceRef) will
			// be set to the same value automatically if one of them is empty
			// and the other is non-empty. There are two important
			// differences between DataSource and DataSourceRef: * While
			// DataSource only allows two specific types of objects,
			// DataSourceRef allows any non-core object, as well as
			// PersistentVolumeClaim objects. * While DataSource ignores
			// disallowed values (dropping them), DataSourceRef preserves all
			// values, and generates an error if a disallowed value is
			// specified. (Beta) Using this field requires the
			// AnyVolumeDataSource feature gate to be enabled.
			dataSourceRef?: {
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

			// resources represents the minimum resources the volume should
			// have. If RecoverVolumeExpansionFailure feature is enabled
			// users are allowed to specify resource requirements that are
			// lower than previous value but must still be higher than
			// capacity recorded in the status field of the claim. More info:
			// https://kubernetes.io/docs/concepts/storage/persistent-volumes#resources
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

			// selector is a label query over volumes to consider for binding.
			selector?: {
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

			// storageClassName is the name of the StorageClass required by
			// the claim. More info:
			// https://kubernetes.io/docs/concepts/storage/persistent-volumes#class-1
			storageClassName?: string

			// volumeMode defines what type of volume is required by the
			// claim. Value of Filesystem is implied when not included in
			// claim spec.
			volumeMode?: string

			// volumeName is the binding reference to the PersistentVolume
			// backing this claim.
			volumeName?: string
		}

		// StorageDataPath disables spec.storage option and overrides arg
		// for victoria-metrics binary --storageDataPath, its users
		// responsibility to mount proper device into given path.
		storageDataPath?: string

		// StorageMeta defines annotations and labels attached to PVC for
		// given vmsingle CR
		storageMetadata?: {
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

		// StreamAggrConfig defines stream aggregation configuration for
		// VMSingle
		streamAggrConfig?: {
			// Allows setting different de-duplication intervals per each
			// configured remote storage
			dedupInterval?: string

			// Allow drop all the input samples after the aggregation
			dropInput?: bool

			// Allows writing both raw and aggregate data
			keepInput?: bool

			// Stream aggregation rules
			rules!: [...{
				// By is an optional list of labels for grouping input series.
				// See also Without.
				// If neither By nor Without are set, then the Outputs are
				// calculated individually per each input time series.
				by?: [...string]

				// InputRelabelConfigs is an optional relabeling rules, which are
				// applied on the input before aggregation.
				input_relabel_configs?: [...{
					// Action to perform based on regex matching. Default is 'replace'
					action?: string

					// If represents metricsQL match expression (or list of
					// expressions): '{__name__=~"foo_.*"}'
					if?: null | bool | number | string | [...] | {
						...
					}

					// Labels is used together with Match for `action: graphite`
					labels?: [string]: string

					// Match is used together with Labels for `action: graphite`
					match?: string

					// Modulus to take of the hash of the source label values.
					modulus?: int64 & int

					// Regular expression against which the extracted value is
					// matched. Default is '(.*)'
					regex?: string

					// Replacement value against which a regex replace is performed if
					// the regular expression matches. Regex capture groups are
					// available. Default is '$1'
					replacement?: string

					// Separator placed between concatenated source label values.
					// default is ';'.
					separator?: string

					// UnderScoreSourceLabels - additional form of source labels
					// source_labels for compatibility with original relabel config.
					// if set both sourceLabels and source_labels, sourceLabels has
					// priority. for details
					// https://github.com/VictoriaMetrics/operator/issues/131
					source_labels?: [...string]

					// The source labels select values from existing labels. Their
					// content is concatenated using the configured separator and
					// matched against the configured regular expression for the
					// replace, keep, and drop actions.
					sourceLabels?: [...string]

					// UnderScoreTargetLabel - additional form of target label -
					// target_label for compatibility with original relabel config.
					// if set both targetLabel and target_label, targetLabel has
					// priority. for details
					// https://github.com/VictoriaMetrics/operator/issues/131
					target_label?: string

					// Label to which the resulting value is written in a replace
					// action. It is mandatory for replace actions. Regex capture
					// groups are available.
					targetLabel?: string
				}]

				// Interval is the interval between aggregations.
				interval!: string

				// Match is a label selector (or list of label selectors) for
				// filtering time series for the given selector.
				// If the match isn't set, then all the input time series are
				// processed.
				match?: null | bool | number | string | [...] | {
					...
				}

				// OutputRelabelConfigs is an optional relabeling rules, which are
				// applied on the aggregated output before being sent to remote
				// storage.
				output_relabel_configs?: [...{
					// Action to perform based on regex matching. Default is 'replace'
					action?: string

					// If represents metricsQL match expression (or list of
					// expressions): '{__name__=~"foo_.*"}'
					if?: null | bool | number | string | [...] | {
						...
					}

					// Labels is used together with Match for `action: graphite`
					labels?: [string]: string

					// Match is used together with Labels for `action: graphite`
					match?: string

					// Modulus to take of the hash of the source label values.
					modulus?: int64 & int

					// Regular expression against which the extracted value is
					// matched. Default is '(.*)'
					regex?: string

					// Replacement value against which a regex replace is performed if
					// the regular expression matches. Regex capture groups are
					// available. Default is '$1'
					replacement?: string

					// Separator placed between concatenated source label values.
					// default is ';'.
					separator?: string

					// UnderScoreSourceLabels - additional form of source labels
					// source_labels for compatibility with original relabel config.
					// if set both sourceLabels and source_labels, sourceLabels has
					// priority. for details
					// https://github.com/VictoriaMetrics/operator/issues/131
					source_labels?: [...string]

					// The source labels select values from existing labels. Their
					// content is concatenated using the configured separator and
					// matched against the configured regular expression for the
					// replace, keep, and drop actions.
					sourceLabels?: [...string]

					// UnderScoreTargetLabel - additional form of target label -
					// target_label for compatibility with original relabel config.
					// if set both targetLabel and target_label, targetLabel has
					// priority. for details
					// https://github.com/VictoriaMetrics/operator/issues/131
					target_label?: string

					// Label to which the resulting value is written in a replace
					// action. It is mandatory for replace actions. Regex capture
					// groups are available.
					targetLabel?: string
				}]

				// Outputs is a list of output aggregate functions to produce.
				// The following names are allowed:
				// - total - aggregates input counters - increase - counts the
				// increase over input counters - count_series - counts the input
				// series - count_samples - counts the input samples -
				// sum_samples - sums the input samples - last - the last biggest
				// sample value - min - the minimum sample value - max - the
				// maximum sample value - avg - the average value across all the
				// samples - stddev - standard deviation across all the samples -
				// stdvar - standard variance across all the samples -
				// histogram_bucket - creates VictoriaMetrics histogram for input
				// samples - quantiles(phi1, ..., phiN) - quantiles' estimation
				// for phi in the range [0..1]
				// The output time series will have the following names:
				// input_name:aggr_<interval>_<output>
				outputs!: [...string]

				// StalenessInterval defines an interval after which the series
				// state will be reset if no samples have been sent during it.
				staleness_interval?: string

				// Without is an optional list of labels, which must be excluded
				// when grouping input series.
				// See also By.
				// If neither By nor Without are set, then the Outputs are
				// calculated individually per each input time series.
				without?: [...string]
			}]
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

		// UseStrictSecurity enables strict security mode for component it
		// restricts disk writes access uses non-root user out of the box
		// drops not needed security permissions
		useStrictSecurity?: bool

		// VMBackup configuration for backup
		vmBackup?: {
			// AcceptEULA accepts enterprise feature usage, must be set to
			// true. otherwise backupmanager cannot be added to
			// single/cluster version. https://victoriametrics.com/legal/esa/
			acceptEULA?: bool

			// Defines number of concurrent workers. Higher concurrency may
			// reduce backup duration (default 10)
			concurrency?: int32 & int

			// CredentialsSecret is secret in the same namespace for access to
			// remote storage The secret is mounted into /etc/vm/creds.
			credentialsSecret?: {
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

			// Custom S3 endpoint for use with S3-compatible storages (e.g.
			// MinIO). S3 is used if not set
			customS3Endpoint?: string

			// Defines destination for backup
			destination?: string

			// DestinationDisableSuffixAdd - disables suffix adding for
			// cluster version backups each vmstorage backup must have unique
			// backup folder so operator adds POD_NAME as suffix for backup
			// destination folder.
			destinationDisableSuffixAdd?: bool

			// Defines if daily backups disabled (default false)
			disableDaily?: bool

			// Defines if hourly backups disabled (default false)
			disableHourly?: bool

			// Defines if monthly backups disabled (default false)
			disableMonthly?: bool

			// Defines if weekly backups disabled (default false)
			disableWeekly?: bool

			// extra args like maxBytesPerSecond default 0
			extraArgs?: [string]: string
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

				// Source for the environment variable's value. Cannot be used if
				// value is not empty.
				valueFrom?: {
					// Selects a key of a ConfigMap.
					configMapKeyRef?: {
						// The key to select.
						key!: string

						// Name of the referent. More info:
						// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
						// TODO: Add other useful fields. apiVersion, kind, uid?
						name?: string

						// Specify whether the ConfigMap or its key must be defined
						optional?: bool
					}

					// Selects a field of the pod: supports metadata.name,
					// metadata.namespace, `metadata.labels['<KEY>']`,
					// `metadata.annotations['<KEY>']`, spec.nodeName,
					// spec.serviceAccountName, status.hostIP, status.podIP,
					// status.podIPs.
					fieldRef?: {
						// Version of the schema the FieldPath is written in terms of,
						// defaults to "v1".
						apiVersion?: string

						// Path of the field to select in the specified API version.
						fieldPath!: string
					}

					// Selects a resource of the container: only resources limits and
					// requests (limits.cpu, limits.memory, limits.ephemeral-storage,
					// requests.cpu, requests.memory and requests.ephemeral-storage)
					// are currently supported.
					resourceFieldRef?: {
						// Container name: required for volumes, optional for env vars
						containerName?: string

						// Specifies the output format of the exposed resources, defaults
						// to "1"
						divisor?: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")

						// Required: resource to select
						resource!: string
					}

					// Selects a key of a secret in the pod's namespace
					secretKeyRef?: {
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
			}]

			// Image - docker image settings for VMBackuper
			image?: {
				// PullPolicy describes how to pull docker image
				pullPolicy?: string

				// Repository contains name of docker image + it's repository if
				// needed
				repository?: string

				// Tag contains desired docker image version
				tag?: string
			}

			// LogFormat for VMSelect to be configured with. default or json
			logFormat?: "default" | "json"

			// LogLevel for VMSelect to be configured with.
			logLevel?: "INFO" | "WARN" | "ERROR" | "FATAL" | "PANIC"

			// Port for health check connections
			port?: string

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

			// Restore Allows to enable restore options for pod Read more:
			// https://docs.victoriametrics.com/vmbackupmanager.html#restore-commands
			restore?: {
				// OnStart defines configuration for restore on pod start
				onStart?: {
					// Enabled defines if restore on start enabled
					enabled?: bool
				}
			}

			// SnapshotCreateURL overwrites url for snapshot create
			snapshotCreateURL?: string

			// SnapShotDeleteURL overwrites url for snapshot delete
			snapshotDeleteURL?: string

			// VolumeMounts allows configuration of additional VolumeMounts on
			// the output Deployment definition. VolumeMounts specified will
			// be appended to other VolumeMounts in the vmbackupmanager
			// container, that are generated as a result of StorageSpec
			// objects.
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
		}

		// VolumeMounts allows configuration of additional VolumeMounts on
		// the output Deployment definition. VolumeMounts specified will
		// be appended to other VolumeMounts in the VMSingle container,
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

	// VMSingleStatus defines the observed state of VMSingle
	status?: {
		// AvailableReplicas Total number of available pods (ready for at
		// least minReadySeconds) targeted by this VMSingle.
		availableReplicas!: int32 & int
		reason?:            string

		// ReplicaCount Total number of non-terminated pods targeted by
		// this VMSingle.
		replicas!:     int32 & int
		singleStatus!: string

		// UnavailableReplicas Total number of unavailable pods targeted
		// by this VMSingle.
		unavailableReplicas!: int32 & int

		// UpdatedReplicas Total number of non-terminated pods targeted by
		// this VMSingle.
		updatedReplicas!: int32 & int
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?: {
			...
		}
	}
	apiVersion: "operator.victoriametrics.com/v1beta1"
	kind:       "VMSingle"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
