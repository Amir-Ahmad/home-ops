package v1beta1

import "strings"

#VMStaticScrape: {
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

	// VMStaticScrapeSpec defines the desired state of VMStaticScrape.
	spec?: {
		// JobName name of job.
		jobName?: string

		// SampleLimit defines per-scrape limit on number of scraped
		// samples that will be accepted.
		sampleLimit?: int64 & int

		// A list of target endpoints to scrape metrics from.
		targetEndpoints!: [...{
			// Authorization with http header Authorization
			authorization?: {
				// Reference to the secret with value for authorization
				credentials?: {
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

				// File with value for authorization
				credentialsFile?: string

				// Type of authorization, default to bearer
				type?: string
			}

			// BasicAuth allow an endpoint to authenticate over basic
			// authentication More info:
			// https://prometheus.io/docs/operating/configuration/#endpoints
			basicAuth?: {
				// The secret in the service scrape namespace that contains the
				// password for authentication. It must be at them same namespace
				// as CRD
				password?: {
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

				// PasswordFile defines path to password file at disk
				password_file?: string

				// The secret in the service scrape namespace that contains the
				// username for authentication. It must be at them same namespace
				// as CRD
				username?: {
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

			// File to read bearer token for scraping targets.
			bearerTokenFile?: string

			// Secret to mount to read bearer token for scraping targets. The
			// secret needs to be in the same namespace as the service scrape
			// and accessible by the victoria-metrics operator.
			bearerTokenSecret?:
				null | {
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

			// FollowRedirects controls redirects for scraping.
			follow_redirects?: bool

			// HonorLabels chooses the metric's labels on collisions with
			// target labels.
			honorLabels?: bool

			// HonorTimestamps controls whether vmagent respects the
			// timestamps present in scraped data.
			honorTimestamps?: bool

			// Interval at which metrics should be scraped
			interval?: string

			// Labels static labels for targets.
			labels?: [string]: string

			// MetricRelabelConfigs to apply to samples before ingestion.
			metricRelabelConfigs?: [...{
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

			// OAuth2 defines auth configuration
			oauth2?: {
				// The secret or configmap containing the OAuth2 client id
				client_id!: {
					// ConfigMap containing data to use for the targets.
					configMap?: {
						// The key to select.
						key!: string

						// Name of the referent. More info:
						// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
						// TODO: Add other useful fields. apiVersion, kind, uid?
						name?: string

						// Specify whether the ConfigMap or its key must be defined
						optional?: bool
					}

					// Secret containing data to use for the targets.
					secret?: {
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

				// The secret containing the OAuth2 client secret
				client_secret?: {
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

				// ClientSecretFile defines path for client secret file.
				client_secret_file?: string

				// Parameters to append to the token URL
				endpoint_params?: [string]: string

				// OAuth2 scopes used for the token request
				scopes?: [...string]

				// The URL to fetch the token from
				token_url!: strings.MinRunes(
						1)
			}

			// Optional HTTP URL parameters
			params?: [string]: [...string]

			// HTTP path to scrape for metrics.
			path?: string

			// Default port for target.
			port?: string

			// ProxyURL eg http://proxyserver:2195 Directs scrapes to proxy
			// through this endpoint.
			proxyURL?: string

			// RelabelConfigs to apply to samples before scraping. More info:
			// https://prometheus.io/docs/prometheus/latest/configuration/configuration/#relabel_config
			relabelConfigs?: [...{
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

			// SampleLimit defines per-scrape limit on number of scraped
			// samples that will be accepted.
			sampleLimit?: int64 & int

			// HTTP scheme to use for scraping.
			scheme?: "http" | "https"

			// ScrapeInterval is the same as Interval and has priority over
			// it. one of scrape_interval or interval can be used
			scrape_interval?: string

			// Timeout after which the scrape is ended
			scrapeTimeout?: string

			// Targets static targets addresses in form of
			// ["192.122.55.55:9100","some-name:9100"].
			targets!: [...string] & [_, ...]

			// TLSConfig configuration to use when scraping the endpoint
			tlsConfig?: {
				// Stuct containing the CA cert to use for the targets.
				ca?: {
					// ConfigMap containing data to use for the targets.
					configMap?: {
						// The key to select.
						key!: string

						// Name of the referent. More info:
						// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
						// TODO: Add other useful fields. apiVersion, kind, uid?
						name?: string

						// Specify whether the ConfigMap or its key must be defined
						optional?: bool
					}

					// Secret containing data to use for the targets.
					secret?: {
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

				// Path to the CA cert in the container to use for the targets.
				caFile?: string

				// Struct containing the client cert file for the targets.
				cert?: {
					// ConfigMap containing data to use for the targets.
					configMap?: {
						// The key to select.
						key!: string

						// Name of the referent. More info:
						// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
						// TODO: Add other useful fields. apiVersion, kind, uid?
						name?: string

						// Specify whether the ConfigMap or its key must be defined
						optional?: bool
					}

					// Secret containing data to use for the targets.
					secret?: {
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

				// Path to the client cert file in the container for the targets.
				certFile?: string

				// Disable target certificate validation.
				insecureSkipVerify?: bool

				// Path to the client key file in the container for the targets.
				keyFile?: string

				// Secret containing the client key file for the targets.
				keySecret?: {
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

				// Used to verify the hostname for the targets.
				serverName?: string
			}

			// VMScrapeParams defines VictoriaMetrics specific scrape
			// parametrs
			vm_scrape_params?: {
				disable_compression?: bool
				disable_keep_alive?:  bool

				// Headers allows sending custom headers to scrape targets must be
				// in of semicolon separated header with it's value eg:
				// headerName: headerValue vmagent supports since 1.79.0 version
				headers?: [...string]
				metric_relabel_debug?: bool
				no_stale_markers?:     bool

				// ProxyClientConfig configures proxy auth settings for scraping
				// See feature description
				// https://docs.victoriametrics.com/vmagent.html#scraping-targets-via-a-proxy
				proxy_client_config?: {
					// BasicAuth allow an endpoint to authenticate over basic
					// authentication
					basic_auth?: {
						// The secret in the service scrape namespace that contains the
						// password for authentication. It must be at them same namespace
						// as CRD
						password?: {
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

						// PasswordFile defines path to password file at disk
						password_file?: string

						// The secret in the service scrape namespace that contains the
						// username for authentication. It must be at them same namespace
						// as CRD
						username?: {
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

					// SecretKeySelector selects a key of a Secret.
					bearer_token?: {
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
					bearer_token_file?: string

					// TLSConfig specifies TLSConfig configuration parameters.
					tls_config?: {
						// Stuct containing the CA cert to use for the targets.
						ca?: {
							// ConfigMap containing data to use for the targets.
							configMap?: {
								// The key to select.
								key!: string

								// Name of the referent. More info:
								// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
								// TODO: Add other useful fields. apiVersion, kind, uid?
								name?: string

								// Specify whether the ConfigMap or its key must be defined
								optional?: bool
							}

							// Secret containing data to use for the targets.
							secret?: {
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

						// Path to the CA cert in the container to use for the targets.
						caFile?: string

						// Struct containing the client cert file for the targets.
						cert?: {
							// ConfigMap containing data to use for the targets.
							configMap?: {
								// The key to select.
								key!: string

								// Name of the referent. More info:
								// https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
								// TODO: Add other useful fields. apiVersion, kind, uid?
								name?: string

								// Specify whether the ConfigMap or its key must be defined
								optional?: bool
							}

							// Secret containing data to use for the targets.
							secret?: {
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

						// Path to the client cert file in the container for the targets.
						certFile?: string

						// Disable target certificate validation.
						insecureSkipVerify?: bool

						// Path to the client key file in the container for the targets.
						keyFile?: string

						// Secret containing the client key file for the targets.
						keySecret?: {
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

						// Used to verify the hostname for the targets.
						serverName?: string
					}
				}
				relabel_debug?:         bool
				scrape_align_interval?: string
				scrape_offset?:         string
				stream_parse?:          bool
			}
		}]
	}

	// VMStaticScrapeStatus defines the observed state of
	// VMStaticScrape
	status?: {}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?: {
			...
		}
	}
	apiVersion: "operator.victoriametrics.com/v1beta1"
	kind:       "VMStaticScrape"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
