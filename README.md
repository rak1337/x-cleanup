# x-cleanup

A browser-console script that deletes all your posts and replies and undoes your reposts on X (Twitter). Likes are not touched.

> **Deletions are permanent.** There is no undo.

## Quick start

1. Sign in to [x.com](https://x.com) in a desktop browser and open your profile's **Replies** tab:
   `https://x.com/<your-username>/with_replies`
2. Open the browser console (`F12`, or `Cmd` + `Option` + `J` on a Mac) and choose the **Console** tab.
3. Paste the whole of [`x-cleanup.js`](x-cleanup.js) and press **Enter**. If Chrome blocks pasting, type `allow pasting`
   and press Enter first.
4. Click **OK** to confirm.

## Features

- Deletes your posts and replies and undoes your reposts. Likes stay.
- Runs on your own profile only: it checks the page is a profile or its Replies or Reposts tab, and refuses if the
  signed-in account is a different one.
- Asks once before it starts.
- Works in batches with pauses, and retries an item that fails, to stay within X's limits.
- Can be stopped at any time.
- No install, no API keys, no account; nothing is sent anywhere except X itself.

## Usage

Keep the tab open and visible until the summary is printed; progress appears in the console as it goes.

To stop, run this in the console:

```js
window.stopXCleanup = true
```

The settings at the top of `x-cleanup.js` control the pace: `ACTION_DELAY` and `SCROLL_DELAY` (milliseconds between
actions), `BATCH_SIZE` and `BATCH_PAUSE` (a pause after every batch), `MAX_RETRIES`, and `MAX` (stop after this many
items).

## How it works

The script scrolls your timeline, opens each post's menu and chooses Delete (or Undo repost on reposts), using the same
buttons you would click. When it reaches the bottom it waits for more to load and stops after three passes that find
nothing.

## Development

There is nothing to build: `x-cleanup.js` is the whole program. Test changes on a throwaway account.

## Releases and deployment

Each release is described in [CHANGELOG.md](CHANGELOG.md). The script is used straight from this repository; there is
no hosted copy.

## Contributing

Issues and pull requests are welcome, especially when X changes its page and the script stops finding a button.

## License

MIT, see [LICENSE](LICENSE). Built by [Rakshak D S](https://rakshak.dev).
