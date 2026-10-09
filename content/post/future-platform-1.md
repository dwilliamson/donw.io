+++
date = "2023-09-28T08:18:11+01:00"
draft = false
title = "The History of a Future Platform, Part 1: Why"
topic = "Game-making & its future"
summary = "My attempt to rethink the way games are made. In 2012, after shipping Fable 3 on Xbox 360 and PC, supporting DLCs and helping the team transition to Unreal Engine 3, I was completely worn down and demoralised."
thumbnail = "/img/FuturePlatform/Fable2Windmill.jpg"
featured = true
tags = [ "website" ]
ghcommentid = 23
[twitter]
  card = "summary_large_image"
  site = "@Donzanoid"
  creator = "@Donzanoid"
  title = "The History of a Future Platform, Part 1: Why"
  description = "My attempt to rethink the way games are made"
  image = "https://donw.io/img/FuturePlatform/TwitterCard.jpg"
+++

<center>

*My attempt to rethink the way games are made*

</center>

<br>

In 2012, after shipping [Fable 3 on Xbox 360](https://www.xbox.com/en-GB/games/store/fable-iii/BR46KM4D5B9L) and PC, supporting [some DLCs](https://fable.fandom.com/wiki/Fable_III_Downloadable_Content), creating [Fable Heroes](https://www.xbox.com/en-GB/games/store/fable-heroes/BTR2D4ZQ2ZB7) with some funky new rendering research and helping the team understand the workflows and transition [to Unreal Engine 3](https://docs.unrealengine.com/udk/Three/WebHome.html).... (*phew*)... I was completely worn down and demoralised. As a team we did some amazing things. I made some life-long friends and was immensely satisfied with the journey we'd taken (no, not that one). But it wasn't enough.

<br>

<center>
{{< youtube_embed video_painterly kbgZHUGa510 "/img/FuturePlatform/FableHeroesPainterlyThumbnail.png" >}}
</center>
{{< image-gallery gallery_dir="/img/FuturePlatform/FableHeroesPainterly" >}}
<center style="font-size:small;">

*Rendering research for Fable Heroes running on Xbox 360, that never shipped*<br>
*Stable painterly/splat rendering, temporally depth-sorted between frames to maintain performance*

</center>

<br>

For context: several years before, I was turning my life upside-down again and moving from Montreal -- where I built the rendering engine for [Splinter Cell: Conviction](https://www.xbox.com/en-GB/games/store/tom-clancys-splinter-cell-conviction/BP58JN2GVQS8) -- to Aarhus, to start a tiny XBLA indie game studio with friends. I stopped in Leamington to stay with family for a few weeks rest and [Lionhead](https://en.wikipedia.org/wiki/Lionhead_Studios) got wind I was on the loose.

<br>

<center>
<img src="/img/FuturePlatform/SplinterCellConviction.jpg">
</center>
<center style="font-size:small;">

*Splinter Cell: Conviction was a ground-up rewrite of the rendering engine and asset pipeline, all within Unreal Engine 2.5*

</center>

<br>

Lionhead needed help with Fable 2 but I was too obsessed with the idea of a startup with my own tech. After talking to Peter Molyneux for a while, he convinced me to temporarily help out until ship, after which I'd head straight to Denmark. I'd make back the money I lost moving to and from Canada, so it seemed a clear win for all.

We did some great stuff. Fable 2 was a total unknown until several months before ship, where suddenly everybody realised a fun, great looking game was under all that uncertainty. Getting the game from 150ms a frame to 30ms on the Xbox 360 was one of the biggest challenges I'd ever taken on, but I was up for it.

<br>

<center>
<img src="/img/FuturePlatform/Fable2Windmill.jpg">
</center>
<center style="font-size:small;">

*An unreleased press level, representing a breakthrough unifying all our teams to demo Fable 2 at full performance*

</center>

<br>

The game shipped, DLCs shipped and the engine was in a good place; it was time to move on! Or so I thought... the long development time of Fable 2 had understandably burned a few people out, as the whole game engine and tools were a rewrite from the original Fable. The engine team needed a lead and I was asked.

I initially wasn't interested. I had a once-in-a-lifetime opportunity to start a fully-funded indie company on my own tech, but time was running out. On the other side, Fable 3 was to be a much shorter development period with limited room for engine improvements; especially with the upcoming Microsoft hiring freeze. However, I was promised that after Fable 3 we'd get complete control to make the engine much bigger and better on whatever came next.

I relented on my own personal vision and gave my friends the bad news.

<br>

<center>
{{< youtube_embed video_asteroids JnQD75amEFE "/img/FuturePlatform/AsteroidCowboysThumbnail.png" >}}
</center>
<center style="font-size:small;">

*My friends did end up creating a pretty fun game with some unusual twin-stick controls*

</center>


<br>

Fable 3 development was one of the happiest periods of my life. Despite the tighter development time, we managed to do some amazing things, and I worked with so many talented and positive people every day. I saw our future vividly and knew exactly what needed to be done to get there. Fable Heroes was a happy accident where a group of us got to claim we seeded a small idea in Lionhead that eventually turned into a genuine product.

<br>


{{< image-gallery gallery_dir="/img/Fable3" >}}

<center style="font-size:small;">

*Fable 3 was a darker, lower contrast game, with much finer detail in a larger, more populated world*<br>
*I preferred the more saturated look of Fable 2, but we were going for a visually despotic environment*

</center>


<br>

<center>
<iframe src="https://player.vimeo.com/video/869099824?badge=0&amp;autopause=0&amp;player_id=0&amp;app_id=58479" width="640" height="693" frameborder="0" allow="autoplay; fullscreen; picture-in-picture" title="lighting"></iframe>
</center>
<center style="font-size:small;">

*Summer, 2009: Realtime GPU raytracing demo for Ambient Occlusion and Indirect Lighting on Fable 3<br>
 Used for generating level lightmaps, reducing lighting build times by 10,000x and removing dynamic lighting limitations*

</center>

<br>

{{< image-gallery gallery_dir="/img/FableHeroes" >}}

<center style="font-size:small;">

*Fable Heroes started as our Creative Day project, worked on in our spare time after Fable 3*<br>
*It impressed Peter so much that the team grew and we eventually published it*

</center>

<br>

I had big ideas for the next Fable; mostly based around content creation, and how much time we forced artists to waste by individually placing asset instances to build huge caves, cities and landscapes. However, the plates shifted and it was never to be. I stuck around for a while to help the team transition to Unreal, as I knew its workflow intimately from Splinter Cell. 

<br>

<center>
<img src="/img/FuturePlatform/FableCave.jpg">
</center>
<center style="font-size:small;">

*Caves were especially problematic for Level Design and I was constantly in awe of what they could do with such difficult tooling*

</center>

But I was broken. We had an amazing team, an unparalleled engine for this type of game and so many ideas on how to make lots of things better. Our tools and pipeline were flawed, but the energy and understanding was there to revolutionise workflows for the next game. We could have shipped another Fable in 2-3 years that would have scraped every ounce of performance possible from the Xbox 360, building a huge, beautiful world, filled with life and giving the console the send-off it deserved.

With a heavy heart so full of pain and love for the world of Albion, I quit and moved my life from Aldershot/Guildford to Brighton: I would build my own game, engine and tools for real this time. I still miss the morning Christmas Pie Trail, but everything in life changes, and the view from Brighton isn't actually half bad...


<center>
<img src="/img/FuturePlatform/Brighton.jpg">
</center>
<center style="font-size:small;">

*Home*

</center>
