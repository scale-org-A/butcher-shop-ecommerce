# Admin back office — Carnicería Els Quitos (PHP)

Internal back-office application to manage the store: admin login, user management (activate/deactivate, edit), product management (create, edit, filter) and order management (list, filter by date/product, change status, view details).

[![PHP](https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white)](#)
[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](#)
[![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=for-the-badge&logo=mariadb&logoColor=white)](#)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)](#)

## Stack

- PHP + `mysqli`
- MySQL/MariaDB
- Simple MVC architecture: `control/` (logic and routing), `model/` (data access), `view/` (HTML/PHP templates)
- Bootstrap for the UI

## Structure

```
panel-admin-php/
├── index.php        Redirects to control/Login.php
├── Dockerfile
├── control/         Logic for each action (login, listings, filters, create, update)
├── model/
│   └── AccesoBD.php Database access (mysqli)
├── view/            Templates: listings, edit/create forms, filters
├── css/
├── js/
└── img/
```

## Main features

- **Access**: `control/Login.php` + `view/LoginForm.php`
- **Users**: listing (`ListarUsuarios.php`), filtering (`FiltrarUsuario.php`), editing (`ActualizarUsuarios.php`), activate/deactivate (`ActivarUsuarios.php` / `DesactivarUsuarios.php`)
- **Products**: listing (`ListarProductos.php`), filtering (`FiltrarProductos.php`), creation (`CrearProducto.php`), editing (`ActualizarProductos.php`)
- **Orders**: listing (`ListarPedidos.php`), filtering by date (`FiltrarFechas.php`), details (`ObtenerDetallesPedido.php`), status update (`ActualizarEstado.php`)

## Database configuration

The connection (`model/AccesoBD.php`) no longer hardcodes credentials: it reads the following environment variables, falling back to these defaults if not set:

| Variable | Default |
|---|---|
| `DB_HOST` | `localhost` |
| `DB_NAME` | `bdweb` |
| `DB_USER` | `root` |
| `DB_PASSWORD` | *(empty)* |

## Running it

### Option A — Docker (recommended)

From the repository root:

```bash
docker compose up --build
```

The app is available at http://localhost:8000 (automatically redirects to the login screen).

### Option B — Manual (XAMPP / Apache + PHP)

1. Install PHP 8+ with the `mysqli` extension enabled, and MySQL/MariaDB (e.g. via XAMPP).
2. Create the database using `database/schema.sql`.
3. Set the environment variables `DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`, or edit the defaults in `model/AccesoBD.php`.
4. Copy this folder into your `htdocs` (or configure a vhost pointing here).
5. Open the corresponding URL in your browser; `index.php` redirects you to the login screen.
