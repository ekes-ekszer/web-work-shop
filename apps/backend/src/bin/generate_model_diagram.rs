use std::collections::HashMap;
use std::error::Error;
use std::fmt::Write as _;
use std::fs;

use quote::ToTokens;
use syn::{Fields, GenericArgument, Item, PathArguments, Type};

#[derive(Clone, Copy, PartialEq, Eq)]
enum ModelKind {
    Struct,
    Newtype,
    Enum,
}

fn main() -> Result<(), Box<dyn Error>> {
    let source = fs::read_to_string("apps/backend/src/models/necklace.rs")?;
    let file = syn::parse_file(&source)?;
    print!("{}", render(&file));
    Ok(())
}

fn render(file: &syn::File) -> String {
    let models: HashMap<String, ModelKind> = file
        .items
        .iter()
        .filter_map(|item| match item {
            Item::Struct(item) => {
                let kind = if item.fields.len() == 1 && matches!(&item.fields, Fields::Unnamed(_)) {
                    ModelKind::Newtype
                } else {
                    ModelKind::Struct
                };
                Some((item.ident.to_string(), kind))
            }
            Item::Enum(item) => Some((item.ident.to_string(), ModelKind::Enum)),
            _ => None,
        })
        .collect();

    let mut output =
        String::from("@startuml\nhide methods\nskinparam classAttributeIconSize 0\n\n");

    for item in &file.items {
        match item {
            Item::Struct(item) => {
                writeln!(output, "class {} {{", item.ident).unwrap();
                for (index, field) in item.fields.iter().enumerate() {
                    let name = field
                        .ident
                        .as_ref()
                        .map(ToString::to_string)
                        .unwrap_or_else(|| format!("field_{index}"));
                    writeln!(output, "  {name}: {}", display_type(&field.ty)).unwrap();
                }
                output.push_str("}\n\n");
            }
            Item::Enum(item) => {
                writeln!(output, "enum {} {{", item.ident).unwrap();
                for variant in &item.variants {
                    writeln!(output, "  {}", variant.ident).unwrap();
                }
                output.push_str("}\n\n");
            }
            _ => {}
        }
    }

    for item in &file.items {
        let Item::Struct(item) = item else {
            continue;
        };

        for (index, field) in item.fields.iter().enumerate() {
            let Some((target, is_many)) = relationship_target(&field.ty) else {
                continue;
            };
            let Some(target_kind) = models.get(&target) else {
                continue;
            };
            let field_name = field
                .ident
                .as_ref()
                .map(ToString::to_string)
                .unwrap_or_else(|| format!("field_{index}"));

            if is_many && *target_kind == ModelKind::Struct {
                writeln!(
                    output,
                    "{} \"1\" *-- \"0..*\" {} : {field_name}",
                    item.ident, target
                )
                .unwrap();
            } else if is_many {
                writeln!(
                    output,
                    "{} --> \"0..*\" {} : {field_name}",
                    item.ident, target
                )
                .unwrap();
            } else {
                writeln!(output, "{} --> {} : {field_name}", item.ident, target).unwrap();
            }
        }
    }

    output.push_str("\n@enduml\n");
    output
}

fn display_type(ty: &Type) -> String {
    ty.to_token_stream()
        .to_string()
        .replace(" :: ", "::")
        .replace(" <", "<")
        .replace("< ", "<")
        .replace(" >", ">")
        .replace("> ", ">")
        .replace(" ,", ",")
        .replace(", ", ",")
}

fn relationship_target(ty: &Type) -> Option<(String, bool)> {
    let Type::Path(type_path) = ty else {
        return None;
    };
    let segment = type_path.path.segments.last()?;

    if segment.ident == "Vec" {
        let PathArguments::AngleBracketed(arguments) = &segment.arguments else {
            return None;
        };
        let inner = arguments.args.iter().find_map(|argument| match argument {
            GenericArgument::Type(Type::Path(inner)) => inner.path.segments.last(),
            _ => None,
        })?;
        Some((inner.ident.to_string(), true))
    } else {
        Some((segment.ident.to_string(), false))
    }
}

#[cfg(test)]
mod tests {
    use super::render;

    #[test]
    fn renders_model_fields_variants_and_relationships() {
        let file = syn::parse_file(
            "struct Necklace { rows: Vec<Row>, ribbon: RibbonId } struct Row { pattern: Vec<PearlId> } struct RibbonId(String); struct PearlId(String); enum Color { Red, Blue }",
        )
        .unwrap();

        let diagram = render(&file);

        assert!(diagram.contains("rows: Vec<Row>"));
        assert!(diagram.contains("Red"));
        assert!(diagram.contains("Necklace \"1\" *-- \"0..*\" Row : rows"));
        assert!(diagram.contains("Row --> \"0..*\" PearlId : pattern"));
        assert!(diagram.contains("Necklace --> RibbonId : ribbon"));
    }
}
