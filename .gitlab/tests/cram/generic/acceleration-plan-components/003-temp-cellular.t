Create R alias:

  $ alias R="${CRAM_REMOTE_COMMAND:-}"

  $ R logger -t cram "Starting cellular manager test"

  $ R "ls /etc/init.d/modemmanager"
  /etc/init.d/modemmanager

  $ R 'ba-cli "TrustedElements.SIM+{IMSI=\"230020204209398\"}"' 2>/dev/null
  $ R 'ba-cli "TrustedElements.SIM+{IMSI=\"230020204209396\"}"' 2>/dev/null
  $ R 'ba-cli "Cellular.AccessPoint.[Type==\"default\"].APN=\"internet\""' 2>/dev/null
  $ R 'ba-cli "Cellular.Interface.[Name==\"wwan0\"].SIMReferenceList=\"Device.TrustedElements.SIM.6.,Device.TrustedElements.SIM.7.\""' 2>/dev/null
  $ R 'ba-cli "Cellular.Interface.[Name==\"wwan0\"].Status?"' 2>/dev/null

  $ R "mmcli -m 0"

  $ R "mmcli -m 0 -i any"

  $ R "mmcli -m 0 --signal-get"

  $ R "mmcli -m 1"

  $ R "mmcli -m 1 -i any"

  $ R "mmcli -m 0 --signal-get"

  $ R "mmcli -m 1 --signal-get"

  $ R "mmcli -m 0 --messaging-list-sms"

  $ R "mmcli -m 1 --messaging-list-sms"

  $ R "ubus-cli TrustedElements.?"

  $ R "ubus-cli Cellular.?"

  $ R "ubus-cli Device.SessionManagement.?"
