# linkedin

Shared root namespace for the documents of LinkedIn. It declares `LinkedIn` and nothing else; a package named `linkedin-y` extends it with `LinkedIn.Y`.

## Laws

- `LinkedIn` is an uninhabited namespace. A package named `linkedin-y` declares `LinkedIn.Y` beneath it and depends on this package.
