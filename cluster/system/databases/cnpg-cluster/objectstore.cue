package kube

let _ovhSecret = "cnpg-ovh-credentials"

app: (_appName): {
	x: externalsecret: (_ovhSecret): access_key_id:     "ovh-cnpg-\(globals.cluster)-s3-credentials/access_key_id"
	x: externalsecret: (_ovhSecret): secret_access_key: "ovh-cnpg-\(globals.cluster)-s3-credentials/secret_access_key"
	x: externalsecret: (_ovhSecret): aws_region:        "ovh-cnpg-\(globals.cluster)-s3-credentials/aws_region"

	object: namespaced: ObjectStore: ovh: spec: {
		configuration: {
			destinationPath: "s3://example-cnpg/"
			endpointURL:     "https://s3.example.invalid/"
			s3Credentials: {
				accessKeyId: {
					name: _ovhSecret
					key:  "access_key_id"
				}
				secretAccessKey: {
					name: _ovhSecret
					key:  "secret_access_key"
				}
				region: {
					name: _ovhSecret
					key:  "aws_region"
				}
			}
			wal: {
				compression: "lz4"
				maxParallel: 4
			}
		}
		retentionPolicy: "30d"
	}
}
