package main

import rego.v1

# Include the instance type your prod instance uses today,
# otherwise the policy fails on your current setup.
allowed_instance_types := {"t2.micro", "t3.micro", "t3.small", "t3.large"}

deny contains msg if {
	some rc in input.resource_changes
	rc.type == "aws_instance"

	# Check new instances AND changes to existing ones
	some action in rc.change.actions
	action in {"create", "update"}

	not rc.change.after.instance_type in allowed_instance_types

	msg := sprintf(
		"%s: instance type %q is not allowed. Use one of %v",
		[rc.address, rc.change.after.instance_type, allowed_instance_types],
	)
}
required_tags := {"Owner", "Environment"}
warn contains msg if {
  some rc in input.resource_changes
  "create" in rc.change.actions
  tags := object.get(rc.change.after, "tags_all", {})
  some tag in required_tags
  not tags[tag]
  msg := sprintf("%s is missing the %s tag", [rc.address, tag])
}