Create R alias:

  $ alias R="${CRAM_REMOTE_COMMAND:-}"

  $ logger -t cram "Starting with 060-verify-access-point.t testcase"

Read and verify AccessPointNumberOfEntries:

  $ R "ba-cli Cellular.AccessPointNumberOfEntries\?" | sed '/^$/d'
  2

  $ R "ba-cli -j -l Cellular.AccessPoint.\?" | jq --sort-keys '.[0]'

  $ R logger -t cram "Completed with 060-verify-access-point.t testcase"
