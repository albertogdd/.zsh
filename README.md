```sh
                        $$\       
                        $$ |      
    $$$$$$$$\  $$$$$$$\ $$$$$$$\  
    \____$$  |$$  _____|$$  __$$\ 
      $$$$ _/ \$$$$$$\  $$ |  $$ |
     $$  _/    \____$$\ $$ |  $$ |
$$\ $$$$$$$$\ $$$$$$$  |$$ |  $$ |
\__|\________|\_______/ \__|  \__|
```

### Installation

Clone this repo to `~/.zsh` and run the installer as your normal user (it asks for `sudo` only for `apt`):

```sh
git clone https://github.com/albertogdd/.zsh.git ~/.zsh
cd ~/.zsh
make install
```

It installs the packages, fetches the plugins and theme, installs the `MesloLGS NF` font, points zsh at `~/.zsh` and makes zsh your default shell.
Afterwards, set your terminal font to `MesloLGS NF` and open a new terminal.

To update the plugins and theme to their latest versions, run `make upgrade`.

### Moving to a new machine

These files are not in git and must be copied by hand:

| File | Notes |
|---|---|
| `~/.zsh/.history` | Shell history, e.g. `scp ~/.zsh/.history newhost:~/.zsh/` |
| `~/.zsh/.tokens` | Secrets loaded at startup. See `.tokens.example` for the expected variables. |
| `~/.ssh/` | SSH keys and config |
| GPG key | `gpg --export-secret-keys --armor <key-id>`, needed for signed commits |
| `~/.kube/config*` | Cluster credentials |
