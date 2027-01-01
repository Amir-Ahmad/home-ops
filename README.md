# home-ops

A snapshot of my single-node kubernetes cluster. Applications are defined in CUE, rendered with [Kogen](https://github.com/Amir-Ahmad/kogen), and deployed/reconciled by ArgoCD.

The repo is set up to do multi cluster, as I previously used to run two clusters. Nowadays I'm just running one called "h0".

## Try it

Install [mise](https://mise.jdx.dev/), then from the repository root:

```sh
mise trust
mise install

# generate manifests for emby locally
cd cluster/apps/emby
mise run render h0

# generate just a Deployment
mise run render h0 -k Deployment

# generate the argo app
mise run render-argo h0
```

Generate manifests recursively

```sh
# All manifests
mise exec -- kogen build -p kube -t cluster=h0 ./cluster/...

# All argocd applications
mise exec -- kogen build -p argoapp -t cluster=h0 ./cluster/...
```
