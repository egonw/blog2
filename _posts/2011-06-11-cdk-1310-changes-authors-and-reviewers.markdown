---
layout: post
title:  "CDK 1.3.10: the changes, the authors, and the reviewers"
date:   2011-06-11 00:10
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/cdk-1310-changes-authors-and-reviewers.html
doi: 10.59350/v2j1d-zhq98
tags: cdk cheminf java
modified_date: 2026-12-06
---

Release 1.3.10 is not much different from [1.3.9 <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/05/22/cdk-139-changes-authors-and-reviewers.html),
as we are seriously converging towards CDK 1.4.0 now, with only the big CDK-JChemPaint
renderbasic patch waiting. I'm hoping to merge that in this weekend, and to
release the first Release Candidate then. The [2nd edition <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/06/11/groovy-cheminformatics-2nd-edition.html)
of the Groovy Cheminformatics book, in fact, is already based on 1.3.10, which
I [released a few days ago](http://sourceforge.net/projects/cdk/files/cdk%20%28development%29/1.3.10/).
This release has the following changes, mostly contained bug fixes in the 1.2
series:

* Fixed dependency on specific molecule impl, so now we use IAtomContainer rather
  than Molecule [fbdb989](https://github.com/cdk/cdk/commit/fbdb989)
* Added a convenience test to see if a parameter has been registered to the
  model [ad04b69](https://github.com/cdk/cdk/commit/ad04b69)
* Updated JavaDoc checking to OpenJavaDocCheck 0.8 [7bfb28b](https://github.com/cdk/cdk/commit/7bfb28b)
* Copy data files into the right folder of the puredist [ae69740](https://github.com/cdk/cdk/commit/ae69740)
* Added a test to demonstrate the ClassPathException in bug #3305581 [d8c4ca6](https://github.com/cdk/cdk/commit/d8c4ca6)
* Test if the descriptor results are the same for two implementations (unfortunately,
  the nonotify IMolecule extends the data IMolecule, so it does not catch bug #3305581)
  [0f3f147](https://github.com/cdk/cdk/commit/0f3f147)
* Factored out a method to test whether to descriptor calculations give the
  same results [861c304](https://github.com/cdk/cdk/commit/861c304)
* Parameterized method to create water to allow alternative implementations
  [4d7c6b5](https://github.com/cdk/cdk/commit/4d7c6b5)
* Updated code to avoid dependency on specific implementation of molecule object.
  Now use IAtomContainer [7cc943a](https://github.com/cdk/cdk/commit/7cc943a)
* Added detection of a Te atom type, found in ChEMBL [d114114](https://github.com/cdk/cdk/commit/d114114)
* Added unit tests^Cor Te.3 atom type detection [aa79a3f](https://github.com/cdk/cdk/commit/aa79a3f)
* Added note about required atom type perception [54d5ff9](https://github.com/cdk/cdk/commit/54d5ff9)
* Added unit tests to calculate tautomers from a handcrafted IAtomContainer
  [310cd0c](https://github.com/cdk/cdk/commit/310cd0c)
* Fixed OJDCheck validation [67d76d0](https://github.com/cdk/cdk/commit/67d76d0)

**The Authors**

<pre>13  Egon Willighagen
 2  Rajarshi Guha
 1  Onkar Shinde
</pre>

**The Reviewers**

<pre> 5  Rajarshi Guha
 2  Jonathan Alvarsson
 2  Mark Rynbeek
 2  Egon Willighagen
</pre>
