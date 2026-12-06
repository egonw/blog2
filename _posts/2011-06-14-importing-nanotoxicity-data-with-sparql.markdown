---
layout: post
title:  "Importing Nanotoxicity Data with SPARQL into R for analysis"
date:   2011-06-14
blogger-link: https://chem-bla-ics.blogspot.com/2011/06/importing-nanotoxicity-data-with-sparql.html
doi: 10.59350/9w8b9-1n146
tags: rstats rdf sparql toxicology
modified_date: 2026-12-06
---

Not so long ago I wrote about [[i]mporting RDF input in R for analysis <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/04/28/importing-rdf-input-in-r-for-analysis.html).
I am collecting nanotoxicology data in a [Semantic MediaWiki](http://semantic-mediawiki.org/wiki/Semantic_MediaWiki)
with the [RDFIO extension](http://www.mediawiki.org/wiki/Extension:RDFIO) installed
(by [Samuel](http://saml.rilspace.org/tags/semantic-mediawiki)), allowing me
to SPARQL that data directly from R. There is nothing much structural to visualize
at this moment, so I'm skipping the [Bioclipse](http://www.bioclipse.net) intermediate.
I did show some visualization of the data itself in the wiki, [earlier this
week <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2011/06/09/plotting-rdf-data-with-semantic-media.html).

Anyway, release 1.2 of [rrdf](http://cran.r-project.org/web/packages/rrdf/index.html)
is on its way, adding a *sparql.remote* method for running SPARQL queries at
remote repositories. It also has a [patch by Ryan Kohl](https://github.com/egonw/rrdf/commit/157891019a87886677ec9f30939bdd0e688b17da),
to support CONSTRUCT-like SPARQL queries.

I haven't aligned my wiki with any ontology yet, so the properties have SMW-like
resource form, which makes the SPARQL a bit weird looking. Other than that,
the code to pull in nanotoxicology data from my data notebook now looks like:

```R
library(rrdf)

endpoint = "http://127.0.0.1/mediawiki/index.php/Special:SPARQLEndpoint"

query = paste("PREFIX w: <http: 127.0.0.1 mediawiki index.php special:uriresolver>",
 "SELECT ?min ?max ?zeta WHERE ",
 "{ ?inst a w:Category-3AMetalOxides . ",
 "  OPTIONAL { ?inst w:Property-3AHas_Size_Min ?min . }",
 "  OPTIONAL { ?inst w:Property-3AHas_Size_Max ?max . }",
 "  OPTIONAL { ?inst w:Property-3AHas_Zeta_potential ?zeta . }",
 "}"
);

data = sparql.remote(endpoint, query)
```

Which results in a data matrix that looks like (mind you, this matrix is numeric,
needing a bit of rrdf 1.3 functionality):

```R
> data
      min max  zeta
 [1,]  15  90    NA
 [2,]  15  90    NA
 [3,]  15  90    NA
 [4,]  15  90    NA
 [5,]  15  90    NA
 [6,]  15  90    NA
 [7,]  15  90    NA
 [8,]  15  90    NA
 [9,]  15  90    NA
[10,]  15  90    NA
[11,]  15  90    NA
[12,]  15  90    NA
[13,]  10 100  34.2
[14,]  30  60 -17.3
[15,]  20  30   1.8
[16,]  15  90    NA
```

So, now it is time for some [PCA](http://en.wikipedia.org/wiki/Principal_component_analysis).
