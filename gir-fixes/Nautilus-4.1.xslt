<?xml version="1.0"?>
<xsl:stylesheet
    version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:core="http://www.gtk.org/introspection/core/1.0"
    xmlns:c="http://www.gtk.org/introspection/c/1.0"
    xmlns:glib="http://www.gtk.org/introspection/glib/1.0">
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()" />
    </xsl:copy>
  </xsl:template>

  <!-- Nautilus passes a NULL list when nothing is selected. -->
  <xsl:template match="core:interface[@name='MenuProvider']/core:method[@name='get_file_items']/core:parameters/core:parameter[@name='files'] |
                       core:interface[@name='MenuProvider']/core:virtual-method[@name='get_file_items']/core:parameters/core:parameter[@name='files'] |
                       core:record[@name='MenuProviderInterface']/core:field[@name='get_file_items']/core:callback/core:parameters/core:parameter[@name='files']">
    <xsl:copy>
      <xsl:attribute name="nullable">1</xsl:attribute>
      <xsl:apply-templates select="@* | node()" />
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
