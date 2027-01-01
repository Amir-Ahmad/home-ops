package kube

_grafanaHost: "grafana.\(globals.domainName)"

_values: {
	replicas: 1

	admin: {
		existingSecret: "grafana"
		passwordKey:    "ADMIN_PASS"
		userKey:        "ADMIN_USER"
	}

	datasources: "datasources.yaml": {
		apiVersion: 1
		datasources: [{
			name:                  "victoriametrics"
			type:                  "prometheus"
			orgId:                 1
			url:                   "http://vmsingle-victoria.monitoring:8429"
			access:                "proxy"
			isDefault:             true
			updateIntervalSeconds: 10
			editable:              true
		}, {
			name:   "VictoriaLogs"
			type:   "victoriametrics-logs-datasource"
			access: "proxy"
			url:    "http://vls-victoria-logs-single-server.monitoring:9428"
		}]
	}

	dashboardProviders: "dashboardproviders.yaml": {
		apiVersion: 1
		providers: [{
			name:            "default"
			orgId:           1
			folder:          ""
			type:            "file"
			disableDeletion: true
			editable:        true
			options: path: "/var/lib/grafana/dashboards/default"
		}]
	}

	dashboards: default: {
		victoriametrics: {
			gnetId:   10229
			revision: 65
		}
		"node-exporter-full": {
			gnetId:   1860
			revision: 46
		}
	}

	deploymentStrategy: type: "Recreate"

	env: {
		GF_ANALYTICS_CHECK_FOR_UPDATES:     false
		GF_DATE_FORMATS_USE_BROWSER_LOCALE: true
		GF_SERVER_ROOT_URL:                 "https://\(_grafanaHost)"
	}

	envValueFrom: GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET: secretKeyRef: {
		name: "grafana-kanidm-oauth2-credentials"
		key:  "CLIENT_SECRET"
	}

	"grafana.ini": {
		auth: {
			signout_redirect_url:              "https://idm.\(globals.domainName)/logout"
			oauth_allow_insecure_email_lookup: true
		}
		"auth.generic_oauth": {
			enabled:                    true
			auto_login:                 true
			name:                       "Kanidm"
			client_id:                  "grafana"
			scopes:                     "openid profile email groups_name"
			auth_url:                   "https://idm.\(globals.domainName)/ui/oauth2"
			token_url:                  "https://idm.\(globals.domainName)/oauth2/token"
			api_url:                    "https://idm.\(globals.domainName)/oauth2/openid/grafana/userinfo"
			login_attribute_path:       "preferred_username"
			groups_attribute_path:      "groups"
			name_attribute_path:        "name"
			use_pkce:                   true
			skip_org_role_sync:         false
			role_attribute_path:        "contains(groups[*], 'superadmins') && 'Admin' || contains(groups[*], 'grafana-readonly') && 'Viewer'"
			allow_assign_grafana_admin: true
		}
		server: root_url: "https://\(_grafanaHost)"
	}

	persistence: enabled: false

	plugins: [
		"vonage-status-panel",
		"grafana-clock-panel",
		"victoriametrics-logs-datasource",
	]

	rbac: pspEnabled: false

	serviceMonitor: enabled: false

	sidecar: {
		dashboards: {
			enabled:         true
			labelValue:      "1"
			searchNamespace: "ALL"
		}
		datasources: {
			enabled:         true
			labelValue:      "1"
			searchNamespace: "ALL"
		}
		logLevel: "INFO"
	}

	resources: {
		limits: memory: "500Mi"
		requests: {
			cpu:    "25m"
			memory: "150Mi"
		}
	}

	"grafana.ini": server: domain: _grafanaHost
}
