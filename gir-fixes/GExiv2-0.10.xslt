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

  <!-- These are annotated (array zero-terminated=1), but the scanner omits the
       attribute because it is the default for an array with no length. -->
  <xsl:template match="core:method[@c:identifier='gexiv2_metadata_get_exif_tags' or
                                   @c:identifier='gexiv2_metadata_get_iptc_tags' or
                                   @c:identifier='gexiv2_metadata_get_xmp_tags' or
                                   @c:identifier='gexiv2_metadata_get_tag_multiple' or
                                   @c:identifier='gexiv2_metadata_try_get_tag_multiple' or
                                   @c:identifier='gexiv2_metadata_get_preview_properties']/core:return-value/core:array[not(@zero-terminated)] |
                       core:method[@c:identifier='gexiv2_metadata_set_tag_multiple' or
                                   @c:identifier='gexiv2_metadata_try_set_tag_multiple']/core:parameters/core:parameter[@name='values']/core:array[not(@zero-terminated)]">
    <xsl:copy>
      <xsl:attribute name="zero-terminated">1</xsl:attribute>
      <xsl:apply-templates select="@* | node()" />
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
