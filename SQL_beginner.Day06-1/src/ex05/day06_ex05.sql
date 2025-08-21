COMMENT ON table person_discounts IS 'Table of discounts for people';
COMMENT ON column person_discounts.id IS 'primary key identifier';
COMMENT ON column person_discounts.person_id IS 'person identifier from person table';
COMMENT ON column person_discounts.pizzeria_id IS 'pizzeria identifier from pizzeria table';
COMMENT ON column person_discounts.discount IS 'person discount in the pizzeria';