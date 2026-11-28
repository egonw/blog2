---
layout: post
title:  "Plotting RDF data with a Semantic Media Wiki"
date:   2011-06-09
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/plotting-rdf-data-with-semantic-media.html
doi: 10.59350/pvzye-t1k08
tags: rdf semweb mediawiki
---

[![Smwplot](http://posterous.com/getfile/files.posterous.com/egonw/kCIpsPE7NEmNzFDPZcqJrEbFKwa5zxh3equXRRsxlDur9iJMs6EnbF7mDrpT/smwPlot.png.scaled.500.jpg)](http://posterous.com/getfile/files.posterous.com/egonw/anCqjGKgfLR768T8xosTwpKI94jJENwCviXDuN3mPV8xXlot0CKZ1HTfsToj/smwPlot.png)

I was not aware of that earlier, but data you have present in a semantic form
in [MediaWiki](http://www.mediawiki.org/wiki/Extension:Semantic_Result_Formats/jqplotbar_and_jqplotpie_formats)
can be plotted using [jqplot](http://www.jqplot.com/).

The wiki source for the plot in this screenshot looks like:

{{#ask: [[Category:Measurements]] [[Has Study::{{PAGENAME}}]] [[Has Endpoint::PercentageNonViableCells]]
\| ?Has Endpoint Value
\| format=jqplotbar
\| sort=Has Endpoint Value
\| order=ascending
\| height=250
\| width=600
}}

I am wondering if there is a *{{#sparql:* equivalent that I can use.

[Posted via email](http://posterous.com/) from [Egon's posterous](http://egonw.posterous.com/plotting-rdf-data-with-a-semantic-media-wiki)
