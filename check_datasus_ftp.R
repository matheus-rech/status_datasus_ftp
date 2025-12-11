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
datasus_ftp_connection <- RCurl::url.exists(
  "ftp.datasus.gov.br",
  .opts = list(timeout = 260)
)

if (datasus_ftp_connection == TRUE) {
  cli_alert_info("DataSUS FTP server is up and reachable.")
  ntfy_send(
    message = glue("DataSUS FTP server is up and reachable. {now()}"),
    tags = tags$white_check_mark,
    topic = ntfy_topic
  )
} else {
  cli_alert_warning(
    "DataSUS FTP is down or not reachable."
  )
  ntfy_send(
    message = glue(
      "DataSUS FTP is down or not reachable. {now()}"
    ),
    tags = tags$rotating_light,
    topic = ntfy_topic
  )
}
cli_h1("END")
