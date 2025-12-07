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
  
  <!-- declaro aqui la variable del mes para poder usarla en todos los templates -->
  <xsl:variable name="mes" select="'11'"/> <!-- 11-noviemrbe -->

  <xsl:template match="/jardinBotanico/actividades">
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
          <a href="zonas.html">Zonas</a>
          <a href="plantas.html">Plantas</a>
          <a href="actividades.html">Actividades</a>
        </header>
        
        <main>
          <h1>Actividades del mes <xsl:value-of select="$mes"/></h1>
          <xsl:apply-templates select="actividad">
            <xsl:sort select="fechaHora" order="descending">
              
            </xsl:sort>
          </xsl:apply-templates>
          
        </main>
        
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>
  
  <!-- templates -->
  <xsl:template match="actividad">

    <xsl:if test="substring(fechaHora,6,2) = $mes">
      <article class="actividades">
        <h4><xsl:value-of select="titulo"/></h4>
        <h2>Fecha: <xsl:value-of select="substring(fechaHora,1,10)"/> </h2>
        <h2>Hora: <xsl:value-of select="substring(fechaHora,12,5)"/></h2>
        <h2>Lugar: <xsl:value-of select="@sala"/></h2>
        <ul>
        <xsl:apply-templates select="responsables/responsable"/>
        </ul>
      </article>
    </xsl:if>
  </xsl:template>
  
  <xsl:template match="responsable">
    <li><xsl:value-of select="nomresponsable"/> - <xsl:value-of select="email"/></li>

  </xsl:template>

  

</xsl:stylesheet>