# Organic village wall test

Use a village with upgraded footprint markers and no existing wall. Keep the full perimeter loaded.

1. Update the test-world datapack and run `/reload`.
2. Run `/function mint:outline/preview` near the village center.
3. Wait for the green preview to finish and inspect its shape.
4. Run `/function mint:organic/build` near the same center.
5. Stay nearby through preparation and construction. Completion removes the loaded guide displays.

An already completed preview in the same world can be used after reload; regenerating is not required if its grid data and center identity still exist.

## Behavior

The builder uses the approved six-block grid outline. Two-block-thick walls sit inside its edge. It samples all ground columns under each module with `motion_blocking_no_leaves` before any placement. Corner height is at least the height of both adjoining walls. The original L-shaped corner template is rotated for inward and outward turns. Foundations extend down up to 16 blocks through the configured replaceable blocks. Long or sharp terrain steps can remain visible.

Planning is batched; construction places one template per tick. Missing loaded terrain aborts planning without placing blocks. A failure during construction preserves earlier pieces and marks the center as failed. Completed centers are marked `mint_wall_done` and cannot be built again with the normal command.

`/function mint:organic/cancel` stops preparation or construction; it does not undo blocks. A partially built center is marked failed. `/function mint:outline/clear` only cancels outline work and removes loaded guide displays; it does not cancel wall construction or remove walls.

## Current limits

This is a closed perimeter: gate placement is not included. Detection still uses marked, loaded pieces within 128 blocks; unmodified vanilla templates and nearby-village separation remain unresolved. Templates use their full saved X/Z size, including any saved margins. The preview limit is 64 by 64 cells and 512 guide edges; the builder limit is 1,024 pieces. Diagonal pinches are rejected before construction. Existing walls affect height sampling, so use a fresh wall-free village. Unloaded controllers pause work until they load again. Only one active outline or wall build is supported.

## Verification

Tests execute the planning/raster/flood functions in a small command interpreter, validate four rotations and full-footprint height sampling, simulate real NBT blocks and air to check closure around a concave layout, and check unloaded-terrain failure. Minecraft parser, display behavior, world placement and visual quality require in-game testing.
