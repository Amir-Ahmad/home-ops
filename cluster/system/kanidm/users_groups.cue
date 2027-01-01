package kube

app: (_appName): object: namespaced: {
	KanidmPersonAccount: [string]: spec: kanidmRef: name: "kanidm"
	KanidmGroup: [string]: spec: kanidmRef: name:         "kanidm"

	KanidmPersonAccount: amir: spec: personAttributes: {
		displayname: "Amir"
		mail:        [globals.email]
	}

	KanidmPersonAccount: alex: spec: personAttributes: {
		displayname: "Alex"
		mail:        [globals.alexEmail]
	}

	// Superadmins group will have access to all groups and admin functions.
	KanidmGroup: superadmins: spec: members: ["amir"]
	KanidmGroup: ha: spec: members:          ["amir", "alex"]
}
