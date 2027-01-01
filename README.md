# easy-search

Adds an **easy-search** button to the sidebar of Files ([Folio](https://github.com/omacom/folio)), Omarchy's file manager. Click it to search the folder you're in and everything below it. It also works in the Open and Save dialogs Files shows for other apps, such as when you attach a file.

![easy-search in Files](preview.png)

## Install

```sh
omarchy plugin add https://github.com/Adicodes270/easy-search.git --enable
```

Then press F5 in Files, or open it again.

## Remove

```sh
omarchy plugin remove easy-search
```

This also takes its entry out of Files. Press F5 there to see it go.

## Requirements

Omarchy with Files (Folio). It uses `wtype`, `hyprctl` and `jq`, which come with Omarchy.

## How it works

Files reads plugins from `~/.local/share/folio/plugins`, not from Omarchy's plugin folder. While easy-search is enabled, a small service copies `folio/easy-search` there; disabling or removing easy-search deletes that copy. It never replaces or deletes a folder it didn't create, and changes no settings.

Folio has no command for opening its search, so the button types Folio's own shortcut, `/`, into the Files window or dialog, and only while it is focused. It does nothing in Recents, where Files has no search.

`./test.sh` checks the install and removal in a temporary folder.

## License

[MIT](LICENSE)
