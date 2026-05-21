#1/bin/sh
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/*
git add -A && git commit && git push
