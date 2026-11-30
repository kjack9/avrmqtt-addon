# AVR MQTT Bridge (Home Assistant Add-on)

Home Assistant add-on wrapping [ghcr.io/kjack9/avrmqtt](https://ghcr.io/kjack9/avrmqtt) (image tag `v1.1.0`, public on GHCR). It bridges a Denon/Marantz AVR over HTTP/telnet to MQTT.

## Installation

1. Open Home Assistant.
2. Add-on Store → menu (⋮) → Add Repository.
3. Enter `https://github.com/kjack9/avrmqtt-addon` and confirm.
4. Find "AVR MQTT Bridge" in the Add-on Store and install it.

## Options

| Option | Default | Description |
|---|---|---|
| `avr_host` | `10.0.104.11` | AVR hostname or IP address |
| `avr_http_port` | `8080` | AVR HTTP port |
| `avr_telnet_port` | `23` | AVR telnet port |
| `topic` | `theater-avr` | Base MQTT topic |
| `mqtt_broker` | `core-mosquitto:1883` | MQTT broker address (host:port) |
| `mqtt_user` | *(empty)* | MQTT username |
| `mqtt_password` | *(empty, secret)* | MQTT password |
| `log_level` | `info` | Log level |

`mqtt_user` and `mqtt_password` are only needed if your MQTT broker requires authentication.
