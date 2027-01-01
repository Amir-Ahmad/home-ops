package v1beta1

#VMRule: {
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

	// VMRuleSpec defines the desired state of VMRule
	spec!: {
		// Groups list of group rules
		groups!: [...{
			// Concurrency defines how many rules execute at once.
			concurrency?: int

			// ExtraFilterLabels optional list of label filters applied to
			// every rule's request withing a group. Is compatible only with
			// VM datasource. See more details at
			// https://docs.victoriametrics.com#prometheus-querying-api-enhancements
			// Deprecated, use params instead
			extra_filter_labels?: [string]: string

			// Headers contains optional HTTP headers added to each rule
			// request Must be in form `header-name: value` For example:
			// headers: - "CustomHeader: foo" - "CustomHeader2: bar"
			headers?: [...string]

			// evaluation interval for group
			interval?: string

			// Labels optional list of labels added to every rule within a
			// group. It has priority over the external labels. Labels are
			// commonly used for adding environment or tenant-specific tag.
			labels?: [string]: string

			// Limit the number of alerts an alerting rule and series a
			// recording rule can produce
			limit?: int

			// Name of group
			name!: string

			// NotifierHeaders contains optional HTTP headers added to each
			// alert request which will send to notifier Must be in form
			// `header-name: value` For example: headers: - "CustomHeader:
			// foo" - "CustomHeader2: bar"
			notifier_headers?: [...string]

			// Params optional HTTP URL parameters added to each rule request
			params?: [string]: [...string]

			// Rules list of alert rules
			rules!: [...{
				// Alert is a name for alert
				alert?: string

				// Annotations will be added to rule configuration
				annotations?: [string]: string

				// Debug enables logging for rule it useful for tracking
				debug?: bool

				// Expr is query, that will be evaluated at dataSource
				expr?: string

				// For evaluation interval in time.Duration format 30s, 1m, 1h or
				// nanoseconds
				for?: string

				// KeepFiringFor will make alert continue firing for this long
				// even when the alerting expression no longer has results. Use
				// time.Duration format, 30s, 1m, 1h or nanoseconds
				keep_firing_for?: string

				// Labels will be added to rule configuration
				labels?: [string]: string

				// Record represents a query, that will be recorded to dataSource
				record?: string

				// UpdateEntriesLimit defines max number of rule's state updates
				// stored in memory. Overrides `-rule.updateEntriesLimit` in
				// vmalert.
				update_entries_limit?: int
			}]

			// Tenant id for group, can be used only with enterprise version
			// of vmalert See more details at
			// https://docs.victoriametrics.com/vmalert.html#multitenancy
			tenant?: string

			// Type defines datasource type for enterprise version of vmalert
			// possible values - prometheus,graphite
			type?: string
		}]
	}

	// VMRuleStatus defines the observed state of VMRule
	status?: {}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?: {
			...
		}
	}
	apiVersion: "operator.victoriametrics.com/v1beta1"
	kind:       "VMRule"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
