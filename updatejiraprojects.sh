#!/bin/sh
# fetch the list of known projects from Jira's API
# to know which jsc# values are valid
# assumes ~/.jiratoken has a Jira Personal Access Token (PAT)
j=data/jiraproject.json
mkdir -p data
PAT=$(cat ~/.jiratoken) || exit 1
# pass the header via stdin to keep the token out of the process list
printf 'Authorization: Bearer %s\n' "$PAT" |
    curl -s -H @- https://jira.suse.com/rest/api/2/project > $j.new
grep -q '"ENGINFRA"' $j.new && mv $j.new $j
