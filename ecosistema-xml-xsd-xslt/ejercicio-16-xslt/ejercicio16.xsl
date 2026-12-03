<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: limpia y muestra los contactos de ejercicio16.xml usando funciones de cadena de XPath 1.0:
  - normalize-space quita los espacios de los extremos y deja uno solo entre palabras;
  - translate pasa el nombre a mayúsculas (XPath 1.0 no tiene upper-case);
  - substring-before y substring-after separan el usuario y el dominio del email;
  - translate también quita guiones y espacios del teléfono, y string-length comprueba que quedan 9 cifras;
  - contains marca a los contactos del instituto;
  - substring saca las tres primeras cifras del teléfono.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Alfabetos para translate: cada letra de la primera cadena se cambia por la de la misma posición en la segunda -->
    <xsl:variable name="minusculas" select="'abcdefghijklmnñopqrstuvwxyzáéíóú'"/>
    <xsl:variable name="mayusculas" select="'ABCDEFGHIJKLMNÑOPQRSTUVWXYZÁÉÍÓÚ'"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Agenda limpia</title>
            </head>
            <body>
                <h1>Agenda</h1>
                <table>
                    <tr><th>Nombre</th><th>Usuario</th><th>Dominio</th><th>Teléfono</th><th>Prefijo</th><th>Válido</th></tr>
                    <xsl:for-each select="agenda/contacto">
                        <!-- translate con una segunda cadena vacía borra los caracteres: aquí guiones y espacios -->
                        <xsl:variable name="tel" select="translate(telefono, '- ', '')"/>
                        <tr>
                            <td>
                                <xsl:value-of select="translate(normalize-space(nombre), $minusculas, $mayusculas)"/>
                                <xsl:if test="contains(email, '@instituto.es')"> (instituto)</xsl:if>
                            </td>
                            <td><xsl:value-of select="substring-before(email, '@')"/></td>
                            <td><xsl:value-of select="substring-after(email, '@')"/></td>
                            <td><xsl:value-of select="$tel"/></td>
                            <!-- substring(cadena, inicio, longitud): el inicio cuenta desde 1 -->
                            <td><xsl:value-of select="substring($tel, 1, 3)"/></td>
                            <td>
                                <xsl:choose>
                                    <xsl:when test="string-length($tel) = 9">Sí</xsl:when>
                                    <xsl:otherwise>No</xsl:otherwise>
                                </xsl:choose>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
