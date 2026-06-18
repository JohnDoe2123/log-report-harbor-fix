#!/bin/bash

set +e

mkdir -p /logs/verifier

# uv is pre-installed in the verifier image (tests/Dockerfile).
uvx \
  --with pytest==8.4.1 \
  --with pytest-json-ctrf==0.5.2 \
  pytest /tests/test_output.py -rA --ctrf /logs/verifier/ctrf.json

if [ $? -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
fi

if [ ! -f /logs/verifier/ctrf.json ]; then
  cat > /logs/verifier/ctrf.json <<'JSON'
{"reportFormat":"CTRF","specVersion":"0.0.0","generatedBy":"tests/test.sh","results":{"tool":{"name":"pytest"},"summary":{"tests":0,"passed":0,"failed":1,"pending":0,"skipped":0,"other":0},"tests":[]}}
JSON
fi

exit 0
