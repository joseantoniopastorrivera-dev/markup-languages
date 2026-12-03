<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: muestra el catálogo de ejercicio6.xml en tres listas ordenadas con xsl:sort:
   1. por título en orden alfabético;
   2. por precio de mayor a menor (ojo: hay que indicar data-type="number"; si no, "9" sale
      delante de "59.99" porque se compara como texto);
   3. por plataforma y, dentro de cada plataforma, por año de más nuevo a más antiguo (dos sort).
  Numera cada elemento con position().
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Catálogo ordenado</title>
            </head>
            <body>
                <h2>1. Por título</h2>
                <ol>
                    <xsl:for-each select="catalogo/juego">
                        <!-- xsl:sort va siempre el primero dentro del for-each -->
                        <xsl:sort select="titulo"/>
                        <li><xsl:value-of select="titulo"/></li>
                    </xsl:for-each>
                </ol>

                <h2>2. Por precio, de mayor a menor</h2>
                <ul>
                    <xsl:for-each select="catalogo/juego">
                        <xsl:sort select="precio" data-type="number" order="descending"/>
                        <!-- position() da la posición en el orden ya aplicado, no en el XML -->
                        <li><xsl:value-of select="position()"/>. <xsl:value-of select="titulo"/>: <xsl:value-of select="format-number(precio, '0.00')"/> €</li>
                    </xsl:for-each>
                </ul>

                <h2>3. Por plataforma y año</h2>
                <ul>
                    <xsl:for-each select="catalogo/juego">
                        <!-- El primer sort manda; el segundo solo desempata dentro de la misma plataforma -->
                        <xsl:sort select="@plataforma"/>
                        <xsl:sort select="anio" data-type="number" order="descending"/>
                        <li>[<xsl:value-of select="@plataforma"/>] <xsl:value-of select="titulo"/> (<xsl:value-of select="anio"/>)</li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
