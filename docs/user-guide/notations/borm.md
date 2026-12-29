# Borm OR Diagram

The **Borm OR Diagram** (Business Object Relation Modeling — Object Relation diagram) models business processes as interacting participants, each moving between states and activities while exchanging communications and data flows.

![Borm OR Diagram Loan Approval example](../images/notation-borm.png)

## Palette and Key Elements

| Palette Tool | Where to Place / Connect | Key Properties |
| --- | --- | --- |
| **Participant** | Canvas | **Type** (`Person`, `System`, `Organization`) and **Name**. |
| **State** | Inside a **Participant** | **Name**, **Initial** (red triangle marker), **Final** (double border), **Submodel**, and simulation conditions. |
| **Activity** | Inside a **Participant** | **Name**, **Submodel**, and simulation conditions (**Input Transition Condition**, **Input Communication Condition**, **Output Condition**). |
| **Transition** | Between a **State** and an **Activity** inside the same **Participant** | Flow order within one participant. |
| **Communication** | Between **Activities** in different **Participants** | Cross-participant interaction. |
| **Data Flow** | Attached to a **Communication** | **Type** (`input`, `output`) and **Name**. |
| **Constraint** | Attached to a **Transition** | Condition label guarding a transition branch. |

## Notation-Specific Tools and Workflows

- **Process Flow layout:** Click **Diagram → Layout → Process Flow** to arrange participants, states, activities, and communications cleanly.
- **Simulation:**
  - Click **Model → Simulation** to animate process execution across participants.
  - Controls include **Play** / **Pause**, **Step all**, **Reset**, **Constraints** (opens the constraint conditions sidebar so you can pick active branches), **Step delay**, and **Animate steps**.
  - Editing the model (or applying changes from the **DSL Editor**) reloads the simulation automatically before stepping; editing after stepping pauses playback and shows a **Reload** banner until you click **Reload** or **Reset**.
- **BormLang DSL Editor:**
  - Click **Model → DSL Editor** to view and edit the current BORM model as text using the BormLang syntax.
  - Edit the textual definition and click **Apply** (or press `Ctrl+S`) to parse the BormLang text, replace the model contents, and rebuild and lay out the diagram; syntax or reference errors highlight the offending line in red and display the reason below the editor without modifying the model.
  - Click **Refresh from Model** to regenerate the DSL text from the current diagram, or use the toolbar actions (**New**, **Save**, **Save as...**, **Open**, **Open Editor**) to work with standalone `.txt` files.

For general canvas controls, waypoints, and exporting diagrams as PNG/SVG/PDF, see [Working with Diagrams](../working-with-diagrams.md) and [Saving and Exporting](../saving-and-exporting.md).

## Built-In Examples

Open an example directly inside OpenPonk, or select **Borm OR Diagram** under **Quick Start** in **OpenPonk Project Browser**:

- [Open Pizza Delivery](openponk://template/OPBormPlugin/Pizza%20Delivery) — Classic customer and pizzeria process with communications and constraints.
- [Open Traveling Card](openponk://template/OPBormPlugin/Traveling%20Card) — Multi-participant public transit card workflow.
- [Open Data Flows](openponk://template/OPBormPlugin/Data%20Flows) — Demonstrates input and output data flows attached to communications.
- [Open Loan Approval](openponk://template/OPBormPlugin/Loan%20Approval) — Applicant and loan officer process with branching constraints and notifications.
