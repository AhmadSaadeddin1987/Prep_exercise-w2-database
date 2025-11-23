-- ============================================
-- LINK: RECIPES ↔ CATEGORIES
-- ============================================

-- No-Bake Cheesecake
INSERT INTO recipe_categories VALUES
(1, 1), -- Cake
(1, 2), -- No-Bake
(1, 3); -- Vegetarian

-- Roasted Brussels Sprouts
INSERT INTO recipe_categories VALUES
(2, 4), -- Vegan
(2, 5); -- Gluten-Free

-- Mac & Cheese
INSERT INTO recipe_categories VALUES
(3, 3); -- Vegetarian

-- Tamagoyaki
INSERT INTO recipe_categories VALUES
(4, 3), -- Vegetarian
(4, 6); -- Japanese


-- ============================================
-- LINK: RECIPES ↔ INGREDIENTS
-- ============================================

-- No-Bake Cheesecake
INSERT INTO recipe_ingredients VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5);

-- Roasted Brussels Sprouts
INSERT INTO recipe_ingredients VALUES
(2, 6), (2, 3), (2, 7), (2, 8), (2, 9), (2, 10);

-- Mac & Cheese
INSERT INTO recipe_ingredients VALUES
(3, 11), (3, 12), (3, 13), (3, 9), (3, 8), (3, 14), (3, 15);

-- Tamagoyaki
INSERT INTO recipe_ingredients VALUES
(4, 16), (4, 17), (4, 18), (4, 9), (4, 10);


-- ============================================
-- STEPS
-- ============================================

-- No-Bake Cheesecake
INSERT INTO steps (recipe_id, step_number, description) VALUES
(1, 1, 'Beat Cream Cheese'),
(1, 2, 'Add condensed milk and blend'),
(1, 3, 'Add lemon juice and blend'),
(1, 4, 'Add the mix to the pie crust'),
(1, 5, 'Spread the cherry jam'),
(1, 6, 'Place in refrigerator for 3 hours');

-- Roasted Brussels Sprouts
INSERT INTO steps (recipe_id, step_number, description) VALUES
(2, 1, 'Preheat the oven'),
(2, 2, 'Mix the ingredients in a bowl'),
(2, 3, 'Spread the mix on a baking sheet'),
(2, 4, 'Bake for 30 minutes');

-- Mac & Cheese
INSERT INTO steps (recipe_id, step_number, description) VALUES
(3, 1, 'Cook macaroni for 8 minutes'),
(3, 2, 'Melt butter in a saucepan'),
(3, 3, 'Add flour, salt, pepper and mix'),
(3, 4, 'Add milk and mix'),
(3, 5, 'Cook until the mix is smooth'),
(3, 6, 'Add cheddar cheese'),
(3, 7, 'Add the macaroni');

-- Tamagoyaki
INSERT INTO steps (recipe_id, step_number, description) VALUES
(4, 1, 'Beat the eggs'),
(4, 2, 'Add soy sauce, sugar and salt'),
(4, 3, 'Add oil to a saucepan'),
(4, 4, 'Bring to medium heat'),
(4, 5, 'Add some mix to the pan'),
(4, 6, 'Let it cook for 1 minute'),
(4, 7, 'Add oil again'),
(4, 8, 'Add more mix'),
(4, 9, 'Cook for 1 minute'),
(4, 10, 'Remove pan from fire');
