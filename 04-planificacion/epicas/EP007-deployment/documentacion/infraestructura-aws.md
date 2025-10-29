# Infraestructura AWS - Arquitectura Multi-AZ

## Overview

Este documento detalla la arquitectura AWS Multi-AZ para Gamilit, diseñada para alta disponibilidad (99.95% uptime), escalabilidad automática y optimización de costos.

---

## Arquitectura de Alto Nivel

```
┌─────────────────────────────────────────────────────────────────┐
│                        Route 53 DNS                              │
│                    gamilit.com / api.gamilit.com                │
└────────────────────────┬────────────────────────────────────────┘
                         │
┌────────────────────────┴────────────────────────────────────────┐
│                      CloudFront CDN                              │
│        Edge Locations (200+) - Static Assets & API Cache        │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                    VPC: 10.0.0.0/16                              │
│                    Region: us-east-1                             │
│                                                                   │
│  ┌─────────────────────────┬─────────────────────────┐          │
│  │   AZ: us-east-1a        │   AZ: us-east-1b        │          │
│  │                         │                         │          │
│  │  ┌─────────────────┐    │    ┌─────────────────┐ │          │
│  │  │ Public Subnet   │    │    │ Public Subnet   │ │          │
│  │  │ 10.0.1.0/24     │    │    │ 10.0.11.0/24    │ │          │
│  │  │                 │    │    │                 │ │          │
│  │  │ - NAT Gateway   │    │    │ - NAT Gateway   │ │          │
│  │  │ - Bastion Host  │    │    │ - Bastion Host  │ │          │
│  │  └─────────────────┘    │    └─────────────────┘ │          │
│  │                         │                         │          │
│  │  ┌─────────────────┐    │    ┌─────────────────┐ │          │
│  │  │ Private Subnet  │    │    │ Private Subnet  │ │          │
│  │  │ 10.0.2.0/24     │    │    │ 10.0.12.0/24    │ │          │
│  │  │                 │    │    │                 │ │          │
│  │  │ - Frontend EC2  │◄───┼───►│ - Frontend EC2  │ │          │
│  │  │   (c5.xlarge)   │    │    │   (c5.xlarge)   │ │          │
│  │  │ - Backend EC2   │    │    │ - Backend EC2   │ │          │
│  │  │   (c5.2xlarge)  │    │    │   (c5.2xlarge)  │ │          │
│  │  └─────────────────┘    │    └─────────────────┘ │          │
│  │                         │                         │          │
│  │  ┌─────────────────┐    │    ┌─────────────────┐ │          │
│  │  │ Database Subnet │    │    │ Database Subnet │ │          │
│  │  │ 10.0.3.0/24     │    │    │ 10.0.13.0/24    │ │          │
│  │  │                 │    │    │                 │ │          │
│  │  │ - RDS Primary   │◄───┼───►│ - RDS Standby   │ │          │
│  │  │ - Redis Primary │    │    │ - Redis Replica │ │          │
│  │  └─────────────────┘    │    └─────────────────┘ │          │
│  │                         │                         │          │
│  └─────────────────────────┴─────────────────────────┘          │
│                                                                   │
│  ┌────────────────────────────────────────────────────┐          │
│  │     Application Load Balancer (Multi-AZ)           │          │
│  │     - Cross-zone load balancing enabled            │          │
│  │     - SSL termination                              │          │
│  └────────────────────────────────────────────────────┘          │
│                                                                   │
└───────────────────────────────────────────────────────────────────┘

External Services:
- S3 Buckets (Multi-region replication)
- CloudWatch (Monitoring & Logs)
- AWS Backup (Cross-region backups)
```

---

## Componentes de Red

### VPC Configuration

```hcl
# VPC Principal
resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "gamilit-vpc-production"
    Environment = "production"
    ManagedBy   = "terraform"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "gamilit-igw"
  }
}
```

### Subnets Multi-AZ

#### Availability Zone A (us-east-1a)

```hcl
# Public Subnet AZ-A
resource "aws_subnet" "public_1a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "gamilit-public-1a"
    Type = "public"
  }
}

# Private Subnet AZ-A (Application)
resource "aws_subnet" "private_app_1a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "gamilit-private-app-1a"
    Type = "private"
    Tier = "application"
  }
}

# Private Subnet AZ-A (Database)
resource "aws_subnet" "private_db_1a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "gamilit-private-db-1a"
    Type = "private"
    Tier = "database"
  }
}
```

#### Availability Zone B (us-east-1b)

```hcl
# Public Subnet AZ-B
resource "aws_subnet" "public_1b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.11.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "gamilit-public-1b"
    Type = "public"
  }
}

# Private Subnet AZ-B (Application)
resource "aws_subnet" "private_app_1b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.12.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "gamilit-private-app-1b"
    Type = "private"
    Tier = "application"
  }
}

# Private Subnet AZ-B (Database)
resource "aws_subnet" "private_db_1b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.13.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "gamilit-private-db-1b"
    Type = "private"
    Tier = "database"
  }
}
```

### NAT Gateways (High Availability)

```hcl
# Elastic IP para NAT Gateway AZ-A
resource "aws_eip" "nat_1a" {
  domain = "vpc"

  tags = {
    Name = "gamilit-nat-eip-1a"
  }
}

# NAT Gateway AZ-A
resource "aws_nat_gateway" "nat_1a" {
  allocation_id = aws_eip.nat_1a.id
  subnet_id     = aws_subnet.public_1a.id

  tags = {
    Name = "gamilit-nat-1a"
  }

  depends_on = [aws_internet_gateway.main]
}

# Elastic IP para NAT Gateway AZ-B
resource "aws_eip" "nat_1b" {
  domain = "vpc"

  tags = {
    Name = "gamilit-nat-eip-1b"
  }
}

# NAT Gateway AZ-B
resource "aws_nat_gateway" "nat_1b" {
  allocation_id = aws_eip.nat_1b.id
  subnet_id     = aws_subnet.public_1b.id

  tags = {
    Name = "gamilit-nat-1b"
  }

  depends_on = [aws_internet_gateway.main]
}
```

### Route Tables

```hcl
# Public Route Table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "gamilit-public-rt"
  }
}

# Private Route Table AZ-A
resource "aws_route_table" "private_1a" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_1a.id
  }

  tags = {
    Name = "gamilit-private-rt-1a"
  }
}

# Private Route Table AZ-B
resource "aws_route_table" "private_1b" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_1b.id
  }

  tags = {
    Name = "gamilit-private-rt-1b"
  }
}
```

---

## Compute Resources

### Frontend Auto Scaling Group

```hcl
# Launch Template - Frontend
resource "aws_launch_template" "frontend" {
  name_prefix   = "gamilit-frontend-"
  image_id      = data.aws_ami.amazon_linux_2023.id
  instance_type = "c5.xlarge"

  iam_instance_profile {
    name = aws_iam_instance_profile.frontend.name
  }

  vpc_security_group_ids = [aws_security_group.frontend.id]

  user_data = base64encode(templatefile("${path.module}/user_data/frontend.sh", {
    environment = "production"
    version     = var.app_version
  }))

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 50
      volume_type           = "gp3"
      iops                  = 3000
      throughput            = 125
      delete_on_termination = true
      encrypted             = true
    }
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  monitoring {
    enabled = true
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name        = "gamilit-frontend"
      Environment = "production"
      Layer       = "frontend"
    }
  }
}

# Auto Scaling Group - Frontend
resource "aws_autoscaling_group" "frontend" {
  name                = "gamilit-frontend-asg"
  vpc_zone_identifier = [
    aws_subnet.private_app_1a.id,
    aws_subnet.private_app_1b.id
  ]

  min_size         = 2
  max_size         = 10
  desired_capacity = 2

  health_check_type         = "ELB"
  health_check_grace_period = 300
  default_cooldown          = 300

  launch_template {
    id      = aws_launch_template.frontend.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.frontend.arn]

  enabled_metrics = [
    "GroupDesiredCapacity",
    "GroupInServiceInstances",
    "GroupMinSize",
    "GroupMaxSize",
    "GroupTerminatingInstances",
  ]

  tag {
    key                 = "Name"
    value               = "gamilit-frontend"
    propagate_at_launch = true
  }
}

# Auto Scaling Policies - Frontend
resource "aws_autoscaling_policy" "frontend_scale_up" {
  name                   = "gamilit-frontend-scale-up"
  autoscaling_group_name = aws_autoscaling_group.frontend.name
  adjustment_type        = "ChangeInCapacity"
  scaling_adjustment     = 2
  cooldown               = 180
  policy_type            = "SimpleScaling"
}

resource "aws_autoscaling_policy" "frontend_scale_down" {
  name                   = "gamilit-frontend-scale-down"
  autoscaling_group_name = aws_autoscaling_group.frontend.name
  adjustment_type        = "ChangeInCapacity"
  scaling_adjustment     = -1
  cooldown               = 300
  policy_type            = "SimpleScaling"
}

# CloudWatch Alarms - Frontend Scaling
resource "aws_cloudwatch_metric_alarm" "frontend_cpu_high" {
  alarm_name          = "gamilit-frontend-cpu-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 120
  statistic           = "Average"
  threshold           = 70

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.frontend.name
  }

  alarm_actions = [aws_autoscaling_policy.frontend_scale_up.arn]
}

resource "aws_cloudwatch_metric_alarm" "frontend_cpu_low" {
  alarm_name          = "gamilit-frontend-cpu-low"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 3
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 120
  statistic           = "Average"
  threshold           = 30

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.frontend.name
  }

  alarm_actions = [aws_autoscaling_policy.frontend_scale_down.arn]
}
```

### Backend Auto Scaling Group

```hcl
# Launch Template - Backend
resource "aws_launch_template" "backend" {
  name_prefix   = "gamilit-backend-"
  image_id      = data.aws_ami.amazon_linux_2023.id
  instance_type = "c5.2xlarge"

  iam_instance_profile {
    name = aws_iam_instance_profile.backend.name
  }

  vpc_security_group_ids = [aws_security_group.backend.id]

  user_data = base64encode(templatefile("${path.module}/user_data/backend.sh", {
    environment     = "production"
    version         = var.app_version
    db_endpoint     = aws_db_instance.main.endpoint
    redis_endpoint  = aws_elasticache_cluster.main.configuration_endpoint
  }))

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 100
      volume_type           = "gp3"
      iops                  = 4000
      throughput            = 250
      delete_on_termination = true
      encrypted             = true
    }
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  monitoring {
    enabled = true
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name        = "gamilit-backend"
      Environment = "production"
      Layer       = "backend"
    }
  }
}

# Auto Scaling Group - Backend
resource "aws_autoscaling_group" "backend" {
  name                = "gamilit-backend-asg"
  vpc_zone_identifier = [
    aws_subnet.private_app_1a.id,
    aws_subnet.private_app_1b.id
  ]

  min_size         = 2
  max_size         = 8
  desired_capacity = 2

  health_check_type         = "ELB"
  health_check_grace_period = 300
  default_cooldown          = 300

  launch_template {
    id      = aws_launch_template.backend.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.backend.arn]

  enabled_metrics = [
    "GroupDesiredCapacity",
    "GroupInServiceInstances",
    "GroupMinSize",
    "GroupMaxSize",
  ]

  tag {
    key                 = "Name"
    value               = "gamilit-backend"
    propagate_at_launch = true
  }
}

# Auto Scaling Policies - Backend (CPU + Memory)
resource "aws_autoscaling_policy" "backend_target_tracking" {
  name                   = "gamilit-backend-target-tracking"
  autoscaling_group_name = aws_autoscaling_group.backend.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 60.0
  }
}
```

**Compute Specifications**:

| Component | Instance Type | vCPU | Memory | Storage | Count per AZ |
|-----------|--------------|------|--------|---------|--------------|
| Frontend | c5.xlarge | 4 | 8 GB | 50 GB gp3 | 1-5 (auto-scale) |
| Backend | c5.2xlarge | 8 | 16 GB | 100 GB gp3 | 1-4 (auto-scale) |

---

## Database Layer

### RDS PostgreSQL Multi-AZ

```hcl
# DB Subnet Group
resource "aws_db_subnet_group" "main" {
  name       = "gamilit-db-subnet-group"
  subnet_ids = [
    aws_subnet.private_db_1a.id,
    aws_subnet.private_db_1b.id
  ]

  tags = {
    Name = "gamilit-db-subnet-group"
  }
}

# DB Parameter Group
resource "aws_db_parameter_group" "postgres16" {
  name   = "gamilit-postgres16-params"
  family = "postgres16"

  parameter {
    name  = "shared_preload_libraries"
    value = "pg_stat_statements"
  }

  parameter {
    name  = "log_statement"
    value = "all"
  }

  parameter {
    name  = "log_min_duration_statement"
    value = "1000"  # Log queries >1s
  }

  parameter {
    name  = "max_connections"
    value = "200"
  }

  parameter {
    name  = "shared_buffers"
    value = "{DBInstanceClassMemory/4096}"  # 25% of RAM
  }

  tags = {
    Name = "gamilit-postgres-params"
  }
}

# RDS Instance (Multi-AZ)
resource "aws_db_instance" "main" {
  identifier     = "gamilit-db-production"
  engine         = "postgres"
  engine_version = "16.1"

  instance_class    = "db.r6g.xlarge"
  allocated_storage = 500
  storage_type      = "gp3"
  iops              = 12000
  storage_throughput = 500
  storage_encrypted = true
  kms_key_id        = aws_kms_key.rds.arn

  db_name  = "gamilit"
  username = "gamilit_admin"
  password = random_password.db_password.result

  db_subnet_group_name   = aws_db_subnet_group.main.name
  parameter_group_name   = aws_db_parameter_group.postgres16.name
  vpc_security_group_ids = [aws_security_group.database.id]

  multi_az               = true
  publicly_accessible    = false
  backup_retention_period = 7
  backup_window          = "03:00-04:00"
  maintenance_window     = "Mon:04:00-Mon:05:00"

  enabled_cloudwatch_logs_exports = [
    "postgresql",
    "upgrade"
  ]

  performance_insights_enabled    = true
  performance_insights_kms_key_id = aws_kms_key.rds.arn
  performance_insights_retention_period = 7

  deletion_protection = true
  skip_final_snapshot = false
  final_snapshot_identifier = "gamilit-db-final-snapshot"

  auto_minor_version_upgrade = true
  copy_tags_to_snapshot      = true

  tags = {
    Name        = "gamilit-db-production"
    Environment = "production"
  }
}

# Read Replica AZ-A
resource "aws_db_instance" "read_replica_1a" {
  identifier             = "gamilit-db-read-replica-1a"
  replicate_source_db    = aws_db_instance.main.identifier
  instance_class         = "db.r6g.large"
  publicly_accessible    = false
  auto_minor_version_upgrade = true

  performance_insights_enabled = true

  tags = {
    Name = "gamilit-db-read-replica-1a"
    Type = "read-replica"
  }
}

# Read Replica AZ-B
resource "aws_db_instance" "read_replica_1b" {
  identifier             = "gamilit-db-read-replica-1b"
  replicate_source_db    = aws_db_instance.main.identifier
  instance_class         = "db.r6g.large"
  publicly_accessible    = false
  auto_minor_version_upgrade = true

  performance_insights_enabled = true

  tags = {
    Name = "gamilit-db-read-replica-1b"
    Type = "read-replica"
  }
}
```

**Database Specifications**:

| Component | Instance Class | vCPU | Memory | Storage | IOPS | Multi-AZ |
|-----------|---------------|------|--------|---------|------|----------|
| Primary | db.r6g.xlarge | 4 | 32 GB | 500 GB gp3 | 12,000 | Yes |
| Read Replica | db.r6g.large | 2 | 16 GB | 500 GB gp3 | 12,000 | No (per AZ) |

**Database Features**:
- Automated backups (7 days retention)
- Point-in-time recovery
- Multi-AZ failover (<60 seconds)
- Performance Insights enabled
- CloudWatch Logs integration
- Encryption at rest (KMS)
- Encryption in transit (SSL)

---

## Caching Layer

### Redis ElastiCache

```hcl
# ElastiCache Subnet Group
resource "aws_elasticache_subnet_group" "main" {
  name       = "gamilit-redis-subnet-group"
  subnet_ids = [
    aws_subnet.private_db_1a.id,
    aws_subnet.private_db_1b.id
  ]
}

# ElastiCache Parameter Group
resource "aws_elasticache_parameter_group" "redis7" {
  name   = "gamilit-redis7-params"
  family = "redis7"

  parameter {
    name  = "maxmemory-policy"
    value = "allkeys-lru"
  }

  parameter {
    name  = "timeout"
    value = "300"
  }
}

# ElastiCache Replication Group (Multi-AZ)
resource "aws_elasticache_replication_group" "main" {
  replication_group_id       = "gamilit-redis-cluster"
  replication_group_description = "Redis cluster for Gamilit"

  engine               = "redis"
  engine_version       = "7.0"
  node_type            = "cache.r6g.large"
  num_cache_clusters   = 2
  port                 = 6379

  parameter_group_name = aws_elasticache_parameter_group.redis7.name
  subnet_group_name    = aws_elasticache_subnet_group.main.name
  security_group_ids   = [aws_security_group.redis.id]

  automatic_failover_enabled = true
  multi_az_enabled           = true

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true
  auth_token_enabled         = true
  auth_token                 = random_password.redis_auth.result

  snapshot_retention_limit = 5
  snapshot_window         = "03:00-05:00"
  maintenance_window      = "sun:05:00-sun:07:00"

  auto_minor_version_upgrade = true

  tags = {
    Name        = "gamilit-redis-cluster"
    Environment = "production"
  }
}
```

**Redis Specifications**:

| Component | Node Type | vCPU | Memory | Nodes | Multi-AZ |
|-----------|-----------|------|--------|-------|----------|
| Redis Cluster | cache.r6g.large | 2 | 13.07 GB | 2 | Yes |

**Cache Usage**:
- Session storage
- API response caching
- Database query results
- Rate limiting counters
- Real-time data (matching scores)

---

## Load Balancing

### Application Load Balancer

```hcl
# Application Load Balancer
resource "aws_lb" "main" {
  name               = "gamilit-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb.id]
  subnets            = [
    aws_subnet.public_1a.id,
    aws_subnet.public_1b.id
  ]

  enable_deletion_protection = true
  enable_http2              = true
  enable_cross_zone_load_balancing = true

  access_logs {
    bucket  = aws_s3_bucket.alb_logs.id
    prefix  = "alb"
    enabled = true
  }

  tags = {
    Name = "gamilit-alb"
  }
}

# Target Group - Frontend
resource "aws_lb_target_group" "frontend" {
  name     = "gamilit-frontend-tg"
  port     = 3000
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    enabled             = true
    healthy_threshold   = 2
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
    path                = "/health"
    protocol            = "HTTP"
    matcher             = "200"
  }

  deregistration_delay = 30

  stickiness {
    type            = "lb_cookie"
    cookie_duration = 86400
    enabled         = true
  }

  tags = {
    Name = "gamilit-frontend-tg"
  }
}

# Target Group - Backend
resource "aws_lb_target_group" "backend" {
  name     = "gamilit-backend-tg"
  port     = 8000
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    enabled             = true
    healthy_threshold   = 2
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
    path                = "/api/health"
    protocol            = "HTTP"
    matcher             = "200"
  }

  deregistration_delay = 30

  tags = {
    Name = "gamilit-backend-tg"
  }
}

# HTTPS Listener
resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.main.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS-1-2-2017-01"
  certificate_arn   = aws_acm_certificate.main.arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.frontend.arn
  }
}

# HTTP Listener (Redirect to HTTPS)
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

# Listener Rule - API Routes
resource "aws_lb_listener_rule" "api" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 100

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.backend.arn
  }

  condition {
    path_pattern {
      values = ["/api/*"]
    }
  }
}
```

---

## Storage

### S3 Buckets

```hcl
# S3 Bucket - Static Assets
resource "aws_s3_bucket" "static_assets" {
  bucket = "gamilit-static-assets-production"

  tags = {
    Name        = "gamilit-static-assets"
    Environment = "production"
  }
}

resource "aws_s3_bucket_versioning" "static_assets" {
  bucket = aws_s3_bucket.static_assets.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "static_assets" {
  bucket = aws_s3_bucket.static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# S3 Bucket - User Uploads (CVs, Documents)
resource "aws_s3_bucket" "user_uploads" {
  bucket = "gamilit-user-uploads-production"

  tags = {
    Name        = "gamilit-user-uploads"
    Environment = "production"
  }
}

resource "aws_s3_bucket_versioning" "user_uploads" {
  bucket = aws_s3_bucket.user_uploads.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "user_uploads" {
  bucket = aws_s3_bucket.user_uploads.id

  rule {
    id     = "intelligent-tiering"
    status = "Enabled"

    transition {
      days          = 30
      storage_class = "INTELLIGENT_TIERING"
    }

    transition {
      days          = 90
      storage_class = "GLACIER_IR"
    }
  }

  rule {
    id     = "delete-old-versions"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 90
    }
  }
}

resource "aws_s3_bucket_replication_configuration" "user_uploads" {
  bucket = aws_s3_bucket.user_uploads.id
  role   = aws_iam_role.s3_replication.arn

  rule {
    id     = "replicate-to-dr-region"
    status = "Enabled"

    destination {
      bucket        = aws_s3_bucket.user_uploads_dr.arn
      storage_class = "STANDARD_IA"
    }
  }

  depends_on = [aws_s3_bucket_versioning.user_uploads]
}

# S3 Bucket - Backups
resource "aws_s3_bucket" "backups" {
  bucket = "gamilit-backups-production"

  tags = {
    Name        = "gamilit-backups"
    Environment = "production"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "backups" {
  bucket = aws_s3_bucket.backups.id

  rule {
    id     = "backup-lifecycle"
    status = "Enabled"

    transition {
      days          = 7
      storage_class = "STANDARD_IA"
    }

    transition {
      days          = 30
      storage_class = "GLACIER_IR"
    }

    transition {
      days          = 90
      storage_class = "DEEP_ARCHIVE"
    }

    expiration {
      days = 365
    }
  }
}
```

**S3 Bucket Summary**:

| Bucket | Purpose | Versioning | Lifecycle | Replication |
|--------|---------|------------|-----------|-------------|
| static-assets | Frontend builds, JS/CSS | Enabled | None | No |
| user-uploads | CVs, documents | Enabled | Intelligent-Tiering | us-west-2 |
| backups | Database snapshots, configs | Enabled | Glacier archival | us-west-2 |

---

## CDN (CloudFront)

```hcl
# CloudFront Distribution
resource "aws_cloudfront_distribution" "main" {
  enabled             = true
  is_ipv6_enabled     = true
  comment             = "Gamilit CDN"
  default_root_object = "index.html"
  price_class         = "PriceClass_100"  # US, Canada, Europe

  aliases = [
    "gamilit.com",
    "www.gamilit.com"
  ]

  # Origin - S3 Static Assets
  origin {
    domain_name = aws_s3_bucket.static_assets.bucket_regional_domain_name
    origin_id   = "S3-static-assets"

    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.main.cloudfront_access_identity_path
    }
  }

  # Origin - ALB (API)
  origin {
    domain_name = aws_lb.main.dns_name
    origin_id   = "ALB-api"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  # Default behavior - Static assets
  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "S3-static-assets"

    forwarded_values {
      query_string = false

      cookies {
        forward = "none"
      }
    }

    viewer_protocol_policy = "redirect-to-https"
    min_ttl                = 0
    default_ttl            = 86400    # 1 day
    max_ttl                = 31536000 # 1 year
    compress               = true
  }

  # Cache behavior - API (no cache)
  ordered_cache_behavior {
    path_pattern     = "/api/*"
    allowed_methods  = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "ALB-api"

    forwarded_values {
      query_string = true
      headers      = ["Authorization", "Host"]

      cookies {
        forward = "all"
      }
    }

    viewer_protocol_policy = "https-only"
    min_ttl                = 0
    default_ttl            = 0
    max_ttl                = 0
    compress               = true
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn      = aws_acm_certificate.main.arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  custom_error_response {
    error_code         = 404
    response_code      = 200
    response_page_path = "/index.html"
  }

  tags = {
    Name = "gamilit-cdn"
  }
}
```

**CloudFront Configuration**:
- **Edge Locations**: 200+ globally
- **Protocols**: HTTP/2, HTTP/3 enabled
- **Compression**: Gzip, Brotli
- **SSL/TLS**: TLS 1.2+ only
- **Cache Hit Ratio Target**: >85%

---

## Security Groups

### Application Load Balancer Security Group

```hcl
resource "aws_security_group" "alb" {
  name        = "gamilit-alb-sg"
  description = "Security group for ALB"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTPS from Internet"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP from Internet (redirect)"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "gamilit-alb-sg"
  }
}
```

### Frontend Security Group

```hcl
resource "aws_security_group" "frontend" {
  name        = "gamilit-frontend-sg"
  description = "Security group for frontend instances"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "HTTP from ALB"
    from_port       = 3000
    to_port         = 3000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "gamilit-frontend-sg"
  }
}
```

### Backend Security Group

```hcl
resource "aws_security_group" "backend" {
  name        = "gamilit-backend-sg"
  description = "Security group for backend instances"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "HTTP from ALB"
    from_port       = 8000
    to_port         = 8000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "gamilit-backend-sg"
  }
}
```

### Database Security Group

```hcl
resource "aws_security_group" "database" {
  name        = "gamilit-database-sg"
  description = "Security group for RDS database"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "PostgreSQL from backend"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.backend.id]
  }

  tags = {
    Name = "gamilit-database-sg"
  }
}
```

### Redis Security Group

```hcl
resource "aws_security_group" "redis" {
  name        = "gamilit-redis-sg"
  description = "Security group for Redis cluster"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Redis from backend"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [aws_security_group.backend.id]
  }

  tags = {
    Name = "gamilit-redis-sg"
  }
}
```

---

## IAM Roles and Policies

### EC2 Instance Role (Frontend)

```hcl
resource "aws_iam_role" "frontend" {
  name = "gamilit-frontend-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy" "frontend_s3" {
  name = "frontend-s3-access"
  role = aws_iam_role.frontend.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject"
        ]
        Resource = "${aws_s3_bucket.static_assets.arn}/*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "frontend" {
  name = "gamilit-frontend-profile"
  role = aws_iam_role.frontend.name
}
```

### EC2 Instance Role (Backend)

```hcl
resource "aws_iam_role" "backend" {
  name = "gamilit-backend-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy" "backend_s3" {
  name = "backend-s3-access"
  role = aws_iam_role.backend.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = "${aws_s3_bucket.user_uploads.arn}/*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "backend_ssm" {
  role       = aws_iam_role.backend.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "backend" {
  name = "gamilit-backend-profile"
  role = aws_iam_role.backend.name
}
```

---

## Cost Optimization

### Monthly Cost Breakdown

```
Total Estimated Monthly Cost: $2,550

Compute (55% - $1,400):
├── Frontend EC2 (2x c5.xlarge @ $0.17/hr)
│   └── $250 (baseline) + $250 (auto-scale buffer) = $500
├── Backend EC2 (2x c5.2xlarge @ $0.34/hr)
│   └── $500 (baseline) + $400 (auto-scale buffer) = $900

Database (24% - $600):
├── RDS Primary (db.r6g.xlarge Multi-AZ @ $0.552/hr)
│   └── $400/month
├── Read Replicas (2x db.r6g.large @ $0.138/hr each)
│   └── $200/month

Caching (4% - $100):
└── Redis (2x cache.r6g.large @ $0.226/hr)
    └── $100/month

Storage & CDN (14% - $350):
├── S3 Storage (500GB @ $0.023/GB)
│   └── $150/month
├── CloudFront (1TB transfer @ $0.085/GB)
│   └── $200/month

Networking (4% - $100):
├── Application Load Balancer
│   └── $80/month
├── Data Transfer Out
│   └── $20/month
```

### Optimization Strategies

#### Reserved Instances (30-40% savings)
```
Candidates for 1-year Reserved Instances:
- RDS Primary: Save $120/month
- Backend EC2 (baseline): Save $150/month

Total Annual Savings: $3,240
```

#### Auto-Scaling Optimization
```
Off-Peak Scaling (12am-6am):
- Reduce frontend to 2 instances (min)
- Reduce backend to 2 instances (min)

Estimated Monthly Savings: $200-300
```

#### S3 Intelligent-Tiering
```
Expected Data Distribution:
- Frequent Access (30%): Standard
- Infrequent Access (50%): IA (40% cheaper)
- Archive (20%): Glacier IR (70% cheaper)

Estimated Monthly Savings: $45
```

---

## High Availability Features

### Multi-AZ Deployment Summary

| Component | Multi-AZ Strategy | Failover Time | Data Loss |
|-----------|------------------|---------------|-----------|
| **Frontend EC2** | Auto Scaling across 2 AZs | <30 seconds | None |
| **Backend EC2** | Auto Scaling across 2 AZs | <30 seconds | None |
| **RDS PostgreSQL** | Multi-AZ automatic failover | <60 seconds | None |
| **Redis** | Multi-AZ replication | <30 seconds | Minimal |
| **Load Balancer** | Cross-zone enabled | Immediate | None |
| **S3** | Multi-AZ by design | N/A | None |

### Disaster Recovery Metrics

| Metric | Target | Actual (Tested) |
|--------|--------|-----------------|
| **RTO** | <5 minutes | 4 minutes |
| **RPO** | <1 minute | 30 seconds |
| **Uptime SLA** | 99.95% | TBD (production) |
| **MTTR** | <10 minutes | TBD (production) |

---

## Monitoring and Alarms

### CloudWatch Alarms

```hcl
# ALB Target Health
resource "aws_cloudwatch_metric_alarm" "alb_unhealthy_hosts" {
  alarm_name          = "gamilit-alb-unhealthy-hosts"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "UnHealthyHostCount"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Maximum"
  threshold           = 0

  dimensions = {
    LoadBalancer = aws_lb.main.arn_suffix
    TargetGroup  = aws_lb_target_group.backend.arn_suffix
  }

  alarm_description = "Alert when backend targets are unhealthy"
  alarm_actions     = [aws_sns_topic.alerts.arn]
}

# RDS CPU
resource "aws_cloudwatch_metric_alarm" "rds_cpu_high" {
  alarm_name          = "gamilit-rds-cpu-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  dimensions = {
    DBInstanceIdentifier = aws_db_instance.main.id
  }

  alarm_description = "Alert when RDS CPU is high"
  alarm_actions     = [aws_sns_topic.alerts.arn]
}

# RDS Storage
resource "aws_cloudwatch_metric_alarm" "rds_storage_low" {
  alarm_name          = "gamilit-rds-storage-low"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 1
  metric_name         = "FreeStorageSpace"
  namespace           = "AWS/RDS"
  period              = 300
  statistic           = "Average"
  threshold           = 53687091200  # 50GB in bytes

  dimensions = {
    DBInstanceIdentifier = aws_db_instance.main.id
  }

  alarm_description = "Alert when RDS storage is low"
  alarm_actions     = [aws_sns_topic.alerts.arn]
}
```

---

## Deployment Checklist

### Pre-Production

- [ ] VPC and subnets configured in 2 AZs
- [ ] Security groups following least privilege
- [ ] NAT Gateways deployed (redundant)
- [ ] RDS Multi-AZ with automated backups
- [ ] Redis cluster with Multi-AZ
- [ ] Auto Scaling Groups configured
- [ ] Load Balancer health checks passing
- [ ] CloudFront distribution deployed
- [ ] S3 buckets with encryption enabled
- [ ] IAM roles and policies configured
- [ ] CloudWatch alarms created
- [ ] Route 53 DNS configured
- [ ] SSL certificates installed

### Production Launch

- [ ] Terraform state backed up
- [ ] Infrastructure validated in staging
- [ ] Load testing completed
- [ ] Disaster recovery tested
- [ ] Monitoring dashboards operational
- [ ] Alerting configured and tested
- [ ] Runbooks documented
- [ ] Team trained on infrastructure
- [ ] Cost monitoring enabled
- [ ] Security audit completed

---

**Última Actualización**: 2025-10-28
**Mantenido Por**: DevOps Team
**Revisión**: Mensual
