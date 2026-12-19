---
layout: post
title:  "Usability"
date:   2011-08-07
blogger-link: https://chem-bla-ics.blogspot.com/2011/08/usability.html
doi: 10.59350/sj5gm-yth25
tags: bioclipse bioinfo cdk cheminf eclipse jmol knime myexperiment opentox rstats taverna
modified_date: 2026-12-19
---

**Usability**. I am not an expert in [Human-Computer Interaction](http://en.wikipedia.org/wiki/Human-computer_interaction)
(HCI) at all. Worse, I make the crappiest looking interfaces, typically. So,
that's said. **Usability**. Wikipedia writes that "[[U]sability](http://en.wikipedia.org/wiki/Usability)
is the ease of use and learnability of a human-made object."

A cheminformatician is, despite doing cool science, per popular demand by peer
scientists, also a HCI expert to at least some extend. Scientists want usability.
It is merely an extension of any scientist being a *Human-Paper Interaction*
(HPI) expert to some extend (you know, getting the bibliography properly typeset-ed).

Now, what is usability. What is it that someone means if he says your system
has a 'usability issue'? That causes any cheminformatician to be some sort of
HCI expert. I have had usability discussions many more times than I personally
care about. Too often these discussions are held without defining who the users
actually are. Are they chemist/biologists for whom Excel is the supreme data
analysis tool, or statisticians who work with Matlab or [R](http://www.r-project.org/),
or are they hackers (like [Pierre](http://plindenbaum.blogspot.com/) or [Neil](http://nsaunders.wordpress.com/)
perhaps) who just want to get their work done.

[Taverna](http://taverna.sf.net/) and [KNIME](http://knime.org/) primarily target
a user who is thinking visually and who like to see what happens with their
data. [Jmol](http://www.jmol.org/) users do not even what to see what happens
to their data (file reading, etc), and only care about seeing it it nice colors.
The [Chemistry Development Kit](http://cdk.sf.net/) on the other side is targeted
at hackers who know and want to know in detail what they are doing and what
is going on.

Importantly, the last paragraph talks about the most visible part of usability: *ease
of use*. In particular, easy of use to humans. However, readers of my blog there
is more than humans: there is software too, and these too are users of a system.
Here the easy of use is defined by the [Application Programming Interface](http://en.wikipedia.org/wiki/Application_programming_interface),
or API.

So, any system is oriented at multiple user types. And each user type will have
their own set of requirements. So, in a requirement analysis process, you identify
the user types and associate requirements to those. Now, my software engineering
book is hidden in some box, and I can therefore not cite some good practices
standards right now, but the bottom line is that talking about usability without
a set of project-defined user types is difficult, and may in fact result in
heated discussion, where people probably want to same thing, but just are not
aligned, resulting in confusion of priorities. (This sounds wise but I get fooled
each meeting again myself.)

Targeting more than one user type double the effort. Yet, in science this is
important. Particularly for large projects where a lot of user types are expected
to interact anyway: project manager, bench chem/biologists, statisticians, data
warehouses, etc. An agreement on what users are being target are core to the
analysis. [Bioclipse](http://www.bioclipse.net/) is example software where multiple
user types are targeted: the visually oriented human (that will use the graphical
user interface (GUI), like the [Bioclipse-OpenTox one](http://barryhardy.blogs.com/theferryman/2011/03/the-tamboti-tree-use-case-bioclipse-meets-opentox.html)),
and people who want full control (and use a [scripting <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/05/25/my-slides-for-this-afternoons-bioclipse.html)
language).

Once the user types are defined, we can start think about data flow and how
to model that. It is important here to found a common ground and that underlying
technologies are the same. That requires your design to be expressed in layers
that build on top of each other (e.g. as done in the [TCP/IP and OSI network
stacks](http://www.tcpipguide.com/free/diagrams/tcpiplayers.png)). Multiple
applications oriented at multiple user types must use the same lower layers.
Some initial agreements about what such a layered approach looks like for you
project is important too.

Now, we're not done yet. There is the *learnability* aspect of usability. That
is often neglected, and the discussion often only focuses on the *easy of use*.
Bioclipse is based on [Eclipse](http://www.eclipse.org/) and they have several
approaches for learnability, one we adopted in Bioclipse: [cheat sheets](http://help.eclipse.org/indigo/index.jsp?topic=%2Forg.eclipse.platform.doc.user%2Freference%2Fref-cheatsheets.htm)
(I think a great Open Standard!). They talk the user through a particular process,
but at the same time link tightly to the software and they can even make things
happen in the software, by running certain actions. This way, it teaches the
users around in the design.

I personally like scripting very much, hacker that I am. Just because of the
learnability aspect of HCI. Scripts are not for everyone, but for those who
know a bit about programming, scripts are a perfect tool to teach others about
how your product works. This is why projects like [MyExperiment](http://www.myexperiment.org/)
exist: to share scripts (and workflows of course, but those are just graphical
scripts). The are explicit, show what is happening, etc, and thus are the most
informative means to get your message across. This is why my [Groovy Cheminformatics <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/07/31/groovy-cheminformatics-3rd-edition.html)
book is full of scripts too. For GUIs, screencasts server pretty much the same
role, but are much less interactive: you cannot pause a screenshot just to see
what happens if you hit that other button at that exact same time, limiting
the learnability of the solution.

As a final note, I will briefly return to Bioclipse, Jmol and layers. What Bioclipse
and Jmol have in common is that they have a two-layer design (well, maybe more,
but for the current argument I want to focus on two layers). The lower layer
defines an API on top of which two applications are developed, both using the
exact same underlying API: a GUI and a scripting language. Both Bioclipse and
Jmol all GUI funtionality (or 90% at least) is expressed in terms of API calls.
How that technically works, is a whole other story, but early on the developers
of Bioclipse and Jmol decided that was a smart thing to do. In fact, both projects
did not have this approach, and changed the design later, and the point here
is that any new project should take advantage of that experience and express
from the start:

1. what are the targeted user types
1. what is the layered model that is going to be used, to allow targeting all
   user type
