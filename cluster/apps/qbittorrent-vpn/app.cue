package kube

app: qbittorrent: X={
	common: namespace: "media"

	let host = "qb.\(globals.domainName)"
	let vpn = "\(X.name)-gluetun"

	x: externalsecret: (vpn): WIREGUARD_PRIVATE_KEY: "protonvpn/wireguard_private_key"

	controller: (X.name): {
		x: networkPolicy: {
			allowGateway: true
			allowFrom: {
				prowlarr: ["http"]
				radarr:   ["http"]
				sonarr:   ["http"]
				scryer:   ["http"]
			}
		}

		type: "Deployment"
		spec: strategy: type: "Recreate"
		pod: spec: {
			automountServiceAccountToken: false
			securityContext: fsGroup: 65534
			// Use Gluetun's resolver rather than sending tracker lookups to CoreDNS.
			dnsPolicy: "None"
			dnsConfig: nameservers: ["127.0.0.1"]
		}

		// Native sidecar: establish the tunnel before starting qBittorrent.
		initContainer: gluetun: {
			image:         "qmcgaw/gluetun:v3.41.4"
			restartPolicy: "Always"
			securityContext: capabilities: add: ["NET_ADMIN"]
			envFrom: [{secretRef: name: vpn}]
			env: {
				VPN_SERVICE_PROVIDER:             "protonvpn"
				VPN_TYPE:                         "wireguard"
				WIREGUARD_IMPLEMENTATION:         "kernelspace"
				SERVER_COUNTRIES:                 "Australia"
				PORT_FORWARD_ONLY:                "on"
				VPN_PORT_FORWARDING:              "on"
				VPN_PORT_FORWARDING_UP_COMMAND:   "/bin/sh /hooks/port.sh {{PORT}}"
				VPN_PORT_FORWARDING_DOWN_COMMAND: "/bin/sh /hooks/port.sh 0"
				FIREWALL_INPUT_PORTS:             "8080"
			}
			let health = {
				exec: command: ["/gluetun-entrypoint", "healthcheck"]
				timeoutSeconds: 5
			}
			startupProbe:   health & {periodSeconds: 5, failureThreshold: 36}
			readinessProbe: health
			// Allow Gluetun time to reconnect before restarting the sidecar.
			livenessProbe: health & {periodSeconds: 30, failureThreshold: 6}
			resources: requests: {cpu: "50m", memory: "128Mi"}
		}

		container: app: {
			image: "ghcr.io/home-operations/qbittorrent:5.3.1"
			port: http: port: 8080
			harden: true
			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}
			let defaultConfig = #"""
				[BitTorrent]
				Session\Interface=tun0
				Session\InterfaceName=tun0
				Session\DefaultSavePath=/downloads/qbittorrent/completed
				Session\TempPath=/downloads/qbittorrent/incomplete
				Session\TempPathEnabled=true
				[Network]
				PortForwardingEnabled=false
				[Preferences]
				WebUI\LocalHostAuth=false
				WebUI\AuthSubnetWhitelistEnabled=true
				WebUI\AuthSubnetWhitelist=10.42.0.0/24
				WebUI\ServerDomains="localhost;127.0.0.1;qbittorrent;qbittorrent.media;qbittorrent.media.svc.cluster.local;\#(host)"
				"""#

			// Seed a writable config once, preserving subsequent WebUI changes.
			let startupScript = #"""
				config=/config/qBittorrent/qBittorrent.conf
				if [ ! -f "$config" ]; then
				    mkdir -p "${config%/*}"
				    cat > "$config.tmp" <<'EOF'
				\#(defaultConfig)
				EOF
				    mv "$config.tmp" "$config"
				fi
				exec /entrypoint.sh
				"""#
			command: ["/usr/bin/catatonit", "--", "/bin/sh", "-ec", startupScript]
			readinessProbe: tcpSocket: port: 8080
			resources: {
				requests: {cpu: "100m", memory: "250Mi"}
				limits: memory: "2500Mi"
			}
		}

		volume: hooks: {
			configMap: name: vpn
			mount: gluetun: "/hooks": readOnly: true
		}
		volume: config: {
			persistentVolumeClaim: claimName: "\(X.name)-config"
			mount: app: "/config": {}
		}
		volume: downloads: {
			hostPath: {path: globals.downloadsPath, type: "Directory"}
			mount: app: "/downloads": {}
		}
	}

	// Reset the port on disconnect, even if Proton assigns the same port again.
	configmap: (vpn): data: "port.sh": #"""
		set -eu
		port=$1
		# Forwarding can start before the WebUI is listening.
		for _ in $(seq 1 60); do
		    if wget -q -T 3 -O - --post-data "json={\"listen_port\":$port,\"upnp\":false,\"random_port\":false}" \
		        http://127.0.0.1:8080/api/v2/app/setPreferences; then
		        exit 0
		    fi
		    [ "$port" != 0 ] || exit 0
		    sleep 2
		done
		exit 1
		"""#

	object: namespaced: PersistentVolumeClaim: "\(X.name)-config": spec: {
		resources: requests: storage: "2Gi"
		storageClassName: globals.storageClass
	}

	ingress: (X.name): {
		x: auth: "kanidm"
		hostnames:   [host]
		servicePort: 8080
	}
}
