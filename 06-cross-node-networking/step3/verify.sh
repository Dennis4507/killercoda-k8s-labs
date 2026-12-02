#!/bin/bash
test -f /root/lab06-pods.yaml && grep -q 'name: client' /root/lab06-pods.yaml && grep -q 'name: server' /root/lab06-pods.yaml
