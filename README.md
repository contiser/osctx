Here is a professional `README.md` file tailored for this tool. It explains what the tool does, the prerequisites, and how to install and use it.

***

# OpenStack Cloud Selector (`osctx`)

A lightweight bash utility to quickly switch between different OpenStack cloud environments defined in your `clouds.yaml` file using an interactive fuzzy-finder.

## 🚀 Features

- **Interactive Selection**: Uses `fzf` to provide a searchable, interactive list of your available clouds.
- **Fast Integration**: Simple installation script that handles dependency installation and `.bashrc` configuration.
- **Distro Agnostic**: Supports any Linux distribution using `apt` (Ubuntu/Debian) or `dnf` (Fedora/RHEL/Alma/Rocky).
- **Safe Installation**: Prevents duplicate entries in your `.bashrc` through idempotency checks.

## 🛠 Prerequisites

The script relies on two external tools:
1. **`yq`**: A lightweight and portable command-line YAML processor.
2. **`fzf`**: A general-purpose command-line fuzzy finder.

*(These are automatically installed by the setup script if you have sudo privileges.)*

## 📦 Installation

### 1. Prepare the snippet file
Ensure you have a file named `.bashrc.snippet` in your current directory with the following content:

```bash
osctx() {
    local cloud
    cloud=$(yq e '.clouds | keys | .[]' ~/.config/openstack/clouds.yaml | fzf --height 40% --reverse --prompt="Select OpenStack Cloud: ")
    if [ -n "$cloud" ]; then
        export OS_CLOUD="$cloud"
        echo "OpenStack Cloud set to: $OS_CLOUD"
    fi
}
```

### 2. Run the setup script
Execute the installation script to install dependencies and update your bash configuration:

```bash
# Make the script executable
chmod +x setup_osctx.sh

# Run the installer
./setup_osctx.sh
```

### 3. Refresh your shell
To start using the command immediately without restarting your terminal, run:

```bash
source ~/.bashrc
```

## 📖 Usage

Once installed, simply type the following command in your terminal:

```bash
osctx
```

1. A searchable list of clouds from your `~/.config/openstack/clouds.yaml` will appear.
2. Type to filter the list.
3. Press **Enter** to select a cloud.
4. The `OS_CLOUD` environment variable is now set for your current session.

## ⚙️ Troubleshooting

**"Command not found: yq or fzf"**
If the setup script failed to install dependencies (e.g., you are on a distro without `apt` or `dnf`), please install them manually:
- **MacOS**: `brew install yq fzf`
- **Arch Linux**: `sudo pacman -S yq fzf`

**"clouds.yaml not found"**
Ensure your OpenStack clouds configuration is located at `~/.config/openstack/clouds.yaml`. If it is located elsewhere, edit the `.bashrc.snippet` file to point to the correct path.
