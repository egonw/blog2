---
layout: post
title:  "CDK 1.3.10: the changes, the authors, and the reviewers"
date:   2011-06-11 00:10
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/cdk-1310-changes-authors-and-reviewers.html
doi: 10.59350/v2j1d-zhq98
tags: cdk cheminf java
---

Release 1.3.10 is not much different from [1.3.9](http://chem-bla-ics.blogspot.com/2011/05/cdk-139-changes-authors-and-reviewers.html),
as we are seriously converging towards CDK 1.4.0 now, with only the big CDK-JChemPaint
renderbasic patch waiting. I'm hoping to merge that in this weekend, and to
release the first Release Candidate then. The [2nd edition](http://chem-bla-ics.blogspot.com/2011/06/groovy-cheminformatics-2nd-edition.html)
of the Groovy Cheminformatics book, in fact, is already based on 1.3.10, which
I [released a few days ago](http://sourceforge.net/projects/cdk/files/cdk%20%28development%29/1.3.10/).
This release has the following changes, mostly contained bug fixes in the 1.2
series:

* Fixed dependency on specific molecule impl, so now we use IAtomContainer rather
  than Molecule [fbdb989](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=fbdb989)
* Added a convenience test to see if a parameter has been registered to the
  model [ad04b69](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=ad04b69)
* Updated JavaDoc checking to OpenJavaDocCheck 0.8 [7bfb28b](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=7bfb28b)
* Copy data files into the right folder of the puredist [ae69740](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=ae69740)
* Added a test to demonstrate the ClassPathException in bug #3305581 [d8c4ca6](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=d8c4ca6)
* Test if the descriptor results are the same for two implementations (unfortunately,
  the nonotify IMolecule extends the data IMolecule, so it does not catch bug #3305581)
  [0f3f147](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=0f3f147)
* Factored out a method to test whether to descriptor calculations give the
  same results [861c304](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=861c304)
* Parameterized method to create water to allow alternative implementations
  [4d7c6b5](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=4d7c6b5)
* Updated code to avoid dependency on specific implementation of molecule object.
  Now use IAtomContainer [7cc943a](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=7cc943a)
* Added detection of a Te atom type, found in ChEMBL [d114114](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=d114114)
* Added unit tests^Cor Te.3 atom type detection [aa79a3f](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=aa79a3f)
* Added note about required atom type perception [54d5ff9](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=54d5ff9)
* Added unit tests to calculate tautomers from a handcrafted IAtomContainer
  [310cd0c](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=310cd0c)
* Fixed OJDCheck validation [67d76d0](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=67d76d0)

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
