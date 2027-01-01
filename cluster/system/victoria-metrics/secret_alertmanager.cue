package kube

import "encoding/yaml"

let telegramAlertChatId = -1002102501344

app: (_appName): {
	x: externalsecret: (_appName): telegram_notifications_bot_token: "telegram/notifications_bot_token"

	// Alertmanager config must be provided in a secret with a property alertmanager.yaml
	object: namespaced: Secret: "vmalertmanager-victoria": stringData: "alertmanager.yaml": yaml.Marshal(alertmanagerConfig)
}

let alertmanagerConfig = {
	global: resolve_timeout: "5m"

	route: {
		group_by: [
			"cluster",
			"alertname",
		]
		group_interval:  "5m"
		group_wait:      "30s"
		receiver:        "telegram-monitoring"
		repeat_interval: "12h"
	}

	receivers: [{
		name: "telegram-monitoring"
		telegram_configs: [{
			bot_token_file: "/etc/vm/secrets/\(_appName)/telegram_notifications_bot_token"
			api_url:        "https://api.telegram.org"
			chat_id:        telegramAlertChatId
			message:        "{{ template \"telegram.amir.message\" . }}"
			parse_mode:     "HTML"
		}]
	}]

	templates: ["/etc/vm/configs/**/*.tmpl"]
}
