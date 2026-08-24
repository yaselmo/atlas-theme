# Atlas Theme

A clean, focused developer theme for VS Code, Code - OSS, and VSCodium.

Atlas includes two color variants and a matching folder icon theme.

## Themes

### Atlas Dark

A deep graphite theme with violet accents and clear syntax separation.

Designed for comfortable everyday use, especially in darker environments.

### Atlas Dune

A warm light theme built around soft sand and beige tones instead of a harsh white background.

It keeps the same syntax relationships as Atlas Dark, so switching themes does not change how code is visually organized.

## Syntax Colors

Atlas uses a consistent color system across supported languages:

- Purple — keywords and language constructs
- Cyan — functions and methods
- Green — strings
- Gold — classes and types
- Blue — HTML and JSX tags
- Lavender — attributes and selected properties
- Orange — numbers
- Pink — constants
- Muted gray — comments

Semantic highlighting is enabled where supported by the editor.

## Atlas Icons

Atlas keeps the standard Seti file icons for common file types and adds Atlas-specific folder icons.

Custom folder styles are included for:

- `src`
- `public`
- `assets`
- `components`
- `config`
- `tests`
- `node_modules`

## Installation

### Linux / macOS

Clone the repository:

```bash
git clone https://github.com/yaselmo/atlas-theme.git
cd atlas-theme
```

Run the installer:

```bash
./install.sh
```

The installer detects Code - OSS, VSCodium, or Visual Studio Code, builds the extension, and installs Atlas automatically.

### Windows

Clone the repository:

```powershell
git clone https://github.com/yaselmo/atlas-theme.git
cd atlas-theme
```

Run the PowerShell installer:

```powershell
.\install.ps1
```

If PowerShell blocks script execution, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

The installer detects a supported editor, builds the extension, and installs Atlas automatically.

## Manual Installation

Install the dependencies:

```bash
npm install
```

Build the VSIX:

```bash
npx @vscode/vsce package
```

### Code - OSS

```bash
code-oss --install-extension ./atlas-theme-1.4.0.vsix
```

### VSCodium

```bash
codium --install-extension ./atlas-theme-1.4.0.vsix
```

### Visual Studio Code

```bash
code --install-extension ./atlas-theme-1.4.0.vsix
```

## Enable Atlas

Open the Command Palette:

```text
Preferences: Color Theme
```

Choose:

```text
Atlas Dark
```

or:

```text
Atlas Dune
```

To enable the folder icons, open:

```text
Preferences: File Icon Theme
```

and choose:

```text
Atlas Icons
```

## Supported Editors

- Visual Studio Code
- Code - OSS
- VSCodium

## Repository

Source code and releases:

```text
https://github.com/yaselmo/atlas-theme
```

## License

Atlas Theme is released under the MIT License.

The icon theme uses Seti icon definitions and assets for standard file icons. Atlas provides its own folder icon customizations. See the included attribution and licensing information for third-party components.