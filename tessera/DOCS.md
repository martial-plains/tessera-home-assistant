# Tessera

Your own music library, podcasts, video and radio, with profiles, a shared collection and playlists.

## First start

1. Open the Configuration tab and enter a **setup code**. Pick a long one.
2. Start the add-on and open the web interface (or go to `http://YOUR-HOME-ASSISTANT-IP:8765`).
3. Create the first profile. When it asks for the setup code, type the one from step 1.
4. In Settings > Music Providers > Add Provider > Folder on this computer, add a path such as `/media/music`.

Music must be on the Home Assistant machine under `media` or `share`. Both are mounted read-only.

## Speakers

The add-on uses your home network directly, so speakers can find Tessera and Tessera can find them.

**Straight to speakers and TVs:** Settings > Players > Add Player > DLNA or Chromecast. They appear under
Play on. Choose several to play on a group. If a Chromecast on another network segment is not found, type its
address in the Chromecast form.

**Through Home Assistant (this includes Music Assistant's players):**

1. In Home Assistant: your name > Security > Long-lived access tokens > Create token.
2. In Tessera: Settings > Players > Add Player > Home Assistant, then fill in the form.

## Add-ons inside Tessera

Tessera has its own small add-ons (not Home Assistant add-ons) that bring in songs, covers or sound analysis.
They live in the `addons` folder inside this add-on's `/data` folder. Python 3 is installed for them. See
`examples/addons` in the Tessera source for the format. Nothing runs until an admin turns it on.

## Your data

The database, profiles and settings live in the add-on's `/data` folder, which Home Assistant includes in
its backups. Songs stay where they are and are never copied or changed.

## Moving from the old local `crate` add-on

The add-on's name changed, so Home Assistant gives it a new, empty `/data` folder. The simplest move is to
start fresh: add your music folders again and let Tessera scan them. Profiles and playlists are not carried over.

To keep them, stop both add-ons and copy `crate.db` from the old add-on's data folder into the new one's.
This needs the Advanced SSH add-on with protection mode off, and the folder names depend on your setup, so
look under the Supervisor's `addons/data` folder for the two add-ons. Start Tessera afterwards.

## Problems

- **Page won't load:** check the Log tab. Tessera prints the address it is listening on.
- **"Enter the setup code":** the code is the value in the Configuration tab.
- **A folder looks empty:** make sure the path starts with `/media` or `/share`.

## Connecting your music

Open Tessera, then Settings, Music Providers, Add. Pick **Network share** to read music from a NAS or PC (type the server, share, user and password), or **Folder here** for a folder Home Assistant already gives the add-on, such as `/media/Music` or `/share/Music`. The add-on can read `/media` and `/share`, read-only.

## Opening Tessera in Home Assistant

After starting the add-on, a **Tessera** item appears in the Home Assistant sidebar. It opens Tessera inside the Home Assistant app on your phone or computer, with no browser needed. If the item doesn't show, turn on "Show in sidebar" on the add-on's page. Sign-in to Tessera is separate from your Home Assistant sign-in.

Songs still play on the device you are using. To play on speakers, use the speaker button in Tessera.
