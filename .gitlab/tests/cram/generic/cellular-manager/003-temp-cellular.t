Create R alias:

  $ alias R="${CRAM_REMOTE_COMMAND:-}"

  $ R logger -t cram "Starting cellular manager test"

  $ R "ls /etc/init.d/modemmanager"

  $ R "ls /etc/init.d/mod*"

  $ R "mmcli -L"

  $ R "mmcli -m 0"

  $ R "mmcli -m 0 -i any"

  $ R "mmcli -m 0 --signal-get"

  $ R "mmcli -m 1"

  $ R "mmcli -m 1 -i any"

  $ R "mmcli -m 0 --signal-get"

  $ R "ubus-cli TrustedElements.?"

  $ R "ubus-cli Cellular.?"

  $ R "ubus-cli Device.SessionManagement.?"
