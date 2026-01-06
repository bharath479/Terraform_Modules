
variable "template_gcs_path1" {
  type = string
  default = "gs://my-bucket/templates/template_file"
}

variable "temp_gcs_location1" {
  type = string
  default = "gs://my-bucket/tmp_dir"
}

variable "input_bucket1" {
  type = string
  default = "gs://tf-test-bucket1"
}

variable "output_topic1" {
  type = string
  default = "dataflow-job1"
}

variable "template_gcs_path2" {
  type = string
  default = "gs://my-bucket/templates/template_file_2"
}
variable "temp_gcs_location2" {
  type = string
  default = "gs://my-bucket/tmp_dir_2"
}
variable "input_bucket2" {
  type = string
  default = "gs://tf-test-bucket2"
}
variable "output_topic2" {
  type = string
  default = "dataflow-job2"
}
variable "dataflow_job_name1" {
  type = string
  default = "tf-test-dataflow-job1"
}
variable "dataflow_job_name2" {
  type = string
  default = "tf-test-dataflow-job2"
}

resource "google_dataflow_job" "pubsub_stream" {
  name               = var.dataflow_job_name1
  template_gcs_path  = var.template_gcs_path1
  temp_gcs_location  = var.temp_gcs_location1
  enable_streaming_engine = true
  parameters = {
    inputFilePattern = "${var.input_bucket1}/*.json"
    outputTopic      = var.output_topic1
  }
  on_delete = "cancel"
}

resource "google_dataflow_job" "pubsub_stream2" {
  name               = var.dataflow_job_name2
  template_gcs_path  = var.template_gcs_path2
  temp_gcs_location  = var.temp_gcs_location2
  enable_streaming_engine = true
  parameters = {
    inputFilePattern = "${var.input_bucket2}/*.csv"
    outputTopic      = var.output_topic2
  }
  on_delete = "cancel"
}

output "dataflow_job1_name" {
  value = google_dataflow_job.pubsub_stream.name
}

output "dataflow_job2_name" {
  value = google_dataflow_job.pubsub_stream2.name
}