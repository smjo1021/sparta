.. index:: fix precice

fix precice command
===================

**Syntax:**


.. code-block:: SPARTA

   fix ID precice group-ID Nevery config participant mesh keyword args ...

* ID is documented in :doc:`fix <fix>` command
* precice = style name of this fix command
* group-ID = group ID for which surface elements to couple
* Nevery = complete one preCICE time window every this many steps
* config = preCICE configuration file (XML)
* participant = name of this SPARTA participant in the config
* mesh = name of the mesh this fix provides to preCICE in the config
* zero or more keyword/args pairs may be appended
* keyword = *write* or *read* or *readmin* or *init* or *initread* or *meshfile* or *dt* or *checkpoint*

  .. parsed-literal::

       *write* args = data source
         data = name of a scalar preCICE data field
         source = c_ID, c_ID[N], f_ID, f_ID[N], s_name, s_name[N] = per-surf quantity sent as that field
       *write* args = data vector source1 source2 (source3)
         data = name of a vector preCICE data field, one source per dimension
       *read* args = data s_name
         data = name of a preCICE data field received from the other participant
         s_name = custom per-surf attribute that receives it (created if it does not exist)
       *readmin* args = s_name value
         abort if any received value of that attribute is below value
       *init* args = s_name value
         initial value of a read attribute before the first exchange
       *initread* arg = yes or no
         yes = read the read-fields right after preCICE initialization (default)
       *meshfile* arg = prefix
         write the registered vertices (preCICE ID, surf ID, coordinates) to prefix.rank
       *dt* arg = window
         window = advance preCICE by the full time window each Nevery steps (only mode)
       *checkpoint* arg = resample
         resample = repeat a window by sampling the next Nevery steps (only mode)

**Examples:**


.. code-block:: SPARTA

   compute 1 surf all all etot press shx shy mflux
   fix 1 ave/surf all 1 250 250 c_1[*] ave one
   fix 2 precice all 250 precice-config.xml SPARTA SPARTA-Mesh write HeatFlux f_1[1] &
         write Pressure f_1[2] write Shear vector f_1[3] f_1[4] write MassFlux f_1[5] &
         read Temperature s_Tw readmin s_Tw 1.0 init s_Tw 300
   surf_collide 1 diffuse s_Tw 1.0
   run 100000000

**Description:**

Couple SPARTA to another simulation code through the `preCICE
<https://precice.org>`_ coupling library.  This fix registers one
preCICE vertex per explicit surface element in the surface group,
located at the element centroid (midpoint of a line in 2d, centroid of
a triangle in 3d), and then once every *Nevery* timesteps sends the
specified per-surf quantities to preCICE, completes one preCICE time
window, and stores the received per-surf quantities in custom per-surf
attributes.  Which other code is coupled, how data is mapped between
the two meshes, the coupling scheme (explicit or implicit, serial or
parallel), and the communication method are all defined in the preCICE
configuration file, not in SPARTA.  When the configuration's coupling
scheme ends, this fix finalizes preCICE and stops the current run, so
the *run* command is normally given a large step count.

The *write* keyword sends a per-surf quantity as a preCICE data field.
The source can be a per-surf vector or array column produced by a
compute (c\_ID), a fix (f\_ID), or a custom per-surf attribute
(s\_name), exactly as for the :doc:`fix surf/temp <fix_surf_temp>`
command.  For a compute the tally is collated when the fix runs; for a
fix (typically :doc:`fix ave/surf <fix_ave_surf>`) its output frequency
must divide *Nevery* and the fix must be defined before this fix so
that it has run within the step.  The *vector* form takes one source
per dimension (2 in 2d, 3 in 3d) and sends a preCICE vector field.  The
number of sources must equal the data dimension in the configuration.

The *read* keyword stores a received preCICE data field in a custom
per-surf attribute, which is created by this fix if it does not exist
(a scalar field as a per-surf vector, a vector field as a per-surf
array with one column per component; an existing array may have more
columns, e.g. a 3-column vstream array receiving a 2d velocity).  The
attribute can then be used by any command that accepts custom per-surf
data, e.g. :doc:`surf_collide diffuse <surf_collide>` with an s\_name
temperature, or :doc:`fix emit/surf <fix_emit_surf>` with its *custom*
keyword.  Received values are applied from the next timestep on, the
same way the :doc:`fix custom <fix_custom>` file path applies them.
The *readmin* keyword aborts the run if a received value is below a
threshold (e.g. a non-positive temperature).

The *init* keyword sets the initial value of a read attribute on the
first run.  With *initread* = yes (the default) the read attributes are
also read from preCICE right after initialization; if SPARTA is the
first participant of a serial coupling scheme this only returns
meaningful values when the other participant initializes that data
(exchange initialize="true"), otherwise use *initread* = no or *init*.

For implicit coupling schemes preCICE may ask to repeat a time window.
This fix does not roll particles back: a repeated window is simply the
next *Nevery* timesteps sampled with the newly received values
(*checkpoint* = resample).  The DSMC sampling noise therefore sets a
floor for the convergence measure of an implicit scheme; the relative
convergence tolerance must be chosen above that floor (it scales as
1/sqrt(*Nevery*)), and *max-iterations* should be set.  See the
examples/precice directory and its README for a worked example that
reproduces :doc:`fix surf/temp <fix_surf_temp>` through an external
partner, explicitly and implicitly.

The *meshfile* keyword writes the registered vertices per rank for
checking.  This fix verifies at every exchange that the surf elements
behind its vertices are unchanged and aborts otherwise.


----------


**Restart, output info:**

No information about this fix is written to :doc:`binary restart files
<restart>`; custom per-surf attributes created by it are.  This fix
computes a global scalar and a global vector of length 4 which can be
accessed by various output commands.  The scalar is 1 while the
coupling is ongoing and 0 after it ended.  The vector holds the same
flag, the number of completed time windows, the iteration count within
the current window, and the total number of windows (including
repeated ones) run so far.


----------


**Restrictions:**

This fix is part of the PRECICE package.  It is only enabled if SPARTA
was built with that package and linked against preCICE version 3 or
later.  See the `Making SPARTA <Section_start.html#start_3>`_ section
for more info.  Explicit surfaces only; the surface group must contain
at least one element.  The mesh dimension in the preCICE configuration
must equal the simulation dimension.  SPARTA's own timestep is not sent
to preCICE: one call every *Nevery* steps advances preCICE by the full
time window defined in the configuration (quasi-steady coupling).

**Related commands:**

:doc:`fix surf/temp <fix_surf_temp>`, :doc:`fix custom <fix_custom>`,
:doc:`surf_collide <surf_collide>`, :doc:`fix emit/surf <fix_emit_surf>`

**Default:**

The keyword defaults are initread = yes, dt = window, checkpoint = resample.


.. _sws: https://sparta.github.io
.. _sd: Manual.html
.. _sc: Section_commands.html
