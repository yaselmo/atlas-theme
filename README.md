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

Atlas includes a matching file icon theme.

Standard Seti file icons are preserved for common file types, while folders use Atlas-specific icons.

Custom folder styles are included for:

- `src`
- `public`
- `assets`
- `components`
- `config`
- `tests`
- `node_modules`

## Installation

### Linux

Clone the repository:

```bash
git clone https://github.com/yaselmo/atlas-theme.git
cd atlas-theme
```

Then run:

```bash
./install.sh
```

The installer detects supported editors and installs the theme automatically.

### Manual Installation

Build the VSIX:

```bash
npm install
npx @vscode/vsce package
```

Install it with Code - OSS:

```bash
code-oss --install-extension ./atlas-theme-1.4.0.vsix
```

For VSCodium:

```bash
codium --install-extension ./atlas-theme-1.4.0.vsix
```

For Visual Studio Code:

```bash
code --install-extension ./atlas-theme-1.4.0.vsix
```

## Enable Atlas

Open the Command Palette and select:

```text
Preferences: Color Theme
```

Then choose:

```text
Atlas Dark
```

or:

```text
Atlas Dune
```

For the folder icons, open:

```text
Preferences: File Icon Theme
```

and select:

```text
Atlas Icons
```

## Supported Editors

- Visual Studio Code
- Code - OSS
- VSCodium

## License

Atlas Theme is released under the MIT License.

The file icon theme uses Seti icon definitions and assets. See the included attribution and licensing information for those components.