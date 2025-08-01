package MainWindow;

sub MainWindow
{
my $string = '
<?xml version="1.0"?>
<interface>
  <requires lib="gtk+" version="2.16"/>
  <!-- interface-naming-policy project-wide -->
  <object class="GtkWindow" id="MainWindow">
    <property name="title" translatable="yes">MainWindow</property>
    <property name="role">Main</property>
    <property name="startup_id">0</property>
    <property name="window_position">center-always</property>
    <property name="default_width">1280</property>
    <property name="default_height">720</property>
    <property name="destroy_with_parent">True</property>
    <signal name="destroy" handler="MainWindow_destroy"/>
    <child>
      <object class="GtkFrame" id="Frame0">
        <property name="visible">True</property>
        <property name="label_xalign">0.5</property>
        <property name="shadow_type">in</property>
        <child>
          <object class="GtkAlignment" id="alignment1">
            <property name="visible">True</property>
            <property name="left_padding">12</property>
            <child>
              <object class="GtkNotebook" id="notebook1">
                <property name="visible">True</property>
                <property name="can_focus">True</property>
                <child>
                  <object class="GtkVBox" id="Page1">
                    <property name="visible">True</property>
                    <property name="orientation">vertical</property>
                    <child>
                      <object class="GtkMenuBar" id="Page1FileMenuBar">
                        <property name="visible">True</property>
                        <child>
                          <object class="GtkMenuItem" id="menuitem1">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">_File</property>
                            <property name="use_underline">True</property>
                            <child type="submenu">
                              <object class="GtkMenu" id="menu1">
                                <property name="visible">True</property>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem1">
                                    <property name="label">gtk-new</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                    <signal name="activate" handler="FileOpenSave"/>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem2">
                                    <property name="label">gtk-open</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                    <signal name="activate" handler="FileOpenSave"/>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem3">
                                    <property name="label">gtk-save</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                    <signal name="activate" handler="FileOpenSave"/>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem4">
                                    <property name="label">gtk-save-as</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                    <signal name="activate" handler="FileOpenSave"/>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkSeparatorMenuItem" id="separatormenuitem1">
                                    <property name="visible">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem5">
                                    <property name="label">gtk-quit</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                    <signal name="activate" handler="MainWindow_destroy"/>
                                  </object>
                                </child>
                              </object>
                            </child>
                          </object>
                        </child>
                        <child>
                          <object class="GtkMenuItem" id="menuitem4">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">_Help</property>
                            <property name="use_underline">True</property>
                            <child type="submenu">
                              <object class="GtkMenu" id="menu3">
                                <property name="visible">True</property>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem10">
                                    <property name="label">gtk-about</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                    <signal name="activate" handler="HelpAbout"/>
                                  </object>
                                </child>
                              </object>
                            </child>
                          </object>
                        </child>
                      </object>
                      <packing>
                        <property name="expand">False</property>
                        <property name="position">0</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkAspectFrame" id="aspectframe1">
                        <property name="width_request">800</property>
                        <property name="height_request">600</property>
                        <property name="visible">True</property>
                        <property name="label_xalign">0</property>
                        <property name="shadow_type">none</property>
                        <child>
                          <object class="GtkViewport" id="viewport1">
                            <property name="visible">True</property>
                            <property name="resize_mode">queue</property>
                            <child>
                              <object class="GtkImage" id="image2">
                                <property name="visible">True</property>
                                <property name="xpad">10</property>
                                <property name="ypad">10</property>
                                <property name="stock">gtk-missing-image</property>
                              </object>
                            </child>
                          </object>
                        </child>
                      </object>
                      <packing>
                        <property name="position">1</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkTable" id="table1">
                        <property name="visible">True</property>
                        <property name="n_columns">8</property>
                        <child>
                          <object class="GtkImage" id="image1">
                            <property name="visible">True</property>
                            <property name="stock">gtk-missing-image</property>
                          </object>
                        </child>
                        <child>
                          <object class="GtkLabel" id="label5">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">label</property>
                          </object>
                          <packing>
                            <property name="left_attach">1</property>
                            <property name="right_attach">2</property>
                          </packing>
                        </child>
                        <child>
                          <object class="GtkButton" id="button1">
                            <property name="label" translatable="yes">button</property>
                            <property name="visible">True</property>
                            <property name="can_focus">True</property>
                            <property name="receives_default">True</property>
                          </object>
                          <packing>
                            <property name="left_attach">2</property>
                            <property name="right_attach">3</property>
                            <property name="x_options">GTK_FILL</property>
                          </packing>
                        </child>
                        <child>
                          <object class="GtkLabel" id="label6">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">label</property>
                          </object>
                          <packing>
                            <property name="left_attach">3</property>
                            <property name="right_attach">4</property>
                          </packing>
                        </child>
                        <child>
                          <object class="GtkToggleButton" id="togglebutton1">
                            <property name="label" translatable="yes">togglebutton</property>
                            <property name="visible">True</property>
                            <property name="can_focus">True</property>
                            <property name="receives_default">True</property>
                          </object>
                          <packing>
                            <property name="left_attach">4</property>
                            <property name="right_attach">5</property>
                          </packing>
                        </child>
                        <child>
                          <object class="GtkLabel" id="label7">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">label</property>
                          </object>
                          <packing>
                            <property name="left_attach">5</property>
                            <property name="right_attach">6</property>
                          </packing>
                        </child>
                        <child>
                          <object class="GtkButton" id="button2">
                            <property name="label" translatable="yes">button</property>
                            <property name="visible">True</property>
                            <property name="can_focus">True</property>
                            <property name="receives_default">True</property>
                          </object>
                          <packing>
                            <property name="left_attach">6</property>
                            <property name="right_attach">7</property>
                          </packing>
                        </child>
                        <child>
                          <object class="GtkLabel" id="label8">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">label</property>
                          </object>
                          <packing>
                            <property name="left_attach">7</property>
                            <property name="right_attach">8</property>
                          </packing>
                        </child>
                      </object>
                      <packing>
                        <property name="expand">False</property>
                        <property name="fill">False</property>
                        <property name="padding">10</property>
                        <property name="pack_type">end</property>
                        <property name="position">2</property>
                      </packing>
                    </child>
                  </object>
                </child>
                <child type="tab">
                  <object class="GtkLabel" id="Page1Label">
                    <property name="visible">True</property>
                    <property name="label" translatable="yes">Page 1</property>
                  </object>
                  <packing>
                    <property name="tab_fill">False</property>
                  </packing>
                </child>
                <child>
                  <object class="GtkVBox" id="Page2">
                    <property name="visible">True</property>
                    <property name="orientation">vertical</property>
                    <child>
                      <object class="GtkMenuBar" id="Page2MenuBar">
                        <property name="visible">True</property>
                        <child>
                          <object class="GtkMenuItem" id="menuitem5">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">_File</property>
                            <property name="use_underline">True</property>
                            <child type="submenu">
                              <object class="GtkMenu" id="menu4">
                                <property name="visible">True</property>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem11">
                                    <property name="label">gtk-new</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem12">
                                    <property name="label">gtk-open</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem13">
                                    <property name="label">gtk-save</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem14">
                                    <property name="label">gtk-save-as</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkSeparatorMenuItem" id="separatormenuitem2">
                                    <property name="visible">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem15">
                                    <property name="label">gtk-quit</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                    <signal name="activate" handler="gtk_main_quit"/>
                                  </object>
                                </child>
                              </object>
                            </child>
                          </object>
                        </child>
                        <child>
                          <object class="GtkMenuItem" id="menuitem6">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">_Edit</property>
                            <property name="use_underline">True</property>
                            <child type="submenu">
                              <object class="GtkMenu" id="menu5">
                                <property name="visible">True</property>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem16">
                                    <property name="label">gtk-cut</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem17">
                                    <property name="label">gtk-copy</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem18">
                                    <property name="label">gtk-paste</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem19">
                                    <property name="label">gtk-delete</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                              </object>
                            </child>
                          </object>
                        </child>
                      </object>
                      <packing>
                        <property name="expand">False</property>
                        <property name="position">0</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkTextView" id="textview1">
                        <property name="visible">True</property>
                        <property name="can_focus">True</property>
                      </object>
                      <packing>
                        <property name="position">1</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkImage" id="image3">
                        <property name="visible">True</property>
                        <property name="stock">gtk-directory</property>
                      </object>
                      <packing>
                        <property name="position">2</property>
                      </packing>
                    </child>
                  </object>
                  <packing>
                    <property name="position">1</property>
                  </packing>
                </child>
                <child type="tab">
                  <object class="GtkLabel" id="Page2Label">
                    <property name="visible">True</property>
                    <property name="label" translatable="yes">Page 2</property>
                  </object>
                  <packing>
                    <property name="position">1</property>
                    <property name="tab_fill">False</property>
                  </packing>
                </child>
                <child>
                  <object class="GtkVBox" id="Page3">
                    <property name="visible">True</property>
                    <property name="orientation">vertical</property>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                  </object>
                  <packing>
                    <property name="position">2</property>
                  </packing>
                </child>
                <child type="tab">
                  <object class="GtkLabel" id="Page3Label">
                    <property name="visible">True</property>
                    <property name="label" translatable="yes">Page 3</property>
                  </object>
                  <packing>
                    <property name="position">2</property>
                    <property name="tab_fill">False</property>
                  </packing>
                </child>
              </object>
            </child>
          </object>
        </child>
        <child type="label">
          <object class="GtkLabel" id="Frame0Label">
            <property name="visible">True</property>
            <property name="label" translatable="yes">&lt;b&gt;Frame 0&lt;/b&gt;</property>
            <property name="use_markup">True</property>
          </object>
        </child>
      </object>
    </child>
  </object>
  <object class="GtkListStore" id="liststore1"/>
  <object class="GtkTextBuffer" id="textbuffer1"/>
</interface>
';
}
1;
