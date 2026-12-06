import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { spawnSync } from "node:child_process";

const root = fileURLToPath(new URL("../", import.meta.url));
const docsDirectory = path.join(root, "docs");
const sourcePath = path.join(docsDirectory, "documentation.md");
const outputPath = path.join(docsDirectory, "documentation.pdf");

function run(command, args, options = {}) {
    const result = spawnSync(command, args, options);
    if (result.error) {
        throw new Error(`${command} could not be started: ${result.error.message}`);
    }
    if (result.status !== 0) {
        const details = result.stderr?.toString().trim();
        throw new Error(`${command} failed${details ? `:\n${details}` : "."}`);
    }
    return result;
}

const source = await readFile(sourcePath, "utf8");
const generatedModelDiagram = run(
    "cargo",
    [
        "run",
        "--quiet",
        "--manifest-path",
        path.join(root, "apps/backend/Cargo.toml"),
        "--bin",
        "generate_model_diagram",
    ],
    { cwd: root, encoding: "utf8" },
).stdout;
const tempDirectory = await mkdtemp(path.join(tmpdir(), "web-work-shop-docs-"));

try {
    const diagrams = [];
    const modelMarker = "<!-- generated-rust-data-model-class-diagram -->";
    let modelDiagramInserted = false;
    const markdown = source
        .replace(/<!-- generated-rust-data-model-class-diagram -->|^```plantuml\s*\r?\n([\s\S]*?)^```\s*$/gm, (block, plantuml) => {
            const diagram = block === modelMarker ? generatedModelDiagram : plantuml;
            if (block === modelMarker) {
                if (modelDiagramInserted) {
                    throw new Error("The generated data-model diagram marker must appear only once.");
                }
                modelDiagramInserted = true;
            }
            diagrams.push(diagram);
            return `![PlantUML diagram ${diagrams.length}](diagram-${diagrams.length}.png)`;
        })
        .replace(/<div\b(?=[^>]*\bpage-break-before:\s*always)[^>]*>\s*<\/div>/gi, "\\newpage");

    if (!modelDiagramInserted) {
        throw new Error("Could not find the generated data-model diagram marker in documentation.md.");
    }

    for (const [index, diagram] of diagrams.entries()) {
        const imageName = `diagram-${index + 1}.png`;
        const rendered = run("plantuml", ["-pipe", "-tpng"], { input: diagram });
        await writeFile(path.join(tempDirectory, imageName), rendered.stdout);
    }

    run(
        "pandoc",
        [
            "--from=markdown+raw_html",
            "--to=pdf",
            "--pdf-engine=xelatex",
            "--toc",
            `--resource-path=${[docsDirectory, tempDirectory].join(path.delimiter)}`,
            `--output=${outputPath}`,
            "-",
        ],
        { cwd: root, input: markdown, encoding: "utf8", stdio: ["pipe", "inherit", "inherit"] },
    );

    process.stdout.write(`Created ${path.relative(root, outputPath)}\n`);
} finally {
    await rm(tempDirectory, { recursive: true, force: true });
}