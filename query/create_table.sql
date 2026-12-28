-- Project: Arus Info Annual Meet 2027
-- Purpose: Create employee food preference table

CREATE TABLE employee_food_preferences (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,

    food_preference VARCHAR(30)
        CHECK (food_preference IN (
            'Vegetarian',
            'Non-Vegetarian',
            'Both'
        )),

    food_allergies TEXT,
    foods_to_avoid TEXT,
    local_food_preference TEXT,
    additional_comments TEXT,

    alcohol_preference VARCHAR(30)
        CHECK (alcohol_preference IN (
            'Alcohol-Free',
            'Include Alcohol',
            'No Preference'
        )),

    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
