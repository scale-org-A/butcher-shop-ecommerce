# Storefront — Carnicería Els Quitos (Java)

Customer-facing web application: product catalog, user registration/login, shopping cart, checkout and order history.

[![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](#)
[![Apache Maven](https://img.shields.io/badge/Apache%20Maven-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)](#)
[![Apache Tomcat](https://img.shields.io/badge/Apache%20Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)](#)
[![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=for-the-badge&logo=mariadb&logoColor=white)](#)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)](#)

## Stack

- Java (Servlets + JSP), Jakarta Servlet API 6.0 (`jakarta.*` namespace)
- Maven (`.war` packaging)
- MariaDB (JDBC driver `mariadb-java-client`, bundled in `WEB-INF/lib`)
- Bootstrap 5 for the UI

## Structure

```
tienda-online-java/
├── pom.xml
├── Dockerfile
└── src/main/
    ├── java/tienda/       Servlets and data access (AccesoBD, ProductoBD, UsuarioBD...)
    └── webapp/            JSP, HTML, CSS, JS and images
```

## Main routes / Servlets

| Route | Servlet | Purpose |
|---|---|---|
| `/login.html` | `Login` | User login |
| `/registro.html` | `Registro` | New user registration |
| `/logout` | `Logout` | Log out |
| `/loginCarrito.html` | `LoginCarrito` | Login before checking out the cart |
| `/recogerCarrito.html` | `RecogerCarrito` | Retrieve the user's cart |
| `/Tramitacion.html` | `Tramitacion` | Confirm and place an order |
| `/mostrarPedidos.html` | `MostrarPedidos` | List the user's orders |
| `/detallePedido.html` | `DetallePedido` | Order detail |
| `/eliminarPedido.html` | `EliminarPedido` | Cancel an order |
| `/modificarmostrarUsuario.html` | `ModificarMostrarUsuario` | View/edit user profile |
| `/modificarDireccionCP.html` | `ModificarDireccionCP` | Edit address/postal code |

Welcome page: `loginUsuario.jsp`.

## Database configuration

The connection (`src/main/java/tienda/AccesoBD.java`) no longer hardcodes credentials: it reads the following environment variables, falling back to these defaults if not set:

| Variable | Default |
|---|---|
| `DB_HOST` | `localhost` |
| `DB_PORT` | `3306` |
| `DB_NAME` | `bdweb` |
| `DB_USER` | `root` |
| `DB_PASSWORD` | *(empty)* |

## Running it

### Option A — Docker (recommended)

From the repository root:

```bash
docker compose up --build
```

The app is available at http://localhost:8080/tienda

### Option B — Manual (Tomcat + Maven)

1. Install JDK 11+, Maven and **Tomcat 10 or higher** (required because the app uses the `jakarta.servlet` API; Tomcat 9 is not compatible).
2. Create the database using `database/schema.sql` on your local MariaDB/MySQL instance.
3. Set the environment variables `DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME` (or rely on the defaults above by editing the code if you'd rather not use environment variables).
4. Build the WAR:
   ```bash
   mvn clean package
   ```
5. Copy `target/tienda.war` into your Tomcat's `webapps/` folder and start it.
6. Open http://localhost:8080/tienda
