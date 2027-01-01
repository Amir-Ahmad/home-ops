@extern(embed)

package kube

app: backups: X={
	let _opSecret = "ovh-kopia-\(globals.cluster)-s3-credentials"

	x: externalsecret: "\(X.name)-kopia-repo": access_key_id:     "\(_opSecret)/access_key_id"
	x: externalsecret: "\(X.name)-kopia-repo": secret_access_key: "\(_opSecret)/secret_access_key"
	x: externalsecretSpec: "\(X.name)-kopia-repo": target: template: data: {
		"repository.config": _ @embed(file=repository.config,type=text)
	}

	x: externalsecret: (X.name): KOPIA_PASSWORD: "\(_opSecret)/kopia_password"
	x: externalsecret: "\(X.name)-ssh": SSH_KEY: "n54l-ssh-key/private key"
	x: externalsecretSpec: "\(X.name)-ssh": target: template: data: sshkey: "{{ .SSH_KEY }}\n"
}
