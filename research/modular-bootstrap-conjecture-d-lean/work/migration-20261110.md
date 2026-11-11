# Migration 2026-11-10

The repository moved from `$HOME/Project/Research/modular-bootstrap/` to `$HOME/Project/Research/Topic/modular-bootstrap/` on 2026-11-10, when `$HOME/Project/Research/` was split into category directories. The full mapping is `$HOME/Project/Research/.archive/migration/migration.yaml`.

4 files in this unit still record the old path: 4 JSON, under `input/` and `work/`. They are pinned by hashes in other records, or carry hashes of their own that may cover the recorded paths, so they keep their original bytes.

Read `$HOME/Project/Research/modular-bootstrap/` in them as `$HOME/Project/Research/Topic/modular-bootstrap/`, and `$HOME/Project/Research/reference/modular-bootstrap/` as `$HOME/Project/Research/TopicRef/modular-bootstrap/`.

A check that opens the recorded paths runs after temporarily linking both old locations; remove the links afterwards:

```sh
ln -s "$HOME/Project/Research/Topic/modular-bootstrap" "$HOME/Project/Research/modular-bootstrap"
mkdir "$HOME/Project/Research/reference"
ln -s "$HOME/Project/Research/TopicRef/modular-bootstrap" "$HOME/Project/Research/reference/modular-bootstrap"
# run the check
rm "$HOME/Project/Research/modular-bootstrap" "$HOME/Project/Research/reference/modular-bootstrap"
rmdir "$HOME/Project/Research/reference"
```
