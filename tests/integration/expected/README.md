# Known differences

- `backend/swtest-kunena.xml.txt`: written in the backend, the URL of the Kunena menu item itself gets the category
  alias appended (`/sw-kunena-menu/sw-kunena`); the webcron (site) gives `/sw-kunena-menu`. The core routes the menu
  item with `Route::link('site', ...)`, the Kunena router (6 and 7) builds a different path in the administrator
  application. Both URLs open the same page.
