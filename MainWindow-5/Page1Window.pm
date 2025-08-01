package Page1Window;

sub Page1Window
{
my $string = '<?xml version="1.0"?>
<interface>
  <requires lib="gtk+" version="2.16"/>
  <!-- interface-naming-policy project-wide -->
  <object class="GtkVBox" id="Page1VBox1">
    <property name="visible">True</property>
    <property name="orientation">vertical</property>
    <child>
      <object class="GtkImage" id="Page1Image1">
        <property name="visible">True</property>
        <property name="pixbuf">hqdefault.jpg</property>
      </object>
      <packing>
        <property name="position">0</property>
      </packing>
    </child>
  </object>
</interface>';
}
1;
