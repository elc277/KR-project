
fof(ax_0001,axiom,![X] :  (plant_derived_ingredient(X) => ingredient(X))).
fof(ax_0002,axiom,![X] :  (animal_derived_ingredient(X) => ingredient(X))).
fof(ax_0003,axiom,![X] :  (compound_ingredient(X) => ingredient(X))).
fof(ax_0004,axiom,![X] :  (meat(X) => animal_derived_ingredient(X))).
fof(ax_0005,axiom,![X] :  (fish(X) => animal_derived_ingredient(X))).
fof(ax_0006,axiom,![X] :  (dairy_product(X) => animal_derived_ingredient(X))).
fof(ax_0007,axiom,![X] :  (egg_product(X) => animal_derived_ingredient(X))).
fof(ax_0008,axiom,![X] :  (gluten_containing_ingredient(X) => ingredient(X))).
fof(ax_0009,axiom,![X] :  (gluten_free_ingredient(X) => ingredient(X))).
fof(ax_0010,axiom,![X] :  (egg(X) => allergen(X))).
fof(ax_0011,axiom,![X] :  (milk(X) => allergen(X))).
fof(ax_0012,axiom,![X] :  (peanut(X) => allergen(X))).
fof(ax_0013,axiom,![X] :  (tree_nut(X) => allergen(X))).
fof(ax_0014,axiom,![X] :  (soybean(X) => allergen(X))).
fof(ax_0015,axiom,![X] :  (sesame(X) => allergen(X))).
fof(ax_0016,axiom,![X] :  (vegan_diet(X) => diet(X))).
fof(ax_0017,axiom,![X] :  (vegetarian_diet(X) => diet(X))).
fof(ax_0018,axiom,![X] :  (gluten_free_diet(X) => diet(X))).
fof(ax_0019,axiom,![X] :  (component_list_complete_ingredient(X) <=> (ingredient(X) & composition_list_complete(X)))).
fof(ax_0020,axiom,![X] :  ~(plant_derived_ingredient(X) & animal_derived_ingredient(X))).
fof(ax_0021,axiom,![X] :  ~(gluten_free_ingredient(X) & gluten_containing_ingredient(X))).
fof(ax_0022,axiom,![X] :  (vegetarian_permitted_ingredient(X) <=> (plant_derived_ingredient(X) | dairy_product(X) | egg_product(X) | X=pesto | X=lasagna_sheets))).
fof(ax_0023,axiom,![X] :  ~(vegetarian_permitted_ingredient(X) & (meat(X) | fish(X)))).
fof(ax_0024,axiom,![R] : ![I] :  (has_ingredient(R,I) => component(R,I))).
fof(ax_0025,axiom,![I] : ![J] :  (has_subingredient(I,J) => component(I,J))).
fof(ax_0026,axiom,![X] : ![Y] : ![Z] :  ((component(X,Y) & component(Y,Z)) => component(X,Z))).
fof(ax_0027,axiom,![R] : ![I] :  (has_ingredient(R,I) => (recipe(R) & ingredient(I)))).
fof(ax_0028,axiom,![I] : ![J] :  (has_subingredient(I,J) => (ingredient(I) & ingredient(J)))).
fof(ax_0029,axiom,![I] : ![A] :  (has_allergen(I,A) => (ingredient(I) & allergen(A)))).
fof(ax_0030,axiom,![R] : ![I] : ![A] :  ((component(R,I) & has_allergen(I,A)) => contains_allergen(R,A))).
fof(ax_0031,axiom,![I] :  (animal_derived_ingredient(I) => violates_restriction(I,vegan_restriction))).
fof(ax_0032,axiom,![I] :  ((meat(I) | fish(I)) => violates_restriction(I,vegetarian_restriction))).
fof(ax_0033,axiom,![I] :  (gluten_containing_ingredient(I) => violates_restriction(I,gluten_restriction))).
fof(ax_0034,axiom,![R] : ![I] : ![D] :  ((component(R,I) & violates_restriction(I,D)) => conflict(R,D))).
fof(ax_0035,axiom,![R] : ![A] : ![D] :  ((contains_allergen(R,A) & triggers_restriction(A,D)) => conflict(R,D))).
fof(ax_0036,axiom,![R] :  (complete_recipe(R) <=> (recipe(R) & ingredient_list_complete(R) & ![I] : (component(R,I) => composition_list_complete(I))))).
fof(ax_0037,axiom,![R] :  (vegan_recipe(R) <=> (recipe(R) & ![I] : (component(R,I) => plant_derived_ingredient(I))))).
fof(ax_0038,axiom,![R] :  (vegetarian_recipe(R) <=> (recipe(R) & ![I] : (component(R,I) => vegetarian_permitted_ingredient(I))))).
fof(ax_0039,axiom,![R] :  (gluten_free_recipe(R) <=> (recipe(R) & ![I] : (component(R,I) => gluten_free_ingredient(I))))).
fof(ax_0040,axiom,![R] :  (incompatible_recipe(R) <=> (recipe(R) & ?[D] : (dietary_restriction(D) & conflict(R,D))))).
fof(ax_0041,axiom,![R] :  (compatible_recipe(R) <=> (complete_recipe(R) & ![D] : (dietary_restriction(D) => ~conflict(R,D))))).
fof(ax_0042,axiom,![R] :  (unknown_suitability(R) <=> (recipe(R) & ~?[D] : (dietary_restriction(D) & conflict(R,D)) & (~ingredient_list_complete(R) | ?[I] : (component(R,I) & ~composition_list_complete(I)))))).
fof(ax_0043,axiom,![R] : ![D] :  (incompatible_with_diet(R,D) <=> (recipe(R) & diet(D) & ?[Q] : (has_restriction(D,Q) & conflict(R,Q))))).
fof(ax_0044,axiom,animal_derived_ingredient(egg_ingredient)).
fof(ax_0045,axiom,cereal(corn)).
fof(ax_0046,axiom,cereal(rice)).
fof(ax_0047,axiom,cereal(wheat)).
fof(ax_0048,axiom,compound_ingredient(butter)).
fof(ax_0049,axiom,compound_ingredient(cream_cheese)).
fof(ax_0050,axiom,compound_ingredient(hummus)).
fof(ax_0051,axiom,compound_ingredient(lasagna_sheets)).
fof(ax_0052,axiom,compound_ingredient(mozzarella)).
fof(ax_0053,axiom,compound_ingredient(parmesan)).
fof(ax_0054,axiom,compound_ingredient(peanut_butter)).
fof(ax_0055,axiom,compound_ingredient(pesto)).
fof(ax_0056,axiom,compound_ingredient(ricotta)).
fof(ax_0057,axiom,compound_ingredient(sesame_seeds)).
fof(ax_0058,axiom,compound_ingredient(soy_sauce)).
fof(ax_0059,axiom,compound_ingredient(tahini)).
fof(ax_0060,axiom,compound_ingredient(tahini_sauce)).
fof(ax_0061,axiom,compound_ingredient(tofu)).
fof(ax_0062,axiom,compound_ingredient(tomato_sauce)).
fof(ax_0063,axiom,compound_ingredient(wheat_bread)).
fof(ax_0064,axiom,compound_ingredient(wheat_dough)).
fof(ax_0065,axiom,compound_ingredient(wheat_flatbread)).
fof(ax_0066,axiom,compound_ingredient(wheat_flour)).
fof(ax_0067,axiom,compound_ingredient(wheat_noodles)).
fof(ax_0068,axiom,compound_ingredient(wheat_pasta)).
fof(ax_0069,axiom,compound_ingredient(wheat_pita)).
fof(ax_0070,axiom,compound_ingredient(yogurt)).
fof(ax_0071,axiom,dairy_product(butter)).
fof(ax_0072,axiom,dairy_product(cream_cheese)).
fof(ax_0073,axiom,dairy_product(milk_ingredient)).
fof(ax_0074,axiom,dairy_product(mozzarella)).
fof(ax_0075,axiom,dairy_product(parmesan)).
fof(ax_0076,axiom,dairy_product(ricotta)).
fof(ax_0077,axiom,dairy_product(yogurt)).
fof(ax_0078,axiom,dietary_restriction(egg_restriction)).
fof(ax_0079,axiom,dietary_restriction(gluten_restriction)).
fof(ax_0080,axiom,dietary_restriction(milk_restriction)).
fof(ax_0081,axiom,dietary_restriction(peanut_restriction)).
fof(ax_0082,axiom,dietary_restriction(sesame_restriction)).
fof(ax_0083,axiom,dietary_restriction(soybean_restriction)).
fof(ax_0084,axiom,dietary_restriction(tree_nut_restriction)).
fof(ax_0085,axiom,dietary_restriction(vegan_restriction)).
fof(ax_0086,axiom,dietary_restriction(vegetarian_restriction)).
fof(ax_0087,axiom,egg(egg_allergen)).
fof(ax_0088,axiom,egg_product(egg_ingredient)).
fof(ax_0089,axiom,fish(salmon)).
fof(ax_0090,axiom,gluten_containing_ingredient(lasagna_sheets)).
fof(ax_0091,axiom,gluten_containing_ingredient(soy_sauce)).
fof(ax_0092,axiom,gluten_containing_ingredient(wheat)).
fof(ax_0093,axiom,gluten_containing_ingredient(wheat_bread)).
fof(ax_0094,axiom,gluten_containing_ingredient(wheat_dough)).
fof(ax_0095,axiom,gluten_containing_ingredient(wheat_flatbread)).
fof(ax_0096,axiom,gluten_containing_ingredient(wheat_flour)).
fof(ax_0097,axiom,gluten_containing_ingredient(wheat_noodles)).
fof(ax_0098,axiom,gluten_containing_ingredient(wheat_pasta)).
fof(ax_0099,axiom,gluten_containing_ingredient(wheat_pita)).
fof(ax_0100,axiom,gluten_free_diet(gluten_free_diet_profile)).
fof(ax_0101,axiom,gluten_free_ingredient(apples)).
fof(ax_0102,axiom,gluten_free_ingredient(basil)).
fof(ax_0103,axiom,gluten_free_ingredient(beef)).
fof(ax_0104,axiom,gluten_free_ingredient(bell_pepper)).
fof(ax_0105,axiom,gluten_free_ingredient(broccoli)).
fof(ax_0106,axiom,gluten_free_ingredient(butter)).
fof(ax_0107,axiom,gluten_free_ingredient(carrot)).
fof(ax_0108,axiom,gluten_free_ingredient(cashew)).
fof(ax_0109,axiom,gluten_free_ingredient(celery)).
fof(ax_0110,axiom,gluten_free_ingredient(cherry_tomatoes)).
fof(ax_0111,axiom,gluten_free_ingredient(chicken)).
fof(ax_0112,axiom,gluten_free_ingredient(chickpeas)).
fof(ax_0113,axiom,gluten_free_ingredient(chili)).
fof(ax_0114,axiom,gluten_free_ingredient(cinnamon)).
fof(ax_0115,axiom,gluten_free_ingredient(coconut_milk)).
fof(ax_0116,axiom,gluten_free_ingredient(corn)).
fof(ax_0117,axiom,gluten_free_ingredient(cream_cheese)).
fof(ax_0118,axiom,gluten_free_ingredient(cumin)).
fof(ax_0119,axiom,gluten_free_ingredient(curry_spices)).
fof(ax_0120,axiom,gluten_free_ingredient(egg_ingredient)).
fof(ax_0121,axiom,gluten_free_ingredient(garlic)).
fof(ax_0122,axiom,gluten_free_ingredient(hummus)).
fof(ax_0123,axiom,gluten_free_ingredient(kidney_beans)).
fof(ax_0124,axiom,gluten_free_ingredient(lemon)).
fof(ax_0125,axiom,gluten_free_ingredient(lentils)).
fof(ax_0126,axiom,gluten_free_ingredient(lettuce)).
fof(ax_0127,axiom,gluten_free_ingredient(lime)).
fof(ax_0128,axiom,gluten_free_ingredient(milk_ingredient)).
fof(ax_0129,axiom,gluten_free_ingredient(mozzarella)).
fof(ax_0130,axiom,gluten_free_ingredient(mushrooms)).
fof(ax_0131,axiom,gluten_free_ingredient(olive_oil)).
fof(ax_0132,axiom,gluten_free_ingredient(olives)).
fof(ax_0133,axiom,gluten_free_ingredient(onion)).
fof(ax_0134,axiom,gluten_free_ingredient(paprika)).
fof(ax_0135,axiom,gluten_free_ingredient(parmesan)).
fof(ax_0136,axiom,gluten_free_ingredient(parsley)).
fof(ax_0137,axiom,gluten_free_ingredient(peanut_butter)).
fof(ax_0138,axiom,gluten_free_ingredient(peanut_ingredient)).
fof(ax_0139,axiom,gluten_free_ingredient(pesto)).
fof(ax_0140,axiom,gluten_free_ingredient(rice)).
fof(ax_0141,axiom,gluten_free_ingredient(ricotta)).
fof(ax_0142,axiom,gluten_free_ingredient(salmon)).
fof(ax_0143,axiom,gluten_free_ingredient(sesame_ingredient)).
fof(ax_0144,axiom,gluten_free_ingredient(sesame_seeds)).
fof(ax_0145,axiom,gluten_free_ingredient(soybean_ingredient)).
fof(ax_0146,axiom,gluten_free_ingredient(sugar)).
fof(ax_0147,axiom,gluten_free_ingredient(tahini)).
fof(ax_0148,axiom,gluten_free_ingredient(tahini_sauce)).
fof(ax_0149,axiom,gluten_free_ingredient(tofu)).
fof(ax_0150,axiom,gluten_free_ingredient(tomato)).
fof(ax_0151,axiom,gluten_free_ingredient(tomato_sauce)).
fof(ax_0152,axiom,gluten_free_ingredient(vegetable_stock)).
fof(ax_0153,axiom,gluten_free_ingredient(yogurt)).
fof(ax_0154,axiom,meat(beef)).
fof(ax_0155,axiom,meat(chicken)).
fof(ax_0156,axiom,milk(milk_allergen)).
fof(ax_0157,axiom,peanut(peanut_allergen)).
fof(ax_0158,axiom,plant_derived_ingredient(apples)).
fof(ax_0159,axiom,plant_derived_ingredient(basil)).
fof(ax_0160,axiom,plant_derived_ingredient(bell_pepper)).
fof(ax_0161,axiom,plant_derived_ingredient(broccoli)).
fof(ax_0162,axiom,plant_derived_ingredient(carrot)).
fof(ax_0163,axiom,plant_derived_ingredient(cashew)).
fof(ax_0164,axiom,plant_derived_ingredient(celery)).
fof(ax_0165,axiom,plant_derived_ingredient(cherry_tomatoes)).
fof(ax_0166,axiom,plant_derived_ingredient(chickpeas)).
fof(ax_0167,axiom,plant_derived_ingredient(chili)).
fof(ax_0168,axiom,plant_derived_ingredient(cinnamon)).
fof(ax_0169,axiom,plant_derived_ingredient(coconut_milk)).
fof(ax_0170,axiom,plant_derived_ingredient(corn)).
fof(ax_0171,axiom,plant_derived_ingredient(cumin)).
fof(ax_0172,axiom,plant_derived_ingredient(curry_spices)).
fof(ax_0173,axiom,plant_derived_ingredient(garlic)).
fof(ax_0174,axiom,plant_derived_ingredient(hummus)).
fof(ax_0175,axiom,plant_derived_ingredient(kidney_beans)).
fof(ax_0176,axiom,plant_derived_ingredient(lemon)).
fof(ax_0177,axiom,plant_derived_ingredient(lentils)).
fof(ax_0178,axiom,plant_derived_ingredient(lettuce)).
fof(ax_0179,axiom,plant_derived_ingredient(lime)).
fof(ax_0180,axiom,plant_derived_ingredient(mushrooms)).
fof(ax_0181,axiom,plant_derived_ingredient(olive_oil)).
fof(ax_0182,axiom,plant_derived_ingredient(olives)).
fof(ax_0183,axiom,plant_derived_ingredient(onion)).
fof(ax_0184,axiom,plant_derived_ingredient(paprika)).
fof(ax_0185,axiom,plant_derived_ingredient(parsley)).
fof(ax_0186,axiom,plant_derived_ingredient(peanut_butter)).
fof(ax_0187,axiom,plant_derived_ingredient(peanut_ingredient)).
fof(ax_0188,axiom,plant_derived_ingredient(rice)).
fof(ax_0189,axiom,plant_derived_ingredient(sesame_ingredient)).
fof(ax_0190,axiom,plant_derived_ingredient(sesame_seeds)).
fof(ax_0191,axiom,plant_derived_ingredient(soy_sauce)).
fof(ax_0192,axiom,plant_derived_ingredient(soybean_ingredient)).
fof(ax_0193,axiom,plant_derived_ingredient(sugar)).
fof(ax_0194,axiom,plant_derived_ingredient(tahini)).
fof(ax_0195,axiom,plant_derived_ingredient(tahini_sauce)).
fof(ax_0196,axiom,plant_derived_ingredient(tofu)).
fof(ax_0197,axiom,plant_derived_ingredient(tomato)).
fof(ax_0198,axiom,plant_derived_ingredient(tomato_sauce)).
fof(ax_0199,axiom,plant_derived_ingredient(vegetable_stock)).
fof(ax_0200,axiom,plant_derived_ingredient(wheat)).
fof(ax_0201,axiom,plant_derived_ingredient(wheat_bread)).
fof(ax_0202,axiom,plant_derived_ingredient(wheat_dough)).
fof(ax_0203,axiom,plant_derived_ingredient(wheat_flatbread)).
fof(ax_0204,axiom,plant_derived_ingredient(wheat_flour)).
fof(ax_0205,axiom,plant_derived_ingredient(wheat_noodles)).
fof(ax_0206,axiom,plant_derived_ingredient(wheat_pasta)).
fof(ax_0207,axiom,plant_derived_ingredient(wheat_pita)).
fof(ax_0208,axiom,recipe(r01)).
fof(ax_0209,axiom,recipe(r02)).
fof(ax_0210,axiom,recipe(r03)).
fof(ax_0211,axiom,recipe(r04)).
fof(ax_0212,axiom,recipe(r05)).
fof(ax_0213,axiom,recipe(r06)).
fof(ax_0214,axiom,recipe(r07)).
fof(ax_0215,axiom,recipe(r08)).
fof(ax_0216,axiom,recipe(r09)).
fof(ax_0217,axiom,recipe(r10)).
fof(ax_0218,axiom,recipe(r11)).
fof(ax_0219,axiom,recipe(r12)).
fof(ax_0220,axiom,recipe(r13)).
fof(ax_0221,axiom,recipe(r14)).
fof(ax_0222,axiom,recipe(r15)).
fof(ax_0223,axiom,sesame(sesame_allergen)).
fof(ax_0224,axiom,soybean(soybean_allergen)).
fof(ax_0225,axiom,tree_nut(tree_nut_allergen)).
fof(ax_0226,axiom,vegan_diet(vegan_diet_profile)).
fof(ax_0227,axiom,vegetarian_diet(vegetarian_diet_profile)).
fof(ax_0228,axiom,has_ingredient(r01,basil)).
fof(ax_0229,axiom,has_ingredient(r01,beef)).
fof(ax_0230,axiom,has_ingredient(r01,garlic)).
fof(ax_0231,axiom,has_ingredient(r01,lasagna_sheets)).
fof(ax_0232,axiom,has_ingredient(r01,mozzarella)).
fof(ax_0233,axiom,has_ingredient(r01,olive_oil)).
fof(ax_0234,axiom,has_ingredient(r01,onion)).
fof(ax_0235,axiom,has_ingredient(r01,ricotta)).
fof(ax_0236,axiom,has_ingredient(r01,tomato)).
fof(ax_0237,axiom,has_ingredient(r02,chili)).
fof(ax_0238,axiom,has_ingredient(r02,garlic)).
fof(ax_0239,axiom,has_ingredient(r02,lime)).
fof(ax_0240,axiom,has_ingredient(r02,peanut_butter)).
fof(ax_0241,axiom,has_ingredient(r02,soy_sauce)).
fof(ax_0242,axiom,has_ingredient(r02,wheat_noodles)).
fof(ax_0243,axiom,has_ingredient(r03,bell_pepper)).
fof(ax_0244,axiom,has_ingredient(r03,broccoli)).
fof(ax_0245,axiom,has_ingredient(r03,rice)).
fof(ax_0246,axiom,has_ingredient(r03,sesame_seeds)).
fof(ax_0247,axiom,has_ingredient(r03,soy_sauce)).
fof(ax_0248,axiom,has_ingredient(r03,tofu)).
fof(ax_0249,axiom,has_ingredient(r04,cherry_tomatoes)).
fof(ax_0250,axiom,has_ingredient(r04,pesto)).
fof(ax_0251,axiom,has_ingredient(r04,wheat_pasta)).
fof(ax_0252,axiom,has_ingredient(r05,hummus)).
fof(ax_0253,axiom,has_ingredient(r05,lettuce)).
fof(ax_0254,axiom,has_ingredient(r05,tomato)).
fof(ax_0255,axiom,has_ingredient(r05,wheat_flatbread)).
fof(ax_0256,axiom,has_ingredient(r06,chickpeas)).
fof(ax_0257,axiom,has_ingredient(r06,cumin)).
fof(ax_0258,axiom,has_ingredient(r06,garlic)).
fof(ax_0259,axiom,has_ingredient(r06,onion)).
fof(ax_0260,axiom,has_ingredient(r06,parsley)).
fof(ax_0261,axiom,has_ingredient(r06,tahini_sauce)).
fof(ax_0262,axiom,has_ingredient(r06,wheat_pita)).
fof(ax_0263,axiom,has_ingredient(r07,bell_pepper)).
fof(ax_0264,axiom,has_ingredient(r07,egg_ingredient)).
fof(ax_0265,axiom,has_ingredient(r07,garlic)).
fof(ax_0266,axiom,has_ingredient(r07,olive_oil)).
fof(ax_0267,axiom,has_ingredient(r07,onion)).
fof(ax_0268,axiom,has_ingredient(r07,paprika)).
fof(ax_0269,axiom,has_ingredient(r07,tomato)).
fof(ax_0270,axiom,has_ingredient(r08,butter)).
fof(ax_0271,axiom,has_ingredient(r08,mushrooms)).
fof(ax_0272,axiom,has_ingredient(r08,olive_oil)).
fof(ax_0273,axiom,has_ingredient(r08,onion)).
fof(ax_0274,axiom,has_ingredient(r08,parmesan)).
fof(ax_0275,axiom,has_ingredient(r08,rice)).
fof(ax_0276,axiom,has_ingredient(r08,vegetable_stock)).
fof(ax_0277,axiom,has_ingredient(r09,carrot)).
fof(ax_0278,axiom,has_ingredient(r09,celery)).
fof(ax_0279,axiom,has_ingredient(r09,lentils)).
fof(ax_0280,axiom,has_ingredient(r09,olive_oil)).
fof(ax_0281,axiom,has_ingredient(r09,onion)).
fof(ax_0282,axiom,has_ingredient(r09,tomato)).
fof(ax_0283,axiom,has_ingredient(r09,vegetable_stock)).
fof(ax_0284,axiom,has_ingredient(r10,bell_pepper)).
fof(ax_0285,axiom,has_ingredient(r10,chili)).
fof(ax_0286,axiom,has_ingredient(r10,corn)).
fof(ax_0287,axiom,has_ingredient(r10,kidney_beans)).
fof(ax_0288,axiom,has_ingredient(r10,olive_oil)).
fof(ax_0289,axiom,has_ingredient(r10,onion)).
fof(ax_0290,axiom,has_ingredient(r10,tomato)).
fof(ax_0291,axiom,has_ingredient(r11,chickpeas)).
fof(ax_0292,axiom,has_ingredient(r11,coconut_milk)).
fof(ax_0293,axiom,has_ingredient(r11,curry_spices)).
fof(ax_0294,axiom,has_ingredient(r11,garlic)).
fof(ax_0295,axiom,has_ingredient(r11,onion)).
fof(ax_0296,axiom,has_ingredient(r11,rice)).
fof(ax_0297,axiom,has_ingredient(r11,tomato)).
fof(ax_0298,axiom,has_ingredient(r12,bell_pepper)).
fof(ax_0299,axiom,has_ingredient(r12,mozzarella)).
fof(ax_0300,axiom,has_ingredient(r12,mushrooms)).
fof(ax_0301,axiom,has_ingredient(r12,olives)).
fof(ax_0302,axiom,has_ingredient(r12,tomato_sauce)).
fof(ax_0303,axiom,has_ingredient(r12,wheat_dough)).
fof(ax_0304,axiom,has_ingredient(r13,chicken)).
fof(ax_0305,axiom,has_ingredient(r13,curry_spices)).
fof(ax_0306,axiom,has_ingredient(r13,garlic)).
fof(ax_0307,axiom,has_ingredient(r13,onion)).
fof(ax_0308,axiom,has_ingredient(r13,rice)).
fof(ax_0309,axiom,has_ingredient(r13,tomato)).
fof(ax_0310,axiom,has_ingredient(r13,yogurt)).
fof(ax_0311,axiom,has_ingredient(r14,cream_cheese)).
fof(ax_0312,axiom,has_ingredient(r14,lemon)).
fof(ax_0313,axiom,has_ingredient(r14,lettuce)).
fof(ax_0314,axiom,has_ingredient(r14,salmon)).
fof(ax_0315,axiom,has_ingredient(r14,wheat_bread)).
fof(ax_0316,axiom,has_ingredient(r15,apples)).
fof(ax_0317,axiom,has_ingredient(r15,butter)).
fof(ax_0318,axiom,has_ingredient(r15,cinnamon)).
fof(ax_0319,axiom,has_ingredient(r15,sugar)).
fof(ax_0320,axiom,has_ingredient(r15,wheat_flour)).
fof(ax_0321,axiom,has_subingredient(butter,milk_ingredient)).
fof(ax_0322,axiom,has_subingredient(cream_cheese,milk_ingredient)).
fof(ax_0323,axiom,has_subingredient(hummus,chickpeas)).
fof(ax_0324,axiom,has_subingredient(hummus,garlic)).
fof(ax_0325,axiom,has_subingredient(hummus,lemon)).
fof(ax_0326,axiom,has_subingredient(hummus,olive_oil)).
fof(ax_0327,axiom,has_subingredient(hummus,tahini)).
fof(ax_0328,axiom,has_subingredient(lasagna_sheets,egg_ingredient)).
fof(ax_0329,axiom,has_subingredient(lasagna_sheets,wheat)).
fof(ax_0330,axiom,has_subingredient(mozzarella,milk_ingredient)).
fof(ax_0331,axiom,has_subingredient(parmesan,milk_ingredient)).
fof(ax_0332,axiom,has_subingredient(peanut_butter,peanut_ingredient)).
fof(ax_0333,axiom,has_subingredient(pesto,basil)).
fof(ax_0334,axiom,has_subingredient(pesto,cashew)).
fof(ax_0335,axiom,has_subingredient(pesto,olive_oil)).
fof(ax_0336,axiom,has_subingredient(pesto,parmesan)).
fof(ax_0337,axiom,has_subingredient(ricotta,egg_ingredient)).
fof(ax_0338,axiom,has_subingredient(ricotta,milk_ingredient)).
fof(ax_0339,axiom,has_subingredient(sesame_seeds,sesame_ingredient)).
fof(ax_0340,axiom,has_subingredient(soy_sauce,soybean_ingredient)).
fof(ax_0341,axiom,has_subingredient(soy_sauce,wheat)).
fof(ax_0342,axiom,has_subingredient(tahini,sesame_ingredient)).
fof(ax_0343,axiom,has_subingredient(tahini_sauce,sesame_ingredient)).
fof(ax_0344,axiom,has_subingredient(tofu,soybean_ingredient)).
fof(ax_0345,axiom,has_subingredient(tomato_sauce,garlic)).
fof(ax_0346,axiom,has_subingredient(tomato_sauce,tomato)).
fof(ax_0347,axiom,has_subingredient(wheat_bread,wheat)).
fof(ax_0348,axiom,has_subingredient(wheat_dough,wheat)).
fof(ax_0349,axiom,has_subingredient(wheat_flatbread,wheat)).
fof(ax_0350,axiom,has_subingredient(wheat_flour,wheat)).
fof(ax_0351,axiom,has_subingredient(wheat_noodles,wheat)).
fof(ax_0352,axiom,has_subingredient(wheat_pasta,wheat)).
fof(ax_0353,axiom,has_subingredient(wheat_pita,wheat)).
fof(ax_0354,axiom,has_subingredient(yogurt,milk_ingredient)).
fof(ax_0355,axiom,has_allergen(cashew,tree_nut_allergen)).
fof(ax_0356,axiom,has_allergen(egg_ingredient,egg_allergen)).
fof(ax_0357,axiom,has_allergen(milk_ingredient,milk_allergen)).
fof(ax_0358,axiom,has_allergen(peanut_ingredient,peanut_allergen)).
fof(ax_0359,axiom,has_allergen(sesame_ingredient,sesame_allergen)).
fof(ax_0360,axiom,has_allergen(soybean_ingredient,soybean_allergen)).
fof(ax_0361,axiom,has_restriction(gluten_free_diet_profile,gluten_restriction)).
fof(ax_0362,axiom,has_restriction(vegan_diet_profile,vegan_restriction)).
fof(ax_0363,axiom,has_restriction(vegetarian_diet_profile,vegetarian_restriction)).
fof(ax_0364,axiom,triggers_restriction(egg_allergen,egg_restriction)).
fof(ax_0365,axiom,triggers_restriction(milk_allergen,milk_restriction)).
fof(ax_0366,axiom,triggers_restriction(peanut_allergen,peanut_restriction)).
fof(ax_0367,axiom,triggers_restriction(sesame_allergen,sesame_restriction)).
fof(ax_0368,axiom,triggers_restriction(soybean_allergen,soybean_restriction)).
fof(ax_0369,axiom,triggers_restriction(tree_nut_allergen,tree_nut_restriction)).
fof(ax_0370,axiom,violates_restriction(beef,vegan_restriction)).
fof(ax_0371,axiom,violates_restriction(beef,vegetarian_restriction)).
fof(ax_0372,axiom,violates_restriction(butter,vegan_restriction)).
fof(ax_0373,axiom,violates_restriction(chicken,vegan_restriction)).
fof(ax_0374,axiom,violates_restriction(chicken,vegetarian_restriction)).
fof(ax_0375,axiom,violates_restriction(cream_cheese,vegan_restriction)).
fof(ax_0376,axiom,violates_restriction(egg_ingredient,vegan_restriction)).
fof(ax_0377,axiom,violates_restriction(lasagna_sheets,gluten_restriction)).
fof(ax_0378,axiom,violates_restriction(milk_ingredient,vegan_restriction)).
fof(ax_0379,axiom,violates_restriction(mozzarella,vegan_restriction)).
fof(ax_0380,axiom,violates_restriction(parmesan,vegan_restriction)).
fof(ax_0381,axiom,violates_restriction(ricotta,vegan_restriction)).
fof(ax_0382,axiom,violates_restriction(salmon,vegan_restriction)).
fof(ax_0383,axiom,violates_restriction(salmon,vegetarian_restriction)).
fof(ax_0384,axiom,violates_restriction(soy_sauce,gluten_restriction)).
fof(ax_0385,axiom,violates_restriction(wheat,gluten_restriction)).
fof(ax_0386,axiom,violates_restriction(wheat_bread,gluten_restriction)).
fof(ax_0387,axiom,violates_restriction(wheat_dough,gluten_restriction)).
fof(ax_0388,axiom,violates_restriction(wheat_flatbread,gluten_restriction)).
fof(ax_0389,axiom,violates_restriction(wheat_flour,gluten_restriction)).
fof(ax_0390,axiom,violates_restriction(wheat_noodles,gluten_restriction)).
fof(ax_0391,axiom,violates_restriction(wheat_pasta,gluten_restriction)).
fof(ax_0392,axiom,violates_restriction(wheat_pita,gluten_restriction)).
fof(ax_0393,axiom,violates_restriction(yogurt,vegan_restriction)).
fof(ax_0394,axiom,ingredient_list_complete(r01)).
fof(ax_0395,axiom,ingredient_list_complete(r02)).
fof(ax_0396,axiom,ingredient_list_complete(r03)).
fof(ax_0397,axiom,ingredient_list_complete(r04)).
fof(ax_0398,axiom,ingredient_list_complete(r05)).
fof(ax_0399,axiom,ingredient_list_complete(r06)).
fof(ax_0400,axiom,ingredient_list_complete(r07)).
fof(ax_0401,axiom,ingredient_list_complete(r08)).
fof(ax_0402,axiom,ingredient_list_complete(r09)).
fof(ax_0403,axiom,ingredient_list_complete(r10)).
fof(ax_0404,axiom,ingredient_list_complete(r11)).
fof(ax_0405,axiom,ingredient_list_complete(r12)).
fof(ax_0406,axiom,ingredient_list_complete(r13)).
fof(ax_0407,axiom,ingredient_list_complete(r14)).
fof(ax_0408,axiom,ingredient_list_complete(r15)).
fof(ax_0409,axiom,composition_list_complete(apples)).
fof(ax_0410,axiom,composition_list_complete(basil)).
fof(ax_0411,axiom,composition_list_complete(beef)).
fof(ax_0412,axiom,composition_list_complete(bell_pepper)).
fof(ax_0413,axiom,composition_list_complete(broccoli)).
fof(ax_0414,axiom,composition_list_complete(butter)).
fof(ax_0415,axiom,composition_list_complete(carrot)).
fof(ax_0416,axiom,composition_list_complete(cashew)).
fof(ax_0417,axiom,composition_list_complete(celery)).
fof(ax_0418,axiom,composition_list_complete(cherry_tomatoes)).
fof(ax_0419,axiom,composition_list_complete(chicken)).
fof(ax_0420,axiom,composition_list_complete(chickpeas)).
fof(ax_0421,axiom,composition_list_complete(chili)).
fof(ax_0422,axiom,composition_list_complete(cinnamon)).
fof(ax_0423,axiom,composition_list_complete(coconut_milk)).
fof(ax_0424,axiom,composition_list_complete(corn)).
fof(ax_0425,axiom,composition_list_complete(cream_cheese)).
fof(ax_0426,axiom,composition_list_complete(cumin)).
fof(ax_0427,axiom,composition_list_complete(curry_spices)).
fof(ax_0428,axiom,composition_list_complete(egg_ingredient)).
fof(ax_0429,axiom,composition_list_complete(garlic)).
fof(ax_0430,axiom,composition_list_complete(hummus)).
fof(ax_0431,axiom,composition_list_complete(kidney_beans)).
fof(ax_0432,axiom,composition_list_complete(lasagna_sheets)).
fof(ax_0433,axiom,composition_list_complete(lemon)).
fof(ax_0434,axiom,composition_list_complete(lentils)).
fof(ax_0435,axiom,composition_list_complete(lettuce)).
fof(ax_0436,axiom,composition_list_complete(lime)).
fof(ax_0437,axiom,composition_list_complete(milk_ingredient)).
fof(ax_0438,axiom,composition_list_complete(mozzarella)).
fof(ax_0439,axiom,composition_list_complete(mushrooms)).
fof(ax_0440,axiom,composition_list_complete(olive_oil)).
fof(ax_0441,axiom,composition_list_complete(olives)).
fof(ax_0442,axiom,composition_list_complete(onion)).
fof(ax_0443,axiom,composition_list_complete(paprika)).
fof(ax_0444,axiom,composition_list_complete(parmesan)).
fof(ax_0445,axiom,composition_list_complete(parsley)).
fof(ax_0446,axiom,composition_list_complete(peanut_butter)).
fof(ax_0447,axiom,composition_list_complete(peanut_ingredient)).
fof(ax_0448,axiom,composition_list_complete(pesto)).
fof(ax_0449,axiom,composition_list_complete(rice)).
fof(ax_0450,axiom,composition_list_complete(ricotta)).
fof(ax_0451,axiom,composition_list_complete(salmon)).
fof(ax_0452,axiom,composition_list_complete(sesame_ingredient)).
fof(ax_0453,axiom,composition_list_complete(sesame_seeds)).
fof(ax_0454,axiom,composition_list_complete(soy_sauce)).
fof(ax_0455,axiom,composition_list_complete(soybean_ingredient)).
fof(ax_0456,axiom,composition_list_complete(sugar)).
fof(ax_0457,axiom,composition_list_complete(tahini)).
fof(ax_0458,axiom,composition_list_complete(tahini_sauce)).
fof(ax_0459,axiom,composition_list_complete(tofu)).
fof(ax_0460,axiom,composition_list_complete(tomato)).
fof(ax_0461,axiom,composition_list_complete(tomato_sauce)).
fof(ax_0462,axiom,composition_list_complete(vegetable_stock)).
fof(ax_0463,axiom,composition_list_complete(wheat)).
fof(ax_0464,axiom,composition_list_complete(wheat_bread)).
fof(ax_0465,axiom,composition_list_complete(wheat_dough)).
fof(ax_0466,axiom,composition_list_complete(wheat_flatbread)).
fof(ax_0467,axiom,composition_list_complete(wheat_flour)).
fof(ax_0468,axiom,composition_list_complete(wheat_noodles)).
fof(ax_0469,axiom,composition_list_complete(wheat_pasta)).
fof(ax_0470,axiom,composition_list_complete(wheat_pita)).
fof(ax_0471,axiom,composition_list_complete(yogurt)).
fof(ax_0472,axiom,![X] :  (component(r01,X) <=> (X=basil | X=beef | X=egg_ingredient | X=garlic | X=lasagna_sheets | X=milk_ingredient | X=mozzarella | X=olive_oil | X=onion | X=ricotta | X=tomato | X=wheat))).
fof(ax_0473,axiom,![A] :  (contains_allergen(r01,A) <=> (A=egg_allergen | A=milk_allergen))).
fof(ax_0474,axiom,![D] :  (conflict(r01,D) <=> (D=egg_restriction | D=gluten_restriction | D=milk_restriction | D=vegan_restriction | D=vegetarian_restriction))).
fof(ax_0475,axiom,![X] :  (component(r02,X) <=> (X=chili | X=garlic | X=lime | X=peanut_butter | X=peanut_ingredient | X=soy_sauce | X=soybean_ingredient | X=wheat | X=wheat_noodles))).
fof(ax_0476,axiom,![A] :  (contains_allergen(r02,A) <=> (A=peanut_allergen | A=soybean_allergen))).
fof(ax_0477,axiom,![D] :  (conflict(r02,D) <=> (D=gluten_restriction | D=peanut_restriction | D=soybean_restriction))).
fof(ax_0478,axiom,![X] :  (component(r03,X) <=> (X=bell_pepper | X=broccoli | X=rice | X=sesame_ingredient | X=sesame_seeds | X=soy_sauce | X=soybean_ingredient | X=tofu | X=wheat))).
fof(ax_0479,axiom,![A] :  (contains_allergen(r03,A) <=> (A=sesame_allergen | A=soybean_allergen))).
fof(ax_0480,axiom,![D] :  (conflict(r03,D) <=> (D=gluten_restriction | D=sesame_restriction | D=soybean_restriction))).
fof(ax_0481,axiom,![X] :  (component(r04,X) <=> (X=basil | X=cashew | X=cherry_tomatoes | X=milk_ingredient | X=olive_oil | X=parmesan | X=pesto | X=wheat | X=wheat_pasta))).
fof(ax_0482,axiom,![A] :  (contains_allergen(r04,A) <=> (A=milk_allergen | A=tree_nut_allergen))).
fof(ax_0483,axiom,![D] :  (conflict(r04,D) <=> (D=gluten_restriction | D=milk_restriction | D=tree_nut_restriction | D=vegan_restriction))).
fof(ax_0484,axiom,![X] :  (component(r05,X) <=> (X=chickpeas | X=garlic | X=hummus | X=lemon | X=lettuce | X=olive_oil | X=sesame_ingredient | X=tahini | X=tomato | X=wheat | X=wheat_flatbread))).
fof(ax_0485,axiom,![A] :  (contains_allergen(r05,A) <=> (A=sesame_allergen))).
fof(ax_0486,axiom,![D] :  (conflict(r05,D) <=> (D=gluten_restriction | D=sesame_restriction))).
fof(ax_0487,axiom,![X] :  (component(r06,X) <=> (X=chickpeas | X=cumin | X=garlic | X=onion | X=parsley | X=sesame_ingredient | X=tahini_sauce | X=wheat | X=wheat_pita))).
fof(ax_0488,axiom,![A] :  (contains_allergen(r06,A) <=> (A=sesame_allergen))).
fof(ax_0489,axiom,![D] :  (conflict(r06,D) <=> (D=gluten_restriction | D=sesame_restriction))).
fof(ax_0490,axiom,![X] :  (component(r07,X) <=> (X=bell_pepper | X=egg_ingredient | X=garlic | X=olive_oil | X=onion | X=paprika | X=tomato))).
fof(ax_0491,axiom,![A] :  (contains_allergen(r07,A) <=> (A=egg_allergen))).
fof(ax_0492,axiom,![D] :  (conflict(r07,D) <=> (D=egg_restriction | D=vegan_restriction))).
fof(ax_0493,axiom,![X] :  (component(r08,X) <=> (X=butter | X=milk_ingredient | X=mushrooms | X=olive_oil | X=onion | X=parmesan | X=rice | X=vegetable_stock))).
fof(ax_0494,axiom,![A] :  (contains_allergen(r08,A) <=> (A=milk_allergen))).
fof(ax_0495,axiom,![D] :  (conflict(r08,D) <=> (D=milk_restriction | D=vegan_restriction))).
fof(ax_0496,axiom,![X] :  (component(r09,X) <=> (X=carrot | X=celery | X=lentils | X=olive_oil | X=onion | X=tomato | X=vegetable_stock))).
fof(ax_0497,axiom,![A] :  (contains_allergen(r09,A) <=> ($false))).
fof(ax_0498,axiom,![D] :  (conflict(r09,D) <=> ($false))).
fof(ax_0499,axiom,![X] :  (component(r10,X) <=> (X=bell_pepper | X=chili | X=corn | X=kidney_beans | X=olive_oil | X=onion | X=tomato))).
fof(ax_0500,axiom,![A] :  (contains_allergen(r10,A) <=> ($false))).
fof(ax_0501,axiom,![D] :  (conflict(r10,D) <=> ($false))).
fof(ax_0502,axiom,![X] :  (component(r11,X) <=> (X=chickpeas | X=coconut_milk | X=curry_spices | X=garlic | X=onion | X=rice | X=tomato))).
fof(ax_0503,axiom,![A] :  (contains_allergen(r11,A) <=> ($false))).
fof(ax_0504,axiom,![D] :  (conflict(r11,D) <=> ($false))).
fof(ax_0505,axiom,![X] :  (component(r12,X) <=> (X=bell_pepper | X=garlic | X=milk_ingredient | X=mozzarella | X=mushrooms | X=olives | X=tomato | X=tomato_sauce | X=wheat | X=wheat_dough))).
fof(ax_0506,axiom,![A] :  (contains_allergen(r12,A) <=> (A=milk_allergen))).
fof(ax_0507,axiom,![D] :  (conflict(r12,D) <=> (D=gluten_restriction | D=milk_restriction | D=vegan_restriction))).
fof(ax_0508,axiom,![X] :  (component(r13,X) <=> (X=chicken | X=curry_spices | X=garlic | X=milk_ingredient | X=onion | X=rice | X=tomato | X=yogurt))).
fof(ax_0509,axiom,![A] :  (contains_allergen(r13,A) <=> (A=milk_allergen))).
fof(ax_0510,axiom,![D] :  (conflict(r13,D) <=> (D=milk_restriction | D=vegan_restriction | D=vegetarian_restriction))).
fof(ax_0511,axiom,![X] :  (component(r14,X) <=> (X=cream_cheese | X=lemon | X=lettuce | X=milk_ingredient | X=salmon | X=wheat | X=wheat_bread))).
fof(ax_0512,axiom,![A] :  (contains_allergen(r14,A) <=> (A=milk_allergen))).
fof(ax_0513,axiom,![D] :  (conflict(r14,D) <=> (D=gluten_restriction | D=milk_restriction | D=vegan_restriction | D=vegetarian_restriction))).
fof(ax_0514,axiom,![X] :  (component(r15,X) <=> (X=apples | X=butter | X=cinnamon | X=milk_ingredient | X=sugar | X=wheat | X=wheat_flour))).
fof(ax_0515,axiom,![A] :  (contains_allergen(r15,A) <=> (A=milk_allergen))).
fof(ax_0516,axiom,![D] :  (conflict(r15,D) <=> (D=gluten_restriction | D=milk_restriction | D=vegan_restriction))).
fof(ax_0517,axiom,![D] :  (dietary_restriction(D) => (D=egg_restriction | D=gluten_restriction | D=milk_restriction | D=peanut_restriction | D=sesame_restriction | D=soybean_restriction | D=tree_nut_restriction | D=vegan_restriction | D=vegetarian_restriction))).
fof(ax_0518,axiom,~conflict(r09,egg_restriction)).
fof(ax_0519,axiom,~conflict(r09,gluten_restriction)).
fof(ax_0520,axiom,~conflict(r09,milk_restriction)).
fof(ax_0521,axiom,~conflict(r09,peanut_restriction)).
fof(ax_0522,axiom,~conflict(r09,sesame_restriction)).
fof(ax_0523,axiom,~conflict(r09,soybean_restriction)).
fof(ax_0524,axiom,~conflict(r09,tree_nut_restriction)).
fof(ax_0525,axiom,~conflict(r09,vegan_restriction)).
fof(ax_0526,axiom,~conflict(r09,vegetarian_restriction)).
fof(ax_0527,axiom,~conflict(r10,egg_restriction)).
fof(ax_0528,axiom,~conflict(r10,gluten_restriction)).
fof(ax_0529,axiom,~conflict(r10,milk_restriction)).
fof(ax_0530,axiom,~conflict(r10,peanut_restriction)).
fof(ax_0531,axiom,~conflict(r10,sesame_restriction)).
fof(ax_0532,axiom,~conflict(r10,soybean_restriction)).
fof(ax_0533,axiom,~conflict(r10,tree_nut_restriction)).
fof(ax_0534,axiom,~conflict(r10,vegan_restriction)).
fof(ax_0535,axiom,~conflict(r10,vegetarian_restriction)).
fof(ax_0536,axiom,~conflict(r11,egg_restriction)).
fof(ax_0537,axiom,~conflict(r11,gluten_restriction)).
fof(ax_0538,axiom,~conflict(r11,milk_restriction)).
fof(ax_0539,axiom,~conflict(r11,peanut_restriction)).
fof(ax_0540,axiom,~conflict(r11,sesame_restriction)).
fof(ax_0541,axiom,~conflict(r11,soybean_restriction)).
fof(ax_0542,axiom,~conflict(r11,tree_nut_restriction)).
fof(ax_0543,axiom,~conflict(r11,vegan_restriction)).
fof(ax_0544,axiom,~conflict(r11,vegetarian_restriction)).
fof(unique_names,axiom,$distinct(apples,basil,beef,bell_pepper,broccoli,butter,carrot,cashew,celery,cherry_tomatoes,chicken,chickpeas,chili,cinnamon,coconut_milk,corn,cream_cheese,cumin,curry_spices,egg_allergen,egg_ingredient,egg_restriction,garlic,gluten_free_diet_profile,gluten_restriction,hummus,kidney_beans,lasagna_sheets,lemon,lentils,lettuce,lime,milk_allergen,milk_ingredient,milk_restriction,mozzarella,mushrooms,olive_oil,olives,onion,paprika,parmesan,parsley,peanut_allergen,peanut_butter,peanut_ingredient,peanut_restriction,pesto,r01,r02,r03,r04,r05,r06,r07,r08,r09,r10,r11,r12,r13,r14,r15,rice,ricotta,salmon,sesame_allergen,sesame_ingredient,sesame_restriction,sesame_seeds,soy_sauce,soybean_allergen,soybean_ingredient,soybean_restriction,sugar,tahini,tahini_sauce,tofu,tomato,tomato_sauce,tree_nut_allergen,tree_nut_restriction,vegan_diet_profile,vegan_restriction,vegetable_stock,vegetarian_diet_profile,vegetarian_restriction,wheat,wheat_bread,wheat_dough,wheat_flatbread,wheat_flour,wheat_noodles,wheat_pasta,wheat_pita,yogurt)).
