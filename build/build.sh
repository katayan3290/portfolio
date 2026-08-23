#!/bin/sh
lsof -ti:8080 | xargs kill -9 2>/dev/null || true
npx @11ty/eleventy --serve --port=8080
