{{/*
Expand the name of the chart.
*/}}
{{- define "hearthsound.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "hearthsound.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "hearthsound.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels.
*/}}
{{- define "hearthsound.labels" -}}
helm.sh/chart: {{ include "hearthsound.chart" . }}
{{ include "hearthsound.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels.
*/}}
{{- define "hearthsound.selectorLabels" -}}
app.kubernetes.io/name: {{ include "hearthsound.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Name of the Secret that holds the secret key.
*/}}
{{- define "hearthsound.secretName" -}}
{{- if .Values.secretKey.existingSecret }}
{{- .Values.secretKey.existingSecret }}
{{- else }}
{{- printf "%s-secret" (include "hearthsound.fullname" .) }}
{{- end }}
{{- end }}

{{/*
Name of the ConfigMap that holds hearthsound.toml.
*/}}
{{- define "hearthsound.configName" -}}
{{- printf "%s-config" (include "hearthsound.fullname" .) }}
{{- end }}

{{/*
Name of the PersistentVolumeClaim that holds the data directory.
*/}}
{{- define "hearthsound.dataClaimName" -}}
{{- if .Values.persistence.data.existingClaim }}
{{- .Values.persistence.data.existingClaim }}
{{- else }}
{{- printf "%s-data" (include "hearthsound.fullname" .) }}
{{- end }}
{{- end }}

{{/*
Name of the PersistentVolumeClaim that holds the storage tree.
*/}}
{{- define "hearthsound.storageClaimName" -}}
{{- if .Values.persistence.storage.existingClaim }}
{{- .Values.persistence.storage.existingClaim }}
{{- else }}
{{- printf "%s-storage" (include "hearthsound.fullname" .) }}
{{- end }}
{{- end }}

{{/*
Container image reference. The tag defaults to the chart appVersion; a variant
such as `ytdlp` appends `-<variant>`.
*/}}
{{- define "hearthsound.image" -}}
{{- $tag := default .Chart.AppVersion .Values.image.tag -}}
{{- if .Values.image.variant -}}
{{- $tag = printf "%s-%s" $tag .Values.image.variant -}}
{{- end -}}
{{- printf "%s:%s" .Values.image.repository $tag -}}
{{- end }}
