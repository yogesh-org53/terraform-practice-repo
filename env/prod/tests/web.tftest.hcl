run "verfiy_valid_cidr_block" {
  command = plan
  assert {
    condition = can(cidrhost(module.network.vpc_cidr,0))
    error_message = "cidr must be a valid CIDR block"
  }
}
run "verify_instance_type" {
    command = plan
    assert {
      condition = contains(["t2.micro","t2.large","t3.large"],module.web.instance_type)
      error_message = "module.web  uses ${module.web.instance_type}, allowed types are t2.micro, t2.large, t3.large."
    }
}
