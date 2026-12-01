#!/bin/sh
# Map lowercase Supervisor option env vars to the uppercase names the
# avrmqtt binary expects. Each uppercase var is exported only when the
# corresponding lowercase option var is non-empty, so the binary's
# built-in defaults still apply when an option is left blank.
# No secrets are hardcoded here; values come from the container env.

[ -n "$mqtt_broker" ]     && export MQTT_BROKER="$mqtt_broker"
[ -n "$mqtt_user" ]       && export MQTT_USER="$mqtt_user"
[ -n "$mqtt_password" ]   && export MQTT_PASSWORD="$mqtt_password"
[ -n "$topic" ]           && export TOPIC="$topic"
[ -n "$avr_host" ]        && export AVR_HOST="$avr_host"
[ -n "$avr_http_port" ]   && export AVR_HTTP_PORT="$avr_http_port"
[ -n "$avr_telnet_port" ] && export AVR_TELNET_PORT="$avr_telnet_port"
[ -n "$log_level" ]       && export LOG_LEVEL="$log_level"

exec "$@"
