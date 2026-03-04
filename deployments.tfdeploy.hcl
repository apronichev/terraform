deployment "development" {
  inputs = {
    steven_stack_name = "junie-demo"
    environment      = "dev"
    region           = "us-east-1"
  }
}

deployment "production" {
  inputs = {
    steven_stack_name = "junie-demo"
    environment      = "prod"
    region           = "us-west-2"
  }
}

deployment "test" {
  inputs = {
    steven_stack_name = "junie-demo"
    environment      = "test"
    region           = "us-west-2"
  }
}

deployment "staging" {
  inputs = {
    steven_stack_name = "junie-demo"
    environment      = "staging"
    region           = "eu-central-1"
  }
}
