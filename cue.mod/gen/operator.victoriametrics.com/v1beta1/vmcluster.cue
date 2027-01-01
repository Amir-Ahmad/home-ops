package v1beta1

import "time"

#VMCluster: {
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

	// VMClusterSpec defines the desired state of VMCluster
	spec!: {
		// ParsingError contents error with context if operator was failed
		// to parse json object from kubernetes api server
		"-"?: string

		// ClusterVersion defines default images tag for all components.
		// it can be overwritten with component specific image.tag value.
		clusterVersion?: string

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

		// PodSecurityPolicyName - defines name for podSecurityPolicy in
		// case of empty value, prefixedName will be used.
		podSecurityPolicyName?: string

		// ReplicationFactor defines how many copies of data make among
		// distinct storage nodes
		replicationFactor?: int32 & int

		// RetentionPeriod for the stored metrics Note VictoriaMetrics has
		// data/ and indexdb/ folders metrics from data/ removed
		// eventually as soon as partition leaves retention period
		// reverse index data at indexdb rotates once at the half of
		// configured retention period
		// https://docs.victoriametrics.com/Single-server-VictoriaMetrics.html#retention
		retentionPeriod!: string

		// ServiceAccountName is the name of the ServiceAccount to use to
		// run the VMSelect, VMStorage and VMInsert Pods.
		serviceAccountName?: string

		// UseStrictSecurity enables strict security mode for component it
		// restricts disk writes access uses non-root user out of the box
		// drops not needed security permissions
		useStrictSecurity?: bool
		vminsert?: {
			// Affinity If specified, the pod's scheduling constraints.
			affinity?: {
				...
			}

			// ClusterNativePort for multi-level cluster setup. More details:
			// https://docs.victoriametrics.com/Cluster-VictoriaMetrics.html#multi-level-cluster-setup
			clusterNativeListenPort?: string

			// ConfigMaps is a list of ConfigMaps in the same namespace as the
			// VMSelect object, which shall be mounted into the VMSelect
			// Pods. The ConfigMaps are mounted into
			// /etc/vm/configs/<configmap-name>.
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
			extraArgs?: [string]: string

			// ExtraEnvs that will be added to VMSelect pod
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

			// HostNetwork controls whether the pod may use the node network
			// namespace
			hostNetwork?: bool

			// HPA defines kubernetes PodAutoScaling configuration version 2.
			hpa?: {
				...
			}

			// Image - docker image settings for VMInsert
			image?: {
				// PullPolicy describes how to pull docker image
				pullPolicy?: string

				// Repository contains name of docker image + it's repository if
				// needed
				repository?: string

				// Tag contains desired docker image version
				tag?: string
			}

			// InitContainers allows adding initContainers to the pod
			// definition. Those can be used to e.g. fetch secrets for
			// injection into the VMSelect configuration from external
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

			// LivenessProbe that will be added CRD pod
			livenessProbe?: {
				...
			}

			// LogFormat for VMSelect to be configured with. default or json
			logFormat?: "default" | "json"

			// LogLevel for VMSelect to be configured with.
			logLevel?: "INFO" | "WARN" | "ERROR" | "FATAL" | "PANIC"

			// Name is deprecated and will be removed at 0.22.0 release
			name?: string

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
			// propagated to the VMSelect pods.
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

			// Port listen port
			port?: string

			// Priority class assigned to the Pods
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

			// ReplicaCount is the expected size of the VMInsert cluster. The
			// controller will eventually make the size of the running
			// cluster equal to the expected size.
			replicaCount!: int32 & int

			// Resources container resource request and limits,
			// https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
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

			// RollingUpdate - overrides deployment update params.
			rollingUpdate?: {
				// The maximum number of pods that can be scheduled above the
				// desired number of pods. Value can be an absolute number (ex:
				// 5) or a percentage of desired pods (ex: 10%). This can not be
				// 0 if MaxUnavailable is 0. Absolute number is calculated from
				// percentage by rounding up. Defaults to 25%. Example: when this
				// is set to 30%, the new ReplicaSet can be scaled up immediately
				// when the rolling update starts, such that the total number of
				// old and new pods do not exceed 130% of desired pods. Once old
				// pods have been killed, new ReplicaSet can be scaled up
				// further, ensuring that total number of pods running at any
				// time during the update is at most 130% of desired pods.
				maxSurge?: matchN(>=1, [int, string]) & (int | string)

				// The maximum number of pods that can be unavailable during the
				// update. Value can be an absolute number (ex: 5) or a
				// percentage of desired pods (ex: 10%). Absolute number is
				// calculated from percentage by rounding down. This can not be 0
				// if MaxSurge is 0. Defaults to 25%. Example: when this is set
				// to 30%, the old ReplicaSet can be scaled down to 70% of
				// desired pods immediately when the rolling update starts. Once
				// new pods are ready, old ReplicaSet can be scaled down further,
				// followed by scaling up the new ReplicaSet, ensuring that the
				// total number of pods available at all times during the update
				// is at least 70% of desired pods.
				maxUnavailable?: matchN(>=1, [int, string]) & (int | string)
			}

			// RuntimeClassName - defines runtime class for kubernetes pod.
			// https://kubernetes.io/docs/concepts/containers/runtime-class/
			runtimeClassName?: string

			// SchedulerName - defines kubernetes scheduler name
			schedulerName?: string

			// Secrets is a list of Secrets in the same namespace as the
			// VMSelect object, which shall be mounted into the VMSelect
			// Pods. The Secrets are mounted into
			// /etc/vm/secrets/<secret-name>.
			secrets?: [...string]

			// SecurityContext holds pod-level security attributes and common
			// container settings. This defaults to the default
			// PodSecurityContext.
			securityContext?: {
				...
			}

			// ServiceScrapeSpec that will be added to vminsert
			// VMServiceScrape spec
			serviceScrapeSpec?: {
				endpoints!: _
				...
			}

			// ServiceSpec that will be added to vminsert service spec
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

			// UpdateStrategy - overrides default update strategy.
			updateStrategy?: "Recreate" | "RollingUpdate"

			// VolumeMounts allows configuration of additional VolumeMounts on
			// the output Deployment definition. VolumeMounts specified will
			// be appended to other VolumeMounts in the VMSelect container,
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
			// output Deployment definition. Volumes specified will be
			// appended to other volumes that are generated as a result of
			// StorageSpec objects.
			volumes?: [...{
				name!: _
				...
			}]
		}
		vmselect?: {
			// Affinity If specified, the pod's scheduling constraints.
			affinity?: {
				...
			}

			// CacheMountPath allows to add cache persistent for VMSelect,
			// will use "/cache" as default if not specified.
			cacheMountPath?: string

			// ClaimTemplates allows adding additional VolumeClaimTemplates
			// for StatefulSet
			claimTemplates?: [...{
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

				// Standard object's metadata. More info:
				// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
				metadata?: {
					...
				}

				// spec defines the desired characteristics of a volume requested
				// by a pod author. More info:
				// https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
				spec?: {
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

				// status represents the current information/status of a
				// persistent volume claim. Read-only. More info:
				// https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
				status?: {
					// accessModes contains the actual access modes the volume backing
					// the PVC has. More info:
					// https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes-1
					accessModes?: [...string]

					// allocatedResources is the storage resource within
					// AllocatedResources tracks the capacity allocated to a PVC. It
					// may be larger than the actual capacity when a volume expansion
					// operation is requested. For storage quota, the larger value
					// from allocatedResources and PVC.spec.resources is used. If
					// allocatedResources is not set, PVC.spec.resources alone is
					// used for quota calculation. If a volume expansion capacity
					// request is lowered, allocatedResources is only lowered if
					// there are no expansion operations in progress and if the
					// actual volume capacity is equal or lower than the requested
					// capacity. This is an alpha field and requires enabling
					// RecoverVolumeExpansionFailure feature.
					allocatedResources?: [string]: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")

					// capacity represents the actual resources of the underlying
					// volume.
					capacity?: [string]: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")

					// conditions is the current Condition of persistent volume claim.
					// If underlying persistent volume is being resized then the
					// Condition will be set to 'ResizeStarted'.
					conditions?: [...{
						// lastProbeTime is the time we probed the condition.
						lastProbeTime?: time.Time

						// lastTransitionTime is the time the condition transitioned from
						// one status to another.
						lastTransitionTime?: time.Time

						// message is the human-readable message indicating details about
						// last transition.
						message?: string

						// reason is a unique, this should be a short, machine
						// understandable string that gives the reason for condition's
						// last transition. If it reports "ResizeStarted" that means the
						// underlying persistent volume is being resized.
						reason?: string
						status!: string

						// PersistentVolumeClaimConditionType is a valid value of
						// PersistentVolumeClaimCondition.Type
						type!: string
					}]

					// phase represents the current phase of PersistentVolumeClaim.
					phase?: string

					// resizeStatus stores status of resize operation. ResizeStatus is
					// not set by default but when expansion is complete resizeStatus
					// is set to empty string by resize controller or kubelet. This
					// is an alpha field and requires enabling
					// RecoverVolumeExpansionFailure feature.
					resizeStatus?: string
				}
			}]

			// ClusterNativePort for multi-level cluster setup. More details:
			// https://docs.victoriametrics.com/Cluster-VictoriaMetrics.html#multi-level-cluster-setup
			clusterNativeListenPort?: string

			// ConfigMaps is a list of ConfigMaps in the same namespace as the
			// VMSelect object, which shall be mounted into the VMSelect
			// Pods. The ConfigMaps are mounted into
			// /etc/vm/configs/<configmap-name>.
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
			extraArgs?: [string]: string

			// ExtraEnvs that will be added to VMSelect pod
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

			// HostNetwork controls whether the pod may use the node network
			// namespace
			hostNetwork?: bool

			// Configures horizontal pod autoscaling. Note, enabling this
			// option disables vmselect to vmselect communication. In most
			// cases it's not an issue.
			hpa?: {
				...
			}

			// Image - docker image settings for VMSelect
			image?: {
				// PullPolicy describes how to pull docker image
				pullPolicy?: string

				// Repository contains name of docker image + it's repository if
				// needed
				repository?: string

				// Tag contains desired docker image version
				tag?: string
			}

			// InitContainers allows adding initContainers to the pod
			// definition. Those can be used to e.g. fetch secrets for
			// injection into the VMSelect configuration from external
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

			// LivenessProbe that will be added CRD pod
			livenessProbe?: {
				...
			}

			// LogFormat for VMSelect to be configured with. default or json
			logFormat?: "default" | "json"

			// LogLevel for VMSelect to be configured with.
			logLevel?: "INFO" | "WARN" | "ERROR" | "FATAL" | "PANIC"

			// Name is deprecated and will be removed at 0.22.0 release
			name?: string

			// NodeSelector Define which Nodes the Pods are scheduled on.
			nodeSelector?: [string]: string

			// Storage - add persistent volume for cacheMounthPath its useful
			// for persistent cache use storage instead of persistentVolume.
			persistentVolume?: {
				// Deprecated: subPath usage will be disabled by default in a
				// future release, this option will become unnecessary.
				// DisableMountSubPath allows to remove any subPath usage in
				// volume mounts.
				disableMountSubPath?: bool

				// EmptyDirVolumeSource to be used by the Prometheus StatefulSets.
				// If specified, used in place of any volumeClaimTemplate. More
				// info:
				// https://kubernetes.io/docs/concepts/storage/volumes/#emptydir
				emptyDir?: {
					// medium represents what type of storage medium should back this
					// directory. The default is "" which means to use the node's
					// default medium. Must be an empty string (default) or Memory.
					// More info:
					// https://kubernetes.io/docs/concepts/storage/volumes#emptydir
					medium?: string

					// sizeLimit is the total amount of local storage required for
					// this EmptyDir volume. The size limit is also applicable for
					// memory medium. The maximum usage on memory medium EmptyDir
					// would be the minimum value between the SizeLimit specified
					// here and the sum of memory limits of all containers in a pod.
					// The default is nil which means that the limit is undefined.
					// More info:
					// http://kubernetes.io/docs/user-guide/volumes#emptydir
					sizeLimit?: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")
				}

				// A PVC spec to be used by the VMAlertManager StatefulSets.
				volumeClaimTemplate?: {
					...
				}
			}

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
			// propagated to the VMSelect pods.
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

			// Port listen port
			port?: string

			// Priority class assigned to the Pods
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

			// ReplicaCount is the expected size of the VMSelect cluster. The
			// controller will eventually make the size of the running
			// cluster equal to the expected size.
			replicaCount!: int32 & int

			// Resources container resource request and limits,
			// https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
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

			// RollingUpdateStrategy defines strategy for application updates
			// Default is OnDelete, in this case operator handles update
			// process Can be changed for RollingUpdate
			rollingUpdateStrategy?: string

			// RuntimeClassName - defines runtime class for kubernetes pod.
			// https://kubernetes.io/docs/concepts/containers/runtime-class/
			runtimeClassName?: string

			// SchedulerName - defines kubernetes scheduler name
			schedulerName?: string

			// Secrets is a list of Secrets in the same namespace as the
			// VMSelect object, which shall be mounted into the VMSelect
			// Pods. The Secrets are mounted into
			// /etc/vm/secrets/<secret-name>.
			secrets?: [...string]

			// SecurityContext holds pod-level security attributes and common
			// container settings. This defaults to the default
			// PodSecurityContext.
			securityContext?: {
				...
			}

			// ServiceScrapeSpec that will be added to vmselect
			// VMServiceScrape spec
			serviceScrapeSpec?: {
				endpoints!: _
				...
			}

			// ServiceSpec that will be added to vmselect service spec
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

			// StorageSpec - add persistent volume claim for cacheMountPath
			// its needed for persistent cache
			storage?: {
				// Deprecated: subPath usage will be disabled by default in a
				// future release, this option will become unnecessary.
				// DisableMountSubPath allows to remove any subPath usage in
				// volume mounts.
				disableMountSubPath?: bool

				// EmptyDirVolumeSource to be used by the Prometheus StatefulSets.
				// If specified, used in place of any volumeClaimTemplate. More
				// info:
				// https://kubernetes.io/docs/concepts/storage/volumes/#emptydir
				emptyDir?: {
					// medium represents what type of storage medium should back this
					// directory. The default is "" which means to use the node's
					// default medium. Must be an empty string (default) or Memory.
					// More info:
					// https://kubernetes.io/docs/concepts/storage/volumes#emptydir
					medium?: string

					// sizeLimit is the total amount of local storage required for
					// this EmptyDir volume. The size limit is also applicable for
					// memory medium. The maximum usage on memory medium EmptyDir
					// would be the minimum value between the SizeLimit specified
					// here and the sum of memory limits of all containers in a pod.
					// The default is nil which means that the limit is undefined.
					// More info:
					// http://kubernetes.io/docs/user-guide/volumes#emptydir
					sizeLimit?: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")
				}

				// A PVC spec to be used by the VMAlertManager StatefulSets.
				volumeClaimTemplate?: {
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

					// EmbeddedMetadata contains metadata relevant to an
					// EmbeddedResource.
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

					// Spec defines the desired characteristics of a volume requested
					// by a pod author. More info:
					// https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
					spec?: {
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

					// Status represents the current information/status of a
					// persistent volume claim. Read-only. More info:
					// https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
					status?: {
						// accessModes contains the actual access modes the volume backing
						// the PVC has. More info:
						// https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes-1
						accessModes?: [...string]

						// allocatedResources is the storage resource within
						// AllocatedResources tracks the capacity allocated to a PVC. It
						// may be larger than the actual capacity when a volume expansion
						// operation is requested. For storage quota, the larger value
						// from allocatedResources and PVC.spec.resources is used. If
						// allocatedResources is not set, PVC.spec.resources alone is
						// used for quota calculation. If a volume expansion capacity
						// request is lowered, allocatedResources is only lowered if
						// there are no expansion operations in progress and if the
						// actual volume capacity is equal or lower than the requested
						// capacity. This is an alpha field and requires enabling
						// RecoverVolumeExpansionFailure feature.
						allocatedResources?: [string]: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")

						// capacity represents the actual resources of the underlying
						// volume.
						capacity?: [string]: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")

						// conditions is the current Condition of persistent volume claim.
						// If underlying persistent volume is being resized then the
						// Condition will be set to 'ResizeStarted'.
						conditions?: [...{
							// lastProbeTime is the time we probed the condition.
							lastProbeTime?: time.Time

							// lastTransitionTime is the time the condition transitioned from
							// one status to another.
							lastTransitionTime?: time.Time

							// message is the human-readable message indicating details about
							// last transition.
							message?: string

							// reason is a unique, this should be a short, machine
							// understandable string that gives the reason for condition's
							// last transition. If it reports "ResizeStarted" that means the
							// underlying persistent volume is being resized.
							reason?: string
							status!: string

							// PersistentVolumeClaimConditionType is a valid value of
							// PersistentVolumeClaimCondition.Type
							type!: string
						}]

						// phase represents the current phase of PersistentVolumeClaim.
						phase?: string

						// resizeStatus stores status of resize operation. ResizeStatus is
						// not set by default but when expansion is complete resizeStatus
						// is set to empty string by resize controller or kubelet. This
						// is an alpha field and requires enabling
						// RecoverVolumeExpansionFailure feature.
						resizeStatus?: string
					}
				}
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

			// VolumeMounts allows configuration of additional VolumeMounts on
			// the output Deployment definition. VolumeMounts specified will
			// be appended to other VolumeMounts in the VMSelect container,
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
			// output Deployment definition. Volumes specified will be
			// appended to other volumes that are generated as a result of
			// StorageSpec objects.
			volumes?: [...{
				name!: _
				...
			}]
		}
		vmstorage?: {
			// Affinity If specified, the pod's scheduling constraints.
			affinity?: {
				...
			}

			// ClaimTemplates allows adding additional VolumeClaimTemplates
			// for StatefulSet
			claimTemplates?: [...{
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

				// Standard object's metadata. More info:
				// https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
				metadata?: {
					...
				}

				// spec defines the desired characteristics of a volume requested
				// by a pod author. More info:
				// https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
				spec?: {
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

				// status represents the current information/status of a
				// persistent volume claim. Read-only. More info:
				// https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistentvolumeclaims
				status?: {
					// accessModes contains the actual access modes the volume backing
					// the PVC has. More info:
					// https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes-1
					accessModes?: [...string]

					// allocatedResources is the storage resource within
					// AllocatedResources tracks the capacity allocated to a PVC. It
					// may be larger than the actual capacity when a volume expansion
					// operation is requested. For storage quota, the larger value
					// from allocatedResources and PVC.spec.resources is used. If
					// allocatedResources is not set, PVC.spec.resources alone is
					// used for quota calculation. If a volume expansion capacity
					// request is lowered, allocatedResources is only lowered if
					// there are no expansion operations in progress and if the
					// actual volume capacity is equal or lower than the requested
					// capacity. This is an alpha field and requires enabling
					// RecoverVolumeExpansionFailure feature.
					allocatedResources?: [string]: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")

					// capacity represents the actual resources of the underlying
					// volume.
					capacity?: [string]: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")

					// conditions is the current Condition of persistent volume claim.
					// If underlying persistent volume is being resized then the
					// Condition will be set to 'ResizeStarted'.
					conditions?: [...{
						// lastProbeTime is the time we probed the condition.
						lastProbeTime?: time.Time

						// lastTransitionTime is the time the condition transitioned from
						// one status to another.
						lastTransitionTime?: time.Time

						// message is the human-readable message indicating details about
						// last transition.
						message?: string

						// reason is a unique, this should be a short, machine
						// understandable string that gives the reason for condition's
						// last transition. If it reports "ResizeStarted" that means the
						// underlying persistent volume is being resized.
						reason?: string
						status!: string

						// PersistentVolumeClaimConditionType is a valid value of
						// PersistentVolumeClaimCondition.Type
						type!: string
					}]

					// phase represents the current phase of PersistentVolumeClaim.
					phase?: string

					// resizeStatus stores status of resize operation. ResizeStatus is
					// not set by default but when expansion is complete resizeStatus
					// is set to empty string by resize controller or kubelet. This
					// is an alpha field and requires enabling
					// RecoverVolumeExpansionFailure feature.
					resizeStatus?: string
				}
			}]

			// ConfigMaps is a list of ConfigMaps in the same namespace as the
			// VMSelect object, which shall be mounted into the VMSelect
			// Pods. The ConfigMaps are mounted into
			// /etc/vm/configs/<configmap-name>.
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
			extraArgs?: [string]: string

			// ExtraEnvs that will be added to VMSelect pod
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

			// HostNetwork controls whether the pod may use the node network
			// namespace
			hostNetwork?: bool

			// Image - docker image settings for VMStorage
			image?: {
				// PullPolicy describes how to pull docker image
				pullPolicy?: string

				// Repository contains name of docker image + it's repository if
				// needed
				repository?: string

				// Tag contains desired docker image version
				tag?: string
			}

			// InitContainers allows adding initContainers to the pod
			// definition. Those can be used to e.g. fetch secrets for
			// injection into the VMSelect configuration from external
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

			// LivenessProbe that will be added CRD pod
			livenessProbe?: {
				...
			}

			// LogFormat for VMSelect to be configured with. default or json
			logFormat?: "default" | "json"

			// LogLevel for VMSelect to be configured with.
			logLevel?: "INFO" | "WARN" | "ERROR" | "FATAL" | "PANIC"

			// MaintenanceInsertNodeIDs - excludes given node ids from insert
			// requests routing, must contain pod suffixes - for pod-0, id
			// will be 0 and etc. lets say, you have pod-0, pod-1, pod-2,
			// pod-3. to exclude pod-0 and pod-3 from insert routing, define
			// nodeIDs: [0,3]. Useful at storage expanding, when you want to
			// rebalance some data at cluster.
			maintenanceInsertNodeIDs?: [...int32 & int]

			// MaintenanceInsertNodeIDs - excludes given node ids from select
			// requests routing, must contain pod suffixes - for pod-0, id
			// will be 0 and etc.
			maintenanceSelectNodeIDs?: [...int32 & int]

			// Name is deprecated and will be removed at 0.22.0 release
			name?: string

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
			// propagated to the VMSelect pods.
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

			// Port for health check connetions
			port?: string

			// Priority class assigned to the Pods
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

			// ReplicaCount is the expected size of the VMStorage cluster. The
			// controller will eventually make the size of the running
			// cluster equal to the expected size.
			replicaCount!: int32 & int

			// Resources container resource request and limits,
			// https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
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

			// RollingUpdateStrategy defines strategy for application updates
			// Default is OnDelete, in this case operator handles update
			// process Can be changed for RollingUpdate
			rollingUpdateStrategy?: string

			// RuntimeClassName - defines runtime class for kubernetes pod.
			// https://kubernetes.io/docs/concepts/containers/runtime-class/
			runtimeClassName?: string

			// SchedulerName - defines kubernetes scheduler name
			schedulerName?: string

			// Secrets is a list of Secrets in the same namespace as the
			// VMSelect object, which shall be mounted into the VMSelect
			// Pods. The Secrets are mounted into
			// /etc/vm/secrets/<secret-name>.
			secrets?: [...string]

			// SecurityContext holds pod-level security attributes and common
			// container settings. This defaults to the default
			// PodSecurityContext.
			securityContext?: {
				...
			}

			// ServiceScrapeSpec that will be added to vmstorage
			// VMServiceScrape spec
			serviceScrapeSpec?: {
				endpoints!: _
				...
			}

			// ServiceSpec that will be create additional service for
			// vmstorage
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

			// Storage - add persistent volume for StorageDataPath its useful
			// for persistent cache
			storage?: {
				// Deprecated: subPath usage will be disabled by default in a
				// future release, this option will become unnecessary.
				// DisableMountSubPath allows to remove any subPath usage in
				// volume mounts.
				disableMountSubPath?: bool

				// EmptyDirVolumeSource to be used by the Prometheus StatefulSets.
				// If specified, used in place of any volumeClaimTemplate. More
				// info:
				// https://kubernetes.io/docs/concepts/storage/volumes/#emptydir
				emptyDir?: {
					// medium represents what type of storage medium should back this
					// directory. The default is "" which means to use the node's
					// default medium. Must be an empty string (default) or Memory.
					// More info:
					// https://kubernetes.io/docs/concepts/storage/volumes#emptydir
					medium?: string

					// sizeLimit is the total amount of local storage required for
					// this EmptyDir volume. The size limit is also applicable for
					// memory medium. The maximum usage on memory medium EmptyDir
					// would be the minimum value between the SizeLimit specified
					// here and the sum of memory limits of all containers in a pod.
					// The default is nil which means that the limit is undefined.
					// More info:
					// http://kubernetes.io/docs/user-guide/volumes#emptydir
					sizeLimit?: matchN(>=1, [int, string]) & (int | =~"^(\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\\+|-)?(([0-9]+(\\.[0-9]*)?)|(\\.[0-9]+))))?$")
				}

				// A PVC spec to be used by the VMAlertManager StatefulSets.
				volumeClaimTemplate?: {
					...
				}
			}

			// StorageDataPath - path to storage data
			storageDataPath?: string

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

			// VMInsertPort for VMInsert connections
			vmInsertPort?: string

			// VMSelectPort for VMSelect connections
			vmSelectPort?: string

			// VolumeMounts allows configuration of additional VolumeMounts on
			// the output Deployment definition. VolumeMounts specified will
			// be appended to other VolumeMounts in the VMSelect container,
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
			// output Deployment definition. Volumes specified will be
			// appended to other volumes that are generated as a result of
			// StorageSpec objects.
			volumes?: [...{
				name!: _
				...
			}]
		}
	}

	// VMClusterStatus defines the observed state of VMCluster
	status?: {
		clusterStatus!: string

		// Deprecated.
		lastSync?: string
		reason?:   string

		// Deprecated.
		updateFailCount!: int
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?: {
			...
		}
	}
	apiVersion: "operator.victoriametrics.com/v1beta1"
	kind:       "VMCluster"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
