package kube

// Patterns are relative to each PVC's snapshot root.
_kopiaIgnore: {
	// Keep Paseo state, Pi sessions and managed workspaces. Anchor exclusions
	// at the PVC root so they don't match files inside working trees.
	"paseo-paseo-home": """
		/.cache/
		/.local/share/mise/downloads/
		/.local/share/mise/http-tarballs/
		/.local/share/mise/installs/
		/.local/share/mise/shims/
		/.gradle/caches/
		/.gradle/daemon/
		/.gradle/native/
		/.gradle/wrapper/
		/.gradle/jdks/
		/.gradle/kotlin-profile/
		/.pub-cache/
		/.dartServer/
		/.android/cache/
		/.android/avd/
		/.android/cli/
		/.android/bin/
		/.npm/
		/go/pkg/mod/
		/go/pkg/sumdb/
		/.config/go/telemetry/
		/.pi/agent/bin/
		/.pi/agent/models-store.json
		/.paseo/models/
		/.paseo/run/
		/.paseo/runtime/
		/.paseo/terminal-worker/
		/.paseo/*.log
		/.paseo/daemon.log.txt
		/.paseo/paseo.pid
		/.paseo/worker-owner-endpoint.json

		"""

	// Only ignore build/ directly under a top-level workspace directory.
	"paseo-paseo-workspace": """
		**/.dart_tool/
		**/.gradle/
		**/.kotlin/
		**/.cxx/
		**/node_modules/
		**/__pycache__/
		**/.pytest_cache/
		**/.ruff_cache/
		**/.venv/
		/*/build/

		"""

	// These datasources are taken externally and we don't need to back up.
	"media-zilean": """
		/DMMHashlists/
		/title.basics.tsv

		"""

	// As kopia is already backing up every database with long retention, we only need to back up the "last" directory.
	// This ignores the other directories.
	"databases-postgres-backup": """
		daily/
		monthly/
		weekly/

		"""
}
