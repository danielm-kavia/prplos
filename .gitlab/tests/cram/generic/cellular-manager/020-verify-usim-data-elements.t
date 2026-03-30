Create R alias:
  $ alias R="${CRAM_REMOTE_COMMAND:-}"

  $ logger -t cram "Starting with 020-verify-usim-data-elements.t test"

Read and verify TrustedElements:

  $ R "'ba-cli -l -j TrustedElements.SIM.1.IMSI\?' | sed '/^$/d'"
  \[\[TrustedElements.SIM.1.IMSI="\d{15}"\]\] (re)

  $ R "'ba-cli -l -j TrustedElements.SIM.2.IMSI\?' | sed '/^$/d'"
  \[\[TrustedElements.SIM.2.IMSI="\d{15}"\]\] (re)

  $ R "'ba-cli -l -j TrustedElements.SIM.1.ICCID\?' | sed '/^$/d'"
  \[\[TrustedElements.SIM.1.ICCID="\d{20}"\]\] (re)

  $ R "'ba-cli -l -j TrustedElements.SIM.2.ICCID\?' | sed '/^$/d'"
  \[\[TrustedElements.SIM.2.ICCID=""\]\]

  $ R "'ba-cli -l -j TrustedElements.SIM.1.MSISDN\?' | sed '/^$/d'"
  \[\[TrustedElements.SIM.1.MSISDN="\d{15}"\]\] (re)

  $ R "'ba-cli -l -j TrustedElements.SIM.2.MSISDN\?' | sed '/^$/d'"
  \[\[TrustedElements.SIM.2.MSISDN=""\]\]

  $ R "'ba-cli -l -j TrustedElements.SIM.1.Status\?' | sed '/^$/d'"
  \[\[TrustedElements.SIM.1.Status="Valid"\]\]

  $ R "'ba-cli -l -j TrustedElements.SIM.2.Status\?' | sed '/^$/d'"
  \[\[TrustedElements.SIM.2.Status="None"\]\]

  $ logger -t cram "Completed with 020-verify-usim-data-elements.t test"
