resource "google_pubsub_topic" "topic" {
    name     = "dataflow-job1"
}
resource "google_pubsub_subscription" "subscription" {
    name  = "dataflow-subscription1"
    topic = google_pubsub_topic.topic.name
}
resource "google_pubsub_topic" "topic2" {
    name     = "dataflow-job2"
}
resource "google_pubsub_subscription" "subscription2" {
    name  = "dataflow-subscription2"
    topic = google_pubsub_topic.topic2.name
}
output "topic1_name" {
    value = google_pubsub_topic.topic.name
}

output "topic2_name" {
    value = google_pubsub_topic.topic2.name
}

output "subscription1_name" {
    value = google_pubsub_subscription.subscription.name
}

output "subscription2_name" {
    value = google_pubsub_subscription.subscription2.name
}