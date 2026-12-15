# Optional Watcher appearance

This pack supplies the textured Watcher model. Its texture is an unchanged copy of the owner-supplied PNG in `reference-assets/watcher`. The datapack defaults to a vanilla block-display model and works without this pack.

For a local review, package the contents of this directory with `pack.mcmeta` at the ZIP root, place the ZIP in the client's resourcepacks directory, and enable it. On a private server, an administrator may alternatively deliver the ZIP using the normal server resource-pack settings. No hosting is configured here.

Only when every observing client has loaded the pack, run `/function quiet_trace:admin/watcher_texture_on`. Run `/function quiet_trace:admin/watcher_texture_off` before a client without the pack joins. The datapack cannot detect client acceptance, so the switch applies to the whole server. Compare the model in game with the original PNG before approving it.

To regenerate the model from the reference, run `node tools/build-watcher-model.cjs` from the project root.
