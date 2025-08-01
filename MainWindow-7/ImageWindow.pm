package ImageWindow;

sub ImageWindow
{
my $string = '
<?xml version="1.0"?>
<interface>
  <requires lib="gtk+" version="2.16"/>
  <!-- interface-naming-policy project-wide -->
  <object class="GtkVBox" id="vbox99">
    <property name="visible">True</property>
    <property name="orientation">vertical</property>
    <child>
      <object class="GtkImage" id="image99">
        <property name="visible">True</property>
        <property name="stock">gtk-missing-image</property>
      </object>
      <packing>
        <property name="position">0</property>
      </packing>
    </child>
  </object>
</interface>
';
}
1;
