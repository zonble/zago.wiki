# zago 編輯器使用說明

zago 是一套讓工作流程可以與 CLI AI Agent 輕鬆整合，因此設計的終端機 Markdown 編輯工作站。

理想中使用 zago 的方式是，當你開了一個 AI Agent 的終端機視窗之後，在旁邊用 zago 編輯相關的 Markdown 檔案，讓多個終端機視窗組合出一個專注的工作區，而不用再去開啟額外的軟體。

在使用 AI Agent 開發軟體或是其他工作的時候，我們不見得會打開 IDE 或是 Coding Editor，而是在終端機中讓 AI 撰寫程式。但，在終端機之外，我們往往還是得打開編輯器，查看或修改各種指示 AI 的 Markdown 檔案，像是 AGENT.md，或是專案中的其他架構設計、開發進度文件。這種給 AI 閱讀的 Markdown 其實並沒有 render 成 HTML 的需求，但各種 Markdown 編輯器都假設應該要有 HTML 預覽，所以用上了不怎麼必要的瀏覽器元件。

除了文字指示，AI Agent 又常常會仰賴用文字組成的圖表，大部分編輯器並不擅長編輯這類圖表，所以又往往需要打開 AsciiFlow、MonoDraw 等專門用來繪製文字圖表的網站或軟體，讓人更加分心—而中文使用者/開發者還有一個更大的問題，就是這些西方文字圖表軟體在製圖時，只要遇到中文，就會整個跑版。

zago 的最大目的，就是可以讓您不用離開終端機，而且加裝一套工具不造成負擔—編譯後的大小只有幾 MB。zago 本質上是一個輕量的 Markdown 編輯器，整合了用鍵盤輕鬆繪製框線的畫布模式，還有用簡單命令就可以打出方塊與框線的繪圖命令—而且不會跑版。

## 啟動

```shell
# 編輯指定檔案
zago AGENTS.md

# 也可以是目錄
zago .

# 直接開新檔
zago
```

## 快速上手

- 進入軟體後，預設處在一般模式下。您隨時可以按下 `F1` 叫出選單，用 `ESC` 按鍵跳到命令列上。
- 這個模式就跟各種常見的編輯軟體一樣，直接打字即可。
- 請先記得：無論什麼時候，都可以用 `Ctrl + Z` 的 Undo 功能，回到上一步。
- `F1` 選單中，也有重要的輔助說明。
- 您可以用 `Shift 與左右鍵` 選擇文字，按下 `Ctrl+K` 剪下，`Ctrl + U` 貼上，`Meta (Alt) + W` 複製文字。`Ctrl + O` 或 `Ctrl + S` 存檔，`Ctrl + X` 離開。
- 除了 Markdown 之外，zago 也可以開啟各種文字檔，內建只支援少量格式的語法高亮。不過，zago 與語法高亮功能與 nano 編輯器相容，可以額外安裝 nano 的高亮語法檔案。

### 畫布模式

![畫布模式](vhs/canvas_shift_arrow.gif)

- 打了一些字之後，我們可以用 `F8`或是從 `F1` 選單上，從一般模式切換到畫布模式。在這個模式中，您可以把整個文字檔案想成是一張開展的畫布，您可以將游標移動到任何位置，甚至可以超過原本一行的限制—如果原本一行有 30 個字，也可以移動到 30 個字之後。
- 再按一次 `F8` 可以離開畫布模式。
- 用 `Meta (Alt) + V` 也可以切換畫布模式。
- 在畫布模式中，您可以按住 `Shuft + 上下左右` 方向鍵，就可以畫出文字圖表用的框線。您可以在 F1 選單中，挑選目前想要使用的框線樣式。
- 如果按住 `Ctrl + Shift + 上下左右`方向鍵，就會畫出有箭頭的框線。在一些 Ascii 圖表中，可能會用 `<` 或 `>` 代表箭頭，其實只要直接用鍵盤輸入大於小於就好。

> [!TIP]
> 在 Windows Terminal 下，Ctrl + Shift 加上上下按鍵，可能會被當成 Windows Terminal 自己的快速鍵，可以在 Settings -> Actions 關閉預設的快速鍵設定

- 在畫布模式下，就沒有用 `Shift + 左右` 選擇文字的功能，而是可以選擇方形的區塊—您可以用區塊包起一段文字圖表，去另外一個地方貼上。方法是：先用 `Ctrl + ^` 開始區塊的起點，移動游標後，去另一個地方再按一下 `Ctrl + ^` 設定終點。就可以用 `Ctrl + K`，剪下這一段內容，然後用 `Ctrl + U` 貼上。

> [!TIP]
> 在 Windows Terminal 下，Ctrl + ^ 可能又被當做 Windows Terminal 的按鍵了。您可以改按 Meta + B 來設定選擇區塊。

### 快速繪圖命令

![快速繪圖命令](vhs/hello_zago.gif)

- 按一下 `ESC` 會移動到命令列上，我們可以簡單輸入一個命令 `box "Hello, zago!"`。
- 我們可以看到畫面中出現一個框，裡頭是 Hello, zago!

```text
┌──────────────┐
│ Hello, zago! │
└──────────────┘
```

- 命令框可以輸入很多種命令，但我們只需要記住這幾個
    - `BOX`: 建立一個框線組成的方塊，出現的時候會往右擠開其他內容
    - `DRAWBOX`: 也是建立方塊，但是這個方塊會蓋在原本的內容上
    - `LINE`: 畫一條橫線，後面可以指定長度，像是 `LINE 5`，如果不加長度的話，zago 會嘗試偵測該畫的位置，自動畫到同一行中下一個文字或框線前方，用來結合圖形
    - `VLINE`: 畫一條直線，後面可以指定長度，像是 `VLINE 5`，如果不加長度的話，zago 會嘗試偵測該畫的位置，自動畫到同一直行中下一個文字或框線前方，用來結合圖形
- 輸入命令時，大小寫均可
- 您可以嘗試先用 `BOX` 畫一個框之後，用方向鍵、空白鍵或 tab，往右邊移動，建立下一個 `BOX`，移動到左邊的 BOX，打一次 `LINE` ，就可以結合兩個 BOX

![繪製線條](vhs/line.gif)

```text
┌─────┐        ┌─────┐
│ BOX ├────────┤ BOX │
└─────┘        └─────┘
```

### 表格模式

![表格模式](vhs/table.gif)

- 我們可以移動到一個 BOX 中，按下 `Meta + T`，就會進入表格模式。在表格模式下，輸入任何內容，都不會超過格子的框線。再按一次 `Meta + T` 退出。
- zago 還有很多功能，但您已經學會最重要的操作了！

## 一般模式/文字編輯功能

![文字輸入相關選單](vhs/edit_menu.gif)

在一般模式下，zago 強制啟動自動換行（soft-wrap），因為 zago 假設的行為就是用於文件寫作，而不是用來賺寫程式。

zago 有一些為了中文寫作而設計的功能

- 從 F1 選單上，可以改變每行要在多少個英文字時換行，像是 80 60、40 等，相當於 40、30、20 個中文字， 太長的中文往往閱讀困難，寫作時也容易視覺疲勞。按下 ESC 之後，也可以用 `set wrap` 自訂換行字數。
- 從 F1 選單上，可以選擇要不要打開一個標尺列。標尺列除了可以視覺化呈現換行位置外，在畫布模式中，也可以是用來估算 LINE 命令要畫多長的工具。可以用 `set ruler` 切換。
- 從 F1 選單上，可以決定要不要顯示子行號。子行號是一項比較特殊的設計，啟用之後，會在編輯區右方，額外顯示這一段文字當中有多少行，裡頭寫了多少字，方便作者知道一段是否寫得太長，不易讀者閱讀。

### 文字轉換

![文字轉換](vhs/transform.gif)

zago 提供簡繁轉換、拉丁轉日文假名等轉換功能。在使用 Shift 加上左右之後，按下 F1，Tool 選單中會出現額外的轉換功能。

在 ESC 命令列上，也有文字轉換相關命令，像是輸入

- `type tohans 繁體中文` 就會出「繁体中文」
- `type tohiragana sakura` 就會出現「さくら」

打這些指令感覺很花時間，不過，可以先打 to，按下 tab，就會自動補齊命令，然後移動到最前面打個 type 即可。

![文字轉換命令](vhs/transform_command.gif)

### 列出目錄中的檔案

![列出目錄中的檔案](vhs/dir.gif)

在 ESC 命令列中輸入 `dir`，就可以看到目前所在目錄的檔案列表。在檔案上按下 Enter 變可以開啟檔案。

### 多頁與多檔案切換

zago 支援同時開啟多個檔案。標題列右側會顯示目前的總頁數（例如 `[1/3]`）：

- 按 **`Meta + .`**（或 `Meta + >`）：切換到下一個檔案。
- 按 **`Meta + ,`**（或 `Meta + <`）：切換到上一個檔案。
- 按 **`Ctrl + N`**：開啟一個新的空白頁。
- 在 `ESC` 命令列上輸入 `buffer next`、`buffer prev` 或 `buffer 2` 亦可切換指定頁面。

### 大綱模式與章節標題導覽

編輯 Markdown、Org、AsciiDoc 或 reStructuredText 文件時：

- 按 **`Meta + \]`**：直接跳到下一個章節標題。
- 按 **`Meta + \[`**：直接跳到上一個章節標題。
- 按 **`Meta + \\`**：叫出完整的大綱模式選單，選擇後直接跳轉。

### 文件跳轉

在 Markdown 檔案中的連結上按下 `Meta + O`，如果發現是本機檔案，就會嘗試跳轉到連結的檔案，開始編輯。

### 英文拼字檢查 (Spell Checker)

按下 **`Ctrl + T`** 或 **`F12`**，zago 會開啟互動式拼字檢查提示列，自動比對並標示檔案中的拼字疑慮，您可以直接選擇修正建議。在命令列設定 `set spell-language en_US` 亦可切換語系。

### 文字檔案編碼自動偵測

開啟文字檔案時，zago 會自動偵測 UTF-8、UTF-16、Shift-JIS (日文)、Big5 (繁體中文)、GB18030 (簡體中文) 與 ISO-8859-1 編碼，舊檔案開檔不再出現亂碼。

### 框線風格切換

在畫布或繪圖模式下，按下 **`Meta + S`** 可以即時循環切換預設框線風格（圓角 `ROUND` $\rightarrow$ 雙線 `DOUBLE` $\rightarrow$ ASCII `+-|+` $\rightarrow$ 標準單線 `SINGLE`）。

### 插入 Mermaid 範本

![插入 Mermaid 範本](vhs/mermaid.gif)

在 Markdown 檔案中，我們常需要插入一段 Mermaid 或是 PlantUML 圖表，雖然 Mermaid 與 PlantUML 的語法簡單，但是這種格式的開頭的一些標示，卻很難記住。如果在寫 Markdown 時，建立了一段 code block（輸入 ```），再按下 F1 叫出選單，就可以選擇一些常用的 Mermaid 與 PlantUML 範本。

### 快速跳至指定行

您可以使用與 nano 相容的 `Ctrl + /` 跳到指定行，也可以直接在 `ESC` 命令列上輸入數字，一樣會跳到指定行。

### 搜尋與取代與命令列自動補齊

您可以使用與 nano 相容的 `Ctrl + W` 與 `F6` 搜尋文字，也可以在 ESC 命令列上，用 `/` 搜尋關鍵字，像是輸入 `/zago`。也可以用 `s/<原本的內容>/<取代的內容>` 這樣的語法取代文字。在輸入了搜尋關鍵字之後，可以用 `Meta + N` 以及 `Meta + P` 按鍵，跳到前一個或下一個符合關鍵字的位置。

在 `ESC` 命令列輸入命令或檔名時，按下 **`Tab`** 鍵可以自動補齊指令名稱或檔案路徑。

### 字數統計

zago 提供整份檔案的字數統計功能，包括所有的字元數、拉丁字數（words）、中日韓字數、Emoiji 字數等。

## 相容操作命令

在 ESC 命令列上，可以輸入一些與其他編輯器相容的命令

- `w`: 存檔
- `q`: 離開
- `wq`、`wq!`: 存檔並離開
- `e`: 開啟檔案

zago 的大部分按鍵都比照 nano。所以也可以用  `F3` 存檔，`F2` 離開，`F4` 則會完全不詢問，就直接存檔並且退出編輯中的檔案。

## 深入畫布模式

進入畫布模式之後，zago 會額外顯示一個「檔案結尾」的提示符號。在一般模式下，如果游標到了檔案結尾，繼續按方向鍵的下，會停在原地，在畫布模式中，則會直接增加新行，方便畫圖。如果不知道檔案結尾位置，就很容易一直往下按，然後一直增加新行。

### FILL 填入

![填入範例](vhs/fill.gif)

在使用 `Ctrl + ^` 或是 `Meta + B` 選取一個區域之後，可以在 ESC 命令列上，輸入 `fill` 命令，像是 `flll "zago`，zago 就會用輸入的文字，填滿（flood-fill）這整個範圍。FILL 命令也可以用在任何用框線構成的格子中，也可以在表格模式中使用。

## 深入表格模式

除了可以在畫布模式用 `Shift + 方向鍵` 拉出框線，用 `BOX` 與 `DRAWBOX` 命令畫框之外，也可以在 `ESC` 命令列輸入 `TABLE` 命令，就可以在畫面中產生表格。可以在 `TABLE` 命令後面接要產生的格子數量，格式是 `TABLE 列數 行數`，像是 `TABLE 3 2`，如果不加行數，就是產生一行。都不加，預設會產生 3x3 的表格。

如果直接按 F7 或是 Meta + T 進入表格模式，zago 也會問是否要建立一個 3x3 的表格。

```text
┌────────────────┬────────────────┬────────────────┐
│                │                │                │
├────────────────┼────────────────┼────────────────┤
│                │                │                │
├────────────────┼────────────────┼────────────────┤
│                │                │                │
└────────────────┴────────────────┴────────────────┘
```

zago 的表格模式是為了由框線組成的視覺表格（Grid Table）設計，而不是 Markdown 的那種語意表格（所謂的 Pipe Table）。Markdown 表格在呈現資料時雖然很好用，但也有其限制：

- 不能合併儲存格
- 不能畫格子之間的關係
- 處理多行資料很麻煩

為此，zago 強化了視覺表格的相關功能。

進入表格模式後：

- 上下左右按鍵移動游標，但是不會超過儲存格
- Page Up/Page Down/Home/End 都不會超過儲存格
- 可以用 `Tab` 按鍵，跳到下一個格子
- 如果游標到了邊緣，按了上下左右方向鍵，也會嘗試移動到相鄰的格子中
- 如果按下 `Ctrl + J`，就會將格子中的文字置中
- 如前所述，在表格模式下，也可以使用 `FILL` 命令填入內容。

### 調整儲存格大小

![調整儲存格大小](vhs/table_size.gif)

在表格模式下

- Ctrl + Shift + 左右方向鍵，可以調整格子寬度
- Ctrl + Shift + 上下方向鍵，可以調整格子高度

至於 Shift + 左右方向鍵，則可以用來選取文字內容，用於複製貼上。

### Markdown 表格

zago 也支援 Markdown 的表格編輯，像是在這段文字中：

```markdown
| This | is | a | Table |
| -
| Just | another | Table | 
```

按下 Tab，就會形成排版過的 Markdown 表格。

```markdown
| This | is      | a     | Table |
| ---- | ------- | ----- | ----- |
| Just | another | Table |       |
```

## 小計算機

![小計算機](vhs/cal.gif)

zago 也包含簡單的計算功能。您可以按下 ESC 進入命令列之後，直接輸入四則運算，像是 `1 + 2 * 3`，按下 Enter，就會在底部狀態列顯示計算結果。如果您想將運算結果送入文字區，就在前面加上 `Type`，像是 `Type 1 + 2 * 3`，就會在游標位置打出 `7`。

## 繪圖時加上樣式

> [!NOTE]
> 在這之後都是比較進階的內容，如果您沒有進階需求，可以跳過後面的部分。

zago 中有以下框線樣式

- 單線框（single）

  ```text
  ┌────────┐
  │        │
  └────────┘
  ```

- 雙線框（double）

  ```text
  ╔════════╗
  ║        ║
  ╚════════╝
  ```

- 單線圓角（round）

  ```text
  ╭────────╮  
  │        │
  ╰────────╯
  ```

- 雙線圓角（double-round）

  ```text
  ╭════════╮
  ║        ║
  ╰════════╯
  ```

- ASCII

  ```text
  +--------+
  |        |
  +--------+
  ```

在非 ascii 格式時，支援以下箭頭樣式

- 實心（solid）

  ```text
  ─────────▶
  ```

- 細線（Stemmed）

  ```text
  ─────────→
  ```

- 空心（Hollow）

  ```text
  ─────────▷
  ```

- 微型（small）

  ```text
  ─────────▸
  ```

在 zago 的主要繪圖命令上，都可以加上參數，像是 BOX 可以加上寬度、高度、風格等參數，像是 `BOX 20 4 ROUND`，就會畫出一個寬 20 高 4 的圓角方框。

- **`BOX [width] [height] [style]`**：繪製文字方框。寬度與高度可自動依文字計算。風格支援 `ROUND` (圓角), `DOUBLE` (雙框線), `ASCII` (+-|+)。
- **`DRAWBOX [width] [height] [style]`**：繪製方框，但直接覆蓋背景內容而非向右擠開文字。
- **`LINE [length] [style]`**：向右繪製橫向連接線。如果不指定長度，zago 會自動偵測並延伸連結到同行的下一個框線或文字。支援 `ARROW` (箭頭), `DOUBLE`, `ASCII` 等。
- **`VLINE [length] [style]`**：向下繪製垂直連接線。如果不指定長度，zago 會自動向下延伸連結到下一個物件。
- **`TABLE [rows] [cols]`**：在游標位置繪製指定行列數的純文字網格表格。
- **`FILL "text`**：在目前選取區塊或框線格子內進行文字填滿 (Flood-fill)。
- **`GOTO row col`**：將游標移動到指定的行與欄。

## .zagorc 設定檔

`zago` 支援使用設定檔來自訂編輯器行為、預設模式、快速鍵綁定以及啟動巨集。`zago` 會依序讀取兩個位置的設定檔：

1. **`~/.zagorc`**：使用者全域設定檔。
2. **`./.zagorc`**：專案目錄內的區域設定檔（會覆蓋全域設定）。

### 產生預設設定檔

您可以在終端機執行以下命令，自動在 `~/.zagorc` 產生帶有詳細註解的預設範本：

```shell
zago --init
```

或是指定安裝在專案目錄：

```shell
zago --init ./.zagorc
```

### 設定指令語法

設定檔採用類似 GNU Nano 的簡潔行導向語法：

```nanorc
# 編輯器選項設定
set tabsize 4
set tabstospaces
set wrap 80
set canvas-mode on
set trim-trailing-whitespace on
set lang zh_TW
set spell-language en_US

# 載入額外 Nano 語法高亮檔
include "/opt/homebrew/share/nano/*.nanorc"
```

常見的設定項目包括：

- **`set wrap <數字>`**：設定自動換行欄數（預設 80）。
- **`set canvas-mode on/off`**：設定開新檔案時是否預設啟動畫布模式。
- **`set trim-trailing-whitespace on/off`**：存檔時自動清除行尾多餘空白。
- **`set lang zh_TW / en`**：設定介面顯示語言。
- **`set spell-language en_US`**：設定拼字檢查預設語系。

## 進階：快捷繪圖與自動化命令

除了手動按方向鍵畫圖外，`zago` 內建了一套直覺的文字排版與繪圖命令。您不需要任何程式設計背景，這些命令讀起來就像是自然的編輯動作：在前面提到，您可以輸入 `BOX`、`LINE` 等命令，其實就是在寫程式！

### 執行命令的方式

1. **ESC 命令列 (Command Line)**：按 `ESC` 進入命令列，直接輸入命令按下 `Enter` 即可執行—在前面的範例中，您已經試過 `box "Hello, zago!"` 了！
2. **在編輯器中直接執行 (Eval at Cursor)**：在編輯器中將游標移到含有指令的文字行，或是選取一段指令文字（甚至是 Markdown 內的 ```` ```logo ```` 程式碼區塊），按下 **`Ctrl + Q`** 即可立刻執行！
3. **一鍵復原 (Undo)**：所有指令產生的內容修改，皆可按 **`Ctrl + Z`** 一步完整復原。

#### Headless 模式（命令列直接執行

不開啟互動式編輯器，直接在終端機執行 LOGO 程式碼並將結果輸出到 stdout，適合用於腳本自動化與管線處理（pipeline）。

- **`-e` / `--eval`**：直接執行一段 LOGO 程式碼字串。

  ```sh
  zago -e 'REPEAT 3 [ TYPE "Hello CHAR 10 ]'
  ```

- **`-s` / `--script` / `--run`**：執行指定的 LOGO 腳本檔案。

  ```sh
  zago --script my_script.logo
  ```

### 最常用的文字輸出與狀態列指令 (`TYPE` 與 `SHOW`)

在輸入指令時，最基礎且最常用到的就是 **`TYPE`** 與 **`SHOW`**：

- **`TYPE "內容`**（或 `PRINT`）：將指定的文字或計算結果，**直接打在編輯器游標所在的位置**（會寫入檔案）。
    - `TYPE "Hello`（在游標位置插入 Hello）
    - `TYPE :title`（將變數 `:title` 的文字打在畫面上）
    - `REPEAT 5 [ TYPE "* " ]`（連續打出 5 個星號）
- **`SHOW "內容`**：在螢幕**底部的狀態列**顯示提示訊息或數值，**不會**修改檔案內容。
    - `SHOW "Done!`（在底部狀態列顯示 Done!）
    - `SHOW :w`（在底部狀態列顯示變數 `:w` 的數值）

### 海龜筆觸控制 (Turtle Primitives)

如果您習慣像是持筆劃線的控制方式，也可以使用海龜控制指令：

- **`PD` (Pen Down 下筆)** / **`PU` (Pen Up 提筆)**：下筆狀態下移動海龜會自動劃出 ANSI 框線，並自動進行轉角與 T 型接頭融合。
- **`FD 距離`** / **`BK 距離`**：前進 / 後退指定字元距離。
- **`RT 角度`** / **`LT 角度`**：右轉 / 左轉 90 度。
- **`SETH 朝向`**：設定朝向（`UP`, `DOWN`, `LEFT`, `RIGHT`）。

### 常用自動化小技巧

當您的文件排版需求變大時，`zago` 也提供變數、迴圈與巨集，幫助您自動化重複的工作：

#### 變數 (`MAKE` 與 `:變數`)

```logo
MAKE "w 20
BOX :w 4 ROUND
```

#### 取得游標位置與狀態 (`ROW`, `COL`, `GETLINE`)

在撰寫較複雜的排版巨集時，常需要記錄目前的游標位置，繪圖後再回到原位，或是取得目前行的文字內容：

- **`ROW`（或 `LINE.NO`）**：取得游標目前的「行號」（從 1 開始數）。
- **`COL`**：取得游標目前的「欄號」（從 1 開始數）。
- **`GETLINE`**：取得目前游標所在行的文字內容（亦可接指定行號如 `GETLINE 5`）。
- **`LINECOUNT`**：取得整個檔案的總行數。

```logo
# 1. 記錄目前的游標行號與欄號
MAKE "r ROW
MAKE "c COL

# 2. 移動到其他位置繪圖
GOTO 10 5
BOX "Notice"

# 3. 繪製完成後回到原本的位置
GOTO :r :c
```

#### 重複執行與清單走訪 (`REPEAT` 與 `FOREACH`)

在迴圈或走訪清單時，zago 提供幾個方便的內建記號，讓您不用手動管理計數器：

- **`:#`（或 `:repcount`）**：在 `REPEAT` 迴圈中，**`:#`** 代表目前的「迴圈次數」（從 1 開始，如 1, 2, 3...）。
    - `REPEAT 5 [ TYPE :# TYPE ". Item " ]` $\rightarrow$ 在檔案中自動打出 `1. Item 2. Item 3. Item 4. Item 5. Item`
- **`?`（或 `?1`）**：在 `FOREACH` 或 `MAP` 走訪清單時，**`?`** 代表「目前走訪到的這項內容」。
    - `FOREACH ["Alice" "Bob" "Charlie"] [ BOX ? 10 VLINE 3 ]` $\rightarrow$ 依序印出 Alice, Bob, Charlie 的方框
- **多變數模板記號 `?1`, `?2`, `?3`**：當處理雙變數運算（如 `REDUCE` 累加）或多組清單組合（如 `CROSSMAP` 組合）時，**`?1`** 代表第 1 個元素或累加值，**`?2`** 代表第 2 個元素，以此類推。
    - `SHOW REDUCE [?1 + ?2] [1 2 3 4]` $\rightarrow$ 底部狀態列顯示 `10`（`?1` 為目前累加值，`?2` 為下一個數值）

```logo
# 印出 1 ~ 3 的編號清單
REPEAT 3 [ TYPE :# TYPE ". " TYPE "Item" NL ]

# 走訪清單繪製方框
FOREACH ["Alice" "Bob" "Charlie"] [ BOX ? 10 VLINE 3 ]
```

#### 自訂組合巨集與遞迴呼叫 (`TO ... END`)

您可以使用 `TO 名稱 :參數1 :參數2 ... END` 來自訂組合巨集。巨集內還**支援程序遞迴呼叫 (Recursion)**，可以呼叫自身來處理階層樹狀排版或遞迴運算：

```logo
TO CONNECT_BOXES :title1 :title2
  BOX :title1
  MOVE DOWN
  LINE ARROW 6
  MOVE LEFT 6
  MOVE UP
  TYPE "      "
  BOX :title2
END

# 執行自訂巨集
CONNECT_BOXES "Client" "Server"
```

##### 遞迴呼叫範例 (Recursion)

自訂程序可以使用 `OUTPUT` 回傳數值，或使用 `STOP` 中斷執行，輕鬆寫出遞迴邏輯：

```logo
# 遞迴計算階乘 (Factorial)
TO FACTORIAL :n
  IF :n <= 1 [ OUTPUT 1 ]
  OUTPUT :n * FACTORIAL (:n - 1)
END

SHOW FACTORIAL 5    ; 底部狀態列顯示 120
```

## 進階 .zagorc 設定

### 鍵盤快速鍵綁定 (`bind` / `unbind`)

您可以使用 `bind` 指令自訂快速鍵。按鍵語法支援 Nano 風格：

- Control 鍵：`^O`, `^K`, `^U`, `^J` 等
- Alt / Meta 鍵：`alt-w`, `alt-r`, `M-W`, `M-V` 等
- 功能鍵與特殊鍵：`F1`～`F12`, `Esc`, `Tab`, `Enter`, `Backspace`, `Delete`

快速鍵可以綁定到全域指令或 LOGO 巨集：

```nanorc
# 將 Alt+W 綁定到段落重排 (justify)
bind alt-w edit.justify

# 將 Alt+B 綁定到快速繪製 30x4 的圓角方框巨集
bind alt-b macro: BOX 30 4 ROUND

# 將 Alt+H 綁定到單行 LOGO 程式碼 (跳至行首並插入 Markdown 標題記號)
bind alt-h logo: MOVE HOME TYPE "# " MOVE END
```

### 啟動 LOGO 前導碼 (`logo-prelude`)

您可以在 `.zagorc` 中定義自訂的 LOGO 變數與程序 (Procedures)，這些定義會在 `zago` 啟動時自動載入，供日後在命令列或快速鍵中直接呼叫：

```nanorc
logo-prelude
MAKE "boxWidth 30

TO MYBOX :title
  BOX :boxWidth 4 ROUND
  MOVE LEFT (:boxWidth - 1) MOVE UP 2
  FILL :title
END
endlogo
```

您也可以使用 `logo-script` 定義具名巨集區塊並綁定到快速鍵：

```nanorc
logo-script insert-header
BOX 40 3 ROUND
MOVE LEFT 38 MOVE UP 1
FILL "Title
endlogo

bind alt-t logo:insert-header
```

## 進階 Editor LOGO

對於想要撰寫複雜編輯巨集或批次排版腳本的使用者，Editor LOGO 提供了完整的資料型態、陣列與高階清單處理函式。

### 資料型態與表示法

Editor LOGO 支援以下幾種基礎資料型態：

#### 1. 字串與單字 (Words / Strings)

在 LOGO 中，字串可以採用多種靈活的寫法：

- **前綴雙引號（UCBLogo 慣例）**：單一單字前加上 `"` 即可，不需結尾引號（例如 `"Hello` 或 `"round`）。
- **完整雙引號字串**：含有空白的文字可以用雙引號包起來（例如 `"Hello World"`）。
- **裸單字 (Bare Words)**：在許多繪圖與佈局指令中，可以直接寫文字（例如 `BOX Hello` 或 `GOTO 10 5`）。

```logo
TYPE "Hello
TYPE "Hello World"
SHOW WORD "Page: " :pageNo
```

#### 2. 數值與算術運算 (Numbers & Math)

支援整數與浮點數，提供完整的算術運算子與數學函式：

- 算術運算：`+`, `-`, `*`, `/`, `%` (取餘數), `^` 或 `POWER` (次方)
- 數學函式：`SQRT` (開根號), `ABS` (絕對值), `ROUND` (四捨五入), `SIN`, `COS`, `TAN`

```logo
MAKE "w 10 + 5
SHOW :w * 2
SHOW SQRT 16
```

#### 3. 清單與陣列 (Lists)

清單使用中括號 `[ ... ]` 包裹，元素間以空白分隔：

- 清單表示法：`[1 2 3 4 5]` 或 `["Alice" "Bob" "Charlie"]`
- 清單操作指令：
    - **`FIRST list`**：取得第一個元素。
    - **`LAST list`**：取得最後一個元素。
    - **`BUTFIRST list`**（簡寫 `BF`）：取得第一個元素以外的所有元素。
    - **`BUTLAST list`**（簡寫 `BL`）：取得最後一個元素以外的所有元素。
    - **`ITEM n list`**：取得第 n 個元素（1-based）。
    - **`COUNT list`**：取得清單的元素總數。
    - **`ISEQ start end`**（或 `RANGE`）：產生指定範圍的數字清單（例如 `ISEQ 1 5` $\rightarrow$ `[1 2 3 4 5]`）。

```logo
MAKE "items ["Apple" "Banana" "Cherry"]
SHOW FIRST :items       ; 印出 Apple
SHOW ITEM 2 :items      ; 印出 Banana
SHOW COUNT :items       ; 印出 3
```

### 高階清單處理與函數 (Higher-Order Functions)

Editor LOGO 支援類似函數式程式語言的高階清單處理指令，非常適合用在複雜的批量排版或資料轉換上：

#### 1. `MAP template list` (元素轉換)

對清單中的每個元素進行運算，並回傳一個轉換後的新清單（使用 `?` 代表目前元素）：

```logo
MAKE "nums [1 2 3 4]
MAKE "squares MAP [? * ?] :nums
SHOW :squares           ; 狀態列顯示 [1 4 9 16]
```

#### 2. `FILTER template list` (條件篩選)

依條件篩選清單內的元素，保留結果為真（非 0）的項目：

```logo
MAKE "nums [1 5 12 3 8]
MAKE "bigNums FILTER [? > 5] :nums
SHOW :bigNums          ; 狀態列顯示 [12 8]
```

#### 3. `REDUCE template list` (折疊/累加)

將清單元素依指定的二元運算折疊為單一數值（使用 `?1` 代表目前累加值，`?2` 代表下一個項目）：

```logo
MAKE "nums [1 2 3 4 5]
MAKE "total REDUCE [?1 + ?2] :nums
SHOW :total            ; 狀態列顯示 15
```

#### 4. `SORT list [ASC|DESC]` (清單排序)

對數字或字串清單進行自動排序：

```logo
SHOW SORT [3 1 4 2 5]           ; 顯示 [1 2 3 4 5]
SHOW SORT DESC ["b" "a" "c"]     ; 顯示 ["c" "b" "a"]
```

### 進階流程控制與迴圈

除了 `REPEAT` 與 `FOREACH` 外，還支援以下流程控制指令：

#### 1. 條件分支 (`IF` 與 `IFELSE`)

```logo
IF :lineCount > 10 [
  SHOW "Document is long"
]

IFELSE :mode == "round" [
  BOX "Title" ROUND
] [
  BOX "Title" DOUBLE
]
```

#### 2. `WHILE` 與 `UNTIL` 迴圈

當條件成立時持續重複執行區塊：

```logo
MAKE "i 1
WHILE [ :i <= 5 ] [
  TYPE :i TYPE " "
  MAKE "i :i + 1
]
```

#### 3. `FOR` 與 `DOTIMES` 範圍迴圈

- **`FOR [變數 起始 結束 步長] [ 區塊 ]`**：

  ```logo
  FOR [i 1 5 1] [
    TYPE :i TYPE ". "
  ]
  ```

- **`DOTIMES [變數 次數] [ 區塊 ]`**（從 0 執行到 count - 1）：

  ```logo
  DOTIMES [i 3] [
    TYPE :i TYPE " "   ; 打出 0 1 2
  ]
  ```

> [!NOTE]
> 為了避免無窮迴圈與遞迴炸堆疊造成編輯器卡死，`zago` 的所有迴圈設有 **10,000 次最大執行次數限制**，程序遞迴呼叫 (Procedure Recursion) 也設有 **256 層最大呼叫深度限制**。若超過限制，編輯器會安全終止並在狀態列發出警示。

### 系統與日期時間查詢

在寫檔案標頭、日誌或範本巨集時，可以使用以下系統與文字查詢指令：

- **`DATE`**：回傳當前日期（格式 `YYYY/MM/DD`）。
- **`TIME`**：回傳當前時間（格式 `HH:mm`）。
- **`SELECTION`**：回傳目前在編輯器中選取的文字內容。
- **`ISMODIFIED`**：查詢目前 Buffer 是否有修改（回傳 `1` 或 `0`）。

```logo
# 自動在游標位置插入日期與時間標籤
TYPE "Created at: "
TYPE DATE
TYPE " "
TYPE TIME
```

# 搭配 UNIX pipe 使用

您可以將 zago 與其他 UNIX 工具結合使用，透過管線 (pipe) 將文字輸入到 zago，或將 zago 的輸出導向其他程式。這使得 zago 不僅是一個互動式編輯器，也能作為文字處理的自動化工具。

使用 pipe 將文字傳縙到 `zago -e` 時，會在 zago 編輯器中的 buffer，填入這些文字。您可以用 `BUFFERTEXT` 命令，拿到這些文字，如果您不需要這些文字，可以在存入變數後，使用 `CLEARBUFFER` 清除 buffer 內容。

例如

```sh
uname  -a | zago -e 'make "c buffertext clearbuffer move end nl box trim :c double'
```

可以畫出這樣的內容

```text
╔═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
║ Darwin Mac 25.5.0 Darwin Kernel Version 25.5.0: Tue Jun  9 22:26:22 PDT 2026; root:xnu-12377.121.10~1/RELEASE_ARM64_T8132 arm64 ║
╚═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════╝
```