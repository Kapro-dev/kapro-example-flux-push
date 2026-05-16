#!/usr/bin/env bash
set -euo pipefail

mapfile -t files < <(find . -path ./.git -prune -o -type f \( -name "*.yaml" -o -name "*.yml" \) -print | sort)

ruby -e 'require "yaml"; ARGV.each { |file| YAML.load_stream(File.read(file)) }' "${files[@]}"

echo "Deprecated example YAML syntax parsed successfully."
