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

  <xsl:template match="core:function[@c:identifier='gtk_ordering_from_cmpfunc']">
    <!-- https://github.com/ianprime0509/zig-gobject/issues/120 -->
  </xsl:template>

  <!-- The out parameters of get_preedit_string may each be NULL. -->
  <xsl:template match="core:class[@name='IMContext']/core:method[@name='get_preedit_string']/core:parameters/core:parameter |
                       core:class[@name='IMContext']/core:virtual-method[@name='get_preedit_string']/core:parameters/core:parameter |
                       core:record[@name='IMContextClass']/core:field[@name='get_preedit_string']/core:callback/core:parameters/core:parameter[@name!='context']">
    <xsl:copy>
      <xsl:attribute name="optional">1</xsl:attribute>
      <xsl:apply-templates select="@* | node()" />
    </xsl:copy>
  </xsl:template>
      
  <xsl:template match="core:method[@c:identifier='gtk_application_set_accels_for_action']/core:parameters/core:parameter[@name='accels']/core:array[not(@zero-terminated)]">
    <xsl:copy>
      <xsl:attribute name="zero-terminated">1</xsl:attribute>
      <xsl:apply-templates select="@* | node()" />
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
