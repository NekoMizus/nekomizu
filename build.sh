#!/usr/bin/env bash
set -e

rm -f index.html
rm -f blog/*.html
rm -f character/*.html

if [ "$1" = "clean" ]; then
	exit 0
fi

if [ ! -d "$HOME/htmd" ]; then
	git clone https://github.com/NekoMizus/htmd.git "$HOME/htmd"
fi

if [ ! -f "$HOME/htmd/.venv/bin/activate" ]; then
	python3 -m venv "$HOME/htmd/.venv"
	python3 -m pip install -r "$HOME/htmd/requirements.txt"
fi

source "$HOME/htmd/.venv/bin/activate"

# Index
python3 "$HOME/htmd/htmd.py" -t templates/index.html -o index.html
echo "Made index.html"

# Blog
for md in blog/*.md; do
	[ -f "$md" ] || continue
	python3 "$HOME/htmd/htmd.py" -t templates/blog.html -o "${md%.md}.html" post="$md"
	echo "made ${md%.md}.html"
done

for md in character/*.md; do
	[ -f "$md" ] || continue
	python3 "$HOME/htmd/htmd.py" -t templates/blog.html -o "${md%.md}.html" post="$md"
	echo "made ${md%.md}.html"
done
