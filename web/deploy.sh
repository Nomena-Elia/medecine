#!/bin/bash

APP_NAME="patient"
SRC_DIR="src/main/java"
WEB_DIR="src/main/webapps"
SRC="src/main"
BUILD_DIR="build"

# Dossier contenant vos JAR tiers (ex: pilotes BDD, Hibernate, etc.)
LIB_DIR="lib" 

# Chemin global vers Tomcat pour la compilation (évite de copier les JARs Tomcat dans votre WAR)
TOMCAT_LIB="/home/nomena/Documents/apache-tomcat-11.0.22/lib"

TOMCAT_WEBAPPS="/home/nomena/Documents/apache-tomcat-11.0.22/webapps"

# Nettoyage et structure de l'application web standard (WAR)
rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR/WEB-INF/classes
mkdir -p $BUILD_DIR/WEB-INF/lib

# 1. Compilation : On utilise les libs de Tomcat ET vos libs locales pour compiler
find $SRC_DIR -name "*.java" > sources.txt
javac -parameters -cp "$TOMCAT_LIB/*:$LIB_DIR/*" -d $BUILD_DIR/WEB-INF/classes @sources.txt
rm sources.txt

# 2. Copie des fichiers statiques et pages web (JSP, CSS, etc.)
if [ -d "$WEB_DIR" ]; then
    cp -r $WEB_DIR/* $BUILD_DIR/
fi

# 3. Structuration propre de WEB-INF
# Si vos vues sont à la racine de webapps, on les déplace dans WEB-INF pour les protéger
if [ -d "$BUILD_DIR/views" ]; then
    mv $BUILD_DIR/views $BUILD_DIR/WEB-INF/
fi

# Gestion du fichier web.xml
if [ -f "$BUILD_DIR/web.xml" ]; then
    mv $BUILD_DIR/web.xml $BUILD_DIR/WEB-INF/
fi

if [ -f "$BUILD_DIR/applicationContext.xml" ]; then
    mv $BUILD_DIR/applicationContext.xml $BUILD_DIR/WEB-INF/classes
fi

# 4. Copie UNIQUEMENT de vos dépendances tierces dans le WAR (Pas l'API Servlet de Tomcat)
if [ -d "$LIB_DIR" ] && [ "$(ls -A $LIB_DIR)" ]; then
    cp -f $LIB_DIR/*.jar $BUILD_DIR/WEB-INF/lib/
fi

cp $SRC/griffin.properties $BUILD_DIR/WEB-INF/classes 2> /dev/null

# 5. Création de l'archive WAR
cd $BUILD_DIR || exit
jar -cvf ../$APP_NAME.war *
cd ..

# 6. Déploiement dans Tomcat
cp -f $APP_NAME.war "$TOMCAT_WEBAPPS/"
rm $APP_NAME.war

echo ""
echo "Déploiement terminé dans : $TOMCAT_WEBAPPS/$APP_NAME.war"
echo "Redémarrez Tomcat si nécessaire."
echo ""