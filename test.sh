
#!/bin/bash

set -e

echo "Starting application testing..."

if [ ! -f index.html ]; then
    echo "TEST FAILED: index.html not found"
    exit 1
fi

if ! grep -q "Deployment Successful!" index.html; then
    echo "TEST FAILED: Required content missing"
    exit 1
fi

echo "TEST PASSED: All tests successful"
