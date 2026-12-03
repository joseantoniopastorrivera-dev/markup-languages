<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: agrupa los empleados de ejercicio11.xml por departamento. XSLT 1.0 no tiene
  for-each-group, así que usa el método de Muench:
  - declara una clave con xsl:key que relacione cada departamento con sus empleados;
  - recorre solo el primer empleado de cada departamento (comparando generate-id);
  - para cada departamento muestra su nombre, el número de empleados, la suma de sueldos y la
    lista de nombres; los departamentos, en orden alfabético.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- La clave "por-dpto" guarda, para cada valor de @dpto, el conjunto de empleados que lo tienen.
         key('por-dpto', 'Desarrollo') devuelve los tres empleados de Desarrollo -->
    <xsl:key name="por-dpto" match="empleado" use="@dpto"/>

    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Empleados por departamento</title>
            </head>
            <body>
                <h1>Empleados por departamento</h1>
                <!-- Nos quedamos con el empleado que es el primero de su grupo:
                     generate-id da un identificador único a cada nodo, así que solo coincide
                     cuando el empleado actual es el [1] de los de su departamento -->
                <xsl:for-each select="empresa/empleado[generate-id() = generate-id(key('por-dpto', @dpto)[1])]">
                    <xsl:sort select="@dpto"/>
                    <!-- Variable con todos los empleados del grupo actual -->
                    <xsl:variable name="grupo" select="key('por-dpto', @dpto)"/>
                    <section>
                        <h2><xsl:value-of select="@dpto"/></h2>
                        <p>Empleados: <xsl:value-of select="count($grupo)"/> · Sueldos: <xsl:value-of select="sum($grupo/sueldo)"/> €</p>
                        <ul>
                            <xsl:for-each select="$grupo">
                                <xsl:sort select="nombre"/>
                                <li><xsl:value-of select="nombre"/></li>
                            </xsl:for-each>
                        </ul>
                    </section>
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
