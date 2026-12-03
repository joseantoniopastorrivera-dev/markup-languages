<?xml version="1.0" encoding="UTF-8"?>
<!--
  Autor: JAPR · Fecha: 03/12/2026
  Enunciado: transforma ejercicio5.xml en una página HTML que muestre:
  - un título con el grupo y el curso, que son atributos de <clase> (se leen con @);
  - una tabla con una fila por alumno (xsl:for-each) y las columnas Nombre completo (nombre y
    apellidos juntos con concat), Email y Nota;
  - la nota siempre con dos decimales (format-number).
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <!-- Salida HTML en UTF-8 con sangría -->
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- La plantilla que casa con "/" (el documento entero) se ejecuta la primera -->
    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Listado de clase</title>
                <style>
                    table { border-collapse: collapse; font-family: Arial, sans-serif; }
                    th, td { border: 1px solid #ccc; padding: 6px 10px; }
                    th { background-color: #1e3a8a; color: white; }
                    td.numero { text-align: right; }
                </style>
            </head>
            <body>
                <!-- @grupo es el atributo grupo del elemento clase -->
                <h1>Alumnos de <xsl:value-of select="clase/@grupo"/> (curso <xsl:value-of select="clase/@curso"/>)</h1>
                <table>
                    <tr>
                        <th>Nombre completo</th>
                        <th>Email</th>
                        <th>Nota</th>
                    </tr>
                    <!-- Dentro del for-each, el nodo actual es cada alumno: las rutas son relativas a él -->
                    <xsl:for-each select="clase/alumno">
                        <tr>
                            <td><xsl:value-of select="concat(nombre, ' ', apellidos)"/></td>
                            <td><xsl:value-of select="email"/></td>
                            <!-- '0.00' obliga a mostrar dos decimales: 6 sale como 6.00 -->
                            <td class="numero"><xsl:value-of select="format-number(nota, '0.00')"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
