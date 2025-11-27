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

  <xsl:template match="core:constructor[@c:identifier='g_variant_new_strv' or
                                       @c:identifier='g_variant_new_objv' or
                                       @c:identifier='g_variant_new_bytestring_array']/core:parameters/core:parameter[@name='strv']/core:array/core:type">
    <!-- These take a length argument, but if it is -1 the array must be
         NULL-terminated, so the elements need to be nullable to allow a NULL
         terminator. -->
    <xsl:copy>
      <xsl:attribute name="nullable">1</xsl:attribute>

      <xsl:apply-templates select="@* | node()" />
    </xsl:copy>
  </xsl:template>

  <xsl:template match="core:record[@c:type='GVariant']/@glib:get-type">
    <!-- https://github.com/ianprime0509/zig-gobject/issues/123 -->
  </xsl:template>

  <xsl:template match="core:method[@c:identifier='g_main_context_pusher_new'] |
                       core:function[@c:identifier='g_main_context_pusher_free']">
    <!-- https://github.com/ianprime0509/zig-gobject/issues/125 -->
  </xsl:template>
</xsl:stylesheet>
