package v1beta1

#VMUser: {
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

	// VMUserSpec defines the desired state of VMUser
	spec?: {
		// BearerToken Authorization header value for accessing protected
		// endpoint.
		bearerToken?: string

		// DefaultURLs backend url for non-matching paths filter usually
		// used for default backend with error message
		default_url?: [...string]

		// DisableSecretCreation skips related secret creation for vmuser
		disable_secret_creation?: bool

		// GeneratePassword instructs operator to generate password for
		// user if spec.password if empty.
		generatePassword?: bool

		// Headers represent additional http headers, that vmauth uses in
		// form of ["header_key: header_value"] multiple values for
		// header key: ["header_key: value1,value2"] it's available since
		// 1.68.0 version of vmauth
		headers?: [...string]

		// IPFilters defines per target src ip filters supported only with
		// enterprise version of vmauth
		// https://docs.victoriametrics.com/vmauth.html#ip-filters
		ip_filters?: {
			allow_list?: [...string]
			deny_list?: [...string]
		}

		// MaxConcurrentRequests defines max concurrent requests per user
		// 300 is default value for vmauth
		max_concurrent_requests?: int

		// Name of the VMUser object.
		name?: string

		// Password basic auth password for accessing protected endpoint.
		password?: string

		// PasswordRef allows fetching password from user-create secret by
		// its name and key.
		passwordRef?: {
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

		// ResponseHeaders represent additional http headers, that vmauth
		// adds for request response in form of ["header_key:
		// header_value"] multiple values for header key: ["header_key:
		// value1,value2"] it's available since 1.93.0 version of vmauth
		response_headers?: [...string]

		// RetryStatusCodes defines http status codes in numeric format
		// for request retries e.g. [429,503]
		retry_status_codes?: [...int]

		// TargetRefs - reference to endpoints, which user may access.
		targetRefs!: [...{
			// CRD describes exist operator's CRD object, operator generates
			// access url based on CRD params.
			crd?: {
				// Kind one of: VMAgent VMAlert VMCluster VMSingle or
				// VMAlertManager
				kind!: string

				// Name target CRD object name
				name!: string

				// Namespace target CRD object namespace.
				namespace!: string
			}

			// Headers represent additional http headers, that vmauth uses in
			// form of ["header_key: header_value"] multiple values for
			// header key: ["header_key: value1,value2"] it's available since
			// 1.68.0 version of vmauth
			headers?: [...string]

			// Paths - matched path to route.
			paths?: [...string]

			// ResponseHeaders represent additional http headers, that vmauth
			// adds for request response in form of ["header_key:
			// header_value"] multiple values for header key: ["header_key:
			// value1,value2"] it's available since 1.93.0 version of vmauth
			response_headers?: [...string]

			// RetryStatusCodes defines http status codes in numeric format
			// for request retries Can be defined per target or at
			// VMUser.spec level e.g. [429,503]
			retry_status_codes?: [...int]

			// Static - user defined url for traffic forward, for instance
			// http://vmsingle:8429
			static?: {
				// URL http url for given staticRef.
				url?: string

				// URLs allows setting multiple urls for load-balancing at
				// vmauth-side.
				urls?: [...string]
			}

			// QueryParams []string `json:"queryParams,omitempty"`
			// TargetPathSuffix allows to add some suffix to the target path
			// It allows to hide tenant configuration from user with crd as
			// ref. it also may contain any url encoded params.
			target_path_suffix?: string
		}]

		// TokenRef allows fetching token from user-created secrets by its
		// name and key.
		tokenRef?: {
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

		// UserName basic auth user name for accessing protected endpoint,
		// will be replaced with metadata.name of VMUser if omitted.
		username?: string
	}

	// VMUserStatus defines the observed state of VMUser
	status?: {}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?: {
			...
		}
	}
	apiVersion: "operator.victoriametrics.com/v1beta1"
	kind:       "VMUser"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
