---
layout: post
title:  "ChEMBL-RDF as part of the Linked Open Data cloud?"
date:   2011-08-01
blogger-link: https://chem-bla-ics.blogspot.com/2011/08/chembl-rdf-as-part-of-linked-open-data.html
doi: 10.59350/p6k26-6cn94
image: /blog/assets/images/ckanLODValidator.png
tags: chembl opendata rdf sparql
---

[This page](http://www.w3.org/wiki/TaskForces/CommunityProjects/LinkingOpenData/DataSets/CKANmetainformation)
nicely writes up what you need to do to make your RDF resource part of the Linked
Open Data network. [CKAN](http://ckan.net/) is used to aggregate facts about
the resources, and I am finally getting around to adding the metadata describing
how the [ChEMBL](https://www.ebi.ac.uk/chembldb/) data (CC-SA-BY) is linked
to [other LOD resources](http://ckan.net/tag/lod). This process is conveniently
supported by a [validator](http://www4.wiwiss.fu-berlin.de/lodcloud/ckan/validator/validate.php?package=farmbio-chembl):

![](/blog/assets/images/ckanLODValidator.png)

The links out are mostly to various data sets of [Bio2RDF](http://bio2rdf.org/).
SPARQL helps me count the number of links to other LOD nodes. A typical query
looks like:

```sparql
SELECT count(DISTINCT ?value)
WHERE {
&nbsp; ?resource ?p ?value .
&nbsp; FILTER (regex(str(?value),"bio2rdf.org/pubmed"))
}
```

The *str()* function is used to allow *regex()* on URIs.

Right now, the data links out to four data sets, all via Bio2RDF:

* 517261 links to <a href="http://ckan.net/package/bio2rdf-chebi">bio2rdf-chebi</a>
* 661 links to <a href="http://ckan.net/package/bio2rdf-kegg-enzyme">bio2rdf-kegg-enzyme</a> (yeah, not all Linked Open Data is truly Open)
* 30039 links to <a href="http://ckan.net/package/bio2rdf-pubmed">bio2rdf-pubmed</a>
* 4356 links to <a href="http://ckan.net/package/bio2rdf-uniprot">bio2rdf-uniprot</a>

Now it is waiting to see if this is enough to make the next [LOD cloud](http://richard.cyganiak.de/2007/10/lod/).
