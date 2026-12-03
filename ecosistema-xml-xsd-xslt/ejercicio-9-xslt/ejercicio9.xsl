<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: con los resultados de ejercicio9.xml muestra:
  - la clasificación ordenada por tiempo, con el tiempo en formato minutos:segundos (usa div, mod y
    floor; los segundos siempre con dos cifras con format-number(..., '00'));
  - el número de corredores, el número de corredoras y el tiempo medio;
  - el nombre del ganador: XSLT 1.0 no tiene max(), así que ordena y quédate con el primero;
  - guarda los datos que repites en variables (xsl:variable) y recuerda que no se pueden modificar.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Variable global: el conjunto de todos los corredores -->
    <xsl:variable name="todos" select="/carrera/corredor"/>

    <xsl:template match="/">
        <!-- Una variable se lee con $ y, una vez creada, no cambia (no es como una variable de Java) -->
        <xsl:variable name="media" select="sum($todos/segundos) div count($todos)"/>
        <html lang="es">
            <head>
                <title>Clasificación</title>
            </head>
            <body>
                <h1><xsl:value-of select="carrera/@nombre"/> (<xsl:value-of select="carrera/@fecha"/>)</h1>
                <table>
                    <tr><th>Puesto</th><th>Dorsal</th><th>Nombre</th><th>Tiempo</th></tr>
                    <xsl:for-each select="$todos">
                        <xsl:sort select="segundos" data-type="number"/>
                        <tr>
                            <td><xsl:value-of select="position()"/></td>
                            <td><xsl:value-of select="@dorsal"/></td>
                            <td><xsl:value-of select="nombre"/></td>
                            <!-- floor(x div 60) son los minutos enteros; x mod 60 los segundos que sobran -->
                            <td><xsl:value-of select="floor(segundos div 60)"/>:<xsl:value-of select="format-number(segundos mod 60, '00')"/></td>
                        </tr>
                    </xsl:for-each>
                </table>

                <p>Corredores: <xsl:value-of select="count($todos[@sexo = 'M'])"/></p>
                <p>Corredoras: <xsl:value-of select="count($todos[@sexo = 'F'])"/></p>
                <p>Tiempo medio: <xsl:value-of select="floor($media div 60)"/>:<xsl:value-of select="format-number(floor($media mod 60), '00')"/></p>

                <!-- Máximo o mínimo en XSLT 1.0: ordenar y quedarse con la posición 1 -->
                <xsl:for-each select="$todos">
                    <xsl:sort select="segundos" data-type="number"/>
                    <xsl:if test="position() = 1">
                        <p>Ganador absoluto: <strong><xsl:value-of select="nombre"/></strong></p>
                    </xsl:if>
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
