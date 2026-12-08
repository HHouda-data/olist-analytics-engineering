# 🛒 Olist E-Commerce — Analytics Engineering Project

## 🎯 Objectif du projet
Construction d'un pipeline de données moderne de bout en bout (ELT) sur les données e-commerce brésiliennes Olist, afin de transformer des données brutes en modèles analytiques fiables et prêts pour la Business Intelligence.

## 🛠️ Stack Technique
* **Data Warehouse :** Google BigQuery (Sandbox)
* **Transformation & Modélisation :** dbt Cloud (Architecture 3 couches : Staging, Intermediate, Marts — Modèle en étoile Kimball)
* **Qualité & Documentation :** Tests dbt (`schema.yml`) & Data Lineage
* **Versionning :** Git / GitHub
* **Restitution BI :** Power BI

---

## 📅 Feuille de route & Avancement (4 Semaines)

### Semaine 1 : SQL Analytique, BigQuery & Git
- [x] Création du dépôt GitHub et initialisation de la documentation (`README.md`)
- [x] Maîtrise des CTE et Window Functions (`ROW_NUMBER()`, `OVER()`)
- [x] Pratique des jointures (`LEFT JOIN`), `CASE WHEN` et `COALESCE`
- [x] Configuration de Google BigQuery Sandbox et création du dataset `raw_olist`

### Semaine 2 : dbt Cloud & Qualité des données
- [ ] Connexion de dbt Cloud à BigQuery et GitHub
- [ ] Création des premiers modèles SQL (`{{ source() }}`, `{{ ref() }}`)
- [ ] Gestion des matérialisations (`view`, `table`, `incremental`)
- [ ] Mise en place des tests de qualité (`unique`, `not_null`, `relationships`)

### Semaine 3 : Modélisation Dimensionnelle (Kimball)
- [ ] Structuration de l'architecture dbt (`Staging` -> `Intermediate` -> `Marts`)
- [ ] Création des dimensions (`dim_customers`, `dim_products`) et table de faits (`fct_orders`)
- [ ] Introduction aux macros Jinja

### Semaine 4 : Livraison Portfolio & Power BI
- [ ] Validation complète du pipeline (15+ tests PASS)
- [ ] Création d'un dashboard Power BI 1 page connecté aux Marts
- [ ] Finalisation de la documentation et mise à jour CV / LinkedIn
