resource "aws_lb" "grafana_alb" {

  name               = "grafana-alb"
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb_sg.id
  ]

  subnets = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]

}

resource "aws_lb_listener" "http" {

  load_balancer_arn = aws_lb.grafana_alb.arn

  port     = 80
  protocol = "HTTP"

  default_action {

    type = "fixed-response"

    fixed_response {

      content_type = "text/plain"
      message_body = "Grafana Observability Platform"
      status_code  = "200"

    }

  }

}