# easy-search

Adds a **Search** button to the top bar of Files ([Folio](https://github.com/omacom/folio)), Omarchy's file manager. Click it to search the folder you're in and everything below it, and click it again to close the search. The button is the magnifier left of the path, clear of the search field. It's also there in the Open and Save dialogs Files shows for other apps, such as when you attach a file.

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

Omarchy with Files (Folio). It uses `wtype`, `hyprctl`, `jq` and `grim`, which come with Omarchy.

## How it works

Folio has no way to add a button to its top bar, or to open its search from outside. So the button is drawn over the focused Files window, and a click presses Folio's own shortcuts, only while Files has the keyboard. It changes no files or settings.

Folio doesn't tell whether its search is open either. So a click first looks at 16 pixels of the top bar, where the edge of the search field would be, using `grim`. Nothing is saved, and it never looks except when you click.

It does nothing in Recents, where Files has no search, and is hidden while Files is fullscreen. With Files split in two, it can only close a search on the left side; press Escape on the right.

`./test.sh` checks which keys it presses in which window.

## License

[MIT](LICENSE)
