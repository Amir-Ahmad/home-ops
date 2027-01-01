package kube

import (
	"crypto/sha256"
	"encoding/json"
	"encoding/base64"
)

app: (_appName): object: namespaced: VMAlertmanager: victoria: spec: {
	// Automatically roll alertmanager on changes to config
	let configSum = base64.Encode(null, sha256.Sum256(json.Marshal(alertmanager_templates)))
	podMetadata: annotations: "config/checksum": configSum

	// Secret that contains telegram token
	secrets: [_appName]
	// secret containing alertmanager config
	configSecret: "vmalertmanager-victoria"
	image: tag: "v0.35.1"
	externalURL:        ""
	routePrefix:        "/"
	selectAllByDefault: true
	templates: [{
		key:  "telegram.tmpl"
		name: "vmalertmanager-victoria-tpl"
	}]

	resources: {
		limits: memory: "250Mi"
		requests: {
			cpu:    "10m"
			memory: "50Mi"
		}
	}
}

app: (_appName): object: namespaced: ConfigMap: "vmalertmanager-victoria-tpl": data: alertmanager_templates

let alertmanager_templates = {
	"telegram.tmpl": ##"""
		{{ define "__amir_text_alert_list" }}{{ range . }}
		🪪 <b>{{ .Labels.alertname }}</b>
		{{- if .Annotations.summary }}
		📝 {{ .Annotations.summary }}{{ end }}
		{{- if .Annotations.description }}
		📖 {{ .Annotations.description }}{{ end }}

		<b>Details:</b>
		{{ range .Labels.SortedPairs }}  <b>{{ .Name }}</b>: <code>{{ .Value }}</code>
		{{ end }}
		<b>Links:</b>
		🔗 <a href="{{ .GeneratorURL }}">Alert</a> 💊 <a href="https://grafana.\##(globals.domainName)">Grafana</a>{{- if .Annotations.runbook_url }} 💊 <a href="{{ .Annotations.runbook_url }}">Runbook</a>{{ end }}
		{{ end }}{{ end }}

		{{ define "telegram.amir.message" }}
		{{ if gt (len .Alerts.Firing) 0 }}
		🚨 Alerts Firing in <code>{{ .GroupLabels.cluster }}</code> 🚨
		{{ template "__amir_text_alert_list" .Alerts.Firing }}
		{{ end }}
		{{ if gt (len .Alerts.Resolved) 0 }}
		✅ Alerts Resolved in <code>{{ .GroupLabels.cluster }}</code> ✅
		{{ template "__amir_text_alert_list" .Alerts.Resolved }}
		{{ end }}
		{{ end }}
		"""##
}
