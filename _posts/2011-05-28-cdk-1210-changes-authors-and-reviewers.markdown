---
layout: post
title:  "CDK 1.2.10: the changes, the authors, and the reviewers"
date:   2011-05-28
blogger-link: https://chem-bla-ics.blogspot.com/2011/05/cdk-1210-changes-authors-and-reviewers.html
doi: 10.59350/7shee-1m452
tags: cdk cheminf git java
modified_date: 2026-12-06
---

[This](https://sourceforge.net/projects/cdk/files/cdk/1.2.10/) may very well
be the last bug fix release for the 1.2.x series. Or, at least that is what
I am aiming for. This release is particularly aimed at (and from) Debian, fixing
the puredist Ant target, contains a new atom type (for Te), and a fix in a molecular
descriptor class.

* Copy data files into the right folder of the puredist [bdb4e0e](https://github.com/cdk/cdk/commit/bdb4e0e)
* Added a test to demonstrate the ClassPathException in bug #3305581 [7947f08](https://github.com/cdk/cdk/commit/7947f08)
* Test if the descriptor results are the same for two implementations (unfortunately,
  the nonotify IMolecule extends the data IMolecule, so it does not catch bug #3305581)
  [7a795a5](https://github.com/cdk/cdk/commit/7a795a5)
* Factored out a method to test whether to descriptor calculations give the
  same results [2945d44](https://github.com/cdk/cdk/commit/2945d44)
* Parameterized method to create water to allow alternative implementations
  [9b99f11](https://github.com/cdk/cdk/commit/9b99f11)
* Updated code to avoid dependency on specific implementation of molecule object.
  Now use IAtomContainer [aee368a](https://github.com/cdk/cdk/commit/aee368a)
* Added detection of a Te atom type, found in ChEMBL [2f74024](https://github.com/cdk/cdk/commit/2f74024)
* Added unit tests^Cor Te.3 atom type detection [1b9afc9](https://github.com/cdk/cdk/commit/1b9afc9)

**The Authors**

<pre>6  Egon Willighagen
1  Onkar Shinde
1  Rajarshi Guha
</pre>

**The Reviewers**

<pre>5  Rajarshi  Guha 
2  Jonathan Alvarsson 
1  Egon Willighagen 
</pre>

(Git commands use are given [here <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/05/21/cdk-129-changes-authors-and-reviewers.html))
