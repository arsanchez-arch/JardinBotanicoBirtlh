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
  
  <xsl:template match="/jardinBotanico/plantas">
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
        
        <main id="jardinbotanico">
          <h1>PLANTAS</h1>
          <xsl:apply-templates select="planta"/>
        </main>
            
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>
  
  <!-- templates -->

  <xsl:template match="planta">
    <article class="articulo">
      <img class="imagen" src="../img/{@foto}"/>
      <xsl:choose>
        <xsl:when test="luminosidad='Alta'">
          <img src="../img/Alta.png" class="alta-icono"/>
          <h2><a href="https://es.wikipedia.org/wiki/{@familia}" target="_blank"><xsl:value-of select="nombreComun"/></a> </h2>	
        </xsl:when>
        <xsl:otherwise>
          <h2><a href="https://es.wikipedia.org/wiki/{@familia}" target="_blank"><xsl:value-of select="nombreComun"/></a> </h2>	
        </xsl:otherwise>
      </xsl:choose>
      <h3><xsl:value-of select="luminosidad"/></h3>
      </article>
  </xsl:template>
  
</xsl:stylesheet>