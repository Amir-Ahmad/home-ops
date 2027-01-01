package v1beta1

import "strings"

#VMAlertmanagerConfig: {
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

	// VMAlertmanagerConfigSpec defines configuration for
	// VMAlertmanagerConfig
	spec?: {
		"-"?: string

		// InhibitRules will only apply for alerts matching the resource's
		// namespace.
		inhibit_rules?: [...{
			// Labels that must have an equal value in the source and target
			// alert for the inhibition to take effect.
			equal?: [...string]

			// SourceMatchers defines a list of matchers for which one or more
			// alerts have to exist for the inhibition to take effect.
			source_matchers?: [...string]

			// TargetMatchers defines a list of matchers that have to be
			// fulfilled by the target alerts to be muted.
			target_matchers?: [...string]
		}]

		// MuteTimeInterval - global mute time See
		// https://prometheus.io/docs/alerting/latest/configuration/#mute_time_interval
		mute_time_intervals?: [...{
			// Name of interval
			name?: string

			// TimeIntervals interval configuration
			time_intervals!: [...{
				// DayOfMonth defines list of numerical days in the month. Days
				// begin at 1. Negative values are also accepted. for example,
				// ['1:5', '-3:-1']
				days_of_month?: [...string]

				// Location in golang time location form, e.g. UTC
				location?: string

				// Months defines list of calendar months identified by a
				// case-insentive name (e.g. ‘January’) or numeric 1. For
				// example, ['1:3', 'may:august', 'december']
				months?: [...string]

				// Times defines time range for mute
				times?: [...{
					// EndTime for example HH:MM
					end_time!: string

					// StartTime for example HH:MM
					start_time!: string
				}]

				// Weekdays defines list of days of the week, where the week
				// begins on Sunday and ends on Saturday.
				weekdays?: [...string]

				// Years defines numerical list of years, ranges are accepted. For
				// example, ['2020:2022', '2030']
				years?: [...string]
			}]
		}]

		// Receivers defines alert receivers. without defined Route,
		// receivers will be skipped.
		receivers?: [...{
			// EmailConfigs defines email notification configurations.
			email_configs?: [...{
				// The identity to use for authentication.
				auth_identity?: string

				// AuthPassword defines secret name and key at CRD namespace.
				auth_password?: {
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

				// AuthSecret defines secrent name and key at CRD namespace. It
				// must contain the CRAM-MD5 secret.
				auth_secret?: {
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

				// The username to use for authentication.
				auth_username?: string

				// The sender address.
				from?: string

				// Further headers email header key/value pairs. Overrides any
				// headers previously set by the notification implementation.
				headers?: [string]: string

				// The hostname to identify to the SMTP server.
				hello?: string

				// The HTML body of the email notification.
				html?: string

				// The SMTP TLS requirement. Note that Go does not support
				// unencrypted connections to remote SMTP endpoints.
				require_tls?: bool

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool

				// The SMTP host through which emails are sent.
				smarthost?: string

				// The text body of the email notification.
				text?: string

				// TLS configuration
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

				// The email address to send notifications to.
				to?: string
			}]

			// Name of the receiver. Must be unique across all items from the
			// list.
			name!: strings.MinRunes(
				1)

			// OpsGenieConfigs defines ops genie notification configurations.
			opsgenie_configs?: [...{
				// The secret's key that contains the OpsGenie API key. It must be
				// at them same namespace as CRD
				api_key?: {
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

				// The URL to send OpsGenie API requests to.
				apiURL?: string

				// Description of the incident.
				description?: string

				// A set of arbitrary key/value pairs that provide further detail
				// about the incident.
				details?: [string]: string

				// HTTP client configuration.
				http_config?: {
					...
				}

				// Alert text limited to 130 characters.
				message?: string

				// Additional alert note.
				note?: string

				// Priority level of alert. Possible values are P1, P2, P3, P4,
				// and P5.
				priority?: string

				// List of responders responsible for notifications.
				responders?: [...{
					// ID of the responder.
					id?: string

					// Name of the responder.
					name?: string

					// Type of responder.
					type!: strings.MinRunes(
						1)

					// Username of the responder.
					username?: string
				}]

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool

				// Backlink to the sender of the notification.
				source?: string

				// Comma separated list of tags attached to the notifications.
				tags?: string
			}]

			// PagerDutyConfigs defines pager duty notification
			// configurations.
			pagerduty_configs?: [...{
				// The class/type of the event.
				class?: string

				// Client identification.
				client?: string

				// Backlink to the sender of notification.
				client_url?: string

				// The part or component of the affected system that is broken.
				component?: string

				// Description of the incident.
				description?: string

				// Arbitrary key/value pairs that provide further detail about the
				// incident.
				details?: [string]: string

				// A cluster or grouping of sources.
				group?: string

				// HTTP client configuration.
				http_config?: {
					...
				}

				// Images to attach to the incident.
				images?: [...{
					alt?:    string
					href?:   string
					source!: string
				}]

				// Links to attach to the incident.
				links?: [...{
					href!: string
					text?: string
				}]

				// The secret's key that contains the PagerDuty integration key
				// (when using Events API v2). Either this field or `serviceKey`
				// needs to be defined. It must be at them same namespace as CRD
				routing_key?: {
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

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool

				// The secret's key that contains the PagerDuty service key (when
				// using integration type "Prometheus"). Either this field or
				// `routingKey` needs to be defined. It must be at them same
				// namespace as CRD
				service_key?: {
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

				// Severity of the incident.
				severity?: string

				// The URL to send requests to.
				url?: string
			}]

			// PushoverConfigs defines push over notification configurations.
			pushover_configs?: [...{
				// How long your notification will continue to be retried for,
				// unless the user acknowledges the notification.
				expire?: string

				// Whether notification message is HTML or plain text.
				html?: bool

				// HTTP client configuration.
				http_config?: {
					...
				}

				// Notification message.
				message?: string

				// Priority, see https://pushover.net/api#priority
				priority?: string

				// How often the Pushover servers will send the same notification
				// to the user. Must be at least 30 seconds.
				retry?: string

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool

				// The name of one of the sounds supported by device clients to
				// override the user's default sound choice
				sound?: string

				// Notification title.
				title?: string

				// The secret's key that contains the registered application’s API
				// token, see https://pushover.net/apps. It must be at them same
				// namespace as CRD
				token?: {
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

				// A supplementary URL shown alongside the message.
				url?: string

				// A title for supplementary URL, otherwise just the URL is shown
				url_title?: string

				// The secret's key that contains the recipient user’s user key.
				// It must be at them same namespace as CRD
				user_key?: {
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
			}]

			// SlackConfigs defines slack notification configurations.
			slack_configs?: [...{
				// A list of Slack actions that are sent with each notification.
				actions?: [...{
					// SlackConfirmationField protect users from destructive actions
					// or particularly distinguished decisions by asking them to
					// confirm their button click one more time. See
					// https://api.slack.com/docs/interactive-message-field-guide#confirmation_fields
					// for more information.
					confirm?: {
						dismiss_text?: string
						ok_text?:      string
						text!:         strings.MinRunes(
								1)
						title?:        string
					}
					name?:  string
					style?: string
					text!:  strings.MinRunes(
						1)
					type!:  strings.MinRunes(
						1)
					url?:   string
					value?: string
				}]

				// The secret's key that contains the Slack webhook URL. It must
				// be at them same namespace as CRD
				api_url?: {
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
				callback_id?: string

				// The channel or user to send notifications to.
				channel?:  string
				color?:    string
				fallback?: string

				// A list of Slack fields that are sent with each notification.
				fields?: [...{
					short?: bool
					title!: strings.MinRunes(
						1)
					value!: strings.MinRunes(
						1)
				}]
				footer?: string

				// HTTP client configuration.
				http_config?: {
					...
				}
				icon_emoji?: string
				icon_url?:   string
				image_url?:  string
				link_names?: bool
				mrkdwn_in?: [...string]
				pretext?: string

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool
				short_fields?:  bool
				text?:          string
				thumb_url?:     string
				title?:         string
				title_link?:    string
				username?:      string
			}]
			telegram_configs?: [...{
				// APIUrl the Telegram API URL i.e. https://api.telegram.org.
				api_url?: string

				// BotToken token for the bot https://core.telegram.org/bots/api
				bot_token!: {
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

				// ChatID is ID of the chat where to send the messages.
				chat_id!: int

				// DisableNotifications
				disable_notifications?: bool

				// HTTP client configuration.
				http_config?: {
					...
				}

				// Message is templated message
				message?: string

				// ParseMode for telegram message, supported values are
				// MarkdownV2, Markdown, Markdown and empty string for plain
				// text.
				parse_mode?: string

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool
			}]

			// VictorOpsConfigs defines victor ops notification
			// configurations.
			victorops_configs?: [...{
				// The secret's key that contains the API key to use when talking
				// to the VictorOps API. It must be at them same namespace as CRD
				api_key?: {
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

				// The VictorOps API URL.
				api_url?: string

				// Adds optional custom fields
				// https://github.com/prometheus/alertmanager/blob/v0.24.0/config/notifiers.go#L537
				custom_fields?: [string]: string

				// Contains summary of the alerted problem.
				entity_display_name?: string

				// The HTTP client's configuration.
				http_config?: {
					// TODO oAuth2 support BasicAuth for the client.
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

					// BearerTokenFile defines filename for bearer token, it must be
					// mounted to pod.
					bearer_token_file?: string

					// The secret's key that contains the bearer token It must be at
					// them same namespace as CRD
					bearer_token_secret?: {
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

					// Optional proxy URL.
					proxyURL?: string

					// TLS configuration for the client.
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

				// Describes the behavior of the alert (CRITICAL, WARNING, INFO).
				message_type?: string

				// The monitoring tool the state message is from.
				monitoring_tool?: string

				// A key used to map the alert to a team.
				routing_key?: string

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool

				// Contains long explanation of the alerted problem.
				state_message?: string
			}]

			// WebhookConfigs defines webhook notification configurations.
			webhook_configs?: [...{
				// HTTP client configuration.
				http_config?: {
					...
				}

				// Maximum number of alerts to be sent per webhook message. When
				// 0, all alerts are included.
				max_alerts?: int32 & int & >=0

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool

				// URL to send requests to, one of `urlSecret` and `url` must be
				// defined.
				url?: string

				// URLSecret defines secret name and key at the CRD namespace. It
				// must contain the webhook URL. one of `urlSecret` and `url`
				// must be defined.
				url_secret?: {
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
			}]

			// WeChatConfigs defines wechat notification configurations.
			wechat_configs?: [...{
				agent_id?: string

				// The secret's key that contains the WeChat API key. The secret
				// needs to be in the same namespace as the AlertmanagerConfig
				// object and accessible by the Prometheus Operator.
				api_secret?: {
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

				// The WeChat API URL.
				api_url?: string

				// The corp id for authentication.
				corp_id?: string

				// HTTP client configuration.
				http_config?: {
					// TODO oAuth2 support BasicAuth for the client.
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

					// BearerTokenFile defines filename for bearer token, it must be
					// mounted to pod.
					bearer_token_file?: string

					// The secret's key that contains the bearer token It must be at
					// them same namespace as CRD
					bearer_token_secret?: {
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

					// Optional proxy URL.
					proxyURL?: string

					// TLS configuration for the client.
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

				// API request data as defined by the WeChat API.
				message?:      string
				message_type?: string

				// SendResolved controls notify about resolved alerts.
				send_resolved?: bool
				to_party?:      string
				to_tag?:        string
				to_user?:       string
			}]
		}]

		// Route definition for alertmanager, may include nested routes.
		route?: {
			// ActiveTimeIntervals Times when the route should be active These
			// must match the name at time_intervals
			active_time_intervals?: [...string]

			// Continue indicating whether an alert should continue matching
			// subsequent sibling nodes. It will always be true for the
			// first-level route if disableRouteContinueEnforce for
			// vmalertmanager not set.
			continue?: bool

			// List of labels to group by.
			group_by?: [...string]

			// How long to wait before sending an updated notification.
			group_interval?: =~"[0-9]+(ms|s|m|h)"

			// How long to wait before sending the initial notification.
			group_wait?: =~"[0-9]+(ms|s|m|h)"

			// List of matchers that the alert’s labels should match. For the
			// first level route, the operator adds a namespace: "CRD_NS"
			// matcher.
			// https://prometheus.io/docs/alerting/latest/configuration/#matcher
			matchers?: [...string]

			// MuteTimeIntervals for alerts
			mute_time_intervals?: [...string]

			// Name of the receiver for this route.
			receiver!: string

			// How long to wait before repeating the last notification.
			repeat_interval?: =~"[0-9]+(ms|s|m|h)"

			// Child routes.
			// https://prometheus.io/docs/alerting/latest/configuration/#route
			routes?: [...null | bool | number | string | [...] | {
				...
			}]
		}

		// ParsingError contents error with context if operator was failed
		// to parse json object from kubernetes api server TimeIntervals
		// modern config option, use it instead of mute_time_intervals
		time_intervals?: [...{
			// Name of interval
			name?: string

			// TimeIntervals interval configuration
			time_intervals!: [...{
				// DayOfMonth defines list of numerical days in the month. Days
				// begin at 1. Negative values are also accepted. for example,
				// ['1:5', '-3:-1']
				days_of_month?: [...string]

				// Location in golang time location form, e.g. UTC
				location?: string

				// Months defines list of calendar months identified by a
				// case-insentive name (e.g. ‘January’) or numeric 1. For
				// example, ['1:3', 'may:august', 'december']
				months?: [...string]

				// Times defines time range for mute
				times?: [...{
					// EndTime for example HH:MM
					end_time!: string

					// StartTime for example HH:MM
					start_time!: string
				}]

				// Weekdays defines list of days of the week, where the week
				// begins on Sunday and ends on Saturday.
				weekdays?: [...string]

				// Years defines numerical list of years, ranges are accepted. For
				// example, ['2020:2022', '2030']
				years?: [...string]
			}]
		}]
	}

	// VMAlertmanagerConfigStatus defines the observed state of
	// VMAlertmanagerConfig
	status?: {
		// ErrorReason describes validation or any other errors.
		reason?: string
	}

	_embeddedResource: {
		apiVersion!: string
		kind!:       string
		metadata?: {
			...
		}
	}
	apiVersion: "operator.victoriametrics.com/v1beta1"
	kind:       "VMAlertmanagerConfig"
	metadata!: {
		name!:      string
		namespace!: string
		labels?: [string]:      string
		annotations?: [string]: string
		...
	}
}
