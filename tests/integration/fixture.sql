-- Test data of the Kunena plugin (ids 9120-9139), applied by ../SchuWeb-Sitemap/dev/test.sh -p after the core
-- fixture. Each case says what it guards. Categories and topics, no messages (the plugin only reads topics).
-- "guest: no" = not for guests, the logged-in super user sees it.

SET @now  = UTC_TIMESTAMP();
SET @t    = UNIX_TIMESTAMP('2026-01-01 12:00:00');
SET @comp = (SELECT extension_id FROM #__extensions WHERE type = 'component' AND element = 'com_kunena');

-- Categories: 9120 section > (9121 public, 9122 registered > 9123 public, 9124 unpublished)
INSERT INTO #__kunena_categories
    (id, parentid, name, alias, icon, accesstype, access, pubAccess, ordering, published,
     description, headerdesc, topictemplate, class_sfx, params)
VALUES
    (9120, 0,    'SW Kunena',          'sw-kunena',          '', 'joomla.level', 1, 1, 9120, 1, '', '', '', '', '{}'),
    (9121, 9120, 'SW KU Public',       'sw-ku-public',       '', 'joomla.level', 1, 1, 1,    1, '', '', '', '', '{}'),
    -- guest: no (registered category); XML: no (#kunena access leak: the file is written by an admin)
    (9122, 9120, 'SW KU Registered',   'sw-ku-registered',   '', 'joomla.level', 2, 1, 2,    1, '', '', '', '', '{}'),
    -- public category below a registered one
    (9123, 9122, 'SW KU Child',        'sw-ku-child',        '', 'joomla.level', 1, 1, 1,    1, '', '', '', '', '{}'),
    -- nobody (unpublished category)
    (9124, 9120, 'SW KU Unpublished',  'sw-ku-unpublished',  '', 'joomla.level', 1, 1, 3,    0, '', '', '', '', '{}');

-- Topics (hold: 0 approved, 1 unapproved, 2 deleted)
INSERT INTO #__kunena_topics
    (id, category_id, subject, hold, posts, moved_id, first_post_id, first_post_time, last_post_id, last_post_time,
     params)
VALUES
    (9120, 9121, 'SW Topic Public',     0, 1, 0, 0, @t, 0, @t, ''),
    -- nobody (unapproved)
    (9121, 9121, 'SW Topic Unapproved', 1, 1, 0, 0, @t, 0, @t, ''),
    -- nobody (deleted)
    (9122, 9121, 'SW Topic Deleted',    2, 1, 0, 0, @t, 0, @t, ''),
    -- guest: no (in the registered category)
    (9123, 9122, 'SW Topic In Reg Cat', 0, 1, 0, 0, @t, 0, @t, ''),
    (9124, 9123, 'SW Topic In Child',   0, 1, 0, 0, @t, 0, @t, ''),
    -- XML: pages 2 and 3 (13 posts, 6 per page), with the limitstart of Kunena's own page links (#kunena pagination)
    (9126, 9121, 'SW Topic Long',       0, 13, 0, 0, @t, 0, @t, ''),
    -- nobody (in the unpublished category)
    (9125, 9124, 'SW Topic In Unpub',   0, 1, 0, 0, @t, 0, @t, '');

-- Menu 'swtest-kunena': one category menu item for the section 9120
INSERT INTO #__menu_types (id, asset_id, menutype, title, description, client_id)
VALUES (9120, 0, 'swtest-kunena', 'SW Test Kunena', 'SchuWeb Sitemap integration test (Kunena plugin)', 0);

SET @m = (SELECT rgt FROM #__menu WHERE id = 1);
UPDATE #__menu SET rgt = @m + 2 WHERE id = 1;
INSERT INTO #__menu
    (id, menutype, title, alias, path, link, type, published, parent_id, level, component_id,
     browserNav, access, img, params, lft, rgt, home, language, client_id)
VALUES
    (9120, 'swtest-kunena', 'SW Kunena', 'sw-kunena-menu', 'sw-kunena-menu',
     'index.php?option=com_kunena&view=category&catid=9120', 'component', 1, 1, 1, @comp,
     0, 1, '', '{}', @m, @m + 1, 0, '*', 0);

INSERT INTO #__schuweb_sitemap
    (id, title, alias, introtext, attribs, selections, excluded_items, is_default, state, access, created)
VALUES
    (9120, 'SW Test Kunena', 'swtest-kunena', '',
     '{"showintro":"1","show_menutitle":"1","classname":"","columns":"","remove_duplicate":"0","remove_duplicate_menu":"0","include_link":"1","compress_xml":"0","xmlLastMod":"1","xmlInsertChangeFreq":"1","xmlInsertPriority":"1","news_publication_name":"SW Test"}',
     '{"swtest-kunena":{"enabled":"1","order":"1","priority":"0.5","changefreq":"weekly"}}', '', 0, 1, 1, @now);

INSERT INTO #__scheduler_tasks
    (id, asset_id, title, type, execution_rules, cron_rules, state, params, priority, ordering,
     cli_exclusive, created, created_by, next_execution)
VALUES
    (9120, 0, 'SW Test Kunena', 'schuweb.sitemap.update', '{"rule-type":"manual"}', '{"type":"manual","exp":""}', 1,
     '{"sitemap":9120,"type":["sitemap"]}', 0, 0, 0, @now, 0, NULL);
