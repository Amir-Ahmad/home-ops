package kube

_resource_usage_dashboard: {
	annotations: list: [{
		builtIn: 1
		datasource: {
			type: "grafana"
			uid:  "-- Grafana --"
		}

		enable:    true
		hide:      true
		iconColor: "rgba(0, 211, 255, 1)"
		name:      "Annotations & Alerts"
		target: {
			limit:    100
			matchAny: false
			tags:     []
			type:     "dashboard"
		}

		type: "dashboard"
	}]

	editable:             true
	fiscalYearStartMonth: 0
	graphTooltip:         0
	id:                   4
	links:                []
	liveNow:              false
	panels: [{
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				mappings: []
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "green"
						value: null
					}]
				}

				unit: "decbytes"
			}

			overrides: []
		}

		gridPos: {
			h: 4
			w: 3
			x: 0
			y: 0
		}

		id: 8
		options: {
			colorMode:   "value"
			graphMode:   "area"
			justifyMode: "auto"
			orientation: "auto"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "9.2.2"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			exemplar:     false
			expr:         "node_memory_MemTotal_bytes - node_memory_MemFree_bytes - (node_memory_Cached_bytes + node_memory_Buffers_bytes + node_memory_SReclaimable_bytes)"
			instant:      true
			legendFormat: "__auto"
			range:        false
			refId:        "A"
		}]

		title: "Used Ram"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		description: ""
		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: []
				max:      100
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "green"
						value: null
					}, {
						color: "#EAB839"
						value: 70
					}, {
						color: "red"
						value: 90
					}]
				}

				unit: "percent"
			}

			overrides: []
		}

		gridPos: {
			h: 4
			w: 3
			x: 3
			y: 0
		}

		id: 4
		options: {
			orientation: "horizontal"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			showThresholdLabels:  false
			showThresholdMarkers: true
		}

		pluginVersion: "9.2.2"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			exemplar:     false
			expr:         "((node_memory_MemTotal_bytes - node_memory_MemFree_bytes - (node_memory_Cached_bytes + node_memory_Buffers_bytes + node_memory_SReclaimable_bytes)) / node_memory_MemTotal_bytes) * 100"
			instant:      true
			legendFormat: "__auto"
			range:        false
			refId:        "Used"
		}]

		title:           "Used Ram %"
		transformations: []
		type:            "gauge"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		description: ""
		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				mappings: []
				thresholds: {
					mode: "percentage"
					steps: [{
						color: "green"
						value: null
					}, {
						color: "#EAB839"
						value: 70
					}, {
						color: "red"
						value: 90
					}]
				}

				unit: "decbytes"
			}

			overrides: []
		}

		gridPos: {
			h: 4
			w: 3
			x: 6
			y: 0
		}

		id: 10
		options: {
			colorMode:   "value"
			graphMode:   "area"
			justifyMode: "auto"
			orientation: "auto"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "9.2.2"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			exemplar:     false
			expr:         "node_filesystem_size_bytes{device=\"/dev/bcache0\"} - node_filesystem_free_bytes{device=\"/dev/bcache0\"}"
			format:       "time_series"
			instant:      true
			legendFormat: "__auto"
			range:        false
			refId:        "Used"
		}, {
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			expr:         "node_filesystem_size_bytes{device=\"/dev/bcache0\"}"
			hide:         false
			legendFormat: "__auto"
			range:        true
			refId:        "Total"
		}]

		title: "Used Storage"
		transformations: [{
			id: "configFromData"
			options: {
				configRefId: "Total"
				mappings: [{
					fieldName:  "{__name__=\"node_filesystem_size_bytes\", device=\"/dev/bcache0\", fstype=\"ext4\", instance=\"prometheus-node-exporter.monitoring.svc.cluster.local:9100\", job=\"node-exporter\", mountpoint=\"/data\"}"
					handlerKey: "max"
					reducerId:  "lastNotNull"
				}]
			}
		}]

		type: "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				mappings: []
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "green"
						value: null
					}]
				}

				unit: "decbytes"
			}

			overrides: []
		}

		gridPos: {
			h: 4
			w: 3
			x: 9
			y: 0
		}

		id: 12
		options: {
			colorMode:   "value"
			graphMode:   "area"
			justifyMode: "auto"
			orientation: "auto"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "9.2.2"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			exemplar:     false
			expr:         "node_filesystem_size_bytes{device=\"/dev/bcache0\"}"
			instant:      true
			legendFormat: "__auto"
			range:        false
			refId:        "A"
		}]

		title: "Total Storage"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				mappings: []
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "green"
						value: null
					}, {
						color: "red"
						value: 80
					}]
				}
			}

			overrides: []
		}

		gridPos: {
			h: 4
			w: 3
			x: 12
			y: 0
		}

		id: 6
		options: {
			colorMode:   "value"
			graphMode:   "area"
			justifyMode: "auto"
			orientation: "auto"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "9.2.2"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			exemplar:     false
			expr:         "kubelet_running_pods{}"
			instant:      true
			legendFormat: "__auto"
			range:        false
			refId:        "A"
		}]

		title: "Number of pods"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				mappings: []
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "dark-green"
						value: null
					}]
				}

				unit: "decbytes"
			}

			overrides: []
		}

		gridPos: {
			h: 4
			w: 3
			x: 15
			y: 0
		}

		id: 17
		options: {
			colorMode:   "value"
			graphMode:   "area"
			justifyMode: "auto"
			orientation: "auto"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "9.2.2"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			exemplar:     false
			expr:         "sum(increase(node_network_receive_bytes_total{device=~\"en.*\"}[$__range]))"
			instant:      true
			legendFormat: "__auto"
			range:        false
			refId:        "A"
		}]

		title: "Downloaded"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				mappings: []
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "semi-dark-yellow"
						value: null
					}]
				}

				unit: "decbytes"
			}

			overrides: []
		}

		gridPos: {
			h: 4
			w: 3
			x: 18
			y: 0
		}

		id: 18
		options: {
			colorMode:   "value"
			graphMode:   "area"
			justifyMode: "auto"
			orientation: "auto"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "9.2.2"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			exemplar:     false
			expr:         "sum(increase(node_network_transmit_bytes_total{device=~\"en.*\"}[$__range]))"
			instant:      true
			legendFormat: "__auto"
			range:        false
			refId:        "A"
		}]

		title: "Uploaded"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				mappings: []
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "green"
						value: null
					}, {
						color: "red"
						value: 2748779069440
					}]
				}

				unit: "decbytes"
			}

			overrides: []
		}

		gridPos: {
			h: 9
			w: 12
			x: 0
			y: 4
		}

		id: 13
		options: {
			displayMode:  "gradient"
			minVizHeight: 10
			minVizWidth:  0
			orientation:  "horizontal"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			showUnfilled: true
		}

		pluginVersion: "9.2.2"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			exemplar:     false
			expr:         "sort(sum by (directory) (label_replace(label_replace(node_directory_size_bytes, \"directory\", \"$1\", \"directory\", \"/downloads/(.*)\"), \"directory\", \"amir\", \"directory\", \"(raven|seed|media)\")))"
			instant:      true
			legendFormat: "{{name}}"
			range:        false
			refId:        "A"
		}]

		title:           "Storage Usage by user"
		transformations: []
		type:            "bargauge"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "palette-classic"

				custom: {
					axisCenteredZero: false
					axisColorMode:    "text"
					axisLabel:        ""
					axisPlacement:    "auto"
					barAlignment:     0
					drawStyle:        "line"
					fillOpacity:      0
					gradientMode:     "none"
					hideFrom: {
						legend:  false
						tooltip: false
						viz:     false
					}

					lineInterpolation: "linear"
					lineWidth:         1
					pointSize:         5
					scaleDistribution: type: "linear"

					showPoints: "auto"
					spanNulls:  false
					stacking: {
						group: "A"
						mode:  "none"
					}

					thresholdsStyle: mode: "off"
				}

				mappings: []
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "green"
						value: null
					}, {
						color: "red"
						value: 80
					}]
				}

				unit: "Bps"
			}

			overrides: []
		}

		gridPos: {
			h: 9
			w: 12
			x: 12
			y: 4
		}

		id: 15
		options: {
			legend: {
				calcs:       []
				displayMode: "list"
				placement:   "bottom"
				showLegend:  true
			}

			tooltip: {
				mode: "single"
				sort: "none"
			}
		}

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			expr:         "rate(node_network_receive_bytes_total{device=~\"en.*\"}[$__rate_interval])"
			legendFormat: "Incoming"
			range:        true
			refId:        "A"
		}, {
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:   "code"
			expr:         "rate(node_network_transmit_bytes_total{device=~\"en.*\"}[$__rate_interval])"
			hide:         false
			legendFormat: "Outgoing"
			range:        true
			refId:        "B"
		}]

		title: "Traffic"
		type:  "timeseries"
	}]

	schemaVersion: 37
	style:         "dark"
	tags:          []
	templating: list: [{
		current: {
			selected: false
			text:     "victoriametrics"
			value:    "victoriametrics"
		}

		hide:        0
		includeAll:  false
		multi:       false
		name:        "datasource"
		options:     []
		query:       "prometheus"
		refresh:     1
		regex:       ""
		skipUrlSync: false
		type:        "datasource"
	}]

	time: {
		from: "now-7d"
		to:   "now"
	}

	timepicker: {}
	timezone:   ""
	title:      "Resource Utilisation"
	uid:        "PSZbN2vVk"
	version:    1
	weekStart:  ""
}
