provider "aws" {
  region = "us-east-2"
}

resource "aws_iam_user" "myUser" {
  name = "HB"
}

resource "aws_iam_policy" "customPolicy" {
  name = "MyCustomPolicy"
  policy = <<EOF
{
	"Version": "2012-10-17",
	"Statement": [
		{
			"Sid": "VisualEditor0",
			"Effect": "Allow",
			"Action": [
				"ec2:ModifyIpam",
				"ec2:DeleteVpcEndpointServiceConfigurations",
				"ec2:ModifyAvailabilityZoneGroup",
				"ec2:DescribeSpotPriceHistory",
				"ec2:DeleteApplicationStatusCheck",
				"ec2:CreateCapacityReservationFleet",
				"ec2:CreateSecondarySubnet",
				"ec2:CreateStoreImageTask",
				"ec2:CreateVpcBlockPublicAccessExclusion",
				"ec2:ModifyTransitGatewayVpcAttachment",
				"ec2:ModifyIpamPrefixListResolverTarget",
				"ec2:DeletePlacementGroup",
				"ec2:DisassociateClientVpnTargetNetwork",
				"ec2:DeleteRoute",
				"ec2:GetVpnConnectionDeviceTypes",
				"ec2:ModifyApplicationStatusCheck",
				"ec2:CreateManagedPrefixList",
				"ec2:DescribeImages",
				"ec2:DisableEbsEncryptionByDefault",
				"ec2:GetTransitGatewayPolicyTableAssociations",
				"ec2:DescribeConversionTasks"
			],
			"Resource": "*"
		}
	]
}
EOF
}

resource "aws_iam_policy_attachment" "policyBind" {
  name = "attachment"
  users = [aws_iam_user.myUser.name]
  policy_arn = aws_iam_policy.customPolicy.arn
}