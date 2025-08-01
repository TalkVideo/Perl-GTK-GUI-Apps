package MainWindow;

sub MainWindow
{
my $string = '
<?xml version="1.0"?>
<interface>
  <requires lib="gtk+" version="2.16"/>
  <!-- interface-naming-policy project-wide -->
  <object class="GtkWindow" id="MainWindow">
    <property name="visible">True</property>
    <property name="can_focus">True</property>
    <property name="has_focus">True</property>
    <property name="is_focus">True</property>
    <property name="can_default">True</property>
    <property name="has_default">True</property>
    <property name="receives_default">True</property>
    <property name="events">GDK_EXPOSURE_MASK | GDK_POINTER_MOTION_MASK | GDK_POINTER_MOTION_HINT_MASK | GDK_BUTTON_MOTION_MASK | GDK_BUTTON1_MOTION_MASK | GDK_BUTTON2_MOTION_MASK | GDK_BUTTON3_MOTION_MASK | GDK_BUTTON_PRESS_MASK | GDK_BUTTON_RELEASE_MASK | GDK_KEY_PRESS_MASK | GDK_KEY_RELEASE_MASK | GDK_ENTER_NOTIFY_MASK | GDK_LEAVE_NOTIFY_MASK | GDK_FOCUS_CHANGE_MASK | GDK_STRUCTURE_MASK | GDK_PROPERTY_CHANGE_MASK | GDK_VISIBILITY_NOTIFY_MASK | GDK_PROXIMITY_IN_MASK | GDK_PROXIMITY_OUT_MASK | GDK_SUBSTRUCTURE_MASK | GDK_SCROLL_MASK</property>
    <property name="extension_events">all</property>
    <property name="has_tooltip">True</property>
    <property name="modal">True</property>
    <property name="window_position">center-on-parent</property>
    <property name="default_width">1280</property>
    <property name="default_height">720</property>
    <property name="destroy_with_parent">True</property>
    <property name="gravity">center</property>
    <signal name="destroy" handler="MainWindow_destroy"/>
    <child>
      <object class="GtkVBox" id="VBox0">
        <property name="visible">True</property>
        <property name="orientation">vertical</property>
        <property name="spacing">10</property>
        <child>
          <object class="GtkFrame" id="frame1">
            <property name="visible">True</property>
            <property name="label_xalign">0</property>
            <property name="shadow_type">none</property>
            <child>
              <object class="GtkAlignment" id="alignment1">
                <property name="visible">True</property>
                <property name="left_padding">12</property>
                <child>
                  <object class="GtkTable" id="table1">
                    <property name="visible">True</property>
                    <property name="n_rows">3</property>
                    <property name="n_columns">5</property>
                    <child>
                      <object class="GtkMenuBar" id="menubar1">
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
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem2">
                                    <property name="label">gtk-open</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem3">
                                    <property name="label">gtk-save</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem4">
                                    <property name="label">gtk-save-as</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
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
                          <object class="GtkMenuItem" id="menuitem2">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">_Edit</property>
                            <property name="use_underline">True</property>
                            <child type="submenu">
                              <object class="GtkMenu" id="menu2">
                                <property name="visible">True</property>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem6">
                                    <property name="label">gtk-cut</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem7">
                                    <property name="label">gtk-copy</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem8">
                                    <property name="label">gtk-paste</property>
                                    <property name="visible">True</property>
                                    <property name="use_underline">True</property>
                                    <property name="use_stock">True</property>
                                  </object>
                                </child>
                                <child>
                                  <object class="GtkImageMenuItem" id="imagemenuitem9">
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
                        <child>
                          <object class="GtkMenuItem" id="menuitem3">
                            <property name="visible">True</property>
                            <property name="label" translatable="yes">_View</property>
                            <property name="use_underline">True</property>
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
                                  </object>
                                </child>
                              </object>
                            </child>
                          </object>
                        </child>
                      </object>
                      <packing>
                        <property name="left_attach">2</property>
                        <property name="right_attach">3</property>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
                      </packing>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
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
                </child>
              </object>
            </child>
            <child type="label">
              <object class="GtkLabel" id="label1">
                <property name="visible">True</property>
                <property name="label" translatable="yes">&lt;b&gt;frame1&lt;/b&gt;</property>
                <property name="use_markup">True</property>
              </object>
            </child>
          </object>
          <packing>
            <property name="expand">False</property>
            <property name="position">0</property>
          </packing>
        </child>
        <child>
          <object class="GtkFrame" id="frame2">
            <property name="visible">True</property>
            <property name="label_xalign">0</property>
            <property name="shadow_type">none</property>
            <child>
              <object class="GtkAlignment" id="alignment2">
                <property name="visible">True</property>
                <property name="left_padding">12</property>
                <child>
                  <object class="GtkNotebook" id="notebook1">
                    <property name="visible">True</property>
                    <property name="can_focus">True</property>
                    <child>
                      <object class="GtkTable" id="table2">
                        <property name="visible">True</property>
                        <property name="n_rows">4</property>
                        <property name="n_columns">3</property>
                        <child>
                          <object class="GtkMenuBar" id="menubar2">
                            <property name="visible">True</property>
                            <property name="border_width">2</property>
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
                            <child>
                              <object class="GtkMenuItem" id="menuitem7">
                                <property name="visible">True</property>
                                <property name="label" translatable="yes">_View</property>
                                <property name="use_underline">True</property>
                              </object>
                            </child>
                            <child>
                              <object class="GtkMenuItem" id="menuitem8">
                                <property name="visible">True</property>
                                <property name="label" translatable="yes">_Help</property>
                                <property name="use_underline">True</property>
                                <child type="submenu">
                                  <object class="GtkMenu" id="menu6">
                                    <property name="visible">True</property>
                                    <child>
                                      <object class="GtkImageMenuItem" id="imagemenuitem20">
                                        <property name="label">gtk-about</property>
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
                            <property name="left_attach">1</property>
                            <property name="right_attach">2</property>
                            <property name="x_options">GTK_SHRINK | GTK_FILL</property>
                            <property name="y_options">GTK_SHRINK</property>
                            <property name="y_padding">3</property>
                          </packing>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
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
                    </child>
                    <child type="tab">
                      <object class="GtkLabel" id="label4">
                        <property name="visible">True</property>
                        <property name="label" translatable="yes">page 1</property>
                      </object>
                      <packing>
                        <property name="tab_fill">False</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkTable" id="table3">
                        <property name="visible">True</property>
                        <property name="n_rows">3</property>
                        <property name="n_columns">3</property>
                        <child>
                          <object class="GtkTextView" id="textview1">
                            <property name="visible">True</property>
                            <property name="can_focus">True</property>
                          </object>
                          <packing>
                            <property name="left_attach">1</property>
                            <property name="right_attach">2</property>
                            <property name="top_attach">1</property>
                            <property name="bottom_attach">2</property>
                          </packing>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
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
                        <property name="position">1</property>
                      </packing>
                    </child>
                    <child type="tab">
                      <object class="GtkLabel" id="label5">
                        <property name="visible">True</property>
                        <property name="label" translatable="yes">page 2</property>
                      </object>
                      <packing>
                        <property name="position">1</property>
                        <property name="tab_fill">False</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkTable" id="table4">
                        <property name="visible">True</property>
                        <property name="n_rows">3</property>
                        <property name="n_columns">3</property>
                        <child>
                          <object class="GtkImage" id="image3">
                            <property name="visible">True</property>
                            <property name="stock">gtk-missing-image</property>
                          </object>
                          <packing>
                            <property name="left_attach">1</property>
                            <property name="right_attach">2</property>
                            <property name="top_attach">1</property>
                            <property name="bottom_attach">2</property>
                          </packing>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
                        <child>
                          <placeholder/>
                        </child>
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
                      <object class="GtkLabel" id="label6">
                        <property name="visible">True</property>
                        <property name="label" translatable="yes">page 3</property>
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
              <object class="GtkLabel" id="label2">
                <property name="visible">True</property>
                <property name="label" translatable="yes">&lt;b&gt;frame2&lt;/b&gt;</property>
                <property name="use_markup">True</property>
              </object>
            </child>
          </object>
          <packing>
            <property name="position">1</property>
          </packing>
        </child>
        <child>
          <object class="GtkFrame" id="frame3">
            <property name="visible">True</property>
            <property name="label_xalign">0</property>
            <property name="shadow_type">none</property>
            <child>
              <object class="GtkAlignment" id="alignment3">
                <property name="visible">True</property>
                <property name="left_padding">12</property>
                <child>
                  <object class="GtkTable" id="table5">
                    <property name="visible">True</property>
                    <property name="n_rows">3</property>
                    <property name="n_columns">8</property>
                    <child>
                      <object class="GtkImage" id="image1">
                        <property name="visible">True</property>
                        <property name="stock">gtk-missing-image</property>
                      </object>
                      <packing>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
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
                        <property name="left_attach">1</property>
                        <property name="right_attach">2</property>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
                        <property name="x_options">GTK_FILL</property>
                        <property name="y_options">GTK_FILL</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkLabel" id="label7">
                        <property name="visible">True</property>
                        <property name="label" translatable="yes">label</property>
                      </object>
                      <packing>
                        <property name="left_attach">2</property>
                        <property name="right_attach">3</property>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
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
                        <property name="left_attach">3</property>
                        <property name="right_attach">4</property>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
                        <property name="x_options">GTK_FILL</property>
                        <property name="y_options">GTK_FILL</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkLabel" id="label8">
                        <property name="visible">True</property>
                        <property name="label" translatable="yes">label</property>
                      </object>
                      <packing>
                        <property name="left_attach">4</property>
                        <property name="right_attach">5</property>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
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
                        <property name="left_attach">5</property>
                        <property name="right_attach">6</property>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
                        <property name="x_options">GTK_FILL</property>
                        <property name="y_options">GTK_FILL</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkLabel" id="label9">
                        <property name="visible">True</property>
                        <property name="label" translatable="yes">label</property>
                      </object>
                      <packing>
                        <property name="left_attach">6</property>
                        <property name="right_attach">7</property>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
                      </packing>
                    </child>
                    <child>
                      <object class="GtkImage" id="image2">
                        <property name="visible">True</property>
                        <property name="stock">gtk-missing-image</property>
                      </object>
                      <packing>
                        <property name="left_attach">7</property>
                        <property name="right_attach">8</property>
                        <property name="top_attach">1</property>
                        <property name="bottom_attach">2</property>
                      </packing>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
                    <child>
                      <placeholder/>
                    </child>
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
                </child>
              </object>
            </child>
            <child type="label">
              <object class="GtkLabel" id="label3">
                <property name="visible">True</property>
                <property name="label" translatable="yes">&lt;b&gt;frame3&lt;/b&gt;</property>
                <property name="use_markup">True</property>
              </object>
            </child>
          </object>
          <packing>
            <property name="expand">False</property>
            <property name="position">2</property>
          </packing>
        </child>
      </object>
    </child>
  </object>
</interface>
';
}
1;
