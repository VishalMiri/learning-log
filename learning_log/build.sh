#!/usr/bin/env bash
# exit on error
set -o errexit

# Install dependencies
pip install -r requirements.txt

# Clear out and compile static styling files
python manage.py collectstatic --no-input

# Run database migrations automatically
python manage.py migrate