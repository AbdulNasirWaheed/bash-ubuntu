#!/bin/bash

INSTANCE_TYPE="t3.micro"
AMI_ID="ami-0aba19e56f3eaec05"
KEY_NAME="miseacademy"
SECURITY_GROUP_ID="sg-0047d9e68d2b3d050"
INSTANCE_NAME="MiseAcademy-Instance"

aws ec2 run-instances \
  --image-id $AMI_ID \
  --instance-type $INSTANCE_TYPE \
  --key-name $KEY_NAME \
  --security-group-ids $SECURITY_GROUP_ID \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$INSTANCE_NAME}]" \
  >/dev/null 2>&1

echo "✅ EC2 instance '$INSTANCE_NAME' launched successfully."
