# tl_lite

A lightweight animated dialog/title datapack for Minecraft that supports JSON text components.

## Features
- Lightweight typing animation built on `text_display` entities.
- Accepts text components (styles, colors, and different content types).
- Per-title timing controls (typing interval and auto-clear delay).
- Custom sound on each title update.
- Automatically updates every tick through `title:main`.

## Installation
1. Put the `tl_lite` folder into your world `datapacks` directory.
2. Run `/reload`.
3. The tick tag runs `title:main` automatically.

## Quick Start
Run this command to spawn a new animated title:

```mcfunction
/function title:new {text_component:'{"text":"Hello from tl_lite!","color":"aqua","bold":true}',pause_tick:2,clear_tick:40,sound:"block.note_block.hat",pitch:1.2f,tag:"intro"}
```

## API
### `title:new`
Creates one animated `text_display` dialog entity.

```mcfunction
/function title:new {text_component:<component>,pause_tick:<int>,clear_tick:<int>,sound:"<sound_id>",pitch:<float>,tag:"<tag>"}
```

Parameters:
- `text_component`: Text component object to animate.
- `pause_tick`: Delay (in ticks) between each reveal step.
- `clear_tick`: Ticks to wait before entity is removed after finishing.
- `sound`: Sound id played on each reveal step.
- `pitch`: Sound pitch.
- `tag`: Extra tag added to the spawned `text_display`.

Character reveal step defaults to `1` character per animation step.

### `title:new_step`
Creates one animated `text_display` and lets you control how many characters are removed per step.

```mcfunction
/function title:new_step {text_component:<component>,step:<int>,pause_tick:<int>,clear_tick:<int>,sound:"<sound_id>",pitch:<float>,tag:"<tag>"}
```

`step` behavior:
- `step <= 0` is clamped to `1`.
- `step` greater than remaining tail text length will safely remove that component.
- Recursion always stops when `text_final` becomes empty.

### `title:main`
Tick function that updates all entities tagged `dialog_title`.

This is already wired in `data/minecraft/tags/function/tick.json`, so you usually do not call it manually.

## Text Component Notes
- `text_component` is interpreted as plain text and then converted into an animation series. The context entity is the spawned `text_display` it self.
- nested `extra` parts are NOT supported. Only the top-level text and its immediate extras are used.
- Interactive fields such as click/hover events are stripped during conversion.

Example with `extra` parts (note that nested extras are ignored):

```mcfunction
/function title:new {text_component:'{"text":"Warning: ","color":"red","extra":[{"text":"Low HP","color":"yellow","bold":true,"extra":[{"text":"ignored part","color":"red"}]}]}',pause_tick:1,clear_tick:30,sound:"block.note_block.bell",pitch:1.0f,tag:"ui_warning"}
```

## How It Works
1. `title:new` stores your component and builds a reveal series.
2. A `text_display` is summoned with metadata in `entity.data`.
3. `title:main` advances the animation according to `pause_tick`.
4. After the last step, the entity is tagged finished and removed after `clear_tick`.

## Demonstration

[Watch the demonstration](https://youtu.be/AY_hkEBN-20)
