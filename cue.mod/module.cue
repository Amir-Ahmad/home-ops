module: "k8s-server.internal"
language: version: "v0.14.1"
deps: {
	"github.com/amir-ahmad/cue-k8s-modules/app@v0": {
		v:       "v0.7.0"
		default: true
	}
	"github.com/amir-ahmad/cue-k8s-modules/k8s-schema@v0": {
		v:       "v0.5.0"
		default: true
	}
}
