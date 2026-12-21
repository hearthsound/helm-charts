# Hearthsound Helm charts

The Helm chart repository for [Hearthsound](https://hearthsound.app).

## Install

```console
helm repo add hearthsound https://charts.hearthsound.app
helm install hearthsound hearthsound/hearthsound
```

See [charts/hearthsound/values.yaml](charts/hearthsound/values.yaml) for the
available values.

## Develop

Lint and render the chart with Docker:

```console
docker run --rm -v "$PWD":/w -w /w alpine/helm:3 lint charts/hearthsound
docker run --rm -v "$PWD":/w -w /w alpine/helm:3 template hearthsound charts/hearthsound
```
