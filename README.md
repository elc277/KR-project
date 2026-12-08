# Recipe Suitability Knowledge Base

A Knowledge Representation course project that models recipe ingredients, dietary restrictions, and selected allergens using OWL and first-order logic (FOL).

## Project scope

The knowledge base contains 15 curated, simplified recipe instances. It models recipes, ingredients, compound ingredients, selected subingredients, allergens, diets, and dietary restrictions.

The project uses these modeling definitions:

- **Vegan:** every modeled component and subingredient is plant-derived.
- **Vegetarian:** no modeled component or subingredient is meat or fish; eggs and dairy are permitted.
- **Gluten-free:** every modeled component is classified as gluten-free. Oats are treated as gluten-containing in this project.
- **Modeled allergens:** milk, egg, peanut, tree nut, soybean, and sesame.
- **Incompatible:** at least one modeled ingredient or allergen triggers a restriction.
- **Compatible:** ingredient and modeled subingredient information is marked complete, with no modeled conflict.
- **Unknown suitability:** no modeled conflict is found, but ingredient or subingredient information is incomplete.

These are definitions in the project model, not food-safety certifications. The knowledge base does not model cross-contamination, quantities, preparation conditions, or medical guarantees.

## Knowledge representations

- **OWL ontology:** `recipe-suitability.ttl`
- **FOL knowledge base:** `recipe-suitability-fol-final.p` (TPTP format; axioms only)
- **Recipe data:** `recipes.csv`

The ontology and FOL knowledge base encode the same core recipe data and reasoning rules. OWL also provides class-based modeling and classification. The FOL representation uses predicates and explicit axioms, including closures for the modeled recipe data.

## Reasoning and validation

- The OWL ontology was opened in Protégé and checked with the HermiT reasoner; the reasoner started without reporting an inconsistency.
- The FOL axioms were checked for satisfiability using an explicit interpretation.
- An example FOL query, `conflict(r04, tree_nut_restriction)`, was proved from the knowledge base using Prover9. The query is separate from the axiom-only submission file.

## Data and provenance

The 15 recipe ingredient lists are curated as project test cases, not full cooking instructions. Parentheses in the original recipe data indicate subingredients of the preceding compound ingredient. The lists are simplified and intentionally limited to the ingredients and subingredients represented in the knowledge base.

FoodOn informed the food vocabulary, and EU food-information and allergen references informed the modeled allergen categories. The optional Open Food Facts API was considered as a source for packaged-product checks; the project does not claim that its recipe data was retrieved from that API.

- FoodOn: [foodon.org](https://foodon.org/) (CC BY 4.0)
- EU food information and allergen legislation: [Food Information to Consumers legislation](https://food.ec.europa.eu/food-safety/labelling-and-nutrition/food-information-consumers-legislation_en)
- Open Food Facts API documentation: [Product Opener API](https://openfoodfacts.github.io/documentation/docs/Product-Opener/api/)

## Opening the files

- Open the Turtle file in Protégé. Select **Reasoner → HermiT** and start the reasoner to inspect inferred classifications.
- The FOL file is plain-text TPTP syntax and can be viewed in any text editor. To test a query, submit the axioms together with a conjecture to a compatible prover such as Prover9.
- Open `recipes.csv` in a spreadsheet application or text editor to inspect the source recipe data.
