# Necklace Customizer Workflow

The necklace customizer is organized as a linear, five-step workflow. It uses
gallery selections for visual materials and explicit strand controls for pearl
construction.

## 1. Choose a ribbon

Browse the ribbon choices in the **Ribbon** section. Use the circular color
filters to narrow the gallery by color, or choose **All** to restore every
option.

Each card shows a visible ribbon swatch and name. Selecting a card applies that
ribbon immediately. In the necklace preview, two 100 mm long, 10 mm thick
ribbon ends rise from the anchor tops through smooth, rounded turns, then lie
horizontally inward in overlapping layers.

## 2. Choose an end band

In **End band**, browse the available bands and filter them by color. Selecting
a card applies the band to the necklace configuration.

## 3. Choose an end pearl

In **End pearl**, choose the color used for the 2 mm pearls on each strand.
Each end has ten pearls spanning 20 mm, separate from the reusable bead
sequence. Pattern pearls are 5 mm and are centered on the sag: the sequence
repeats outward to the right, and the left side mirrors it.

## 4. Set the default pearl

The **Pearls** section sets the default color used by strand `+` actions.

Select a circular pearl swatch to change the default. The selected name is
shown beside the palette so the result is explicit.

This default supports rapid repetition:

1. Select one pearl color.
2. Press `+` in a strand as many times as needed.
3. Change the default and add more of another color.

## 5. Configure strands

The **Strands** section manages necklace measurements and bead sequences.

- Use the compact end-length stepper for the necklace end length.
- The starting design has eight strands from 450 mm to 660 mm in 30 mm
  increments, each with a repeating red-white-red pearl sequence. These are
  editable defaults, not fixed count or spacing rules.
- Use `+ Add strand` to add up to 12 strands. A new strand defaults to 30 mm
  longer than the current longest strand; its length and pearl sequence remain
  editable. Remove strands with the strand remove action.
- The live preview draws each strand as an arc between two level
  rectangular anchors whose width grows with the number of strands. Its
  circular arc is calculated from the strand's full-length measurement in
  millimeters. Strands attach at snug, separate, mirrored points along the
  anchors' bottom edges, spaced 2 mm apart, and the drawing updates with the
  strand settings.
- End pearls reach the strand endpoints at the anchor points with no gap.
- Strand length must be at least 40 mm to fit the 20 mm end pearl sections on
  both ends.
- Press `+` inside a pearl sequence to add one bead of the currently selected
  default pearl.
- Press a bead to open its color popover.
- Choose a color in the popover to change only that bead.
- Use the circular clear action to remove every bead from a strand.

The popover is a local editing window anchored near the selected bead. It
closes when a replacement is chosen, when `Escape` is pressed, when the close
button is used, or when the user clicks outside it.

## Sharing

The **Share this design** panel provides:

- **Copy share link**, which includes the complete design in the URL.
- **Copy code**, which copies the encoded design specification.

If clipboard access is unavailable or denied, the UI reveals the share code so
it can be selected and copied manually.

## Accessibility and interaction rules

- Circle-only controls use visible selected states and accessible names.
- Every control is keyboard reachable.
- The pearl popover supports Tab, arrow keys, Home, End, and Escape.
- Filters and catalogs retain clear selected states.
- Related choices are grouped in numbered sections.
- Large text, native form controls, hover-only actions, and disruptive overlays
  are avoided for primary customization actions.
