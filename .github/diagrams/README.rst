Content diagrams
================

The repository stores Markdown and dispatches site rebuilds. CLI commands are external Git and publisher clients. A dispatch receipt does not prove deployment.

Source boundary: `trigger-sites.yml <../workflows/trigger-sites.yml>`_.

Architecture
------------

.. image:: architecture.png
   :alt: Components and information flow

`SVG <architecture.svg>`__ | `Source <architecture.json>`__

Flowchart
---------

.. image:: flow.png
   :alt: Decisions in a single operation

`SVG <flow.svg>`__ | `Source <flow.mmd>`__

State machine
-------------

.. image:: lifecycle.png
   :alt: Events that change the lifecycle state

`SVG <lifecycle.svg>`__ | `Source <lifecycle.mmd>`__

CLI architecture
----------------

.. image:: cli.png
   :alt: Entry points, clients and outputs

`SVG <cli.svg>`__ | `Source <cli.json>`__

Module map
----------

.. image:: modules.png
   :alt: Selected dependencies and file relationships

`SVG <modules.svg>`__ | `Source <modules.json>`__

Checked statechart
------------------

.. image:: statechart.png
   :alt: One bounded decision with explicit failure paths

`SVG <statechart.svg>`__ | `Source <statechart.mmd>`__

The DispatchPath model only reaches “Dispatch accepted” when the prerequisite (matchesFilter) and the final check both hold. It treats external results as inputs and omits process crashes and concurrent writers. TLC checks this abstraction. Run the code tests separately.

`Model <DispatchPath.tla>`__ | `Config <DispatchPath.cfg>`__ | `View <DispatchPath.mjs>`__ | `TLC report <verification.txt>`__
