-- Removes the test data of fixture.sql (ids 9120-9139). The core cleanup.sql shrinks the menu nested set root.
DELETE FROM #__scheduler_tasks WHERE id BETWEEN 9120 AND 9139;
DELETE FROM #__schuweb_sitemap WHERE id BETWEEN 9120 AND 9139;
DELETE FROM #__menu WHERE id BETWEEN 9120 AND 9139;
DELETE FROM #__menu_types WHERE id BETWEEN 9120 AND 9139;
DELETE FROM #__kunena_topics WHERE id BETWEEN 9120 AND 9139;
DELETE FROM #__kunena_categories WHERE id BETWEEN 9120 AND 9139;
