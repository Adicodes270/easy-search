# easy-search

Adds a **Search** button to the top bar of Files ([Folio](https://github.com/omacom/folio)), Omarchy's file manager. Click it to search the folder you're in and everything below it. It's also there in the Open and Save dialogs Files shows for other apps, such as when you attach a file.

![easy-search in Files](preview.png)

## Install

```sh
omarchy plugin add https://github.com/Adicodes270/easy-search.git --enable
```

## Remove

```sh
omarchy plugin remove easy-search
```

## Requirements

Omarchy with Files (Folio). It uses `wtype` and `hyprctl`, which come with Omarchy.

## How it works

Folio has no way to add a button to its top bar, or to open its search from outside. So the button is drawn over the focused Files window, and a click types Folio's own shortcut, `/`, only while Files has the keyboard. It changes no files or settings.

It does nothing in Recents, where Files has no search, and is hidden while Files is fullscreen. With Files split in two, the button covers the back and forward buttons of the right side.

`./test.sh` checks which keys it presses in which window.

## License

[MIT](LICENSE)
