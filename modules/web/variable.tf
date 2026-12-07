variable "vpc" {
    type = string
}
variable "subnet" {
    type = string
}
variable "ami" {
    type = string
}
variable "i_type" {
    type = string
    //validation {
        //condition = contains(["t2.micro","t2.large","t3.large"], var.i_type)
        //error_message = "Instance type must be t2.micro, t2.large and t3.large for production"
   // }
}
variable "env" {
    type = string
}