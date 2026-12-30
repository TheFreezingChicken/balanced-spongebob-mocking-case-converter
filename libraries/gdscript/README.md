# Balanced Mock Case for GDScript

Copy [`mock_case.gd`](mock_case.gd) into your Godot 4 project. The script registers the global
class `MockCase`. Attach the following example to a Node.

```gdscript
extends Node

func _ready() -> void:
    print(MockCase.convert("Are you sure?"))
```

The method is static. You can call it without creating a scene or a MockCase instance.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
