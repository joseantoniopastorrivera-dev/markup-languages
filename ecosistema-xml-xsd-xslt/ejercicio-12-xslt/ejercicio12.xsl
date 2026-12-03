<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: genera la factura de ejercicio12.xml con:
  - las líneas numeradas con xsl:number;
  - el importe de cada línea (precio por cantidad);
  - la base imponible, el IVA (atributo iva del pedido) y el total.
  En XSLT 1.0, sum(linea/precio * linea/cantidad) da error: sum() solo suma nodos, no resultados
  de operaciones. Calcula la base con una plantilla recursiva (xsl:call-template) que vaya sumando
  línea a línea con un parámetro acumulador.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <!-- Guardamos en una variable lo que devuelve la plantilla recursiva -->
        <xsl:variable name="base">
            <xsl:call-template name="sumar-importes">
                <xsl:with-param name="lineas" select="pedido/linea"/>
            </xsl:call-template>
        </xsl:variable>
        <xsl:variable name="iva" select="$base * pedido/@iva div 100"/>
        <html lang="es">
            <head>
                <title>Factura</title>
                <style>td.numero { text-align: right; }</style>
            </head>
            <body>
                <h1>Factura del pedido <xsl:value-of select="pedido/@numero"/></h1>
                <table>
                    <tr><th>Nº</th><th>Artículo</th><th>Precio</th><th>Cantidad</th><th>Importe</th></tr>
                    <xsl:for-each select="pedido/linea">
                        <tr>
                            <!-- xsl:number cuenta la posición del nodo entre sus hermanos -->
                            <td><xsl:number/></td>
                            <td><xsl:value-of select="articulo"/></td>
                            <td class="numero"><xsl:value-of select="format-number(precio, '0.00')"/></td>
                            <td class="numero"><xsl:value-of select="cantidad"/></td>
                            <td class="numero"><xsl:value-of select="format-number(precio * cantidad, '0.00')"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
                <p>Base imponible: <xsl:value-of select="format-number($base, '0.00')"/> €</p>
                <p>IVA (<xsl:value-of select="pedido/@iva"/> %): <xsl:value-of select="format-number($iva, '0.00')"/> €</p>
                <p><strong>Total: <xsl:value-of select="format-number($base + $iva, '0.00')"/> €</strong></p>
            </body>
        </html>
    </xsl:template>

    <!-- Plantilla con nombre: se llama con call-template, como un método -->
    <xsl:template name="sumar-importes">
        <xsl:param name="lineas"/>
        <xsl:param name="acumulado" select="0"/>
        <xsl:choose>
            <!-- Caso base: no quedan líneas, devolvemos lo acumulado -->
            <xsl:when test="not($lineas)">
                <xsl:value-of select="$acumulado"/>
            </xsl:when>
            <!-- Caso recursivo: sumamos la primera línea y llamamos con el resto -->
            <xsl:otherwise>
                <xsl:call-template name="sumar-importes">
                    <xsl:with-param name="lineas" select="$lineas[position() &gt; 1]"/>
                    <xsl:with-param name="acumulado" select="$acumulado + $lineas[1]/precio * $lineas[1]/cantidad"/>
                </xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

</xsl:stylesheet>
