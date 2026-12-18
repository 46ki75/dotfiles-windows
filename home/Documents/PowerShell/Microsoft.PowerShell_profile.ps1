if (Get-Command starship -CommandType Application -ErrorAction SilentlyContinue) {
    Invoke-Expression (&starship init powershell)
}
