# Étape 1 : Utiliser OpenJDK 17 comme base
# FROM eclipse-temurin:17

# Étape 2 : Ajouter le fichier JAR au conteneur
# COPY target/TenderFlow-0.0.1-SNAPSHOT.jar app.jar

# Étape 3 : Exposer le port 8081
# EXPOSE 8081

# Étape 4 : Commande pour exécuter l’application
# ENTRYPOINT ["java", "-jar", "/app.jar"]

# ============ Stage 1 : BUILD (crée l'artifact .jar) ============
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /build

# 1) On copie d'abord uniquement le pom.xml et on télécharge les dépendances.
#    Cette couche reste en cache tant que le pom.xml ne change pas.
COPY pom.xml .
RUN mvn dependency:go-offline -B

# 2) Ensuite seulement le code source, puis le package.
#    Les tests tournent déjà dans la CI (ils ont besoin d'une base PostgreSQL).
COPY src ./src
RUN mvn clean package -DskipTests -B

# ============ Stage 2 : RUNTIME (image finale légère) ============
FROM eclipse-temurin:17-jre
WORKDIR /app

# Utilisateur non-root pour la sécurité
RUN groupadd --system spring && useradd --system --gid spring spring
USER spring

# On récupère uniquement le JAR du stage précédent
COPY --from=build /build/target/*.jar app.jar

EXPOSE 8081

# Le JVM s'adapte à la mémoire allouée au conteneur
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]