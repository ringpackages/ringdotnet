# Avalonia samples

[Avalonia](https://avaloniaui.net) is a cross platform GUI library for .NET: windows, controls, layout, drawing and themes on Windows, Linux and macOS. These samples use it from Ring with objects and the dot operator, the way the Forms and WPF samples do.

```
ring 02_button_click.ring
```

The first run restores the Avalonia packages from nuget.org and makes the Ring classes of them (a few minutes, once); the next runs only load them. A program that runs with `--selftest` checks itself and closes: `ring 02_button_click.ring --selftest` prints `SELFTEST OK`. The checks of a program are in `selftest/<program>.ring`.

## The helpers

`avalonia.ring` is loaded by every program (`load "avalonia.ring"`, in an application `load "../../avalonia.ring"`):

| Function | What it does |
|---|---|
| `avUse()` | restores and loads Avalonia, starts the platform of the system with the Fluent theme, imports the namespaces |
| `avWindow(title, width, height)` | a window, centered on the screen |
| `avText(text)`, `avButton(text, code)` | a `TextBlock`, a `Button` that runs Ring code when it is clicked |
| `avBrush("#336699")`, `avThickness(8)`, `avMargin(l, t, r, b)` | a brush, a thickness for a margin or a padding |
| `avRun(window)` | shows the window and runs the loop of the application until it is closed |
| `avPump()` | runs the events that wait in the queue of the loop (a check that changes a text and then looks at what its event did) |

Events are connected with `setClickEvent("code")`, `setTextChangedEvent("code")`, `setKeyDownEvent("keyDown(aDotNetArgs[2].Key)")` and so on: the code is Ring code, `aDotNetArgs` has the sender and the arguments of the event.

## The samples

| Program | What it shows |
|---|---|
| `01_hello_window.ring` | a window with a text |
| `02_button_click.ring` | a button and its Click event |
| `03_slider_text.ring` | a slider and a progress bar that follow each other |
| `04_checkbox_radio.ring` | check boxes and radio buttons |
| `05_list_combo.ring` | a list box and a combo box |
| `06_layouts.ring` | Grid, DockPanel, WrapPanel and StackPanel |
| `07_shapes.ring` | shapes on a Canvas: rectangle, ellipse, line, polygon, path |
| `08_menu_tabs.ring` | a menu with commands and a tab control |
| `09_timer_progress.ring` | a `DispatcherTimer` that fills a progress bar |
| `10_textbox_echo.ring` | text boxes: TextChanged, a password box, a multi-line box |
| `11_pointer_drawing.ring` | the pointer events: circles by click, lines by drag |
| `12_keyboard.ring` | the keyboard: the arrow keys move a square |
| `13_numeric_updown.ring` | number boxes (NumericUpDown): a quantity and a price give a total |
| `14_toggle_switch.ring` | toggle switches in a settings panel |
| `15_date_picker.ring` | a date picker: the weekday and the days to a date |
| `16_expander.ring` | sections that open and close |
| `17_scrollviewer.ring` | a scroll viewer and the offset of its content |
| `18_treeview.ring` | a tree of folders and files |
| `19_tooltips.ring` | tool tips |
| `20_context_menu.ring` | a context menu (the right button) on a text box |
| `21_borders_shadows.ring` | borders, corner radius and a shadow |
| `22_gradients.ring` | linear and radial gradients |
| `23_transforms.ring` | rotate, scale and skew with sliders |
| `24_dialogs.ring` | a dialog window that gives its answer back |
| `25_window_state.ring` | the title, size, state and position of a window |
| `26_multi_window.ring` | several windows at once |
| `27_text_formatting.ring` | size, weight, style, wrapping and alignment of text |
| `28_rich_text.ring` | a text block with runs of different formats |
| `29_drawing_image.ring` | a picture made of drawings (DrawingImage) |
| `30_uniform_grid.ring` | a uniform grid that changes its size |
| `31_viewbox.ring` | a viewbox and its Stretch property |
| `32_grid_splitter.ring` | a grid splitter between two panes |
| `33_carousel.ring` | a carousel of pages |
| `34_theme_variants.ring` | the light and the dark theme |
| `35_toggle_repeat.ring` | a toggle button and a repeat button |
| `36_listbox_multi.ring` | a list box with several selected items |
| `37_keyboard_shortcuts.ring` | Ctrl+key shortcuts with the KeyDown event |
| `38_focus.ring` | the focus of text boxes and its events |

## The applications

| Folder | What it is |
|---|---|
| `apps/AgeCalculator` | years, months and days from a date of birth |
| `apps/AnalogClock` | a clock face with hands that turn |
| `apps/BMICalculator` | body mass index and its class |
| `apps/BinaryConverter` | decimal, binary, octal and hexadecimal |
| `apps/Calculator` | a calculator with a grid of buttons |
| `apps/ColorMixer` | three sliders make a color; a typed code moves the sliders |
| `apps/Countdown` | a timer with a progress bar |
| `apps/DiceRoller` | dice drawn with dots |
| `apps/EightQueens` | all 92 solutions of the eight queens puzzle |
| `apps/FifteenPuzzle` | slide the tiles into order |
| `apps/Game2048` | slide and join the tiles |
| `apps/GameOfLife` | cells that live and die; click to draw |
| `apps/Hangman` | guess the word, the drawing grows |
| `apps/LightsOut` | a 5 x 5 puzzle |
| `apps/LoanCalculator` | the monthly payment and a table of months |
| `apps/MemoryGame` | eight pairs of cards |
| `apps/NumberGuess` | guess a number from 1 to 100 |
| `apps/Paint` | draw with the pointer: colors, brush size, undo |
| `apps/PasswordGenerator` | a password with a strength bar |
| `apps/Pong` | you against the computer, first to five |
| `apps/QuizApp` | five questions with radio buttons |
| `apps/RockPaperScissors` | against the computer, with a score |
| `apps/RomanNumerals` | numbers and Roman numerals both ways |
| `apps/Snake` | arrow keys or W A S D |
| `apps/Stopwatch` | start, stop, lap and reset |
| `apps/TemperatureConverter` | Celsius, Fahrenheit and Kelvin that follow each other |
| `apps/TicTacToe` | two players or the computer |
| `apps/TipCalculator` | the tip, the total and what each person pays |
| `apps/TodoList` | tasks that are added, marked done, removed and filtered |
| `apps/TowersOfHanoi` | move the disks; Solve shows the shortest way |
| `apps/UnitConverter` | lengths, weights and volumes |
| `apps/WordCounter` | characters, words, lines and the most used words as you type |

The tests of the folder `packages` (`pkgtest_avalonia_*.ring`) use Avalonia without a screen: its headless platform runs controls and layout inside a test.
