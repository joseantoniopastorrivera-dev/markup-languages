<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: genera atributos HTML a partir de los datos de ejercicio13.xml:
  - cada enlace es un <a> cuyo href sale del atributo url, usando una plantilla de valor de atributo
    (las llaves: href="{@url}");
  - los enlaces externos llevan además target="_blank" y rel="noopener", añadidos con xsl:attribute
    solo cuando externo="si";
  - cada foto es un <img> con src, alt y width tomados de los datos, dentro de un <figure> con su
    <figcaption>; las fotos destacadas llevan la clase "destacada".
  Explica por qué no se puede escribir <a href="<xsl:value-of select='@url'/>">.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Recursos</title>
                <style>.destacada { border: 4px solid gold; }</style>
            </head>
            <body>
                <h1>Recursos</h1>
                <ul>
                    <xsl:for-each select="recursos/enlace">
                        <li>
                            <!-- Una etiqueta no puede ir dentro del valor de un atributo (el XSL dejaría de ser
                                 XML bien formado). Por eso existen las llaves: {@url} se sustituye por su valor -->
                            <a href="{@url}">
                                <!-- xsl:attribute añade un atributo al elemento que lo contiene; debe ir antes
                                     de cualquier contenido de texto del enlace -->
                                <xsl:if test="@externo = 'si'">
                                    <xsl:attribute name="target">_blank</xsl:attribute>
                                    <xsl:attribute name="rel">noopener</xsl:attribute>
                                </xsl:if>
                                <xsl:value-of select="."/>
                            </a>
                        </li>
                    </xsl:for-each>
                </ul>

                <xsl:for-each select="recursos/foto">
                    <figure>
                        <!-- Dentro de las llaves vale cualquier expresión XPath, también concat.
                             Las fotos no van en el repositorio: el navegador muestra el texto de alt -->
                        <img src="{concat('img/', @archivo)}" alt="{.}" width="{@ancho}">
                            <xsl:if test="@destacada = 'si'">
                                <xsl:attribute name="class">destacada</xsl:attribute>
                            </xsl:if>
                        </img>
                        <figcaption><xsl:value-of select="concat(., ' (', @ancho, ' px)')"/></figcaption>
                    </figure>
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
