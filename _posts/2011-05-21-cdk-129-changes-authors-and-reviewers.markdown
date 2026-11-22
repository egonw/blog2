---
layout: post
title:  "CDK 1.2.9: the changes, the authors, and the reviewers"
date:   2011-05-21
blogger-link: https://chem-bla-ics.blogspot.com/2011/05/cdk-129-changes-authors-and-reviewers.html
doi: 10.59350/8h6ah-qp502
tags: cdk cheminf java
---

The CDK 1.2.9 release does not contain overly many patches, something you'd
expect from a bug fix only series, and has instead a few atom type perception
patches, and a patch by Onkar simplifying building of [Debian package](http://packages.debian.org/search?keywords=libcdk-java):

* Added Onkar Shinde, a Debian developer who recently patched the build system
  [95ad780](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=95ad780)
* Fixed detection of P.ate atom types with one implicit hydrogen [d619db2](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=d619db2)
* Added unit tests for bug #3141611 [ea248f3](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=ea248f3)
* Fixed detection of PH3 with implicit hydrogens [989b151](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=989b151)
* Added a unit test for a failing sulphur AT detection + fix: 3 coordinate sulphur
  without double bonds has one implicit hydrogen and is S.anyl [32f9aaa](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=32f9aaa)
* Use wildcards (\*) in jar file references. This fixes the problem while packaging
  the library for Debian as jar versions in Debian may not match with upstream.
  [82d76f2](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=82d76f2)
* Use IAtomContainer instead of AtomContainer in AtomContainerSet [4e2e66c](http://cdk.git.sourceforge.net/git/gitweb.cgi?p=cdk/cdk;a=commit;h=4e2e66c)

(Made with *git log --oneline cdk-1.2.8..cdk-1.2.9 \| sed 's/\\([a-f0-9]\*\\)\\s\\(.\*\\).\*/&lt;li>\\2
&lt;a href="http:\\/\\/cdk.git.sourceforge.net\\/git\\/gitweb.cgi?p=cdk\\/cdk;a=commit;h=\\1">\\1&lt;\\/a>&lt;\\/li>/'*.)

**The Authors**

<pre>  6  Egon Willighagen
  1  Onkar Shinde
  1  Gilleain Torrance
</pre>

(Made with *git shortlog -s -n cdk-1.2.8..cdk-1.2.9*.)

**The Reviewers**

<pre>  2  Rajarshi Guha
  1  Jonathan Alvarsson
  1  Egon Willighagen
</pre>

(Made with *git log cdk-1.2.8..cdk-1.2.9 \| grep Signed-off \| cut -d':' -f2
\| cut -d'&lt;' -f1 \| sort \| uniq -c*.)
