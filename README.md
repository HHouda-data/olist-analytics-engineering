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
- [x] Connexion de dbt Cloud à BigQuery et GitHub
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


## 2. Transformation & Workflow Git (Semaine 2)

* **dbt (Data Build Tool) :** L'outil de transformation de données en SQL (remplace Power Query dans une architecture Cloud). Il permet de transformer, tester et documenter les données directement dans BigQuery.
* **`dbt run` :** La commande qui exécute tous les modèles SQL du projet et crée les tables/vues correspondantes dans BigQuery (équivalent de *Fermer et appliquer* dans Power Query).
* **Dataset de développement (`dbt_hhaloui`) :** Espace personnel ("bac à sable") dans BigQuery où dbt crée les tables pendant la phase de développement, sans toucher aux données brutes ni à la production.
* **Compte de service (Service Account JSON) :** "Badge d'accès robot" généré dans Google Cloud pour autoriser dbt Cloud à lire et écrire dans BigQuery de manière sécurisée.
* **Branche `main` :** La branche officielle du projet (verrouillée dans dbt Studio pour éviter les erreurs directes).
* **Branche de travail (`feat/...`) :** Une copie temporaire créée pour développer une nouveauté en toute sécurité avant de la fusionner.
* **Pull Request (PR) & Merge :** Procédure sur GitHub permettant de vérifier et fusionner le code d'une branche de travail vers la branche officielle `main`.
* **Revert file :** Action permettant d'annuler les modifications non sauvegardées sur un fichier pour revenir à son état d'origine.
