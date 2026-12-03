<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: genera el informe de stock de ejercicio7.xml:
  - una fila por producto con su código, nombre, stock y estado;
  - el estado se calcula con xsl:choose: "Agotado" si el stock es 0, "Reponer" si es menor o igual
    que el mínimo y "Correcto" en otro caso; la celda lleva una clase CSS distinta en cada caso;
  - con xsl:if, añade la etiqueta "OFERTA" solo a los productos que tienen oferta="si";
  - recuerda que en XML el signo menor se escribe &lt; dentro de un atributo.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Informe de stock</title>
                <style>
                    td { padding: 4px 10px; }
                    .agotado { background-color: #fecaca; }
                    .reponer { background-color: #fef08a; }
                    .correcto { background-color: #bbf7d0; }
                    .oferta { color: #b91c1c; font-weight: bold; }
                </style>
            </head>
            <body>
                <h1>Informe de stock</h1>
                <table>
                    <tr><th>Código</th><th>Producto</th><th>Stock</th><th>Estado</th></tr>
                    <xsl:for-each select="almacen/producto">
                        <tr>
                            <td><xsl:value-of select="@codigo"/></td>
                            <td>
                                <xsl:value-of select="nombre"/>
                                <!-- xsl:if no tiene "else": si la condición es falsa no escribe nada -->
                                <xsl:if test="@oferta = 'si'">
                                    <span class="oferta"> OFERTA</span>
                                </xsl:if>
                            </td>
                            <td><xsl:value-of select="stock"/></td>
                            <!-- xsl:choose es el if/else if/else: se ejecuta solo la primera rama que se cumple -->
                            <xsl:choose>
                                <xsl:when test="stock = 0">
                                    <td class="agotado">Agotado</td>
                                </xsl:when>
                                <!-- &lt;= es "menor o igual"; el < literal no está permitido en un atributo -->
                                <xsl:when test="number(stock) &lt;= number(minimo)">
                                    <td class="reponer">Reponer</td>
                                </xsl:when>
                                <xsl:otherwise>
                                    <td class="correcto">Correcto</td>
                                </xsl:otherwise>
                            </xsl:choose>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
