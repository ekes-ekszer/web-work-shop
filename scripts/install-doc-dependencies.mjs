import { spawnSync } from "node:child_process";

const tools = [
    { command: "plantuml", args: ["-version"], package: "plantuml" },
    { command: "dot", args: ["-V"], package: "graphviz" },
    { command: "typst", args: ["--version"], package: "typst" },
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
            packages: { plantuml: "plantuml", graphviz: "graphviz" },
        },
        {
            command: "dnf",
            checkArgs: ["--version"],
            installArgs: ["install", "-y"],
            packages: { plantuml: "plantuml", graphviz: "graphviz", typst: "typst" },
        },
        {
            command: "pacman",
            checkArgs: ["--version"],
            installArgs: ["-S", "--needed", "--noconfirm"],
            packages: { plantuml: "plantuml", graphviz: "graphviz", typst: "typst" },
        },
    ];
    const manager = managers.find(({ command, checkArgs }) => commandExists(command, checkArgs));

    if (!manager) {
        process.stdout.write("No supported Linux package manager found; install the missing PDF tools manually.\n");
    } else {
        const packages = [...new Set(missing.map(({ package: packageName }) => manager.packages[packageName]).filter(Boolean))];
        if (packages.length > 0) {
            const privilege = process.getuid?.() === 0 ? [] : ["sudo"];
            const command = privilege.length > 0 ? privilege[0] : manager.command;
            const args = [...(privilege.length > 0 ? [manager.command] : []), ...manager.installArgs, ...packages];
            run(command, args);
        }
        if (manager.command === "apt-get" && missing.some(({ package: packageName }) => packageName === "typst")) {
            if (commandExists("snap", ["--version"])) {
                const privilege = process.getuid?.() === 0 ? [] : ["sudo"];
                run(privilege[0] ?? "snap", [...(privilege.length > 0 ? ["snap"] : []), "install", "typst"]);
            } else {
                process.stdout.write("Install Typst with Snap or a release binary to enable PDF export.\n");
            }
        }
    }
} else if (process.platform === "darwin" && commandExists("brew", ["--version"])) {
    const formulae = missing.map(({ package: packageName }) => packageName);
    if (formulae.length > 0) {
        run("brew", ["install", ...formulae]);
    }
} else if (process.platform === "win32") {
    const missingTypst = missing.some(({ package: packageName }) => packageName === "typst");
    const packages = [...new Set(missing.filter(({ package: packageName }) => packageName !== "typst").map(({ package: packageName }) => packageName))];
    if (missingTypst && commandExists("winget", ["--version"])) {
        run("winget", ["install", "--id", "Typst.Typst", "--exact", "--accept-source-agreements", "--accept-package-agreements"]);
    } else if (missingTypst) {
        process.stdout.write("Install Typst with winget or a release binary to enable PDF export.\n");
    }
    if (packages.length > 0 && commandExists("choco", ["--version"])) {
        run("choco", ["install", "-y", ...packages]);
    } else if (packages.length > 0) {
        process.stdout.write("Install PlantUML and Graphviz with Chocolatey or your preferred package manager.\n");
    }
} else {
    process.stdout.write(
        "No supported package manager found; install PlantUML, Graphviz, and Typst manually.\n",
    );
}