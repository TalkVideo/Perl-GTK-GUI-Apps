package ListViewWindow2;

sub ListViewWindow2
{
my $string = '
<?xml version="1.0"?>
<interface>
  <requires lib="gtk+" version="2.16"/>
  <!-- interface-naming-policy project-wide -->
      <object class="GtkVBox" id="ListViewWindow2VBox1">
        <property name="visible">True</property>
        <property name="orientation">vertical</property>
        <child>
          <object class="GtkScrolledWindow" id="scrolledwindow1">
            <property name="visible">True</property>
            <property name="can_focus">True</property>
            <property name="hscrollbar_policy">automatic</property>
            <property name="vscrollbar_policy">automatic</property>
            <child>
              <placeholder/>
            </child>
          </object>
          <packing>
            <property name="position">0</property>
          </packing>
        </child>
      </object>
  <object class="GtkListStore" id="liststore1">
    <columns>
      <!-- column-name Column1 -->
      <column type="gint"/>
    </columns>
    <data>
      <row>
        <col id="0">3</col>
      </row>
    </data>
  </object>
</interface>
';
}
1;
