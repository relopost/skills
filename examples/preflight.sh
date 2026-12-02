#!/bin/sh
set -eu

example_dir=$(CDPATH='' cd "$(dirname "$0")" && pwd)

relopost doctor --json
relopost platforms --region domestic --media-type image_text
relopost preflight "$example_dir/xiaohongshu-draft.json"
