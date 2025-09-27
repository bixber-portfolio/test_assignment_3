SELECT parent_categories.category_id AS parent_id, parent_categories.name AS parent_category_name, COUNT(child_categories.category_id) AS children_count
FROM categories AS parent_categories
LEFT JOIN categories AS child_categories ON child_categories.parent_id = parent_categories.category_id
GROUP BY parent_categories.category_id, parent_categories.name
ORDER BY parent_categories.name;
