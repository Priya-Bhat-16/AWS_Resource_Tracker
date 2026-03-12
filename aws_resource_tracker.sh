#!/bin/bash



################################
#Author : Priya Bhat
#Date : 11th March 2026
#
#Version : v1
#
#This script will report the AWS resource usage
#
#AWS S3,EC2,lambda,IAM
################################

set -x


#List S3 Buckets
echo "Print list of S3 Buckets"
aws s3 ls > report.txt
echo " "

#List EC2 Instances
echo "Print List of EC2 Instances "
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' >> report.txt
echo " "

#List Lambda
echo "Print List of Lambda Functions"
aws lambda list-functions >> report.txt
echo " "

#List IAM users
echo "Print List of IAM Users"
aws iam list-users >> report.txt
echo " "
