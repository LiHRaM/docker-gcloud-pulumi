#!/bin/bash

# Test script to verify gcloud and pulumi installations
set -e

echo "Testing gcloud installation..."
gcloud version

echo "Testing pulumi installation..."
pulumi version

echo "Testing gcloud components..."
gcloud components list --only-local-state

echo "Testing basic gcloud auth commands..."
gcloud auth list

echo "Testing basic pulumi commands..."
pulumi --help | head -10

echo "All tests passed!"