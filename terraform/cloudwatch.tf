####################################
# CloudWatch Dashboard
####################################

resource "aws_cloudwatch_dashboard" "bastion" {
  dashboard_name = "${var.project_name}-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6

        properties = {
          title   = "Bastion - Memory Usage"
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          period  = 60
          stat    = "Average"

          metrics = [
            [
              "CWAgent",
              "mem_used_percent",
              "InstanceId",
              aws_instance.bastion.id
            ]
          ]
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 0
        width  = 12
        height = 6

        properties = {
          title   = "Bastion - CPU Usage"
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          period  = 60
          stat    = "Average"

          metrics = [
            [
              "CWAgent",
              "cpu_usage_user",
              "InstanceId",
              aws_instance.bastion.id,
              "cpu",
              "cpu-total"
            ],
            [
              ".",
              "cpu_usage_system",
              ".",
              ".",
              ".",
              "."
            ],
            [
              ".",
              "cpu_usage_idle",
              ".",
              ".",
              ".",
              "."
            ]
          ]
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 12
        height = 6

        properties = {
          title   = "Bastion - Root Disk Usage"
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          period  = 60
          stat    = "Average"

          metrics = [
            [
              "CWAgent",
              "disk_used_percent",
              "path",
              "/",
              "InstanceId",
              aws_instance.bastion.id,
              "device",
              "nvme0n1p1",
              "fstype",
              "ext4"
            ]
          ]
        }
      }
    ]
  })
}