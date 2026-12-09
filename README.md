# IAutoTest: LLM-Based Unit Test Generation for Unity

**Version:** 1.0.0

IAutoTest is a multi-agent framework for automated unit test generation, validation, execution, and repair. It is implemented as a Visual Studio Code extension and uses large language models (LLMs) to generate NUnit test classes for C# methods in Unity projects.

This repository contains the IAutoTest implementation, its prompts and configuration files, the experimental data, analysis scripts, and supporting documentation associated with the research study:

**"Does Less Code Context Help? Comparing Cloud and Local LLMs for Unit Test Generation in Unity with the IAutoTest Framework".**

> [!NOTE]
> This project was developed at the **Tecnológico de Costa Rica (TEC)**. The repository is named `UnityTestAI`; the framework is referred to as **IAutoTest**.

## Repository structure

```text
UnityTestAI/
│
├── prompts/
│   └── basePrompt.txt
│
├── src/
│   ├── extension.ts
│   ├── collectInputs.ts
│   ├── webview/
│   │   └── webviewManager.ts
│   ├── llm/
│   │   ├── gemini.ts
│   │   ├── openrouter.ts
│   │   ├── chatgpt.ts
│   │   ├── deepseek.ts
│   │   ├── llamaLocal.ts
│   │   ├── sessionManager.ts
│   │   └── index.ts
│   ├── prompts/
│   │   └── promptBuilder.ts
│   ├── utils/
│   │   ├── codeValidation.ts
│   │   ├── dependencyPromptHandler.ts
│   │   ├── getFilteredAssetsTree.ts
│   │   ├── modelLoader.ts
│   │   └── testSaver.ts
│   └── test/
│       └── extension.test.ts
│
├── ui/
│   ├── index.html
│   ├── scripts/
│   │   ├── main.js
│   │   ├── domUtils.js
│   │   ├── modelMenu.js
│   │   ├── stepper.js
│   │   └── managers/
│   │       ├── chatManager.js
│   │       ├── jsonLoaderManager.js
│   │       ├── resultRendererManager.js
│   │       └── uiManager.js
│   └── styles/
│       ├── base.css
│       ├── main.css
│       ├── components.css
│       ├── actions.css
│       ├── llm.css
│       ├── stepper.css
│       └── animations.css
│
├── assets/
│   └── logo.png
│
├── data/
│   ├── datos.xlsx
│   ├── related_work_comparison.xlsx
│   └── tabla_unidades_experimentales_27_metodos.xlsx
│
├── scriptsR/
│   ├── aleatorizados.R
│   └── IAutoTest_Statistical_Analysis.Rmd
│
├── documentation/
│   ├── Primer Informe de Proyectos - UnityTestIA (1).pdf
│   └── Segundo Informe de Proyectos - UnityTestIA.pdf
│
├── renv.lock
├── openrouter.models.json
├── package.json
├── webpack.config.js
├── CHANGELOG.md
└── LICENSE
```

## Main components

### IAutoTest implementation

The extension source code is organized into the following components:

- **`src/`**: Core extension implementation, including the extension entry point, LLM integration (Gemini, OpenRouter, ChatGPT, DeepSeek, and a local model via Ollama), chat session management, prompt construction, code validation, dependency handling, test saving, and initial extension tests.
- **`ui/`**: Webview-based user interface, including model selection, input management, chat and result rendering, and interface styling.
- **`prompts/`**: Base prompt used by the LLMs.
- **`assets/`**: Visual resources used by the extension.
- **`openrouter.models.json`**: Configuration of available OpenRouter models and submodels.
- **`webpack.config.js`**: Build configuration for bundling JavaScript and CSS resources.

### Experimental data

The `data/` directory contains the datasets and supporting materials used in the research study:

- **`datos.xlsx`**: Original experimental dataset containing 162 execution records in a single worksheet. The 142 final records used in the statistical analysis are obtained through the data processing procedures implemented in the R analysis script.
- **`related_work_comparison.xlsx`**: Comparative analysis of related studies on LLM-based unit test generation.
- **`tabla_unidades_experimentales_27_metodos.xlsx`**: Description of the 27 selected methods, including their corresponding projects, classes, method names, and code complexity information.

### Statistical analysis and randomization

The `scriptsR/` directory contains the R scripts used to reproduce the experimental randomization and statistical analyses:

- **`aleatorizados.R`**: Generates the randomized execution order of the experimental conditions. It uses `set.seed(123)` and reproduces the execution order actually followed during the experiment.
- **`IAutoTest_Statistical_Analysis.Rmd`**: R Markdown document containing the data processing and statistical analyses addressing RQ1, RQ2, RQ3, RQ4, and RQ5.

The `renv.lock` file records the R package versions used in the analyses.

### Project documentation

The `documentation/` directory contains the first and second project progress reports, which provide additional information about the development and progress of UnityTestIA.

## Using the IAutoTest extension

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/KevSa180/UnityTestAI.git
   ```
2. Open the folder in Visual Studio Code.
3. Install dependencies and build the extension (this generates `dist/` with `bundle.js` and `bundle.css`):
   ```bash
   npm install && npm run watch
   ```
4. Press `F5` to launch the extension in a new VS Code window.

### Environment variables

Create a `.env` file in the project root with the API keys of the providers you want to use:

```ini
GEMINI_API_KEY=your_gemini_key
OPENROUTER_API_KEY=your_openrouter_key
OPENAI_API_KEY=your_openai_key
DEEPSEEK_API_KEY=your_deepseek_key
```

> [!IMPORTANT]
> The variable names must be written exactly as shown above so that the extension can recognize them. The `.env` file is excluded from version control and must never be committed.

### Local model

The local model is accessed through [Ollama](https://ollama.com/) at `http://localhost:11434`. The default local model is `qwen2.5:14b`; it must be downloaded and running in Ollama before it is selected in the extension.

### Usage

1. Open your Unity project in Visual Studio Code **from the `Assets/` folder** so the extension can access the source code.
2. Open any C# script.
3. Open the Command Palette (`Ctrl+Shift+P` / `Cmd+Shift+P`) and run **`UnityTestIA: Generar Pruebas Unitarias`**.
4. Enter the **class name** and **method name** to be tested.
5. Choose an LLM provider and, if applicable, a submodel.
6. Click the generation button. The generated tests appear in a dedicated panel with syntax highlighting and a copy button.

### Prompt specification

The extension relies on a base prompt that defines how the LLMs should generate Unity unit tests. An excerpt:

```text
You are an expert Software Engineer specialized in testing and quality assurance.
Your task is to generate unit tests using White Box methods.
Objective:
Generate the absolute minimum number of Unity Test Framework (NUnit 3.x)
test methods required to achieve 100% decision coverage...
```

The complete prompt is stored in `prompts/basePrompt.txt`. It can be edited to adjust the coverage strategy, test framework conventions, or constraints; the extension uses the updated prompt on the next run.

## Reproducing the experimental analyses

### Requirements

The statistical analyses were conducted using the following environment:

- **R:** 4.3.2 (2023-10-31 ucrt).
- **RStudio:** 2026.11.0+203, "Montauk Daisy" release.
- **RStudio build:** `187ef1689bea1e8a4724e478a23ad8d390678d0f`.
- **Operating system:** Windows, 64-bit.
- **Quarto:** 1.10.19.

### Steps

1. Clone or download this repository.
2. Install R 4.3.2 and the required R packages (they can be restored from `renv.lock` with `renv::restore()`).
3. Open `scriptsR/IAutoTest_Statistical_Analysis.Rmd` in RStudio.
4. Set the working directory to the repository root.
5. Ensure that `data/datos.xlsx` is available at the path expected by the R Markdown document.
6. Execute the R Markdown document to perform the data processing and reproduce the statistical analyses for RQ1–RQ5.

To reproduce the experimental randomization, run `scriptsR/aleatorizados.R`. The script uses `set.seed(123)` and regenerates the execution order used in the original experiment.

## Experimental scope and availability

The replication materials include the original experimental records, the method selection information, the randomization procedure, and the R scripts used for data processing and statistical analysis.

The repository does not include API keys, credentials, or the source code of the third-party Unity projects used in the experiment. These projects are identified in the experimental records and remain subject to their respective repository availability and licenses.

The repository also does not redistribute the underlying commercial or locally hosted LLMs. Access to commercial models depends on their respective providers, while local model execution requires the corresponding model and deployment environment.

## Changelog

See [`CHANGELOG.md`](CHANGELOG.md) for the version history.

## License

This project is distributed under the MIT License. See the `LICENSE` file for more information.

## Repository

Source code and research materials are available at:

https://github.com/KevSa180/UnityTestAI
