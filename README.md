# BiblioJDBCL3 — Projet JDBC : gestion des livres (Licence 3)

Application Java en mode console qui gère le fonds de livres de la bibliothèque universitaire
et les emprunts des étudiants. Toute la persistance passe par **JDBC pur** (`java.sql.*`), sans ORM.

## Prérequis

- Java 17 ou supérieur
- Maven 3.8+
- MySQL 8+ **ou** PostgreSQL 15+ (Docker recommandé)

## 1. Créer la base de données

### Avec Docker (recommandé)

```bash
docker compose up -d mysql       # ou : docker compose up -d postgres
```

Au premier démarrage, le conteneur exécute automatiquement le script de schéma puis `sql/data.sql`
(base `biblio_l3`, utilisateur `biblio` / mot de passe `biblio`).

### Sans Docker

**MySQL** (MySQL Workbench ou ligne de commande) :

```sql
SOURCE sql/schema-mysql.sql;
SOURCE sql/data.sql;
CREATE USER 'biblio'@'localhost' IDENTIFIED BY 'biblio';
GRANT ALL PRIVILEGES ON biblio_l3.* TO 'biblio'@'localhost';
```

**PostgreSQL** :

```bash
createuser -P biblio            # mot de passe : biblio
createdb -O biblio biblio_l3
psql -U biblio -d biblio_l3 -f sql/schema-postgres.sql -f sql/data.sql
```

Le jeu de données contient 5 catégories, 10 auteurs, 30 livres, 15 étudiants et 20 emprunts,
dont 5 en cours **en retard** pour tester les règles métier.

## 2. Configurer `db.properties`

```bash
cp src/main/resources/db.properties.example src/main/resources/db.properties
```

Seule l'URL change entre les deux SGBD, le code Java reste identique :

```properties
db.url=jdbc:mysql://localhost:3306/biblio_l3?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
# db.url=jdbc:postgresql://localhost:5432/biblio_l3
db.user=biblio
db.password=biblio
```

`db.properties` est dans `.gitignore` : seul `db.properties.example` est versionné.

## 3. Lancer l'application

```bash
mvn clean package
mvn exec:java
```

Dans IntelliJ : ouvrir le `pom.xml` comme projet, puis exécuter `sn.isi.biblio.Main`.

## 4. Tests

```bash
mvn test
```

- Tests unitaires (sans base) : calcul des pénalités, retard, validation des saisies.
- Tests d'intégration (base nécessaire, ignorés si elle n'est pas joignable) : **rollback d'un emprunt refusé**,
  emprunt/retour et stock, refus si emprunt en retard, limite de 3 emprunts.
  Ils créent leurs propres données et les suppriment ensuite.

## Architecture

```
ui (menus console) → service (règles, transactions) → dao (JDBC) → base de données
```

| Package | Contenu |
|---|---|
| `config` | `DatabaseConnection` : lit `db.properties`, fournit les connexions |
| `model` | `Category`, `Author`, `Book`, `Student`, `Loan` |
| `dao` | `GenericDao` + une interface et une implémentation JDBC par entité, `StatisticsDao`, `JdbcUtils` |
| `service` | Règles métier, validation, transactions |
| `ui` | Menus console (`Scanner`) |
| `exception` | `DaoException`, `BusinessRuleException` |

Aucune requête SQL n'apparaît hors de la couche DAO.

## Fonctionnalités

| Module | Fonctionnalités |
|---|---|
| Catégories | CRUD, libellé unique, liste avec nombre de livres, suppression refusée si la catégorie contient des livres |
| Auteurs | CRUD, recherche par nom (partielle, insensible à la casse), livres d'un auteur |
| Livres | CRUD, recherche par titre / ISBN / auteur / catégorie, détail (une requête JOIN), suppression refusée si emprunt en cours, **pagination 10 par page** (B) |
| Étudiants | CRUD (matricule et email uniques, niveau L1 à M2), recherche par matricule ou nom, historique |
| Emprunts | Emprunt (+14 jours) et retour en **transaction**, règles : exemplaire disponible, moins de 3 emprunts en cours, aucun retard ; listes en cours / en retard avec jours de retard ; **pénalité 100 FCFA par jour** (B) |
| Statistiques | Top 5 livres, emprunts par catégorie, top 5 étudiants, taux d'occupation — calculés en SQL |

## Exigences JDBC respectées

- `PreparedStatement` pour toute requête avec paramètre (aucune concaténation de saisie dans le SQL)
- `try-with-resources` pour `Connection`, `PreparedStatement`, `ResultSet`
- Clés générées via `Statement.RETURN_GENERATED_KEYS`
- Transactions `setAutoCommit(false)` / `commit()` / `rollback()` pour l'emprunt et le retour, la même `Connection` étant passée aux DAO
- `SQLException` → `DaoException` ; l'interface affiche un message lisible
- Une méthode privée `mapRow(ResultSet)` par DAO
