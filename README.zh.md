# 道德中的客观与主观 · 可验证伦理学研究（TEMO）

**v0.44** · [Español](README.md) · [Català](README.ca.md) · [English](README.en.md) · **中文** · [Français](README.fr.md) · [Deutsch](README.de.md) · [日本語](README.ja.md)

本项目是一项**可由计算机验证的形式化伦理学研究**：它展示**哪些原则会自相矛盾**、**在选定明确前提后哪些行为能够成立**，以及**道德中的客观与主观之间究竟在哪里分界、又在哪里重叠**。研究按可修订版本推进，每条证明都由计算机在 Lean 4 中核验，每个有限模型都用 Python 逐例检验。*（缩写 TEMO 保留项目原名「客观道德存在论」，即西班牙语 Teoría Existencial de la Moral Objetiva；正文文件沿用「Tratado」以保持路径连续。）*[综合综述](TEMO_Tratado.md)汇总了全部细节，[版本记录](versiones/README.md)保存每一版的完整材料（正文为西班牙语）。

## TEMO 考察什么

研究的起点是有意识的体验：能够感受、不必承受无谓痛苦、自主选择人生方向并保持身心完整。这里不把所有人和所有善压缩成一个单一数字：某件事有利于多数人、某人需要它，或某人知道得更多，单凭这些本身并不赋予任何人支配他人的权利。

在此基础上，研究提出五条可修订的规范（N1 至 N5）：

- 把痛苦与福祉纳入考量；
- 同等情况同等对待，不因姓名或身份享有特权；
- 无独立正当理由时，不得把他人当作工具支配；
- 要求协议自由、知情且不损害无辜第三方；
- 允许有限度地自卫或防卫他人。

这些规则不是被当成既定真理，而是作为接受检验的前提。 [v0.33](versiones/TEMO_Tratado_v33.md) 与 [v0.34](versiones/TEMO_Tratado_v34.md) 区分了哪些内容若否定就会自相矛盾（权威的基本界限），以及哪些内容依然属于明确提出的规范建议。

从整体看——并在 [v0.42](versiones/TEMO_Tratado_v42.md) 中作为一个统一系统共同验证——道德版图分为三个区域：

- **客观区：** 不取决于任何人喜好的内容：逻辑、排除自相矛盾或不可能命令的界限（[v0.33](versiones/TEMO_Tratado_v33.md)、[v0.34](versiones/TEMO_Tratado_v34.md)），以及合作、分权、风险共担、监督权力、区分私人领域与公共职务、或在稀缺性变化时使用价格信号所带来的必然结构性后果（[v0.35](versiones/TEMO_Tratado_v35.md)–[v0.44](versiones/TEMO_Tratado_v44.md)）。
- **重叠区：** 源于主体感受或人类约定，但一旦产生便成为真实事实或现实约束的内容：痛苦与福祉、承诺、信任、因自由接受或制造依赖而产生的特殊义务、基于各人所知信息的审慎判断、共同活动的分担基金以及受影响者的监督（[v0.22](versiones/TEMO_Tratado_v22.md)、[v0.24](versiones/TEMO_Tratado_v24.md)、[v0.25](versiones/TEMO_Tratado_v25.md)、[v0.32](versiones/TEMO_Tratado_v32.md)、[v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)）。
- **主观区：** 逻辑既不决定也不应强行介入的领域：个人人生计划、在不伤害他人的前提下用自己的时间与资源选择去爱和优先照顾谁、超出义务的慷慨，以及最初选择接受实质性规范的承诺（[v0.22](versiones/TEMO_Tratado_v22.md)、[v0.36](versiones/TEMO_Tratado_v36.md)、[v0.41](versiones/TEMO_Tratado_v41.md)）。

这一方法不是不惜代价为理论辩护，而是查明每项结论在什么条件下成立，以及撤去每条前提时会在哪里失效。

## 主要结果

- **单靠逻辑能决定什么，又在哪里止步。** 看到别人受苦本身并不自动构成制止它的理由：从自己的理由过渡到对他人的义务，总是需要增加一条前提（[v0.6](versiones/TEMO_Tratado_v06.md)、[v0.7](versiones/TEMO_Tratado_v07.md)、[v0.9](versiones/TEMO_Tratado_v09.md)）。一致的道德不能命令某人同时做一件事及其反面，也不能命令不可能或两人无法同时履行的事（例如两人同时走过一座独木桥）；因此，强力、需要、知道更多或选择较小之恶，单独都不能赋予权威。但单靠逻辑总是允许一种没有任何义务的空道德：禁止强迫或界定何为善都需要明示前提（[v0.33](versiones/TEMO_Tratado_v33.md)、[v0.34](versiones/TEMO_Tratado_v34.md)）。关于神明与终极价值亦然：神的存在与不可能都未被证明，最初的前提也无法仅靠演绎产生（[v0.27](versiones/TEMO_Tratado_v27.md)–[v0.32](versiones/TEMO_Tratado_v32.md)）。
- **知识、直觉、比较伤害与不确定条件下的助人。** 不把生命化约为单一数字时，若坚持任何数量的轻微不适都不能压倒一条生命，就必须接受伤害等级之间的台阶，或者接受选择会随备选菜单变化（[v0.10](versiones/TEMO_Tratado_v10.md)–[v0.16](versiones/TEMO_Tratado_v16.md)）。没有任何实验能证明另一存在是否有感受，因此审慎预防是最窄的安全规则（[v0.18](versiones/TEMO_Tratado_v18.md)）；直觉只有在真理成立处比单纯习惯更常命中时才算证据（[v0.26](versiones/TEMO_Tratado_v26.md)）。对决策者而言，完整真相绝不比撒谎更差，但混在错误信念里的孤立事实可能使其选择更糟（[v0.20](versiones/TEMO_Tratado_v20.md)、[v0.29](versiones/TEMO_Tratado_v29.md)）。此外，客观最佳并不总是义务所在：十名矿工困在两口矿井之一却不知在哪一口时，应做的是明知并非最佳但更稳妥的行动；要同时要求救起池塘中的孩子、又不要求扑向手榴弹，就必须选定一个明确的代价门槛（[v0.19](versiones/TEMO_Tratado_v19.md)、[v0.22](versiones/TEMO_Tratado_v22.md)、[v0.23](versiones/TEMO_Tratado_v23.md)）。
- **自由、协议、关爱与亲近关系。** 当两人互相干涉对方生活时，保护私人领域会与避免浪费冲突；只要其中一方保持宽容——或达成有约束力的自愿协议——就能跳出循环（[v0.35](versiones/TEMO_Tratado_v35.md)）。即便没有强迫与欺诈，损害外部第三方的合谋（如价格卡特尔）依然可以是不公正的（[v0.17](versiones/TEMO_Tratado_v17.md)）。仅向自己许下的义务可自行解除；真正有约束力的是向他人作出的承诺与自身行为造成的依赖（[v0.24](versiones/TEMO_Tratado_v24.md)、[v0.25](versiones/TEMO_Tratado_v25.md)）。相互关爱可在不使用强力的情况下稳定合作，但任何爱都不授权强迫他人接受「为你好」，也不要求强行产生感情（[v0.36](versiones/TEMO_Tratado_v36.md)）。在不伤害他人的前提下用自己的时间与资源优先照顾亲友，完全符合人人平等的规则；相反，在公共职务或公共基金中偏袒能力更弱的亲近者，就是不公的裙带偏私，必须回避（[v0.41](versiones/TEMO_Tratado_v41.md)）。
- **伤害、过错、赔偿与无过错事故。** 市场价格有助于衡量可替代物品的损失，但如果忽略**精神与道德伤害**（它需要真诚承认而非仅仅给钱）、按收入给身体伤害定价，或给生命定一个有限价格，市场价格就会失效；面对不可逆的死亡，不能要求不可能之事，但仍应尽量缓解并真诚致歉。把行为人能控制的部分与运气造成的后果混为一谈会导致矛盾：将**过错**（随可预见性加重）与**赔偿责任**（与实际伤害挂钩）分开即可化解。把伤害当作手段被禁止；可预见的附带伤害仅在无可替代且成比例时才可能被允许，且依然需要赔偿（[v0.38](versiones/TEMO_Tratado_v38.md)）。在重大且不可预见的事故中双方都无过错：若只由两人分担，至少一人会破产；由参与同一活动的人共同建立分担基金，则能在不拖垮任何人、也不向局外人收费的情况下弥补损失。该基金只能覆盖不可预见的厄运（若覆盖明显疏忽就会变相鼓励大意），并在过错方无力立即赔付时先向受害者垫付，同时保留追偿与个人道歉责任（[v0.39](versiones/TEMO_Tratado_v39.md)）。
- **群体决策与对裁判者的监督。** 缺乏一致同意时，一票否决偏向维持现状，简单多数投票则可能陷入循环而让定议程者操控结果。地方自治在本地事务上更有优势、能利用近处信息，但单独运行难以应对跨界伤害（如污染河流）和无法离开的少数群体；将地方自主与最低限度的共同底线结合起来，优于两个极端（[v0.37](versiones/TEMO_Tratado_v37.md)）。纯粹自上而下的监督总会留下无人监督的顶端：必须建立相互制衡，让裁判者与普通人受同一规则约束。分权制衡能遏制单人滥权，但唯有配合公开透明与公民罢免权，才能阻止监督者暗中串通——同时要防止层层叠加的官僚成本高过所避免的腐败（[v0.40](versiones/TEMO_Tratado_v40.md)）。
- **整体联合检验。** 上述七大支柱在一个非空模型中共同成立，彼此无矛盾，也无需为了集体总和牺牲任何人。没有哪一根支柱是多余的（撤掉任意一根都会打破某项检验），而且多个同样合法的社会可以在门槛与协议上存在正当差异，清晰划分出客观区、重叠区与主观区（[v0.42](versiones/TEMO_Tratado_v42.md)）。
- **初始依赖、相互依存与非西方哲学传统。** 面对来自中国、佛教与非洲伦理传统的质疑，研究揭示了纯粹契约论视角的局限：没有人一出生就能签合同（维系代际需要跨代延迟互惠，但绝不能演变为伤害第三方的盲从）；有感受却无力签约或合作的生命需要基于其痛苦的被动保护，而不必被赋予不可能履行的义务；在相互依存的公共资源中，单个看似「无害」的小行为叠加起来会摧毁系统，因此需要共同的可持续限额；而以正义为界、有差等的关爱，与两千五百年前墨子（兼爱）和孟子（亲亲差等）之辩形成了直接呼应（[v0.43](versiones/TEMO_Tratado_v43.md)）。
- **经济计算、货币及其道德边界。** 在公正规则框架下且针对物质产品时，丧失经济计算能力会增加不确定性与浪费，对希望避免不必要匮乏与痛苦的人而言使世界变得更糟。对于稀缺性变化的可替代物资，价格信号比任何固定盲目计划都严格减少浪费（若稀缺性不变，该优势消失），但据此判定没有货币的世界更差仍须明示这一价值前提（N1）。同时，脱离道德底线的价格存在三重盲区——放任公共资源崩溃、既能放大善意也能放大剥削、并对没有货币的感知生命视而不见——而且一旦把公职、法律豁免权或人的生命摆上货架，就会腐蚀公正、法治与人的尊严（[v0.44](versiones/TEMO_Tratado_v44.md)）。

## 本研究不声称什么

- **TEMO 并未被证明为绝对真理。** 每条定理只在对应前提下成立，每份审计都写明了前提及撤除前提后的变化。
- **不声称每个想法都是原创。** 绝大多数观点来自著名哲学家；本项目的贡献是把它们放在同一套计算机验证框架下共同检验，并把全部前提公开摊在台面上。
- **许多模型体量小而简明**，旨在隔离单一冲突（除普遍定理外）。
- **文献来源的地域偏倚。** 大多数版本（v0.4 至 v0.42）主要依托欧洲与英语学界文献；自 [v0.43](versiones/TEMO_Tratado_v43.md) 起已加入源自中国、佛教与非洲传统的直接形式化检验，研究仍向其他文化的批评敞开。

## 验证情况

- **Lean 4：** 基于 Lean 4.19.0（配合锁定版本的 Mathlib）共完成 524 条定理，无 `sorry`、无自定义公理；至多依赖 Lean 标准逻辑公理（`propext`、`Classical.choice` 与 `Quot.sound`）。[`lean/TEMO.lean`](lean/TEMO.lean) 汇集了 115 项主要结果。
- **Python：** 41 个仅用标准库的脚本，逐例检验各有限模型。
- **运行记录：** 最近一次完整验证执行了 88 条命令，零错误，见[验证日志](versiones/TEMO_resultados_v44.txt)。

在安装 [elan](https://lean-lang.org/install/manual/) 后，可按如下命令复现：

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## 仓库结构

- [`TEMO_Tratado.md`](TEMO_Tratado.md)：通俗完整的综合综述（西班牙语）。
- [`versiones/`](versiones/README.md)：各版本（v0.4 至 v0.44）的正文、审计、Python 检验脚本、运行日志及演变历史。
- [`lean/`](lean/TEMO.lean)：按版本组织的 Lean 模块及统一入口 `TEMO.lean`。
- [`verificar.sh`](verificar.sh)：一键编译并核验全部内容。

## 许可与署名

文本内容采用 [CC BY 4.0](LICENSE-CC-BY-4.0.txt) 许可；代码（Lean、Python 与脚本）采用 [Apache 2.0](LICENSE) 许可。引用他人的原文不在上述许可范围内。

本研究由 Miquel Rodríguez Gámez（`ooMike1`）主导，建立在所引学者著作的基础上，并在与人工智能助手的对话中展开。Lean 核验逻辑推理本身；前提是否可取以及对各家作者的解读，交由读者自行判断。

## 主要文献

- Anderson, E. (1993). *Values in Ethics and Economics*. Cambridge, MA: Harvard University Press. 转引自 Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/markets/)
- Arrow, K. J. (1959). «Rational Choice Functions and Orderings». *Economica*, New Series, 26: 121–127.
- Barry, B. (1995). *Justice as Impartiality*. Oxford University Press. 转引自 Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/impartiality/)
- Birch, J. (2024). *The Edge of Sentience: Risk and Precaution in Humans, Other Animals, and AI*. Oxford University Press. [开放获取](https://researchonline.lse.ac.uk/id/eprint/126246)
- Bok, H. (2014). «Baron de Montesquieu, Charles-Louis de Secondat». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/montesquieu/)
- Brogan, A. P. (1919). «The Fundamental Value Universal». *The Journal of Philosophy, Psychology and Scientific Methods* 16 (4): 96–104. [DOI 10.2307/2940361](https://doi.org/10.2307/2940361)
- Broome, J. (2004). *Weighing Lives*. Oxford University Press.
- Calabresi, G. (1965). «The Decision for Accidents: An Approach to Nonfault Allocation of Costs». *Harvard Law Review* 78 (4): 713–745. 转引自 Ripstein (2026), «Theories of the Common Law of Torts», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/tort-theories/)
- Chisholm, R. M. & Sosa, E. (1966). «On the Logic of "Intrinsically Better"». *American Philosophical Quarterly* 3: 244–249.
- Coleman, J. L. (2001). *The Practice of Principle: In Defence of a Pragmatist Approach to Legal Theory*. Oxford University Press. 转引自 Ripstein (2026), «Theories of the Common Law of Torts», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/tort-theories/)
- Condorcet, N. de (1785). *Essai sur l'application de l'analyse à la probabilité des décisions rendues à la pluralité des voix*. Paris. 转引自 List (2022), «Social Choice Theory», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/social-choice/)
- Draper, P. (1989). «Pain and Pleasure: An Evidential Problem for Theists». *Noûs* 23 (3): 331–350. [DOI 10.2307/2215486](https://doi.org/10.2307/2215486)
- Dworkin, R. (2000). *Sovereign Virtue*. Cambridge, MA: Harvard University Press. 转引自 Lippert-Rasmussen (2023), «Justice and Bad Luck», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/justice-bad-luck/)
- Follesdal, A. (2022). «Federalism». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/federalism/)
- Frankfurt, H. (1999). «Autonomy, Necessity, and Love». 载于 *Necessity, Volition, and Love*, pp. 129–141. Cambridge University Press. 转引自 Helm (2021), «Love», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/love/)
- Fraser, C. (2024 [2002]). «Mohism». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/mohism/)
- Gibbard, A. (1974). «A Pareto-Consistent Libertarian Claim». *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). «On the Principle of Total Evidence». *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Goodman, C. (2024 [2010]). «Ethics in Indian and Tibetan Buddhism». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/ethics-indian-buddhism/)
- Gyekye, K. (2010). «African Ethics». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/african-ethics/)
- Hansson, S. O. & Grüne-Yanoff, T. (2022). «Preferences». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. London: Routledge.
- Hart, H. L. A. & Honoré, T. (1985 [1959]). *Causation in the Law*, 2nd ed. Oxford University Press. 转引自 Moore (2024), «Causation in the Law», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). «The Use of Knowledge in Society». *American Economic Review* 35 (4): 519–530. 转引自 Schmidtz & Boettke (2025), «Friedrich Hayek», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). «Markets». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/markets/)
- Hobbes, T. (1651). *Leviathan*, chs. 14 & 26. [Project Gutenberg](https://www.gutenberg.org/ebooks/3207)
- Hodges, W. (2020 [2001]). «Model Theory». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/model-theory/)
- Hooker, B. (2013). «Egoism, Partiality, and Impartiality». 载于 R. Crisp (ed.), *The Oxford Handbook of the History of Ethics*, pp. 719–728. Oxford University Press. 转引自 Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/impartiality/)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, Part XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/4583)
- Jeske, D. (2026 [2002]). «Special Obligations». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/special-obligations/)
- Jollimore, T. (2026 [2002]). «Impartiality». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/impartiality/)
- Kant, I. (1785). *Grundlegung zur Metaphysik der Sitten*, Section I. Akademie-Ausgabe IV, 399. [korpora.org](https://korpora.org/kant/aa04/399.html)
- Kant, I. (1793). *Die Religion innerhalb der Grenzen der bloßen Vernunft*, Part I. Akademie-Ausgabe VI, 50. [korpora.org](https://korpora.org/kant/aa06/050.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Kolodny, N. & MacFarlane, J. (2010). «Ifs and Oughts». *The Journal of Philosophy* 107: 115–143.
- Leibniz, G. W. (1710). *Theodicy*, Part I, § 8. Trans. E. M. Huggard. [Project Gutenberg](https://www.gutenberg.org/ebooks/17147)
- Lippert-Rasmussen, K. (2023). «Justice and Bad Luck». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/justice-bad-luck/)
- Locke, J. (1689). *Second Treatise of Government*, ch. II, § 13. [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Løgstrup, K. E. (2020 [1956]). *The Ethical Demand*. Trans. B. Rabjerg & R. Stern. Oxford University Press.
- Madison, J. (1788). *The Federalist*, No. 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Marcus, R. B. (1980). «Moral Dilemmas and Consistency». *The Journal of Philosophy* 77: 121–136.
- McIntyre, A. (2023). «Doctrine of Double Effect». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/double-effect/)
- Mill, J. S. (1859). *On Liberty*, ch. 3. 转引自 Dworkin (2020), «Paternalism», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/paternalism/)
- Mill, J. S. (1863). *Utilitarianism*, ch. 1. 7th ed., London, Longmans, Green, and Co., 1879. [Project Gutenberg](https://www.gutenberg.org/ebooks/11224)
- Mises, L. v. (1949). *Human Action: A Treatise on Economics*. New Haven: Yale University Press. 转引自 Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/markets/)
- Mongin, P. (2006). «Value Judgments and Value Neutrality in Economics». *Economica* 73: 257–286. 转引自 Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/markets/)
- Montesquieu, C.-L. de Secondat (1748). *De l'esprit des lois*, Book XI, ch. 4. 转引自 Bok (2014), «Baron de Montesquieu, Charles-Louis de Secondat», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/montesquieu/)
- Moore, M. (2024). «Causation in the Law». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/causation-law/)
- Nagel, T. (1979). «Moral Luck». 载于 *Mortal Questions*. Cambridge University Press. 转引自 Nelkin (2025), «Moral Luck», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/moral-luck/)
- Nelkin, D. K. (2025). «Moral Luck». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/moral-luck/)
- Norcross, A. (1997). «Comparing Harms: Headaches and Human Lives». *Philosophy & Public Affairs* 26 (2): 135–167.
- Nozick, R. (1974). *Anarchy, State, and Utopia*. New York: Basic Books. 转引自 Wenar (2025), «Rights», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/rights/)
- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press.
- Plantinga & Mackie，转引自 *Internet Encyclopedia of Philosophy*：[«The Logical Problem of Evil»](https://iep.utm.edu/evil-log/)。
- Rawls, J. (1993). *Political Liberalism*. New York: Columbia University Press. 转引自 Wenar (2025), «John Rawls», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/rawls/)
- Ripstein, A. (2026 [2022]). «Theories of the Common Law of Torts». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/tort-theories/)
- Rundle, K. (2026 [2016]). «The Rule of Law». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/rule-of-law/)
- Sandel, M. J. (2012). *What Money Can't Buy: The Moral Limits of Markets*. New York: Farrar Straus Giroux. 转引自 Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/markets/)
- Satz, D. (2010). *Why Some Things Should Not Be for Sale: The Moral Limits of Markets*. Oxford: Oxford University Press. 转引自 Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/markets/)
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Harvard University Press.
- Scheffler, S. (1997). «Relationships and Responsibilities». *Philosophy & Public Affairs* 26: 189–209. 转引自 Jeske (2026), «Special Obligations», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/special-obligations/)
- Sen, A. (1970). «The Impossibility of a Paretian Liberal». *Journal of Political Economy* 78 (1): 152–157. 转引自 List (2022), «Social Choice Theory», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/social-choice/)
- Sen, A. (1971). «Choice Functions and Revealed Preference». *Review of Economic Studies* 38: 307–317.
- Sidgwick, H. (1907). *The Methods of Ethics*, 7th ed., Book III, ch. XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/46743)
- Singer, P. (1972). «Famine, Affluence, and Morality». *Philosophy & Public Affairs* 1: 229–243.
- Smiley, M. (2022). «Collective Responsibility». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/collective-responsibility/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford: Blackwell. 转引自 Wenar (2025), «Rights», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/rights/)
- Street, S. (2006). «A Darwinian Dilemma for Realist Theories of Value». *Philosophical Studies* 127 (1): 109–166. [DOI 10.1007/s11098-005-1726-6](https://doi.org/10.1007/s11098-005-1726-6)
- Temkin, L. S. (1996). «A Continuum Argument for Intransitivity». *Philosophy & Public Affairs* 25: 175–210.
- Urmson, J. O. (1958). «Saints and Heroes». 载于 A. I. Melden (ed.), *Essays in Moral Philosophy*. University of Washington Press.
- Van Norden, B. (2024 [2004]). «Mencius». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/mencius/)
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). «John Rawls». *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). «Ethical Consistency». *Proceedings of the Aristotelian Society*, suppl. vol. 39: 103–124. 转引自 McConnell (2022), «Moral Dilemmas», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). «Moral Luck». *Proceedings of the Aristotelian Society*, suppl. vol. 50: 115–135. 转引自 Nelkin (2025), «Moral Luck», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). «Persons, Character and Morality». 载于 *Moral Luck*. Cambridge University Press. 转引自 Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [词条](https://plato.stanford.edu/entries/impartiality/)

[`versiones/`](versiones/README.md) 中的各版正文附有其余参考文献，所有直接引文均与原文献核对无误。
