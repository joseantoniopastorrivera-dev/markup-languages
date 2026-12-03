<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: muestra la guía de ejercicio15.xml con:
  - dos parámetros globales (xsl:param) con valor por defecto: la ciudad que se muestra ("Madrid")
    y la nota mínima (3); se pueden cambiar desde fuera sin tocar la hoja;
  - una plantilla con nombre "pintar-estrellas" que recibe un número y escribe tantas ★ como indique
    y ☆ hasta llegar a 5, llamándose a sí misma (recursividad);
  - al final, cuántos restaurantes de la ciudad no llegan a la nota mínima.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Un xsl:param es como una variable cuyo valor se puede pasar desde fuera de la hoja -->
    <xsl:param name="ciudad" select="'Madrid'"/>
    <xsl:param name="minimo" select="3"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Guía de <xsl:value-of select="$ciudad"/></title>
            </head>
            <body>
                <h1>Restaurantes de <xsl:value-of select="$ciudad"/> con <xsl:value-of select="$minimo"/> estrellas o más</h1>
                <ul>
                    <xsl:for-each select="guia/restaurante[@ciudad = $ciudad and estrellas &gt;= $minimo]">
                        <xsl:sort select="estrellas" data-type="number" order="descending"/>
                        <li>
                            <xsl:value-of select="nombre"/>
                            <xsl:text> </xsl:text>
                            <!-- Llamamos a la plantilla y le pasamos el número de estrellas -->
                            <xsl:call-template name="pintar-estrellas">
                                <xsl:with-param name="n" select="estrellas"/>
                            </xsl:call-template>
                        </li>
                    </xsl:for-each>
                </ul>
                <p>No llegan al mínimo: <xsl:value-of select="count(guia/restaurante[@ciudad = $ciudad and estrellas &lt; $minimo])"/></p>
            </body>
        </html>
    </xsl:template>

    <!-- Escribe n estrellas llenas y el resto vacías hasta 5. i cuenta por qué estrella vamos -->
    <xsl:template name="pintar-estrellas">
        <xsl:param name="n"/>
        <xsl:param name="i" select="1"/>
        <xsl:if test="$i &lt;= 5">
            <xsl:choose>
                <xsl:when test="$i &lt;= $n">★</xsl:when>
                <xsl:otherwise>☆</xsl:otherwise>
            </xsl:choose>
            <!-- Llamada recursiva con i + 1: es el "bucle for" de XSLT -->
            <xsl:call-template name="pintar-estrellas">
                <xsl:with-param name="n" select="$n"/>
                <xsl:with-param name="i" select="$i + 1"/>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>

</xsl:stylesheet>
