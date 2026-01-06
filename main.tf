provider "google" {
  project = "glass-ally-479415-q8"
  region  = "us-central1"
    zone    = "us-central1-a"
    credentials = file("C:\\Users\\BharathSaiDadi\\TerraForm\\glass-ally-479415-q8-4a3b829198cf.json")
}

module "bucket" {
  source = "./modules/bucket"
}
module "pubsub" {
  source = "./modules/pubsub"
}
module "dataflow" {
  source = "./modules/dataflow"
  # job 1 inputs
  name1                = "tf-test-dataflow-job1"
  template_gcs_path1   = "gs://my-bucket/templates/template_file"
  temp_gcs_location1   = "gs://my-bucket/tmp_dir"
  input_bucket1        = module.bucket.bucket1_name
  output_topic1        = module.pubsub.topic1_name

  # job 2 inputs
  name2                = "tf-test-dataflow-job2"
  template_gcs_path2   = "gs://my-bucket/templates/template_file_2"
  temp_gcs_location2   = "gs://my-bucket/tmp_dir_2"
  input_bucket2        = module.bucket.bucket2_name
  output_topic2        = module.pubsub.topic2_name
}
output "bucket1_name" {
  value = module.bucket.bucket1_name
}
output "bucket2_name" {
  value = module.bucket.bucket2_name
}
output "pubsub_topic1_name" {
  value = module.pubsub.topic1_name
}
output "pubsub_topic2_name" {
  value = module.pubsub.topic2_name
}
output "dataflow_job1_name" {
  value = module.dataflow.dataflow_job1_name
}
output "dataflow_job2_name" {
  value = module.dataflow.dataflow_job2_name
}
output "pubsub_subscription1_name" {
  value = module.pubsub.subscription1_name
}
output "pubsub_subscription2_name" {
  value = module.pubsub.subscription2_name
}
