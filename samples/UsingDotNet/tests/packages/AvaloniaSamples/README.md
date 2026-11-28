# Avalonia samples

52 samples and 51 applications, each one runs itself as a test (`--selftest`).
[Avalonia](https://avaloniaui.net) is a cross platform GUI library for .NET: windows, controls, layout, drawing and themes on Windows, Linux and macOS. These samples use it from Ring with objects and the dot operator, the way the Forms and WPF samples do.

```
ring 02_button_click.ring
```

The first run restores the Avalonia packages from nuget.org and makes the Ring classes of them (a few minutes, once); the next runs only load them. A program that runs with `--selftest` checks itself and closes: `ring 02_button_click.ring --selftest` prints `SELFTEST OK`. The checks of a program are in `selftest/<program>.ring`.

On Linux the programs need a display and the system libraries `libICE` and `libSM` (Debian and Ubuntu: `sudo apt install libice6 libsm6`).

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
| `01_hello_window.ring` | The smallest Avalonia program: a window with a text |
| `02_button_click.ring` | A button counts its clicks (the Click event runs Ring code) |
| `03_slider_text.ring` | A slider and a progress bar that follow each other: the ValueChanged event of the slider |
| `04_checkbox_radio.ring` | Check boxes and radio buttons: the IsCheckedChanged event |
| `05_list_combo.ring` | A list box and a combo box: the SelectionChanged event |
| `06_layouts.ring` | Layouts: a Grid with sized columns and rows, a DockPanel, a WrapPanel and a StackPanel |
| `07_shapes.ring` | Shapes on a Canvas: a rectangle, an ellipse, a line, a polygon and a path made from path text |
| `08_menu_tabs.ring` | A menu with commands (the Click event of a menu item) and a tab control |
| `09_timer_progress.ring` | A timer (DispatcherTimer) fills a progress bar; a button starts and stops it |
| `10_textbox_echo.ring` | Text boxes: the TextChanged event, a password box, a multi-line box, a read-only box and the Watermark |
| `11_pointer_drawing.ring` | Drawing with the pointer: a click on the canvas adds a circle, a drag draws a line; the pointer events give... |
| `12_keyboard.ring` | The keyboard: the arrow keys move a square on a canvas, the other keys are shown (the KeyDown event of the... |
| `13_numeric_updown.ring` | Number boxes (NumericUpDown): a quantity and a price give a total; the ValueChanged event runs when a value... |
| `14_toggle_switch.ring` | Toggle switches: a settings panel; each switch has a text for each state |
| `15_date_picker.ring` | A date picker (CalendarDatePicker): the days to a date and the weekday of a date |
| `16_expander.ring` | Expanders: sections that open and close (the Expanded and Collapsed events) |
| `17_scrollviewer.ring` | A scroll viewer: a long list of lines in a small window; buttons scroll to the top and to the end |
| `18_treeview.ring` | A tree view: folders and files; selecting an item shows its path |
| `19_tooltips.ring` | Tool tips: a text that appears when the pointer rests on a control |
| `20_context_menu.ring` | A context menu (the right button) on a text box: commands that change the text |
| `21_borders_shadows.ring` | Borders: thickness, corner radius, background and a shadow (BoxShadow); a slider changes the radius |
| `22_gradients.ring` | Gradients: a linear gradient and a radial gradient; the stops are a list that the program changes |
| `23_transforms.ring` | Transforms: a rectangle is rotated, scaled and skewed with sliders (RenderTransform and a TransformGroup) |
| `24_dialogs.ring` | A second window: a dialog that is shown on top of the main window; it gives its answer back when it closes |
| `25_window_state.ring` | The window: its title, size, state and position are properties that the program reads and changes |
| `26_multi_window.ring` | Several windows: the main window opens note windows; each one keeps its own text; closing the main window e... |
| `27_text_formatting.ring` | Text formatting: size, weight, style, wrapping, trimming and alignment of a TextBlock |
| `28_rich_text.ring` | Rich text: one TextBlock with runs of different formats (Inlines: Run, Bold, Italic, Underline, LineBreak) |
| `29_drawing_image.ring` | A picture made of drawings (DrawingImage): geometries with brushes and pens, shown by an Image control |
| `30_uniform_grid.ring` | A uniform grid: cells of the same size; a button grid whose size changes with a slider |
| `31_viewbox.ring` | A viewbox: its content is scaled to the space that it has; the Stretch property tells how |
| `32_grid_splitter.ring` | A grid splitter: the bar between two columns; dragging it changes their widths (here a slider does the same) |
| `33_carousel.ring` | A carousel: one page at a time; the buttons go to the next and the previous page |
| `34_theme_variants.ring` | Themes: the application switches between the light and the dark variant of the Fluent theme; the window fol... |
| `35_toggle_repeat.ring` | A toggle button and a repeat button: the toggle keeps its state, the repeat button clicks again and again w... |
| `36_listbox_multi.ring` | A list box with several selected items: select all, none, invert; the selected items are counted |
| `37_keyboard_shortcuts.ring` | Keyboard shortcuts: Ctrl+N, Ctrl+S and Ctrl+Q with the KeyDown event of the window (the key and its modifiers) |
| `38_focus.ring` | Focus: the text boxes tell when they get and lose the focus; a button moves the focus to a box |
| `39_autocomplete.ring` | An auto complete box: the text is completed from a list of items that a .NET list holds |
| `40_calendar_control.ring` | A calendar control: the selected date and the month that is shown; the program counts the weekdays of the m... |
| `41_flyout.ring` | A flyout: a small panel that opens next to a button with a question and two answers |
| `42_slider_ticks.ring` | Sliders: ticks every 10 and a value that is shown rounded to the nearest tick, a free slider and a vertical... |
| `43_progress_bars.ring` | Progress bars: horizontal, vertical, with a text, and indeterminate; a button advances them |
| `44_path_icons.ring` | Icons made from path text (PathIcon): buttons with an icon and a text; the icon color follows the button |
| `45_canvas_zindex.ring` | Overlapping shapes on a canvas: the Z index tells which one is in front; a click brings a shape to the front |
| `46_menu_checkable.ring` | A menu with items that can be checked: check boxes (View) and a group of radio items (Size); the status sho... |
| `47_binding.ring` | Bindings: a text that follows the value of a slider, with no code that runs when the slider moves (the bind... |
| `48_style_classes.ring` | Style classes: the Classes of a control choose styles of the theme (accent buttons, a heading); a check box... |
| `49_text_trimming.ring` | Long text in a narrow space: wrapping, trimming with an ellipsis and a limit of lines; a slider changes the... |
| `50_grid_spans.ring` | A grid with rows and columns of different sizes (fixed, auto and star) and children that span several cells |
| `51_opacity_visibility.ring` | Opacity, visibility and enabled: a slider fades a box, check boxes hide and disable a button; a hidden cont... |
| `52_alignment_margins.ring` | Alignment and margins: a box in a bigger space; the alignments and the margin change where it is and how bi... |

## The applications

| Folder | What it is |
|---|---|
| `apps/AddressBook` | An address book: a list of contacts with a search box and a form; add, change and delete contacts |
| `apps/AgeCalculator` | Age calculator: the date of birth gives the age in years, months and days, the days lived and the days to t... |
| `apps/AnalogClock` | An analog clock: a face with twelve marks and three hands (lines) that turn every second; the digital time... |
| `apps/BMICalculator` | Body mass index: the weight in kilograms and the height in centimeters give the index and its class |
| `apps/BankAccount` | A bank account: deposits and withdrawals with a history; a withdrawal of more than the balance is refused;... |
| `apps/BinaryConverter` | Number bases: a whole number in decimal, binary, octal and hexadecimal; type in one box and the others follow |
| `apps/Breakout` | Breakout: a ball breaks the bricks; the paddle follows the left and right keys (or A and D); three lives |
| `apps/Calculator` | A calculator: a display and a grid of buttons; each button calls press() with its key |
| `apps/ChatBubbles` | A chat with bubbles: your messages on the right, the replies of a simple bot on the left; the list scrolls... |
| `apps/ColorMixer` | A color mixer: three sliders make a color, a rectangle shows it, its code is written as text; a code that i... |
| `apps/ColorPalette` | Color palette: a grid of colors made from hue, saturation and lightness; a click shows the code and the RGB... |
| `apps/Countdown` | Countdown: set minutes and seconds, start, pause and reset; the timer ticks every second and the bar shows... |
| `apps/DiceRoller` | Dice roller: roll one to six dice (the dots are drawn with ellipses), the sum is shown and the rolls are co... |
| `apps/EightQueens` | Eight queens: a chess board where the program finds every way to put eight queens that do not attack each o... |
| `apps/ExpenseTracker` | Expense tracker: add expenses with a category; the total, the total of each category and a bar for each cat... |
| `apps/FifteenPuzzle` | Fifteen puzzle: slide the tiles into the empty cell to put the numbers in order |
| `apps/FlashCards` | Flash cards: a question on a card; Flip shows the answer; mark the card as known or to review; the known ca... |
| `apps/Game2048` | 2048: the arrow keys (or W A S D) slide the tiles; two equal tiles that meet join into one; reach 2048 |
| `apps/GameOfLife` | The game of life: cells live or die by the number of living neighbors; click a cell to change it, press Run... |
| `apps/Hangman` | Hangman: guess the word letter by letter; each wrong letter adds a part to the drawing |
| `apps/KanbanBoard` | A kanban board: three columns (To do, Doing, Done) with cards; add a card, move the selected card to the ne... |
| `apps/LightsOut` | Lights out: a press toggles the cell and its four neighbors; turn all the lights off |
| `apps/LoanCalculator` | Loan calculator: the amount, the yearly rate and the years give the monthly payment, the total and the inte... |
| `apps/LoginForm` | A login and registration form with validation: the rules are checked as you type and the button is enabled... |
| `apps/MemoryGame` | Memory game: eight pairs of cards face down; turn two at a time, a pair stays open; the moves are counted |
| `apps/Metronome` | Metronome: a tempo from 40 to 220 beats a minute, a light that moves with each beat and the beats of a bar... |
| `apps/Minesweeper` | Minesweeper: open the cells without a mine; a number tells how many mines touch the cell; the Flag check bo... |
| `apps/MorseCode` | Morse code: a text becomes dots and dashes and back; the Play button shows the signal on a light that goes... |
| `apps/Notepad` | Notepad: a text editor with a menu (new, open, save, quit; cut, find; word wrap), a status bar and a find b... |
| `apps/NumberGuess` | Number guess: the program thinks of a number from 1 to 100; every guess gets a hint and the guesses are cou... |
| `apps/Paint` | Paint: draw with the pointer on a canvas; a color, a brush size, undo and clear |
| `apps/PasswordGenerator` | Password generator: the length and the kinds of characters; the strength is shown with a bar |
| `apps/Pomodoro` | Pomodoro: work sessions and breaks; the timer counts the seconds, a ring (a ProgressBar) shows the time tha... |
| `apps/Pong` | Pong: you play the left paddle with W and S (or Q and A), the computer plays the right one; the ball speeds... |
| `apps/QuizApp` | A quiz: a question with four answers (radio buttons), the score, and a result at the end |
| `apps/ReactionTest` | Reaction test: wait for the red box to turn green and click as fast as you can; clicking too early is a fal... |
| `apps/RockPaperScissors` | Rock, paper, scissors against the computer: three buttons, the choice of the computer, the result and the s... |
| `apps/RomanNumerals` | Roman numerals: a number from 1 to 3999 becomes a Roman numeral and a Roman numeral becomes a number, as yo... |
| `apps/ShoppingCart` | A shopping cart: products with prices; add them to the cart, change the quantity, remove them; the subtotal... |
| `apps/Slideshow` | Slideshow: colored slides with titles in a carousel; Play changes the slide with a timer; the dots show whe... |
| `apps/Snake` | Snake: the arrow keys (or W A S D) steer the snake, it grows when it eats the food and the game ends when i... |
| `apps/Stopwatch` | Stopwatch: start, stop, lap and reset; the time is read from a .NET Stopwatch and shown every 50 milliseconds |
| `apps/TemperatureConverter` | Temperature converter: a value in one scale is shown in the other two (Celsius, Fahrenheit, Kelvin); a slid... |
| `apps/Thermometer` | A thermometer: a slider sets the temperature; a tube is filled (a rectangle that grows) and its color goes... |
| `apps/TicTacToe` | Tic-tac-toe: two players, or you against the computer (it wins when it can, blocks when it must, then takes... |
| `apps/TipCalculator` | Tip calculator: the bill, the tip in percent and the people give the tip, the total and what each person pays |
| `apps/TodoList` | A to-do list: add tasks, mark them done, remove them, filter the list; the tasks are kept in a Ring list an... |
| `apps/TowersOfHanoi` | Towers of Hanoi: move the disks from the left peg to the right peg, a bigger disk never on a smaller one; S... |
| `apps/TypingTest` | Typing test: a sentence to type; the text turns red at the first mistake; the time and the speed in words a... |
| `apps/UnitConverter` | Unit converter: lengths, weights and volumes; choose the kind, the two units and type a value |
| `apps/WordCounter` | Word counter: type or paste a text; the characters, words, lines, sentences and the most used words are upd... |

The tests of the folder `packages` (`pkgtest_avalonia_*.ring`) use Avalonia without a screen: its headless platform runs controls and layout inside a test.
