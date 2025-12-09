# Packages
suppressMessages({
  library(cli)
  library(lubridate)
  library(glue)
  library(ntfy)
  library(RCurl)
})

# Setup
ntfy_topic <- "ocs_status_datasus_ftp"

cli_h1("Check DataSUS FTP server")
ntfy_send(
  message = glue("Checking DataSUS FTP status: {lubridate::now()}"),
  topic = ntfy_topic
)
datasus_ftp_connection <- RCurl::url.exists(
  "ftp.datasus.gov.br",
  .opts = list(timeout = 260)
)

if (datasus_ftp_connection == TRUE) {
  cli_alert_info("DataSUS FTP server is up and reachable.")
  ntfy_send(
    message = glue("DataSUS FTP server is up and reachable."),
    topic = ntfy_topic
  )
} else {
  cli_alert_warning(
    "It appears that DataSUS FTP is down or not reachable."
  )
  ntfy_send(
    message = glue("It appears that DataSUS FTP is down or not reachable."),
    topic = ntfy_topic
  )
}
ntfy_send(message = glue("Status check job end: {now()}"), topic = ntfy_topic)
cli_h1("END")
