---
layout: post
title:  "CDK Module dependencies #3"
date:   2011-06-19
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/cdk-module-dependencies-3.html
doi: 10.59350/d5yyp-wqq61
image: /assets/images/cdk.dot.png
tags: cdk
modified_date: 2026-12-06
---

[Jonathan](https://twitter.com/#!/jonalv) is here with me to work on his fingerprint
project. He asked about [CDK](http://cdk.sf.net/) modules, which we use to control
dependencies, within the CDK, as well as from the CDK on top of third-party
libraries. I wrote up previously this about it:

* [Parallel building the CDK <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2008/11/30/parallel-building-cdk.html)
* [Maintaining the JChemPaint-Primary patch <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2009/07/31/maintaining-jchempaint-primary-patch.html)
* [CDK Module dependencies #2 <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2008/03/23/cdk-module-dependencies-2.html)
* [UML diagram of CDK module dependencies <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2005/12/06/uml-diagram-of-cdk-module-dependencies.html)

Using this modularization we can control the cleanness of our code, and keep
it small and extensible. For example, the full CDK jar without third-party libraries
is already 16 MB large. With this modularization we can limit the number of
dependencies, and allowing people to pick what parts they need. The modular
building ensures no unwanted dependencies sneak in.

The [last overview of CDK module dependencies <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2008/03/23/cdk-module-dependencies-2.html)
is a bit outdated. It is easy to recreate from the source code repository, using
BeanShell and Graphviz with something like:

```shell
$ export CLASSPATH=jar/jgrapht-0.6.0.jar
$ bsh tools/deptodot.bsh --cdkLibs &gt; cdk.dot
$ dot -Tpng -O cdk.dot
```

The current master gives this diagram:

![](/assets/images/cdk.dot.png)

(The sinchi module no longer exists, but clearly is still picked up from somewhere :)

It is also worth noting how this modularization is defined. We use JavaDoc for
this, and in particular by adding a *@cdk.module* tag to the class JavaDoc,
which is explained in [this CDK News paper](https://www.citeulike.org/group/15100/article/9429487).
