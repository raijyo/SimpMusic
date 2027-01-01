package com.maxrave.simpmusic

/**
 * Features this fork (Raijyo Music) does not offer.
 *
 * Each one is switched off at its entry point (a settings row, a button, a tab) instead of having its
 * code deleted, so merges from upstream SimpMusic touch as little of our change as possible.
 * Flip a flag to `true` to bring the feature back.
 */
internal object ForkFlags {
    const val SHOW_SIMPMUSIC_CHART = false
    const val SHOW_ANALYTICS = false
    const val SHOW_WRAPPED = false
    const val SHOW_LISTEN_TOGETHER = false
    const val SHOW_DEVICE_SYNC = false
    const val SHOW_PROXY = false
    const val SHOW_SPOTIFY = false
    const val SHOW_ANIMATED_ARTWORK = false
    const val SHOW_DISCORD = false
    const val SHOW_LASTFM = false
    const val SHOW_PLAYLIST_IMPORT = false
    const val SHOW_APP_ICON_SWITCH = false
    const val SHOW_LYRICS_BACKGROUND_ANIMATION = false
    const val SHOW_ROMANIZATION = false
    const val SHOW_SEND_BACK_TO_GOOGLE = false

    /** Contributing lyrics (and the name and email sent with them) to upstream's lyrics database. */
    const val SHOW_COMMUNITY_LYRICS = false

    /** Upstream's Discord, issue tracker, blog, author, donation and update-channel rows. */
    const val SHOW_UPSTREAM_LINKS = false
    const val SHOW_LYRICS_IMAGE_SHARE = false
    const val SHOW_TASTE_SHARE = false
}
