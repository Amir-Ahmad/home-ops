package kube

app: "node-exporter": {
	common: namespace: "monitoring"

	if globals.cluster == "s0" {
		controller: "cron-text-exporter": {
			type: "CronJob"
			spec: schedule: "*/5 * * * *"
			pod: spec: restartPolicy: "Never"

			container: "cron-text-exporter": {
				image:           "ubuntu:jammy"
				imagePullPolicy: "IfNotPresent"

				command: [
					"/bin/bash",
					"-c",
					scrape_command,
				]
			}

			volume: app: {
				hostPath: {
					path: "\(globals.appsPath)/cron-text-exporter"
					type: "DirectoryOrCreate"
				}
				mount: "cron-text-exporter": "/app": {}
			}
			volume: downloads: {
				hostPath: {
					path: globals.downloadsPath
					type: "Directory"
				}
				mount: "cron-text-exporter": "/downloads": readOnly: true
			}
		}
	}
}

let scrape_command = ##"""
	du -sb /downloads/* \
	| sed -ne 's/\\/\\\\/;s/"/\\"/g;s/^\([0-9]\+\)\t\(.*\)$/node_directory_size_bytes{directory="\2"} \1/p' > /tmp/directory_size.prom

	mv /tmp/directory_size.prom /app/directory_size.prom
	"""##
