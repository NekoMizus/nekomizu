---
title: MyTube - The slop YouTube clone to end all slop YouTube clones
date: 2026-12-23
description: I wanted to back up the videos I watch on YouTube and now I have an admin panel.
---

{#AI-Disclaimer}
AI:
This project and the following write-up was written by codex and chatgpt respectively.

## MyTube {#MyTube}

{#Tagline}
The slop YouTube clone to end all slop YouTube clones

So I wanted to download the videos I watch on YouTube in the event that YouTube decides to pull some stupid shit or the uploader decides to delete their videos. Simple enough, just use yt-dlp.

Now, say I want to listen to In the End by Linkin Park. I can just go into my music directory, open up Linkin Park, then Hybrid Theory, double click on In the End and there you go.

Now say I also have some random Naruto AMV from 2007 set to In the End by Linkin Park buried somewhere in my videos directory. How the fuck am I supposed to know I want to watch it if I forgot it even existed?

Well, I'd have to have it recommended to me.

So naturally I had Codex make me a self-hosted YouTube clone.

### How it works {#How-It-Works}

I wanted to get as close to YouTube's UI as possible, especially with the video player, so I could use it the same way I use YouTube. I search for something, click on a video, watch it, click on another video in the sidebar, etc. By the time I'm done I've downloaded a bunch of shit I had no intention of downloading.

When you search for something you get two sets of results side by side. On the left you have what's in your database and on the right you have the results from YouTube or Nico Nico Douga. Now, just because a video is in your database doesn't mean you've downloaded the video itself.

For example, if I add a channel with 5,000 videos on it I can search through all 5,000 videos and have them recommended to me. At this point all I've downloaded is metadata and thumbnails. When I click on a video it'll download it with yt-dlp. The next time I go to watch it it'll play the file I already have.

If the person uploads to both YouTube and Nico you can combine their channels and either mix all their uploads together or give each site its own tab.

You can also prepopulate your homepage with metadata from the [YouNiverse dataset](https://zenodo.org/records/4650046). Of course, with it being an older dataset you could very well be recommended a video that's since been deleted, at which point you get to experience the very thing I made this project to avoid.

### The algorithm {#Algorithm}

Probably the part of this project I'm most interested in is the autistically customizable recommendation algorithm.

The homepage takes your watch history and likes into consideration whereas the sidebar bases its recommendations on the video you're currently watching. I might like RuneScape but I don't particularly care what some guy's tile locked ultimate ironman has been up to in the middle of the Chunin Exams.

Say I watch a bunch of Naruto AMVs. Well, what do they have in common? Naruto and AMV are probably in the titles, they probably share a bunch of tags, they're roughly the same length, they might be in a few of the same playlists, etc.

What if the same 3 assholes are going around commenting on every Naruto AMV in existence?

Yes, you can base your recommendations on that too, provided you've downloaded the comments.

You can give each of these things a positive or negative weight or set it to 0 if you don't want it factored in at all. For example, if I want to favor older videos I can give recency bias a negative weight.

You can also tell it how far back in your history to look, how much influence a like has, how many videos to shuffle at a time, etc. There's even optional telemetry if you want to get into things like what kinds of videos you watch at certain times of the day.

One thing I still want to add is a separate setting for videos with a low view count.

> Why don't you just give view count a negative weight?

Because I want both. I want to see the AMV with 10 million views. I also want to see the one with 12 views some kid uploaded yesterday. Why would I want to take points away from the first one for having 10 million views?

If you're wondering why the hell a video was recommended to you, you can hover over the score on the thumbnail and it'll tell you. You can even go into the description of the video and see which videos contributed to that score and by how much.

### The video player {#Player}

You know how when you press 1 on YouTube it takes you 10% of the way through the video? Well, that still works, but if you press `Shift + 1` it'll bookmark the current time and pressing `Shift + 1` again will take you back to it. You have 10 of these per video.

I imagine this would be useful if you're following along with a programming tutorial and need to keep going back to a certain part of the video.

I wouldn't know. I haven't read a single line of code in this repo.

One thing I wanted from Nico was the scrolling comments. Of course I also wanted them on YouTube videos. Say someone leaves the following comment on a YouTube video.

> 0:12 Who's still watching this in 2026?

With scrolling comments enabled, 12 seconds into the video I'll have "Who's still watching this in 2026?" scroll across my screen.

Me. I am.

### The admin panel {#Admin-Panel}

Of course I also had to have an admin panel as if anyone's gonna run this on a server. You can make it invite only, create user categories, set download limits, dictate how much control someone has over their own algorithm, allow them to use custom CSS, etc.

You can assign different directories to different topics so you can have your music on one drive, gaming videos on another, so on and so forth. These can be on external drives, network shares or even cloud storage you have mounted.

{#Duplicates}
::: div
If I come across what I think is the same AMV on both YouTube and Nico I can report it to myself as a duplicate. I can then go into my admin panel, watch both videos and determine that they're actually two completely different AMVs of the same fight using the same Linkin Park song.

I can then deny my own report.
:::

[MyTube on GitHub](https://github.com/NekoMizus/MyTube){#Source}
