<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: convierte el artículo de ejercicio10.xml en HTML usando una plantilla por elemento
  (xsl:template match="...") y xsl:apply-templates, sin ningún for-each:
  - titulo pasa a h1 y autor a un párrafo "Por ...";
  - parrafo pasa a p; termino a strong, codigo a code y enfasis a em, respetando el texto que los rodea
    (contenido mixto: por eso aquí no vale value-of, que perdería las etiquetas de dentro);
  - nota pasa a un aside y, con mode="pie", la misma nota se repite al final de la página en otro formato.
  Explica qué pasa con un elemento que no tiene plantilla.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Plantilla raíz: monta la página y delega el contenido en las demás plantillas -->
    <xsl:template match="/">
        <html lang="es">
            <head>
                <title><xsl:value-of select="articulo/titulo"/></title>
            </head>
            <body>
                <!-- Aplica la plantilla que corresponda a cada hijo de articulo, en el orden del XML -->
                <xsl:apply-templates select="articulo/*"/>
                <footer>
                    <!-- Mismo nodo, otro modo: usa la plantilla con mode="pie" -->
                    <xsl:apply-templates select="articulo/nota" mode="pie"/>
                </footer>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="titulo">
        <h1><xsl:value-of select="."/></h1>
    </xsl:template>

    <xsl:template match="autor">
        <p>Por <xsl:value-of select="."/></p>
    </xsl:template>

    <!-- Sin select, apply-templates procesa todos los hijos, también los nodos de texto -->
    <xsl:template match="parrafo">
        <p><xsl:apply-templates/></p>
    </xsl:template>

    <xsl:template match="termino">
        <strong><xsl:apply-templates/></strong>
    </xsl:template>

    <xsl:template match="codigo">
        <code><xsl:apply-templates/></code>
    </xsl:template>

    <!-- Si borras esta plantilla, enfasis usa la plantilla por defecto de XSLT, que escribe
         solo su texto, sin etiqueta. Con ella sale en cursiva -->
    <xsl:template match="enfasis">
        <em><xsl:apply-templates/></em>
    </xsl:template>

    <xsl:template match="nota">
        <aside><xsl:value-of select="."/></aside>
    </xsl:template>

    <xsl:template match="nota" mode="pie">
        <small>Nota: <xsl:value-of select="."/></small>
    </xsl:template>

</xsl:stylesheet>
