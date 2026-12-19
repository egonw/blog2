---
layout: post
title:  "Plotting molecular properties for (sub)sets"
date:   2011-08-10
blogger-link: https://chem-bla-ics.blogspot.com/2011/08/plotting-molecular-properties-for.html
doi: 10.59350/99wns-dg688
image: /blog/assets/images/plotPropDens.png
tags: cdk cheminf rstats toxicology
---

For a toxicology paper we are writing up, I need to create a few plots showing
how the toxic and non-toxic molecules differ (or not) with respect to a few
molecular properties, such as logP or the molecular weight. The [rcdk](http://cran.r-project.org/web/packages/rcdk/index.html)
package provides all, of course, except for a nice convenience method (or does
it?) to make a plot. That is, I just want to do something like:

<pre>plot.propdist(
  mols,
  selections=list(all, actives, inactives),
  descriptor=
    "org.openscience.cdk.qsar.descriptors.molecular.WeightDescriptor",
  main="", xlab="Weight"
)
</pre>

And now I can. The result looks something like:

![](/blog/assets/images/plotPropDens.png)

Not much difference in this plot. The colors can be changed, if you like, overwriting
the [rainbow](http://stat.ethz.ch/R-manual/R-patched/library/grDevices/html/palettes.html)
defaults.

The source code of my method (licensed MIT):

<script src="https://gist.github.com/1138956.js?file=plot.propDist.R">
</script>
