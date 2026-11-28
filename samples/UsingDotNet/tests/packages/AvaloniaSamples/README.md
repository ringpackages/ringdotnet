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

## The applications

| Folder | What it is |
|---|---|
| `apps/Calculator` | a calculator with a grid of buttons |
| `apps/ColorMixer` | three sliders make a color; a typed code moves the sliders |
| `apps/TodoList` | tasks that are added, marked done, removed and filtered |

The tests of the folder `packages` (`pkgtest_avalonia_*.ring`) use Avalonia without a screen: its headless platform runs controls and layout inside a test.
