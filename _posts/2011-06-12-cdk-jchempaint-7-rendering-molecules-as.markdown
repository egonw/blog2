---
layout: post
title:  "CDK-JChemPaint #7: rendering molecules as SVG"
date:   2011-06-12
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/cdk-jchempaint-7-rendering-molecules-as.html
doi: 10.59350/qs03g-8f627
tags: cdk groovy jchempaint
image: /assets/images/triazole.svg
modified_date: 2026-12-05
---

A very long time ago, [Scalable Vector Graphics](http://sv.wikipedia.org/wiki/Scalable_Vector_Graphics)
promised to revolutionalize images on the web. After initial cool work (including
[CMLSnap](http://www.dspace.cam.ac.uk/handle/1810/746): animated chemical reactions
by Peter's group!), things cooled down. There was simply a **lack of support
in browsers**. Things have changed. SVG is much better supported now, and people
are starting to use SVG again. Like Noel, [visualizing 100 molecules in one
blog post](http://baoilleach.blogspot.com/2011/06/molecular-zooming-with-open-babel-svg.html).

The new CDK-JChemPaint code has been refactored such that the original code
for the core functionality is now independent from the drawing toolkit. And
we have two well-developed implementations, one for Swing/AWT (used by the [JChemPaint](http://jchempaint.sf.net/)
applet), and one for SWT (used by [Bioclipse](http://www.bioclipse.net/)). And
there is one that generates SVG too, written by [Gileain](http://gilleain.blogspot.com/)
as a proof of principle.

The code is almost identical to the code for [rendering molecules as PNG <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/04/05/cdk-jchempaint-1-rendering-molecules.html).
We just swap the AWTDrawVisitor for the SVGGenerator:

<pre>-renderer.paint(triazole, new AWTDrawVisitor(g2));
+svgGenerator = new SVGGenerator();
+renderer.paint(triazole, svgGenerator);
</pre>

Additionally, we need to change how we output the results. The below code generate
the SVG and the matching HTML snippet:

<pre>new File("triazole.svg").append(svgGenerator.getResult())

file = new PrintWriter(new FileWriter(new File("triazole.html")))
file.println("&lt;html&gt;");
file.println("&lt;body&gt;");
file.print("&lt;embed width=\"100\" height=\"100\" src=\"triazole.svg\" /&gt;");
file.println("&lt;/body&gt;");
file.println("&lt;html&gt;");
file.close()
</pre>

The result looks like:

<embed width="100" height="100" src="/assets/images/triazole.svg">

I did have to tweak the SVG generated with [CDK-JChemPaint 20](https://sourceforge.net/projects/cdk/files/CDK-JChemPaint/20/),
so that the HTML ensures the initial scaling, by removing the width and height
in the SVG (patch pending). But this output also nicely shows that there are
glitches in the generated code. I hope people are interested in contributing
to this part of the CDK-JChemPaint patch!

The full source code of the *svgMol.groovy* can be found in the [Groovy JChemPaint
repository](https://github.com/egonw/groovy-jcp).
