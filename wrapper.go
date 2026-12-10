// Command wrapper maps lowercase Supervisor option environment variables to
// the uppercase names the avrmqtt binary reads, then replaces itself with the
// target command (default /usr/bin/avrmqtt) so the bridge becomes PID 1 and
// receives container signals directly.
//
// Only non-empty lowercase option vars are exported, so the binary's built-in
// defaults still apply when an option is left blank. No secrets are hardcoded;
// all values come from the container environment.
package main

import (
	"os"
	"syscall"
)

func main() {
	pairs := [][2]string{
		{"mqtt_broker", "MQTT_BROKER"},
		{"mqtt_user", "MQTT_USER"},
		{"mqtt_password", "MQTT_PASSWORD"},
		// The binary's rconfig auto-env derives MQTT_TOPIC from the MQTTTopic
		// field name; TOPIC is kept as a legacy alias but is not read by the
		// binary. Mapping topic -> TOPIC only (v1.1.1) left the bridge on its
		// default topic "avr" instead of the configured one.
		{"topic", "MQTT_TOPIC"},
		{"topic", "TOPIC"},
		{"avr_host", "AVR_HOST"},
		{"avr_http_port", "AVR_HTTP_PORT"},
		{"avr_telnet_port", "AVR_TELNET_PORT"},
		{"log_level", "LOG_LEVEL"},
	}
	for _, p := range pairs {
		if v := os.Getenv(p[0]); v != "" {
			os.Setenv(p[1], v)
		}
	}

	if len(os.Args) < 2 {
		os.Args = append(os.Args, "/usr/bin/avrmqtt")
	}

	// Replace this process image with the target (bridge becomes PID 1).
	if err := syscall.Exec(os.Args[1], os.Args[1:], os.Environ()); err != nil {
		os.Stderr.WriteString("wrapper: exec " + os.Args[1] + ": " + err.Error() + "\n")
		os.Exit(1)
	}
}
