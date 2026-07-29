#!/bin/bash
IP=$(cd terraform && terraform output -raw public_ip)
echo $IP
