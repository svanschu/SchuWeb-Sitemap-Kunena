# Known difference on the Joomla 5 dev site (Kunena 6.3.5)

- `sitemap-9120.user.html.txt`: the logged-in super user only gets the public categories. Kunena fails for this user
  on its own forum page too (HTTP 500, "Error: 0"); on J4 with the same Kunena version both work. A site problem,
  not one of the sitemap plugin; remove this override once it is solved.
