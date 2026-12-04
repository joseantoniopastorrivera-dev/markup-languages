<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: transforma ejercicio14.xml en otro XML (no en HTML) para un sistema nuevo:
  - parte de la transformación identidad, que copia todo tal cual (xsl:copy y node() | @*);
  - borra los elementos notaInterna (una plantilla vacía);
  - cambia el nombre de telefono por movil (xsl:element);
  - convierte el atributo alta en un elemento <fechaAlta> y conserva el atributo id;
  - añade al elemento raíz un atributo version="2" (xsl:attribute).
  Así solo escribes las reglas de lo que cambia; todo lo demás se copia solo.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <!-- method="xml": la salida es XML; indent pone sangría -->
    <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
    <!-- Quita los espacios en blanco del original para que la sangría quede limpia -->
    <xsl:strip-space elements="*"/>

    <!-- 1. Transformación identidad: casa con cualquier atributo o nodo, lo copia y sigue por sus hijos -->
    <xsl:template match="@* | node()">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()"/>
        </xsl:copy>
    </xsl:template>

    <!-- 2. La instrucción xml-stylesheet del original no debe pasar al nuevo fichero.
         Tiene la misma prioridad por defecto (-0.5) que node(): priority="1" deshace el empate -->
    <xsl:template match="processing-instruction()" priority="1"/>

    <!-- 3. Plantilla vacía: el nodo casa con ella y no se escribe nada, así que desaparece -->
    <xsl:template match="notaInterna"/>

    <!-- 4. Renombrar: creamos otro elemento con el contenido del original -->
    <xsl:template match="telefono">
        <xsl:element name="movil">
            <xsl:value-of select="."/>
        </xsl:element>
    </xsl:template>

    <!-- 5. Las reglas más específicas ganan a la identidad: este cliente pasa el atributo alta a elemento -->
    <xsl:template match="cliente">
        <xsl:copy>
            <xsl:copy-of select="@id"/>
            <fechaAlta><xsl:value-of select="@alta"/></fechaAlta>
            <xsl:apply-templates select="node()"/>
        </xsl:copy>
    </xsl:template>

    <!-- 6. Raíz con un atributo nuevo -->
    <xsl:template match="clientes">
        <xsl:copy>
            <xsl:attribute name="version">2</xsl:attribute>
            <xsl:apply-templates select="node()"/>
        </xsl:copy>
    </xsl:template>

</xsl:stylesheet>
