{{/* Generate basic labels for app */}}
{{- define "my-app-mini.labels" -}}
app: {{ .Values.labels.app }}
env: {{ .Values.labels.env }}
owner: {{ .Values.labels.owner }}
{{- end -}}
