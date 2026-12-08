import { mkdir, readFile, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { spawnSync } from "node:child_process";

const root = fileURLToPath(new URL("../", import.meta.url));
const docsDirectory = path.join(root, "docs");
const sourcePath = path.join(docsDirectory, "documentation.typ");
const generatedDirectory = path.join(docsDirectory, ".generated");
const outputPath = path.join(docsDirectory, "documentation.pdf");
const sourceDiagrams = [
    { source: "diagrams/use-case.puml", output: "use-case.svg" },
    { source: "diagrams/architecture.puml", output: "architecture.svg" },
    { source: "diagrams/activity.puml", output: "activity.svg" },
    { source: "diagrams/sequence.puml", output: "sequence.svg" },
];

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
await mkdir(generatedDirectory, { recursive: true });

for (const diagram of sourceDiagrams) {
    const source = await readFile(path.join(docsDirectory, diagram.source), "utf8");
    const rendered = run("plantuml", ["-pipe", "-tsvg"], { input: source });
    await writeFile(path.join(generatedDirectory, diagram.output), rendered.stdout);
}

const renderedModel = run("plantuml", ["-pipe", "-tsvg"], { input: generatedModelDiagram });
await writeFile(path.join(generatedDirectory, "data-model.svg"), renderedModel.stdout);

run("typst", ["compile", sourcePath, outputPath], { cwd: root, stdio: "inherit" });

process.stdout.write(`Created ${path.relative(root, outputPath)}\n`);