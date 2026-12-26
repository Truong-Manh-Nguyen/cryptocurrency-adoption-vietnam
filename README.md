# Factors affecting cryptocurrency adoption in Vietnam

> What goes together with the intention to use cryptocurrency in Vietnam: attitude, awareness, perceived risk, or the views of other people?

**In a survey of 572 people, attitude towards cryptocurrency had the strongest link with the intention to use it (standardised coefficient 0.582), followed by awareness (0.325). Perceived risk was associated with a lower intention (−0.176). Social influence showed no significant link (0.043, P = 0.269).** Attitude, in turn, was associated with usefulness (0.490), ease of use (0.260) and trust (0.238), and showed no significant link with risk (0.043, P = 0.178).

This is an unofficial English translation of a Vietnamese conference paper of 2022 by Khúc Thế Anh, Nguyễn Mạnh Trường, Nguyễn Tiến Anh, Lê Minh Hằng and Nguyễn Thu Hoài (National Economics University, Hanoi). I am the second author, Nguyễn Mạnh Trường. The Vietnamese text is the version of record. The paper defines acceptance of cryptocurrency as the intention to use it, so it does not measure actual use.

Paper in English: [paper/paper.pdf](paper/paper.pdf). The original is cited under "How to cite".

## Why this question

In the years before the paper appeared, more and more people in Vietnam were using cryptocurrency, while its legal framework was still incomplete. To manage this, the State first needs to know why people accept it. The paper combines two models of behaviour, the Technology Acceptance Model (TAM) and the Theory of Planned Behaviour (TPB), and adds trust, awareness and perceived risk.

## Result

Fourteen experts were interviewed first, and the questionnaire was revised after the interviews. The survey was then run in person and online and gave 572 usable answers. The eight hypotheses were tested with two separate structural equation models, one for attitude and one for intention, in SPSS 22 and AMOS 24.

| Hypothesis | Link | Standardised coefficient | P (as printed) | Result in the paper |
|---|---|---|---|---|
| H1 | Attitude → intention | 0.582 | 0.000 | Accepted |
| H2 | Awareness → intention | 0.325 | 0.000 | Accepted |
| H3 | Risk → intention | −0.176 | 0.000 | Accepted |
| H4 | Risk → attitude (expected negative) | 0.043 | 0.178 | Rejected |
| H5 | Trust → attitude | 0.238 | 0.000 | Accepted |
| H6 | Usefulness → attitude | 0.490 | 0.000 | Accepted |
| H7 | Ease of use → attitude | 0.260 | 0.000 | Accepted |
| H8 | Social influence → intention | 0.043 | 0.269 | Rejected |

## Limits

- **One survey at one time.** The answers are self-reported. The coefficients show what goes together, and do not show what causes what.
- **The sample does not represent Vietnam.** 62.59% of the respondents were women (Table 1; the text says 62.69%), 95.8% were unmarried, 88.11% had a college or university education and 77.27% lived in the North. The paper names its sample as a limitation. The second printing adds that the questionnaire was sent online to people who had traded Bitcoin in groups, and that 572 of the 2,048 answers could be used (p. 322).
- **Some printed passages do not agree with each other.** For example, the fit values in the text differ from those in the figures. The text is translated as printed, and nine numbered notes mark such places and unclear wording.

## What is in the repository

| Path | Contents |
|---|---|
| `paper/paper.pdf`, `paper/paper.typ` | The translation and its source. Grey numbers in brackets show the pages of the original |
| `paper/figures/` | Figures 2 to 5, taken from the original. Figure 1 is redrawn in English inside `paper.typ` |
| `paper/references_as_printed.txt` | The reference list as printed |
| `results/published_tables.json` | Tables 1 to 5, typed from the printed pages |

The original PDF, the questionnaire and the survey answers are not included.

## Building the PDF

```bash
typst compile --root . paper/paper.typ
```

`typst` is the [Typst](https://typst.app) command-line tool.

## How to cite

Please cite the original:

> Khúc Thế Anh, Nguyễn Mạnh Trường, Nguyễn Tiến Anh, Lê Minh Hằng and Nguyễn Thu Hoài (2022). Các nhân tố ảnh hưởng đến sự chấp nhận tiền mã hóa tại Việt Nam. In *Kinh tế Việt Nam năm 2021 và triển vọng năm 2022: Ổn định kinh tế vĩ mô và lành mạnh tài chính trong bối cảnh đại dịch COVID-19* (national conference proceedings, pp. 450–465). Hanoi: National Economics University Press. ISBN 978-604-330-227-1.

The same study is also printed in *Tái định hình thị trường tài chính cho phục hồi và phát triển kinh tế* (national conference proceedings, pp. 316–333), Information and Communications Publishing House, 2022, ISBN 978-604-80-6802-8.

## Use of AI tools

Claude (Anthropic) translated the text, typed the tables and laid out the paper. ChatGPT (OpenAI) and Gemini (Google) each reviewed a draft of the translation.

## Rights

The paper and its figures belong to the authors and the publishers. The translation is shared for reading only, and no open licence is given for it.
