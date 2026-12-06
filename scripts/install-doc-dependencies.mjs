import { spawnSync } from "node:child_process";

const tools = [
    { command: "pandoc", args: ["--version"], package: "pandoc" },
    { command: "plantuml", args: ["-version"], package: "plantuml" },
    { command: "dot", args: ["-V"], package: "graphviz" },
    { command: "xelatex", args: ["--version"], package: "xelatex" },
];

function run(command, args) {
    const result = spawnSync(command, args, { stdio: "inherit" });
    if (result.error) {
        throw new Error(`${command} could not be started: ${result.error.message}`);
    }
    if (result.status !== 0) {
        throw new Error(`${command} failed with exit code ${result.status}.`);
    }
}

function isAvailable({ command, args }) {
    const result = spawnSync(command, args, { stdio: "ignore" });
    return !result.error && result.status === 0;
}

function commandExists(command, args) {
    const result = spawnSync(command, args, { stdio: "ignore" });
    return !result.error && result.status === 0;
}

const missing = tools.filter((tool) => !isAvailable(tool));
if (missing.length === 0) {
    process.stdout.write("PDF export dependencies are already installed.\n");
} else if (process.platform === "linux") {
    const managers = [
        {
            command: "apt-get",
            checkArgs: ["--version"],
            installArgs: ["install", "-y"],
            packages: { pandoc: "pandoc", plantuml: "plantuml", graphviz: "graphviz", xelatex: "texlive-xetex" },
        },
        {
            command: "dnf",
            checkArgs: ["--version"],
            installArgs: ["install", "-y"],
            packages: { pandoc: "pandoc", plantuml: "plantuml", graphviz: "graphviz", xelatex: "texlive-xetex" },
        },
        {
            command: "pacman",
            checkArgs: ["--version"],
            installArgs: ["-S", "--needed", "--noconfirm"],
            packages: { pandoc: "pandoc-cli", plantuml: "plantuml", graphviz: "graphviz", xelatex: "texlive-bin" },
        },
    ];
    const manager = managers.find(({ command, checkArgs }) => commandExists(command, checkArgs));

    if (!manager) {
        process.stdout.write("No supported Linux package manager found; install the missing PDF tools manually.\n");
    } else {
        const packages = [...new Set(missing.map(({ package: packageName }) => manager.packages[packageName]))];
        const privilege = process.getuid?.() === 0 ? [] : ["sudo"];
        const command = privilege.length > 0 ? privilege[0] : manager.command;
        const args = [...(privilege.length > 0 ? [manager.command] : []), ...manager.installArgs, ...packages];
        run(command, args);
    }
} else if (process.platform === "darwin" && commandExists("brew", ["--version"])) {
    const formulae = missing.filter(({ package: packageName }) => packageName !== "xelatex").map(({ package: packageName }) => packageName);
    if (formulae.length > 0) {
        run("brew", ["install", ...formulae]);
    }
    if (missing.some(({ package: packageName }) => packageName === "xelatex")) {
        run("brew", ["install", "--cask", "mactex-no-gui"]);
    }
} else if (process.platform === "win32" && commandExists("choco", ["--version"])) {
    const packages = missing.map(({ package: packageName }) => packageName === "xelatex" ? "miktex" : packageName);
    run("choco", ["install", "-y", ...new Set(packages)]);
} else {
    process.stdout.write(
        "No supported package manager found; install Pandoc, PlantUML, Graphviz, and XeLaTeX manually.\n",
    );
}