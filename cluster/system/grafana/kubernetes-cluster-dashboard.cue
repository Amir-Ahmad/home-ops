package kube

_kubernetes_cluster_dashboard: {
	annotations: list: [{
		builtIn: 1
		datasource: {
			type: "datasource"
			uid:  "grafana"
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

	description:          "Monitors Kubernetes (1.16 and above) cluster using Prometheus. Shows overall cluster CPU / Memory / Filesystem usage as well as individual pod, containers, systemd services statistics. Uses cAdvisor metrics only."
	editable:             true
	fiscalYearStartMonth: 0
	gnetId:               14205
	graphTooltip:         0
	id:                   5
	links:                []
	liveNow:              false
	panels: [{
		collapsed: false
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 0
		}

		id:     34
		panels: []
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "Total usage"
		type:  "row"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

				max: 100
				min: 0
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "rgba(50, 172, 45, 0.97)"
						value: null
					}, {
						color: "rgba(237, 129, 40, 0.89)"
						value: 65
					}, {
						color: "rgba(245, 54, 54, 0.9)"
						value: 90
					}]
				}

				unit: "percent"
			}

			overrides: []
		}

		gridPos: {
			h: 5
			w: 8
			x: 0
			y: 1
		}

		id:            4
		links:         []
		maxDataPoints: 100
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

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			expr:           "sum (container_memory_working_set_bytes{id=\"/\",kubernetes_io_hostname=~\"^$Node$\"}) / sum (machine_memory_bytes{kubernetes_io_hostname=~\"^$Node$\"}) * 100"
			interval:       "10s"
			intervalFactor: 1
			refId:          "A"
			step:           10
		}]

		title: "Cluster memory usage"
		type:  "gauge"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

				max: 100
				min: 0
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "rgba(50, 172, 45, 0.97)"
						value: null
					}, {
						color: "rgba(237, 129, 40, 0.89)"
						value: 65
					}, {
						color: "rgba(245, 54, 54, 0.9)"
						value: 90
					}]
				}

				unit: "percent"
			}

			overrides: []
		}

		gridPos: {
			h: 5
			w: 8
			x: 8
			y: 1
		}

		id:            6
		links:         []
		maxDataPoints: 100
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

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			expr:           "sum (rate (container_cpu_usage_seconds_total{id=\"/\",kubernetes_io_hostname=~\"^$Node$\"}[1m])) / sum (machine_cpu_cores{kubernetes_io_hostname=~\"^$Node$\"}) * 100"
			interval:       "10s"
			intervalFactor: 1
			refId:          "A"
			step:           10
		}]

		title: "Cluster CPU usage (1m avg)"
		type:  "gauge"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

				max: 100
				min: 0
				thresholds: {
					mode: "absolute"
					steps: [{
						color: "rgba(50, 172, 45, 0.97)"
						value: null
					}, {
						color: "rgba(237, 129, 40, 0.89)"
						value: 65
					}, {
						color: "rgba(245, 54, 54, 0.9)"
						value: 90
					}]
				}

				unit: "percent"
			}

			overrides: []
		}

		gridPos: {
			h: 5
			w: 8
			x: 16
			y: 1
		}

		id:            7
		links:         []
		maxDataPoints: 100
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

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			expr:           "sum (container_fs_usage_bytes{device=~\"^/dev/[sv]d[a-z][1-9]$\",id=\"/\",kubernetes_io_hostname=~\"^$Node$\"}) / sum (container_fs_limit_bytes{device=~\"^/dev/[sv]d[a-z][1-9]$\",id=\"/\",kubernetes_io_hostname=~\"^$Node$\"}) * 100"
			interval:       "10s"
			intervalFactor: 1
			legendFormat:   ""
			metric:         ""
			refId:          "A"
			step:           10
		}]

		title: "Cluster filesystem usage"
		type:  "gauge"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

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

				unit: "bytes"
			}

			overrides: []
		}

		gridPos: {
			h: 3
			w: 4
			x: 0
			y: 6
		}

		id:            9
		links:         []
		maxDataPoints: 100
		options: {
			colorMode:   "none"
			graphMode:   "none"
			justifyMode: "auto"
			orientation: "horizontal"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:     "code"
			expr:           "sum (container_memory_working_set_bytes{id=\"/\",kubernetes_io_hostname=~\"^$Node$\"})"
			interval:       "10s"
			intervalFactor: 1
			range:          true
			refId:          "A"
			step:           10
		}]

		title: "Used"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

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

				unit: "bytes"
			}

			overrides: []
		}

		gridPos: {
			h: 3
			w: 4
			x: 4
			y: 6
		}

		id:            10
		links:         []
		maxDataPoints: 100
		options: {
			colorMode:   "none"
			graphMode:   "none"
			justifyMode: "auto"
			orientation: "horizontal"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			expr:           "sum (machine_memory_bytes{kubernetes_io_hostname=~\"^$Node$\"})"
			interval:       "10s"
			intervalFactor: 1
			refId:          "A"
			step:           10
		}]

		title: "Total"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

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

				unit: "none"
			}

			overrides: []
		}

		gridPos: {
			h: 3
			w: 4
			x: 8
			y: 6
		}

		id:            11
		links:         []
		maxDataPoints: 100
		options: {
			colorMode:   "none"
			graphMode:   "none"
			justifyMode: "auto"
			orientation: "horizontal"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			expr:           "sum (rate (container_cpu_usage_seconds_total{id=\"/\",kubernetes_io_hostname=~\"^$Node$\"}[1m]))"
			interval:       "10s"
			intervalFactor: 1
			refId:          "A"
			step:           10
		}]

		title: "Used"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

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

				unit: "none"
			}

			overrides: []
		}

		gridPos: {
			h: 3
			w: 4
			x: 12
			y: 6
		}

		id:            12
		links:         []
		maxDataPoints: 100
		options: {
			colorMode:   "none"
			graphMode:   "none"
			justifyMode: "auto"
			orientation: "horizontal"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			expr:           "sum (machine_cpu_cores{kubernetes_io_hostname=~\"^$Node$\"})"
			interval:       "10s"
			intervalFactor: 1
			refId:          "A"
			step:           10
		}]

		title: "Total"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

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

				unit: "bytes"
			}

			overrides: []
		}

		gridPos: {
			h: 3
			w: 4
			x: 16
			y: 6
		}

		id:            13
		links:         []
		maxDataPoints: 100
		options: {
			colorMode:   "none"
			graphMode:   "none"
			justifyMode: "auto"
			orientation: "horizontal"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			expr:           "sum (container_fs_usage_bytes{device=~\"^/dev/[sv]d[a-z][1-9]$\",id=\"/\",kubernetes_io_hostname=~\"^$Node$\"})"
			interval:       "10s"
			intervalFactor: 1
			refId:          "A"
			step:           10
		}]

		title: "Used"
		type:  "stat"
	}, {
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		fieldConfig: {
			defaults: {
				color: mode: "thresholds"

				decimals: 2
				mappings: [{
					options: {
						match: "null"
						result: text: "N/A"
					}

					type: "special"
				}]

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

				unit: "bytes"
			}

			overrides: []
		}

		gridPos: {
			h: 3
			w: 4
			x: 20
			y: 6
		}

		id:            14
		links:         []
		maxDataPoints: 100
		options: {
			colorMode:   "none"
			graphMode:   "none"
			justifyMode: "auto"
			orientation: "horizontal"
			reduceOptions: {
				calcs: [
					"lastNotNull",
				]

				fields: ""
				values: false
			}

			textMode: "auto"
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			expr:           "sum (container_fs_limit_bytes{device=~\"^/dev/[sv]d[a-z][1-9]$\",id=\"/\",kubernetes_io_hostname=~\"^$Node$\"})"
			interval:       "10s"
			intervalFactor: 1
			refId:          "A"
			step:           10
		}]

		title: "Total"
		type:  "stat"
	}, {
		collapsed: false
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 9
		}

		id:     35
		panels: []
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "Pods CPU usage"
		type:  "row"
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
					axisLabel:        "cores"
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

					insertNulls:       false
					lineInterpolation: "stepAfter"
					lineWidth:         2
					pointSize:         5
					scaleDistribution: type: "linear"

					showPoints: "never"
					spanNulls:  true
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

				unit: "none"
			}

			overrides: []
		}

		gridPos: {
			h: 7
			w: 24
			x: 0
			y: 10
		}

		id:    17
		links: []
		options: {
			legend: {
				calcs: [
					"mean",
					"lastNotNull",
				]

				displayMode: "table"
				placement:   "right"
				showLegend:  true
			}

			tooltip: {
				mode: "multi"
				sort: "desc"
			}
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:     "code"
			expr:           "sum (rate (container_cpu_usage_seconds_total{image!=\"\",kubernetes_io_hostname=~\"^$Node$\", namespace=~\"$namespace\"}[1m])) by (pod)"
			interval:       "10s"
			intervalFactor: 1
			legendFormat:   "{{ pod }}"
			metric:         "container_cpu"
			range:          true
			refId:          "A"
			step:           10
		}]

		title: "Pods CPU usage (1m avg)"
		type:  "timeseries"
	}, {
		collapsed: false
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 17
		}

		id:     39
		panels: []
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "Pods memory usage"
		type:  "row"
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

					insertNulls:       false
					lineInterpolation: "stepAfter"
					lineWidth:         2
					pointSize:         5
					scaleDistribution: type: "linear"

					showPoints: "never"
					spanNulls:  true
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

				unit: "bytes"
			}

			overrides: []
		}

		gridPos: {
			h: 7
			w: 24
			x: 0
			y: 18
		}

		id:    25
		links: []
		options: {
			legend: {
				calcs: [
					"mean",
					"lastNotNull",
				]

				displayMode: "table"
				placement:   "right"
				showLegend:  true
				width:       200
			}

			tooltip: {
				mode: "multi"
				sort: "desc"
			}
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:     "code"
			expr:           "sum (container_memory_working_set_bytes{image!=\"\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}) by (pod)"
			interval:       "10s"
			intervalFactor: 1
			legendFormat:   "{{ pod }}"
			metric:         "container_memory_usage:sort_desc"
			range:          true
			refId:          "A"
			step:           10
		}]

		title: "Pods memory usage"
		type:  "timeseries"
	}, {
		collapsed: false
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 25
		}

		id:     33
		panels: []
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "Network I/O pressure"
		type:  "row"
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
					fillOpacity:      10
					gradientMode:     "none"
					hideFrom: {
						legend:  false
						tooltip: false
						viz:     false
					}

					insertNulls:       false
					lineInterpolation: "linear"
					lineWidth:         2
					pointSize:         5
					scaleDistribution: type: "linear"

					showPoints: "never"
					spanNulls:  true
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
			h: 6
			w: 24
			x: 0
			y: 26
		}

		id:    32
		links: []
		options: {
			legend: {
				calcs: [
					"mean",
					"lastNotNull",
				]

				displayMode: "list"
				placement:   "bottom"
				showLegend:  false
				width:       200
			}

			tooltip: {
				mode: "multi"
				sort: "none"
			}
		}

		pluginVersion: "10.1.5"
		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:     "code"
			expr:           "sum (rate (container_network_receive_bytes_total{kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m]))"
			interval:       "10s"
			intervalFactor: 1
			legendFormat:   "Received"
			metric:         "network"
			range:          true
			refId:          "A"
			step:           10
		}, {
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			editorMode:     "code"
			expr:           "- sum (rate (container_network_transmit_bytes_total{kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m]))"
			interval:       "10s"
			intervalFactor: 1
			legendFormat:   "Sent"
			metric:         "network"
			range:          true
			refId:          "B"
			step:           10
		}]

		title: "Network I/O pressure"
		type:  "timeseries"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 32
		}

		id: 37
		panels: [{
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
						axisLabel:        "cores"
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

						insertNulls:       false
						lineInterpolation: "stepAfter"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
						}, {
							color: "red"
							value: 80
						}]
					}

					unit: "none"
				}

				overrides: []
			}

			gridPos: {
				h: 7
				w: 24
				x: 0
				y: 33
			}

			id:    24
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "right"
					showLegend:  true
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (rate (container_cpu_usage_seconds_total{image!=\"\",name=~\"^k8s_.*\",container_name!=\"POD\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (container_name, pod)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "pod: {{ pod }} | {{ container_name }}"
				metric:         "container_cpu"
				range:          true
				refId:          "A"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (rate (container_cpu_usage_seconds_total{image!=\"\",name!~\"^k8s_.*\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (kubernetes_io_hostname, name, image)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "docker: {{ kubernetes_io_hostname }} | {{ image }} ({{ name }})"
				metric:         "container_cpu"
				range:          true
				refId:          "B"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (rate (container_cpu_usage_seconds_total{rkt_container_name!=\"\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (kubernetes_io_hostname, rkt_container_name)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "rkt: {{ kubernetes_io_hostname }} | {{ rkt_container_name }}"
				metric:         "container_cpu"
				range:          true
				refId:          "C"
				step:           10
			}]

			title: "Containers CPU usage (1m avg)"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "Containers CPU usage"
		type:  "row"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 33
		}

		id: 41
		panels: [{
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

						insertNulls:       false
						lineInterpolation: "stepAfter"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
						}, {
							color: "red"
							value: 80
						}]
					}

					unit: "bytes"
				}

				overrides: []
			}

			gridPos: {
				h: 7
				w: 24
				x: 0
				y: 41
			}

			id:    27
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "right"
					showLegend:  true
					width:       200
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (container_memory_working_set_bytes{image!=\"\",name=~\"^k8s_.*\",container_name!=\"POD\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}) by (container_name, pod)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "pod: {{ pod }} | {{ container_name }}"
				metric:         "container_memory_usage:sort_desc"
				range:          true
				refId:          "A"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (container_memory_working_set_bytes{image!=\"\",name!~\"^k8s_.*\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}) by (kubernetes_io_hostname, name, image)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "docker: {{ kubernetes_io_hostname }} | {{ image }} ({{ name }})"
				metric:         "container_memory_usage:sort_desc"
				range:          true
				refId:          "B"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (container_memory_working_set_bytes{rkt_container_name!=\"\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}) by (kubernetes_io_hostname, rkt_container_name)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "rkt: {{ kubernetes_io_hostname }} | {{ rkt_container_name }}"
				metric:         "container_memory_usage:sort_desc"
				range:          true
				refId:          "C"
				step:           10
			}]

			title: "Containers memory usage"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "Containers memory usage"
		type:  "row"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 34
		}

		id: 36
		panels: [{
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
						axisLabel:        "cores"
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

						insertNulls:       false
						lineInterpolation: "stepAfter"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
						}, {
							color: "red"
							value: 80
						}]
					}

					unit: "none"
				}

				overrides: []
			}

			gridPos: {
				h: 7
				w: 24
				x: 0
				y: 49
			}

			id:    23
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "right"
					showLegend:  true
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (rate (container_cpu_usage_seconds_total{systemd_service_name!=\"\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (systemd_service_name)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "{{ systemd_service_name }}"
				metric:         "container_cpu"
				range:          true
				refId:          "A"
				step:           10
			}]

			title: "System services CPU usage (1m avg)"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "System services CPU usage"
		type:  "row"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 35
		}

		id: 40
		panels: [{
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

						insertNulls:       false
						lineInterpolation: "stepAfter"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
						}, {
							color: "red"
							value: 80
						}]
					}

					unit: "bytes"
				}

				overrides: []
			}

			gridPos: {
				h: 7
				w: 24
				x: 0
				y: 57
			}

			id:    26
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "right"
					showLegend:  true
					width:       200
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (container_memory_working_set_bytes{systemd_service_name!=\"\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}) by (systemd_service_name)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "{{ systemd_service_name }}"
				metric:         "container_memory_usage:sort_desc"
				range:          true
				refId:          "A"
				step:           10
			}]

			title: "System services memory usage"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "System services memory usage"
		type:  "row"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 36
		}

		id: 38
		panels: [{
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
						axisLabel:        "cores"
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

						insertNulls:       false
						lineInterpolation: "stepAfter"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
						}, {
							color: "red"
							value: 80
						}]
					}

					unit: "none"
				}

				overrides: []
			}

			gridPos: {
				h: 14
				w: 24
				x: 0
				y: 65
			}

			id:    20
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "bottom"
					showLegend:  true
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (rate (container_cpu_usage_seconds_total{id!=\"/\",kubernetes_io_hostname=~\"^$Node$\"}[1m])) by (id)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "{{ id }}"
				metric:         "container_cpu"
				range:          true
				refId:          "A"
				step:           10
			}]

			title: "All processes CPU usage (1m avg)"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "All processes CPU usage"
		type:  "row"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 37
		}

		id: 42
		panels: [{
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

						insertNulls:       false
						lineInterpolation: "stepAfter"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
						}, {
							color: "red"
							value: 80
						}]
					}

					unit: "bytes"
				}

				overrides: []
			}

			gridPos: {
				h: 14
				w: 24
				x: 0
				y: 45
			}

			id:    28
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "bottom"
					showLegend:  true
					width:       200
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				expr:           "sum (container_memory_working_set_bytes{id!=\"/\",kubernetes_io_hostname=~\"^$Node$\"}) by (id)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "{{ id }}"
				metric:         "container_memory_usage:sort_desc"
				refId:          "A"
				step:           10
			}]

			title: "All processes memory usage"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "All processes memory usage"
		type:  "row"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 38
		}

		id: 43
		panels: [{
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
						fillOpacity:      10
						gradientMode:     "none"
						hideFrom: {
							legend:  false
							tooltip: false
							viz:     false
						}

						insertNulls:       false
						lineInterpolation: "linear"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
				h: 7
				w: 24
				x: 0
				y: 67
			}

			id:    16
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "right"
					showLegend:  true
					width:       200
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (rate (container_network_receive_bytes_total{image!=\"\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (pod)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "-> {{ pod }}"
				metric:         "network"
				range:          true
				refId:          "A"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "- sum (rate (container_network_transmit_bytes_total{image!=\"\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (pod)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "<- {{ pod }}"
				metric:         "network"
				range:          true
				refId:          "B"
				step:           10
			}]

			title: "Pods network I/O (1m avg)"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "Pods network I/O"
		type:  "row"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 39
		}

		id: 44
		panels: [{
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
						fillOpacity:      10
						gradientMode:     "none"
						hideFrom: {
							legend:  false
							tooltip: false
							viz:     false
						}

						insertNulls:       false
						lineInterpolation: "linear"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
				h: 7
				w: 24
				x: 0
				y: 75
			}

			id:    30
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "right"
					showLegend:  true
					width:       200
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				expr:           "sum (rate (container_network_receive_bytes_total{image!=\"\",name=~\"^k8s_.*\",kubernetes_io_hostname=~\"^$Node$\"}[1m])) by (container_name, pod)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "-> pod: {{ pod }} | {{ container_name }}"
				metric:         "network"
				refId:          "B"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "- sum (rate (container_network_transmit_bytes_total{image!=\"\",name=~\"^k8s_.*\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (container_name, pod)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "<- pod: {{ pod }} | {{ container_name }}"
				metric:         "network"
				range:          true
				refId:          "D"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (rate (container_network_receive_bytes_total{image!=\"\",name!~\"^k8s_.*\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (kubernetes_io_hostname, name, image)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "-> docker: {{ kubernetes_io_hostname }} | {{ image }} ({{ name }})"
				metric:         "network"
				range:          true
				refId:          "A"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "- sum (rate (container_network_transmit_bytes_total{image!=\"\",name!~\"^k8s_.*\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (kubernetes_io_hostname, name, image)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "<- docker: {{ kubernetes_io_hostname }} | {{ image }} ({{ name }})"
				metric:         "network"
				range:          true
				refId:          "C"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				editorMode:     "code"
				expr:           "sum (rate (container_network_transmit_bytes_total{rkt_container_name!=\"\",kubernetes_io_hostname=~\"^$Node$\",namespace=~\"$namespace\"}[1m])) by (kubernetes_io_hostname, rkt_container_name)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "-> rkt: {{ kubernetes_io_hostname }} | {{ rkt_container_name }}"
				metric:         "network"
				range:          true
				refId:          "E"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				expr:           "- sum (rate (container_network_transmit_bytes_total{rkt_container_name!=\"\",kubernetes_io_hostname=~\"^$Node$\"}[1m])) by (kubernetes_io_hostname, rkt_container_name)"
				hide:           false
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "<- rkt: {{ kubernetes_io_hostname }} | {{ rkt_container_name }}"
				metric:         "network"
				refId:          "F"
				step:           10
			}]

			title: "Containers network I/O (1m avg)"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "Containers network I/O"
		type:  "row"
	}, {
		collapsed: true
		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		gridPos: {
			h: 1
			w: 24
			x: 0
			y: 40
		}

		id: 45
		panels: [{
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
						fillOpacity:      10
						gradientMode:     "none"
						hideFrom: {
							legend:  false
							tooltip: false
							viz:     false
						}

						insertNulls:       false
						lineInterpolation: "linear"
						lineWidth:         2
						pointSize:         5
						scaleDistribution: type: "linear"

						showPoints: "never"
						spanNulls:  true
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
				h: 14
				w: 24
				x: 0
				y: 48
			}

			id:    29
			links: []
			options: {
				legend: {
					calcs: [
						"mean",
						"lastNotNull",
					]

					displayMode: "table"
					placement:   "bottom"
					showLegend:  true
					width:       200
				}

				tooltip: {
					mode: "multi"
					sort: "desc"
				}
			}

			pluginVersion: "10.1.5"
			targets: [{
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				expr:           "sum (rate (container_network_receive_bytes_total{id!=\"/\",kubernetes_io_hostname=~\"^$Node$\"}[1m])) by (id)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "-> {{ id }}"
				metric:         "network"
				refId:          "A"
				step:           10
			}, {
				datasource: {
					type: "prometheus"
					uid:  "${datasource}"
				}

				expr:           "- sum (rate (container_network_transmit_bytes_total{id!=\"/\",kubernetes_io_hostname=~\"^$Node$\"}[1m])) by (id)"
				interval:       "10s"
				intervalFactor: 1
				legendFormat:   "<- {{ id }}"
				metric:         "network"
				refId:          "B"
				step:           10
			}]

			title: "All processes network I/O (1m avg)"
			type:  "timeseries"
		}]

		targets: [{
			datasource: {
				type: "prometheus"
				uid:  "${datasource}"
			}

			refId: "A"
		}]

		title: "All processes network I/O"
		type:  "row"
	}]

	refresh:       "30s"
	schemaVersion: 38
	style:         "dark"
	tags:          []
	templating: list: [{
		allValue: ".*"
		current: {
			selected: false
			text:     "All"
			value:    "$__all"
		}

		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		definition: ""
		hide:       0
		includeAll: true
		multi:      false
		name:       "Node"
		options:    []
		query: {
			query: "label_values(kubernetes_io_hostname)"
			refId: "victoriametrics-Node-Variable-Query"
		}

		refresh:        1
		regex:          ""
		skipUrlSync:    false
		sort:           0
		tagValuesQuery: ""
		tagsQuery:      ""
		type:           "query"
		useTags:        false
	}, {
		current: {
			selected: false
			text:     "victoriametrics"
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
	}, {
		current: {
			selected: false
			text:     "All"
			value:    "$__all"
		}

		datasource: {
			type: "prometheus"
			uid:  "${datasource}"
		}

		definition: "label_values(kube_pod_labels,namespace)"
		hide:       0
		includeAll: true
		multi:      false
		name:       "namespace"
		options:    []
		query: {
			query: "label_values(kube_pod_labels,namespace)"
			refId: "PrometheusVariableQueryEditor-VariableQuery"
		}

		refresh:     1
		regex:       ""
		skipUrlSync: false
		sort:        1
		type:        "query"
	}]

	time: {
		from: "now-12h"
		to:   "now"
	}

	timepicker: {
		refresh_intervals: [
			"5s",
			"10s",
			"30s",
			"1m",
			"5m",
			"15m",
			"30m",
			"1h",
			"2h",
			"1d",
		]

		time_options: [
			"5m",
			"15m",
			"1h",
			"6h",
			"12h",
			"24h",
			"2d",
			"7d",
			"30d",
		]
	}

	timezone:  "browser"
	title:     "Kubernetes Cluster"
	uid:       "QvShwtSIz"
	version:   1
	weekStart: ""
}
