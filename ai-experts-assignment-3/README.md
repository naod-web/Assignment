# AI Experts Assignment 3

HTTP Client with OAuth2 Token Refresh Logic

## Project Overview

This project implements a simple HTTP client (`Client`) that handles OAuth2 token refresh logic.  
The suite contains 5 focused unit tests that verify correct behavior in different token states.

**All 5 tests pass** after fixing the token refresh bug for the dictionary case.

## Project Structure
.
├── ai-experts-assignment-3/
│   ├── app/
│   │   ├── http_client.py       # HTTP client with OAuth2 token logic
│   │   └── tokens.py            # Token parsing and model
│   └── tests/
│       └── test_http_client.py  # Test suite (5 tests)
├── Dockerfile                   # Docker configuration
├── requirements.txt             # Pinned dependencies
└── README.md                    # This file


## Requirements (requirements.txt)
requests
python-dateutil>=2.8.2
pytest==8.3.2
pytest-cov==5.0.0
pytest-mock==3.14.0

How to Run Tests Locally
1. Install dependencies (recommended: use a virtual environment)
# Create and activate virtual environment (Windows)
python -m venv venv
venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt
2. Run the tests
From the project root:

pytest -v

Or from inside the tests folder:

cd ai-experts-assignment-3/tests
pytest -v

Expected output:

collected 5 items
ai-experts-assignment-3/tests/test_http_client.py::test_client_uses_requests_session PASSED
ai-experts-assignment-3/tests/test_http_client.py::test_token_from_iso_uses_dateutil PASSED
ai-experts-assignment-3/tests/test_http_client.py::test_api_request_sets_auth_header_when_token_is_valid PASSED
ai-experts-assignment-3/tests/test_http_client.py::test_api_request_refreshes_when_token_is_missing PASSED
ai-experts-assignment-3/tests/test_http_client.py::test_api_request_refreshes_when_token_is_dict PASSED
============================== 5 passed in 0.xx s ==============================

How to Build and Run Tests with Docker
1. Build the Docker image
In my local path:
# From the project root (C:\Users\usr\Desktop\Assignment)

docker build -t assignment-tests . --no-cache

The --no-cache flag ensures a clean, fresh build.

2. Run the test suite inside Docker

# Run all tests 
docker run --rm assignment-tests

Or with more detailed output:
docker run --rm assignment-tests pytest -vv --tb=long

Or run a specific test file:
docker run --rm assignment-tests pytest -v ai-experts-assignment-3/tests/test_http_client.py

Expected output:
collected 5 items → 5 passed





























































## Project Structure
.
├── ai-experts-assignment-3/
│   ├── app/
│   │   ├── http_client.py       # HTTP client with OAuth2 token logic
│   │   └── tokens.py            # Token parsing and model
│   └── tests/
│       └── test_http_client.py  # Test suite (5 tests)
├── Dockerfile                   # Docker configuration
├── requirements.txt             # Pinned dependencies
└── README.md                    # This file

## Requirements

requests
python-dateutil>=2.8.2
pytest==8.3.2
pytest-cov==5.0.0
pytest-mock==3.14.0

## Installation & Running Locally
1. **Install dependencies**
# Recommended: create a virtual environment first
   python -m venv venv
   venv\Scripts\activate       # Windows
   # Install pinned dependencies
   pip install -r requirements.txt

2. Run tests locally

# From the project root
pytest -v

# Or from inside the tests folder
cd ai-experts-assignment-3/tests
pytest -v

Expected output:
collected 5 items → 5 passed

##Docker Setup & Execution

Build the Docker imageBash

docker build -t assignment-tests . --no-cache

Run the test suite inside Docker

docker run --rm assignment-tests

Or with more verbosity:

docker run --rm assignment-tests pytest -vv --tb=long

Or run a specific file:

docker run --rm assignment-tests pytest -v ai-experts-assignment-3/tests/test_http_client.py

Expected output:
collected 5 items → 5 passed


