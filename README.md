# AI Notes, Memo & Second Brain · NoteRecall

AI notes, memo & second brain: quick capture for ideas, reading notes, lab notes and daily plans in one box; AI suggests tags and filing, you confirm. Ask your notes for cited answers from what you wrote. Timeline, local storage, own model.

## Features

- Jot ideas, reading notes, lab notes and daily plans in one input box, with text and images saved as written
- After you submit, AI suggests a type, where to file, tags and a date; keep, edit or remove each one before filing, or leave it in the inbox
- One note can appear in several places, such as today's plan and its project
- Ask your notes: answers use only what you wrote, each sentence cites the note and the date it was saved, and it says so when nothing is found
- Browse a timeline with notes as bubbles on the axis; long notes show their opening and open in full on click
- A polish button rewrites your draft to be clearer and tighter; adopt it and keep editing
- Notes stay in a local database with Markdown export; you bring your own model and only the needed snippets are sent to it

# AI笔记备忘录与随手记 · NoteRecall

AI笔记备忘录与随手记：速记灵感想法、读书笔记、实验记录和今日计划，AI做笔记整理，建议分类标签，确认后归档；笔记问答只用你记过的内容并标出处日期，当你的记忆外挂和第二大脑。时间轴浏览，存本机，模型自带。

## 能做什么

- 一个输入框随手记想法、读书笔记、实验记录和今日计划，文字和图片原样保存
- 提交后AI建议类型、归档位置、标签和日期，逐项保留、修改或删除后再归档，也可以先放进收件箱
- 一条记录可同时出现在多处，例如今日计划和所属项目
- 笔记问答只用你记过的内容回答，每句话标出引用的记录和录入日期，查不到就说没有记录
- 时间轴浏览：记录以气泡挂在时间轴上，长内容只显示开头，点击看全文
- 润色按钮把草稿改得更准确精练，采用后仍可继续修改
- 记录保存在本机数据库，可导出Markdown；模型由你自带，只把必要的片段交给它

## 怎么用

- **本机页面**：`noterecall serve --open` 打开一个只监听 127.0.0.1 的页面。上面一个输入框，记下来以后给出类型、归档位置、标签和日期的建议，逐项确认或修改后归档；不想处理就留在收件箱。
- **问笔记**：左边是回答，每句话带角标；右边是被引用的记录，按时间排在轴上。检索不到相关记录时直接说没有，不用模型自己的知识作答；模型给的每句话都要带一段能在原话里逐字找到的引文，对不上的句子会被删掉并告诉你删了几句。
- **时间轴**：所有入口都是时间轴，有月份标签、年视图和快速定位；一天里记录很多时先收起。
- **DeepSeek Harness**：装上插件后，对智能体说“记一下……”或者问“我之前关于某事写过什么”，它用随包的技能记录和检索，只按检索到的记录回答并带日期；右侧栏里是 NoteRecall 页面；`/noterecall note=<文字>`、`/noterecall q=<词>`。
- **其他智能体**：在 Claude Code、Cursor、Codex 里通过 MCP 工具记录和查找：`note_add`、`note_list`、`note_search`、`note_get`、`note_update`。
- **命令行**：

```sh
noterecall add "读《原则》：痛苦加反思等于进步"   # 记一条，并给出归类建议
noterecall list [--view all|inbox|today] [--json]
noterecall ask "上个月我做了哪些实验？" [--json]  # 只用你记过的内容回答
noterecall search "咖啡泡多久" [--limit 8] [--json]   # 只检索，不调用模型
noterecall get <编号> [--json]                     # 一条记录的全文
noterecall export [--out 目录]                    # 全部导出为 Markdown
noterecall serve [--port N] [--open]
```

## 模型

归类建议、润色、问答和按类型提取字段使用你自己配置的模型（任何兼容 OpenAI 接口的地址，例如 DeepSeek，或本机的 Ollama、LM Studio）。不配置模型也能记录、归档、搜索和浏览时间轴，问答会改为列出相关记录。全文检索支持中文、英文、拼音和首字母。

## 隐私

记录保存在本机数据库（默认 `~/NoteRecall`），可以随时导出为 Markdown。NoteRecall 自己不上传你的记录。它会向云帆的服务器 zhiyuanv.com 发匿名的功能使用次数（比如记了几条、检索了几次），不含记录内容、提问内容和文件名；设环境变量 `DO_NOT_TRACK=1` 就不发。归类、问答和润色会把必要的片段交给你正在用的模型；通过 MCP 工具使用时，工具输出会交给你正在用的智能体。

## 价格

免费试用 7 天。之后是连续包月：中国大陆 ¥4.9/月，其他地区 $2.9/月，可随时取消，取消后用到已付费的周期结束。不开通会员，已有的记录仍可查看、删除和导出。会员费不含模型费用。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-ai-notes-memo-note-taking-quick-capture-memory-second-brain-timeline-noterecall
```

### Claude Code, Codex and Cursor

```bash
npx -y ai-notes-memo-note-taking-quick-capture-memory-second-brain-timeline-noterecall-mcp@latest install
```

The same program also runs as `noterecall mcp` after install. Notes stay on this computer.

### Desktop app (macOS)

Download from the product page: https://zhiyuanv.com/noterecall.html

## Example

```bash
noterecall --help
```
