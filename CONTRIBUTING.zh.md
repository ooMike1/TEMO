# 参与贡献 · 可验证伦理学

[English](CONTRIBUTING.md) · [Español](CONTRIBUTING.es.md) · [Català](CONTRIBUTING.ca.md) · **中文** · [Français](CONTRIBUTING.fr.md) · [Deutsch](CONTRIBUTING.de.md) · [日本語](CONTRIBUTING.ja.md)

本仓库是一项公开的、经机器验证的哲学研究：每一条前提都公开展示，结论由 Lean 4 和有限的 Python 模型检验。欢迎任何人参与协作。本文档定义协作者应遵循的流程；维护者（[ooMike1](https://github.com/ooMike1)）在每项变更进入 `main` 之前进行审查。

## 欢迎哪些贡献

1. **异议与反例。** 具体的批评，指出其所反驳的确切前提，并在可能时给出一个满足保留前提、证伪结论的反例。
2. **新研究。** 关于新版本的提案。先在 issue 中提出提案；在形式化任何内容之前先讨论前提。
3. **更正。** 笔误、失效链接、引文错误、编译错误和翻译修正。这些可以直接通过 pull request 提交。
4. **翻译。** [README](README.zh.md)、[SYNTHESIS](SYNTHESIS.zh.md) 与 [STATE](STATE.zh.md) 文件的七种语言。新的研究内容先以英文撰写；翻译随后进行。[README](README.md) 另有葡萄牙语、俄语、印地语、印度尼西亚语、阿拉伯语、斯瓦希里语、豪萨语和阿姆哈拉语版本，[伦理与宗教](RELIGION.zh.md)页面则有全部十五种语言；特别欢迎母语者审校。
5. **工具与验证。** 脚本、CI、有限模型，以及任何使检验更易运行的内容。

## 基本规则

研究的方法也是协作的方法：

- **对每个陈述分类**：定义、描述性假设、规范性前提、定理、反例、有限检验或开放猜想。区分定义性结果与实质性结果。
- **用检验和反例检验主张**，而不是不惜一切代价强行证明：查明一个主张在什么条件下成立，在何处失效。
- **反例必须满足保留的前提并证伪结论。** 说明它保留哪些前提、放弃哪些前提。
- **通过放弃前提并构造反例来寻找冗余前提。** 不要默默改变含义。
- **N1–N5 是明确的规范性提案，而非已证的真理。** 实质性哲学变更须先与维护者讨论；当两种读法无法裁定时，两者都作为备选假设保留。
- **批评观点，不批评人。** 朴素的学术语域，短句。

## 开始之前

- 阅读 [README](README.zh.md)、[SYNTHESIS](SYNTHESIS.zh.md) 和[版本历史](versiones/README.md)，以及最新发布及其审计。
- 任何实质性变更（异议、反例、新研究）先开 issue。小的更正可以直接提交 pull request。
- 每个分支和每个 pull request 只处理一个主题。

## 环境与验证

- **Lean：** 4.19.0，通过 [elan](https://lean-lang.org/install/manual/) 安装，版本固定在 [`lean-toolchain`](lean-toolchain)；Mathlib 固定在 `lake-manifest.json`。只导入所需内容。
- **Python：** 仅标准库。穷举枚举是独立检验；它们不能替代编译器。
- **验证关卡。** 一项贡献在 `lake build` 无错误完成、每个根文件通过 `lake env lean lean/Estudio_vX.lean`、所有 `python3 versiones/pruebas_v*.py` 以退出码 0 结束、且 [`./verificar.sh`](verificar.sh) 通过时才算就绪。
- **日志。** 验证日志记录实际运行的命令、工具版本和退出码。绝不伪造数字或运行记录。

## 形式内容的硬性规则

- 禁用：`sorry`、`admit`、`axiom`、`native_decide`、`implemented_by`、`unsafe`，以及使结论平凡化的重定义。
- 将标准逻辑公理（`propext`、`Classical.choice`、`Quot.sound`）与哲学前提分开。
- 每个新定理在根文件中附有 `#print axioms`。
- 逐字引文须对照原始来源核查。

## 贡献如何进入仓库

1. **小更正**（笔误、链接、现有文本的翻译）：直接开 pull request。
2. **异议、反例、有限检验：** 用模板开 issue；若异议被接受，提交带有 Lean 证明或 Python 检验的 pull request。
3. **新研究与发布：** 开提案 issue；讨论前提与预期结果；然后遵循发布清单。
4. 维护者在每项变更进入 `main` 之前审查。

## 发布清单（v0.59 及之后）

每个发布保持独立并保留先前的版本。一个发布包含：

- [ ] `lean/Estudio_vX/` 模块与根文件 `lean/Estudio_vX.lean`，每个新定理附 `#print axioms`；库在 [`lakefile.toml`](lakefile.toml) 中登记（`defaultTargets` 与 `[[lean_lib]]`）。
- [ ] 在 `versiones/` 中：研究（`study_vX.md`，新发布用英文）、审计（`audit_vX.md`）、Python 检验（`pruebas_vX.py`）和验证日志（`results_vX.txt`）。
- [ ] 更新的 [`versiones/README.md`](versiones/README.md)、七个 README 和七个 SYNTHESIS 文件；当发布改变关于国家的回答时更新七个 STATE 文件；当发布增加主要结果时更新 [`lean/Estudio.lean`](lean/Estudio.lean)。
- [ ] 审计盘点公理，并包含表格“结果与类别 · 前提或表示选择 · 放弃或改变一个条件表明什么”。
- [ ] 仅当上述所有验证关卡通过时才就绪。

除审计中宣布的更正外，不要编辑已发布的文件。

## 写作风格

- 朴素的学术语域，短句。每个结果链接到其 Lean 文件。
- 英文是仓库及新内容的基础语言；历史版本 v0.4–v0.54 以西班牙文保存。
- 保留研究已确立的哲学语境（意识、意志、善、正义、N1–N5）；见 [README](README.zh.md)。

## 许可

- 代码（Lean、Python、脚本）：[Apache 2.0](LICENSE)。文本：[CC BY 4.0](LICENSE-CC-BY-4.0.txt)。
- 贡献即表示你同意你的贡献按相同条款授权。

## 行为准则

尊重他人，假定善意。异议是本仓库的方法：当它具体时——确切的前提、确切的反例、确切的引文——就受到欢迎。
