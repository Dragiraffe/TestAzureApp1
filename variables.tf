variable "logging_categories" {
  type    = list(string)
  default = null
}

variable "diag_loganalytics_diag_logs" {
  type    = list(string)
  default = ["AllLogs"]
}

variable "diag_loganalytics_metrics" {
  type    = list(string)
  default = ["AllMetrics"]
}

/*variable "enabled_log" {
  type = list(string)
  default = []
}

variable "enabled_metric" {
  type = list(string)
  default = []
}*/


