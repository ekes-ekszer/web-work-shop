= Software Requirements Specification (SRS)
<software-requirements-specification-srs>
== Ékes Ékszer
<ékes-ékszer>
#strong[Version:] 0.0.1
#strong[Status:] Draft
#strong[Author(s):] Pal Anita, Berkeczi Róbert
#strong[Date:] 2026.10.27

#line(length: 100%)

== 1. Purpose and Product Scope
<purpose-and-product-scope>
Ékes Ékszer is planned as a web application for designing traditional Hungarian
folk-dance necklaces. Buyers should be able to configure a necklace and share
its specification with the artisan who will make it.

This specification separates the intended product from the current
implementation. The repository contains an Astro frontend, Rust data models
with generated TypeScript bindings, and a prototype necklace customizer. The
prototype supports selecting necklace components, editing bead rows, and
sharing designs through a URL; persistence, accounts, and ordering are not
implemented.

=== 1.1 In Scope
<in-scope>
- Configure necklace strands and their bead patterns.
- Preview a design while it is being configured.
- Produce a design specification that can be shared with the artisan.
- Provide a foundation for the artisan to review customer designs.

=== 1.2 Out of Scope for the Current Implementation
<out-of-scope-for-the-current-implementation>
- Customer accounts, authentication, and authorization.
- Online payments, order fulfillment, or inventory management.
- Artisan catalog administration.
- Email delivery, PDF generation, and image export.

== 2. Users and Roles
<users-and-roles>
The current application has no user accounts or role-based access control.

== 3. Functional Requirements
<functional-requirements>
The requirements in this section describe the planned product. The current
prototype implements part of the customizer and design-sharing requirements;
section 5 summarizes the implemented functionality.

=== 3.1 Necklace Design
<necklace-design>
- #strong[FR-3.1.1:] The application shall let the buyer configure the number of necklace strands.
- #strong[FR-3.1.2:] The application shall let the buyer choose beads from a product catalog, including the available types, sizes, materials, and colors.
- #strong[FR-3.1.3:] The application shall let the buyer define the bead sequence for each strand.
- #strong[FR-3.1.4:] The application shall display a visual preview of the current design and update it when the configuration changes.
- #strong[FR-3.1.5:] The application shall let the buyer configure applicable necklace measurements and fastening options.

=== 3.2 Design Specification and Sharing
<design-specification-and-sharing>
- #strong[FR-3.2.1:] The application shall provide a readable summary of a completed design for the artisan.
- #strong[FR-3.2.2:] The application shall let the buyer share a saved design with the artisan.
- #strong[FR-3.2.3:] The design summary shall include enough information to identify the selected beads, their sequence, and quantities.

The storage format, retention period, and sharing mechanism have not yet been
selected. Export formats and email delivery are not required by the current
implementation.

== 4. Non-Functional Requirements
<non-functional-requirements>
- #strong[Maintainability:] The frontend shall remain independently buildable and runnable.
- #strong[Compatibility:] The application shall be usable in current desktop and mobile web browsers when the product UI is implemented.
- #strong[Security:] Any future persistence or sharing feature shall protect customer design data and restrict access to saved designs as appropriate. Authentication and the required access model remain to be specified.
- #strong[Performance and availability targets:] Numerical targets have not yet been established and shall be defined before production deployment.

== 5. Current Implementation and Architecture
<current-implementation-and-architecture>
=== 5.1 Repository Components
<repository-components>
#align(center)[#table(
    columns: 2,
    align: (col, row) => (left, left).at(col),
    inset: 6pt,
    [Component], [Current implementation],
    [Frontend], [Astro 7 application in `apps/frontend`, with the Astro React integration configured.],
    [Necklace customizer],
    [Browser-based prototype for selecting necklace components, editing bead rows, and sharing designs through a URL.],

    [Data storage], [No database or persistent storage is configured.],
    [Local development],
    [The root `justfile` provides commands to run, build, and check the frontend and data-model library.],
  )
]

== 6. User Interface References
<user-interface-references>
- #strong[Figma Board:] #link(
    "https://www.figma.com/design/uZC856mBdonOGqfALBivDy/Untitled?node-id=0-1&p=f&t=L9xWF1Tnb3o1mp65-0",
  )[Ékes Ékszer design]
- #strong[Customizer workflow:] #link("./CUSTOMIZER_WORKFLOW.md")[Necklace customizer user workflow]
- #strong[Planned primary components:]
  - Necklace preview.
  - Strand and bead selection controls.
  - Design summary for the artisan.

The current prototype provides controls for selecting necklace components,
editing bead rows, and sharing designs through a URL. Persistent storage, user
accounts, and the artisan review workflow are not implemented.

== 7. Data and External Dependencies
<data-and-external-dependencies>
The current application has no database, external service, or product-specific
integration. A bead catalog, design persistence, and a sharing mechanism will
be selected when those capabilities are implemented. PDF/image export for
necklace designs and email services are not part of the product scope; the
repository's documentation PDF is generated as a development task.

== 8. Delivery Roadmap
<delivery-roadmap>
- ☒ #strong[Foundation:] Establish the Astro frontend, Rust data models, and root development commands.
- ☐ #strong[Design experience:] Implement strand and bead configuration with a live preview.
- ☐ #strong[Design summary:] Produce an artisan-readable specification.
- ☐ #strong[Persistence and sharing:] Select and implement storage and a way to share saved designs.
- ☐ #strong[Artisan workflow:] Define and implement how artisans access customer specifications.
- ☐ #strong[Production readiness:] Define measurable performance, security, accessibility, and deployment requirements; validate the application against them.
