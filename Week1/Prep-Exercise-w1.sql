-- 1. Recipes
CREATE TABLE recipes (
    recipe_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

-- 2. Categories
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Junction table: recipe ↔ category (many-to-many)
CREATE TABLE recipe_categories (
    recipe_id INT REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    PRIMARY KEY (recipe_id, category_id)
);

-- 3. Ingredients
CREATE TABLE ingredients (
    ingredient_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

-- Junction table: recipe ↔ ingredient
-- includes quantity + unit
CREATE TABLE recipe_ingredients (
    recipe_id INT REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    ingredient_id INT REFERENCES ingredients(ingredient_id),
    quantity VARCHAR(50),
    unit VARCHAR(50),
    PRIMARY KEY (recipe_id, ingredient_id)
);

-- 4. Steps
CREATE TABLE steps (
    step_id SERIAL PRIMARY KEY,
    description TEXT NOT NULL
);

-- Junction table: recipe ↔ step
-- includes order of steps
CREATE TABLE recipe_steps (
    recipe_id INT REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    step_id INT REFERENCES steps(step_id),
    step_order INT NOT NULL,
    PRIMARY KEY (recipe_id, step_id)
);
