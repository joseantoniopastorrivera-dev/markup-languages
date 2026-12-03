<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: usa predicados XPath (las condiciones entre corchetes) para mostrar de ejercicio8.xml:
   1. las películas de ciencia ficción;
   2. las películas posteriores a 2010 que duran menos de 140 minutos (dos condiciones con and);
   3. el título de la primera y de la última película del fichero ([1] y [last()]);
   4. cuántas películas de animación hay (count) y la nota media de todas (sum div count).
  No uses xsl:if para filtrar: el filtro va en el select.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Filtros con predicados</title>
            </head>
            <body>
                <h2>1. Ciencia ficción</h2>
                <ul>
                    <!-- [@genero='...'] se queda solo con los nodos que cumplen la condición -->
                    <xsl:for-each select="videoteca/pelicula[@genero = 'ciencia-ficcion']">
                        <li><xsl:value-of select="titulo"/></li>
                    </xsl:for-each>
                </ul>

                <h2>2. Después de 2010 y menos de 140 minutos</h2>
                <ul>
                    <!-- &gt; y &lt; son > y <; se combinan con and dentro del mismo predicado -->
                    <xsl:for-each select="videoteca/pelicula[@anio &gt; 2010 and duracion &lt; 140]">
                        <li><xsl:value-of select="titulo"/> (<xsl:value-of select="@anio"/>, <xsl:value-of select="duracion"/> min)</li>
                    </xsl:for-each>
                </ul>

                <h2>3. Primera y última</h2>
                <!-- En XPath las posiciones empiezan en 1, no en 0 como en Java -->
                <p>Primera: <xsl:value-of select="videoteca/pelicula[1]/titulo"/></p>
                <p>Última: <xsl:value-of select="videoteca/pelicula[last()]/titulo"/></p>

                <h2>4. Datos agregados</h2>
                <p>Películas de animación: <xsl:value-of select="count(videoteca/pelicula[@genero = 'animacion'])"/></p>
                <!-- div es la división en XPath (/ ya se usa para las rutas) -->
                <p>Nota media: <xsl:value-of select="format-number(sum(videoteca/pelicula/nota) div count(videoteca/pelicula), '0.00')"/></p>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
