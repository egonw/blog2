---
layout: post
title:  "A few Virtuoso commands I learned today"
date:   2011-05-20
blogger-link: https://chem-bla-ics.blogspot.com/2011/05/few-virtuoso-commands-i-learned-today.html
doi: 10.59350/e3121-v6575
tags: rdf virtuoso
modified_date: 2026-12-06
---

[Virtuoso](http://virtuoso.openlinksw.com/dataspace/dav/wiki/Main/) is [not <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2009/11/20/linking-two-virtuoso-instances-to-one.html)
[new <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2009/11/19/open-notebook-science-solubility-sparql.html)
[to <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2009/10/15/sparql-end-points-jena-and-bifcontains.html)
[me <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2009/09/04/nmrshiftdb-enters-rdfopenmoleculesnet-2.html)
(e.g. using it for the [ChEMBL-RDF SPARQL end point <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2010/02/09/chembl-rdf-1sparql-end-point.html)).
The [Debian package](http://packages.debian.org/search?keywords=virtuoso-opensource)
is, though. But the only big problem here was to figure out where the db ended
up, though that did not really matter in the end. What did matter, is that Virtuoso
is [not happy about long resource URIs](http://answers.semanticweb.com/questions/9330/what-is-the-maximum-length-of-an-uri-in-virtuoso),
so I had to cut down on links out to [rdf.openmolecules.net](http://rdf.openmolecules.net/).
Another difference is that is that the *isql* command is called *isql-vt* and
the default values are not really useful for large amount of triples. But in
the end I had a working test system at my laptop.

And, I learned two new *isql* command, on top of the two ([DB.DBA.RDF_LOAD_RDFXML_MT <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2009/09/04/nmrshiftdb-enters-rdfopenmoleculesnet-2.html)
and [DB.DBA.TTLP <i class="fa-solid fa-recycle fa-xs"></i>](https://chem-bla-ics.linkedchemistry.info/2009/11/19/chempedia-rdf-1-sparql-end-point.html))
I learned before. For of all, is how to empty a database (which I did so far
by killing the running instance, deleting the .db files, and restart :):

```
DELETE FROM DB.DBA.RDF_QUAD ;
```

And the other is the multithreaded version for loading N3 files (and, yes, I
just realized that I was already using that for reading RDF/XML :):

```
DB.DBA.TTLP_MT(...)
```

That save a lot of time on this four core laptop.

And for the cheminformatician this means that I am an important step closer
to a next release of the ChEMBL-RDF export, which will include InChIs and SMILESes.
