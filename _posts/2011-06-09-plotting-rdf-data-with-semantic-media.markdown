---
layout: post
title:  "Plotting RDF data with a Semantic Media Wiki"
date:   2011-06-09
modified_date: 2026-11-28
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/plotting-rdf-data-with-semantic-media.html
doi: 10.59350/pvzye-t1k08
tags: rdf semweb nanowiki
image: /blog/assets/images/smwPlot.png
---

I was not aware of that earlier, but data you have present in a semantic form
in [MediaWiki](http://www.mediawiki.org/wiki/Extension:Semantic_Result_Formats/jqplotbar_and_jqplotpie_formats)
can be plotted using [jqplot](https://www.jqplot.com/):

![](/blog/assets/images/smwPlot.png)

The wiki source for the plot in this screenshot looks like:

{% raw %}
```
{{#ask: [[Category:Measurements]] [[Has Study::{{PAGENAME}}]] [[Has Endpoint::PercentageNonViableCells]]
\| ?Has Endpoint Value
\| format=jqplotbar
\| sort=Has Endpoint Value
\| order=ascending
\| height=250
\| width=600
}}
```
{% endraw %}

I am wondering if there is a `{% raw %}{{#sparql:{% endraw %}` equivalent that I can use.
