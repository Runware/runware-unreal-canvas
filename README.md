# Runware for Unreal Canvas

Runware's image, video, audio, 3D and text models in Unreal Canvas, the node canvas for generative
assets in Unreal Engine 5.9. The extension adds them to Canvas's generation cards and sends each
request to the Runware API with your own key.

## Requirements

- Unreal Canvas 1.1.0 or later. **Help ▸ About Unreal Canvas** shows the version.
- A Runware API key. Create one in the [dashboard](https://runware.ai/api-keys).
- Git on your computer, since Canvas installs the extension with it.

## Install

1. In Unreal Canvas, open **Settings ▸ Extensions**, press **Install ▾** and choose **From a git
   repository**.
2. Paste `https://github.com/Runware/runware-unreal-canvas` and press **Install**. Leave **Tag**
   empty to get the newest release.
3. Find **Runware** under **Installed** and press **Allow**.
4. Open **Settings ▸ Providers**, press **Set up** on the **Runware API key** row, paste your key
   and save it.

## Use it

Runware's models appear in the model menu of Canvas's image, video, audio, 3D, text and upscale
cards. Pick one and run the card as you would with a built-in model. Where a model takes a
picture, connect one to the card to use it as a reference, a first frame or the source of a 3D
model.

## Updates

New models and parameter changes ship as new releases. In **Settings ▸ Extensions**, press
**Check for updates**, then **Update to v...** on the Runware row.

## Limits

The extension leaves out models that need a mask, a video or an audio file as input, such as
inpainting, video upscalers, lip sync and talking avatars.

## Links

- [Unreal Canvas guide](https://runware.ai/docs/tools/unreal-canvas)
- [Runware documentation](https://runware.ai/docs)
- [Discord](https://discord.gg/aJ4UzvBqNU)
