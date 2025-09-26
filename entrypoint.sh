#!/bin/sh

set -e

if [ -n "${SSH_PRIVATE_KEY}" ]; then
    mkdir -p ~/.ssh
    echo "${SSH_PRIVATE_KEY}" > ~/.ssh/id_rsa
    chmod 600 ~/.ssh/id_rsa
fi

if [ -n "${SSH_SECRET_ARN}" ]; then
    SECRET_VALUE=$(aws secretsmanager get-secret-value --secret-id ${SSH_SECRET_ARN} --query SecretString --output text)
    mkdir -p ~/.ssh
    echo $SECRET_VALUE | jq -r '.SSH_PRIVATE_KEY' > ~/.ssh/id_rsa
    chmod 600 ~/.ssh/id_rsa
fi

ssh ${SSH_USER}@${SSH_HOST} -p ${SSH_PORT} -i ~/.ssh/id_rsa -o StrictHostKeyChecking=no "$SSH_COMMAND"
