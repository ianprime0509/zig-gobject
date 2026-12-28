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

  <!-- g-ir-scanner derives nullability only from annotations ((nullable),
       (allow-none), (not nullable)), never from the documentation text, so
       many APIs that document a %NULL return or argument are missing the
       annotation in the GIR. The phrasings below are the usual gtk-doc ways of
       documenting such values, so apply them ourselves when the GIR does not
       already say otherwise. See the scanner's nullability handling and the
       annotation reference:
       https://gitlab.gnome.org/GNOME/gobject-introspection/-/blob/43ae0b53c23b39b0a700b66a9640c1180b10de00/giscanner/maintransformer.py#L742-787
       https://gitlab.gnome.org/GNOME/gobject-introspection/-/blob/43ae0b53c23b39b0a700b66a9640c1180b10de00/docs/website/annotations/giannotations.rst#L234-257 -->
  <xsl:template match="core:return-value[not(@nullable) and not(@allow-none) and
                                       (core:doc[contains(text(),'or %NULL')] or
                                        core:doc[contains(text(),'or NULL')] or
                                        core:doc[contains(text(),'%NULL on')])] |
                       core:parameter[not(@nullable) and not(@allow-none) and
                                      (core:doc[contains(text(),'or %NULL')] or
                                       core:doc[contains(text(),'or NULL')] or
                                       core:doc[contains(text(),'NULL to')])]">
    <xsl:copy>
      <xsl:attribute name="nullable">1</xsl:attribute>

      <xsl:copy-of select="@* | node()" />
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
