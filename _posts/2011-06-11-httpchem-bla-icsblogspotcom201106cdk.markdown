---
layout: post
title:  "CDK 1.3.11: the changes, the authors, and the reviewers"
date:   2011-06-11 00:20
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/httpchem-bla-icsblogspotcom201106cdk.html
doi: 10.59350/4z7et-zpb15
tags: cdk cheminf java jchempaint
modified_date: 2026-12-06
---



Release 1.3.11 is special. It contains a long list of more than 150 patches,
introducing the renderbasic module of the CDK-JChemPaint patch. This new module
has an implementation for rendering molecules. Nothing more, nothing less. The
[JChemPaint applet](https://sourceforge.net/apps/mediawiki/cdk/index.php?title=JChemPaint)
is based on this code base, an I blogged earlier a few code snippets:

* [CDK-JChemPaint #1: rendering molecules <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/04/05/cdk-jchempaint-1-rendering-molecules.html)
* [CDK-JChemPaint #2: rendering reactions <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/04/05/cdk-jchempaint-2-rendering-reactions.html)
  (*not* part of renderbasic!)
* [CDK-JChemPaint #3: rendering parameters <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/04/05/cdk-jchempaint-3-rendering-parameters.html)
  (how to change the looks)
* [CDK-JChemPaint #4: embedding the renderer in a Swing panel <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/04/18/cdk-jchempaint-4-embedding-renderer.html)
* [CDK-JChemPaint #5: the Groovy-JChemPaint <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/04/18/cdk-jchempaint-5-groovy-jchempaint.html)
  repository (described where to find the latest examples)
* [CDK-JChemPaint #6: rendering atom numbers <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/06/10/cdk-jchempaint-6-rendering-atom-numbers.html)

I**MPORTANT!** While important functionality got included, not everything is
there yet. In particular, for Swing/AWT support, we still need to include the *renderawt*
module. That one too, needs some further work. It misses a [few unit tests](http://pele.farmbio.uu.se/nightly-jcp/test/result-renderawt.html),
needs a bit [more JavaDoc](http://pele.farmbio.uu.se/nightly-jcp/ojdcheck/renderawt.html),
and bits of [code clean up](http://pele.farmbio.uu.se/nightly-jcp/pmd/renderawt.html).
In short, not all functionality you can use yet with purely CDK 1.3.11. I should
have communicated that more clearly. My apologies.

**The Authors**

This is the result of hard work from [Niels Out](http://progz-jchem.blogspot.com/),
Stefan Kuhn, Arvid Berg, Mark Rijnbeek, [Gilleain Torrance](http://gilleain.blogspot.com/)
and me (and as such, a joint project between the groups in [Uppsala](http://www.farmbio.uu.se/forskning/researchgroups/pb/),
at the [EBI](http://www.ebi.ac.uk/steinbeck/), and myself). There are also occasional
constributions by others that are not to be forgotten!

**The Reviewer**

Many thanx to [Rajarshi](http://blog.rguha.net/) for reviewing the patch, giving
good comments, and approving it in the end, despite [a few remaining shortcomings](https://sourceforge.net/tracker/?func=detail&aid=3309071&group_id=20024&atid=320024).
(Bug reports welcome! :)
