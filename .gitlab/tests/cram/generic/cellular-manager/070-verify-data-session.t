Create R alias:

  $ alias R="{CRAM_REMOTE_COMMAND:-}"

  $ logger -t cram "Starting with 070-verify-data-session.t testcase"

Read and verify SessionNumberOfEntries

  $ R "'ba-cli -j Device.SessionManagement.SessionNumberOfEntries\?' | sed '/^$/d'"
  \[\[Device.SessionManagement.SessionNumberOfEntries=1\]\]


