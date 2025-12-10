<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:array="http://www.w3.org/2005/xpath-functions/array"
                xmlns:map="http://www.w3.org/2005/xpath-functions/map"
                xmlns:math="http://www.w3.org/2005/xpath-functions/math"
                exclude-result-prefixes="#all"
                expand-text="yes"
                version="3.0">

  <xsl:output method="html" doctype-system="legacy-compat"/>

  <xsl:template match="/jardinBotanico/zonas">
    <html lang="es">
      
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8"/>
        <meta name="description" content="Página principal" />
        <title>titulo de la web</title>
      </head>
      
      <body>
        <header>
          <img src= "../img/logotipo.png" alt= "Reservas" />
          <a href="zonas.xml">Zonas</a>
          <a href="plantas.xml">Plantas</a>
          <a href="actividades.xml">Actividades</a>
        </header>
        
        <main>
          <h1>ZONAS</h1>
          <table>
            <tr>
              <th>ZONA</th>
              <th>Ubicación</th>
              <th>Horario</th>
            </tr>
            <xsl:apply-templates select="zona"/>
          

      </table>			
    </main>
    <footer>
      <address>&#169; Desarrollado por info@birt.eus</address>
    </footer>
  </body>
</html>
  </xsl:template>
    <!--zona linea -->
  <xsl:template match="zona">
    <xsl:choose>
      <xsl:when test="translate(horarioapertura, ':', '') &lt;= 1000">
        <tr>
          <td><a><xsl:value-of select="nombre"/></a></td>
          <xsl:choose>
            <xsl:when test="starts-with(ubicacion,'Exterior')">
              <td><a class="azul"><xsl:value-of select="ubicacion"/></a></td>
            </xsl:when>
            <xsl:otherwise>
              <td><a><xsl:value-of select="ubicacion"/></a></td>
            </xsl:otherwise>
          </xsl:choose>
          <td><a><xsl:value-of select="horarioapertura"/> - <xsl:value-of select="horariocierre"/></a></td>
        </tr>
      </xsl:when>
    </xsl:choose> 
  </xsl:template>


</xsl:stylesheet>