# KR-project

# Recipe Suitability Knowledge Base

A course project comparing OWL and logic programming for reasoning about recipe ingredients, dietary restrictions, and modeled allergens.

## Scope

The knowledge base covers 15 curated recipe instances. It models direct ingredients and selected subingredients of compound ingredients.

- Vegan: no animal-derived ingredients or subingredients.
- Vegetarian: no meat or fish; eggs and dairy are allowed.
- Gluten-free: no wheat, rye, barley, oats, or products derived from them. Oats count as gluten-containing in this project.
- Modeled allergens: milk, egg, peanuts, tree nuts, soybeans, and sesame.
- Incompatible: a modeled prohibited ingredient is found.
- Compatible: ingredient information is complete and no modeled conflict is found.
- Unknown: no conflict is found, but ingredient or subingredient information is incomplete.

Cross-contamination and medical safety guarantees are outside the project scope. These are project modeling definitions, not real-world food-safety certifications.

## Data

`data/recipes.csv` contains the initial recipe test cases. Ingredient names in parentheses are subingredients of the preceding compound ingredient. The recipe lists are simplified project data, not full cooking instructions.

## Planned knowledge representations

- OWL ontology
- Logic-programming knowledge base

## Initial sources

- FoodOn food vocabulary: https://foodon.org/ (CC BY 4.0)
- EU food information and allergen legislation: https://food.ec.europa.eu/food-safety/labelling-and-nutrition/food-information-consumers-legislation_en
- Optional packaged-product ingredient checks: Open Food Facts API documentation: https://openfoodfacts.github.io/documentation/docs/Product-Opener/api/

## Data provenance

The 15 recipe ingredient lists are curated as project test cases. FoodOn and EU allergen references inform the vocabulary and categories. If external product records are added later, record the product URL, retrieval date, and applicable reuse terms alongside those records.
