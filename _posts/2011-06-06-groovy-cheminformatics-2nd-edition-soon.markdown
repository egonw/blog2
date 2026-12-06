---
layout: post
title:  "Groovy Cheminformatics 2nd edition soon"
date:   2011-06-06
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/groovy-cheminformatics-2nd-edition-soon.html
doi: 10.59350/75p4z-31b80
tags: cdk cdkbook cheminf chemistry groovy java publishing
modified_date: 2026-12-06
---

In February I released [the first edition <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/02/06/groovy-cheminformatics.html)
of my book about writing cheminformatics software in the Groovy language using
the [CDK](http://cdk.sf.net/). The booklet was thinner than I expected for 72
pages (thin paper), which made the booklet look relatively expensive. Then again,
it's not particularly making me rich. As explained before, I hope this will
become a source of funding for continued CDK development. Anyways, today I worked
hard to address some flaws in the first edition, and making some further tweaks.

The overall experience should be improved: I am now using the [geometry](http://www.ctan.org/tex-archive/macros/latex/contrib/geometry)
package which should address the lack of whitespace near the top of each page,
[thanx to Jason Brownlee](https://github.com/jbrownlee/CleverAlgorithms/blob/master/book/paperback.tex).
I also noted that the bibliography styles *abbrev* and *unsrt* cannot be combined,
and because [this TeX StackExchange answer](http://tex.stackexchange.com/questions/5053/is-it-possible-to-get-unsrt-abbrv-bibliography/5056#5056)
mentioned [biblatex](http://ftp.fagskolen.gjovik.no/pub/tex-archive/help/Catalogue/entries/biblatex.html)
which I read about several times now, I decided it was time to dive in. I haven't
gone the full [biber](http://ftp.fagskolen.gjovik.no/pub/tex-archive/help/Catalogue/entries/biber.html)
route yet, and still using [the CiteULike group for this book](http://www.citeulike.org/group/14458).
I also hacked up automatic wrapping of output from the Groovy scripts in the
book, which should further clean up the design. I doubt it is up to [Jonathan](https://twitter.com/#!/jonalv)'s
standards yet, but it will have to do for now.

On the content side, there are also interesting changes, and in particular the
new sections and chapters. Per request, a list of all people who contributed
to the CDK is added, as well as an overview of all CDK atom types. New material
includes a short discussion on the IRing interface, a chapter on the InChI,
words about generating tautomers (thanx to Mark for this new code!), examples
on how to calculate various graph matrices, molecular formula, and how to calculate
XLogP and TPSA properties.

All in all, the booklet now sums up to 104 pages, whereas the first version
had 72. But, it's much too late already, and the alarm goes way too early in
the morning, so the new edition will not appear online today.

Oh, and thanx to all who bought a copy of the first edition!
