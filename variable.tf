variable "project" {
  type = string
  default = "glass-ally-479415-q8"
}
variable "credentials" {
  type = string
  default = "C:\\Users\\BharathSaiDadi\\TerraForm\\glass-ally-479415-q8-4a3b829198cf.json"
}
variable "region" {
  type = string
  default = "us-central1"
}
variable "zone" {
  type = string
  default = "us-central1-a"
}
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
variable "pubsub_topic_name1" {
  type = string
  default = "dataflow-job1"
}
variable "pubsub_topic_name2" {
  type = string
  default = "dataflow-job2"
}
variable "pubsub_subscription_name1" {
  type = string
    default = "dataflow-subscription1"
}
variable "pubsub_subscription_name2" {
  type = string
    default = "dataflow-subscription2"
}
variable "bucket_name1" {
  type = string
  default = "tf-test-bucket1"
}
variable "bucket_name2" {
  type = string
  default = "tf-test-bucket2"
}
variable "dataflow_template_path1" {
  type = string
  default = "gs://my-bucket/templates/template_file"
}
variable "dataflow_template_path2" {
  type = string
  default = "gs://my-bucket/templates/template_file_2"
}
variable "dataflow_temp_location1" {
  type = string
  default = "gs://my-bucket/tmp_dir"
}
variable "dataflow_temp_location2" {
  type = string
  default = "gs://my-bucket/tmp_dir_2"
}
variable "dataflow_input_pattern1" {
  type = string
  default = "gs://tf-test-bucket1/*"
}

variable "dataflow_input_pattern2" {
  type = string
  default = "gs://tf-test-bucket2/*"
}
variable "dataflow_output_topic1" {
  type = string
    default = "dataflow-job1"
}
variable "dataflow_output_topic2" {
  type = string
    default = "dataflow-job2"
}
