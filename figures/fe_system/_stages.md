::: {.stepper-stage}
![](stage_01.png){fig-alt="Stage 1 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 0: Setup**

The IVP: two unknown functions, $x(t)$ and $y(t)$

[$x'(t) = 2x - xy, \quad x(0) = 6$]{.stepper-x .stepper-indent}

[$y'(t) = -0.5y + 0.2xy, \quad y(0) = 2$]{.stepper-y .stepper-indent}

[for $t \in [0, 15]$.]{.stepper-indent}

:::

::: {.stepper-caption}
Step 0: the IVP. Two unknown functions, $x(t)$ and $y(t)$, each with its own equation and initial condition.
:::
:::

::: {.stepper-stage}
![](stage_02.png){fig-alt="Stage 2 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 0: Setup**

The IVP: two unknown functions, $x(t)$ and $y(t)$

[$x'(t) = 2x - xy, \quad x(0) = 6$]{.stepper-x .stepper-indent}

[$y'(t) = -0.5y + 0.2xy, \quad y(0) = 2$]{.stepper-y .stepper-indent}

[for $t \in [0, 15]$.]{.stepper-indent}

In code:

```matlab
ode_xy = @(x, y) [2*x - x*y; ...
                  -0.5*y + 0.2*x*y];
odefun = @(t, z) ode_xy(z(1), z(2));
IC = [6; 2];     % [x(0); y(0)]
```

$\mathrm{odefun}$ takes $t$ and ONE array $z = [x;\ y]$:

[$x = \mathrm{z(1)}$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)}$]{.stepper-y .stepper-indent}

and `IC` holds both initial conditions.

:::

::: {.stepper-caption}
In code, $x$ and $y$ travel together in one array $z$: $\mathrm{odefun}$ pulls them out as $\mathrm{z(1)}$ and $\mathrm{z(2)}$.
:::
:::

::: {.stepper-stage}
![](stage_03.png){fig-alt="Stage 3 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

$$z_{1} = \begin{bmatrix}x_{1} \\ y_{1}\end{bmatrix} = \begin{bmatrix}6.00 \\ 2.00\end{bmatrix}$$

[$x_{1} = \mathrm{z_{1} (1)} = 6.00$]{.stepper-x}

[$y_{1} = \mathrm{z_{1} (2)} = 2.00$]{.stepper-y}

$t_{1} = 0.00$

:::

::: {.stepper-caption}
[Initial condition $z_1 = [x(0);\ y(0)]$.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_04.png){fig-alt="Stage 4 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

$$z_{1} = \begin{bmatrix}x_{1} \\ y_{1}\end{bmatrix} = \begin{bmatrix}6.00 \\ 2.00\end{bmatrix}$$

[$x_{1} = \mathrm{z_{1} (1)} = 6.00$]{.stepper-x}

[$y_{1} = \mathrm{z_{1} (2)} = 2.00$]{.stepper-y}

$t_{1} = 0.00$

:::

::: {.stepper-caption}
[Step 1: $z_{1}$ is ONE ARRAY, drawn as two points: $x_{1}$ on top and $y_{1}$ below, at the same $t$.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_05.png){fig-alt="Stage 5 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

$\mathrm{odefun}(t_{1}, z_{1})$: plug in

[$x = \mathrm{z(1)} = 6.00$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.00$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(6.00) - (6.00)(2.00) = 0.00$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.00) + 0.2(6.00)(2.00) = 1.40$]{.stepper-y .stepper-indent}

$$\mathrm{odefun}(t_{1}, z_{1}) = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}0.00 \\ 1.40\end{bmatrix}$$

:::

::: {.stepper-caption}
[$\mathrm{odefun}$: plug BOTH $x$ and $y$ into BOTH equations. It returns a slope for $x$ and a slope for $y$.]{.stepper-red}
:::
:::

::: {.stepper-stage}
![](stage_06.png){fig-alt="Stage 6 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

$$z_{2} = z_{1} + \Delta t\, \mathrm{odefun}(t_{1}, z_{1})$$

$$= \begin{bmatrix}6.00 \\ 2.00\end{bmatrix} + 0.20 \begin{bmatrix}0.00 \\ 1.40\end{bmatrix} = \begin{bmatrix}6.00 \\ 2.28\end{bmatrix}$$

One row at a time:

[$x_{2} = x_{1} + \Delta t\, x'$]{.stepper-x .stepper-indent}

[$= 6.00 + 0.20(0.00) = 6.00$]{.stepper-x .stepper-indent}

[$y_{2} = y_{1} + \Delta t\, y'$]{.stepper-y .stepper-indent}

[$= 2.00 + 0.20(1.40) = 2.28$]{.stepper-y .stepper-indent}

Both move at the same time, each with its

own slope.

:::

::: {.stepper-caption}
The step: $x$ moves with its slope $x'$ and $y$ moves with its slope $y'$, together.
:::
:::

::: {.stepper-stage}
![](stage_07.png){fig-alt="Stage 7 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

$$z_{2} = \begin{bmatrix}6.00 \\ 2.28\end{bmatrix}$$

[$x_{2} = 6.000$]{.stepper-x}

[$y_{2} = 2.280$]{.stepper-y}

Next step: plug this whole $z$ into odefun.

:::

::: {.stepper-caption}
[$z_{2} = [x_{2};\ y_{2}]$: the next pair of points. Next, all of it goes back into odefun.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_08.png){fig-alt="Stage 8 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

$$z_{2} = \begin{bmatrix}x_{2} \\ y_{2}\end{bmatrix} = \begin{bmatrix}6.00 \\ 2.28\end{bmatrix}$$

[$x_{2} = \mathrm{z_{2} (1)} = 6.00$]{.stepper-x}

[$y_{2} = \mathrm{z_{2} (2)} = 2.28$]{.stepper-y}

$t_{2} = 0.20$

:::

::: {.stepper-caption}
[Step 2: $z_{2}$ is ONE ARRAY, drawn as two points: $x_{2}$ on top and $y_{2}$ below, at the same $t$.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_09.png){fig-alt="Stage 9 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

$\mathrm{odefun}(t_{2}, z_{2})$: plug in

[$x = \mathrm{z(1)} = 6.00$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.28$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(6.00) - (6.00)(2.28) = -1.68$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.28) + 0.2(6.00)(2.28) = 1.60$]{.stepper-y .stepper-indent}

$$\mathrm{odefun}(t_{2}, z_{2}) = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-1.68 \\ 1.60\end{bmatrix}$$

:::

::: {.stepper-caption}
[$\mathrm{odefun}$: plug BOTH $x$ and $y$ into BOTH equations. It returns a slope for $x$ and a slope for $y$.]{.stepper-red}
:::
:::

::: {.stepper-stage}
![](stage_10.png){fig-alt="Stage 10 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

$$z_{3} = z_{2} + \Delta t\, \mathrm{odefun}(t_{2}, z_{2})$$

$$= \begin{bmatrix}6.00 \\ 2.28\end{bmatrix} + 0.20 \begin{bmatrix}-1.68 \\ 1.60\end{bmatrix} = \begin{bmatrix}5.66 \\ 2.60\end{bmatrix}$$

One row at a time:

[$x_{3} = x_{2} + \Delta t\, x'$]{.stepper-x .stepper-indent}

[$= 6.00 + 0.20(-1.68) = 5.66$]{.stepper-x .stepper-indent}

[$y_{3} = y_{2} + \Delta t\, y'$]{.stepper-y .stepper-indent}

[$= 2.28 + 0.20(1.60) = 2.60$]{.stepper-y .stepper-indent}

Both move at the same time, each with its

own slope.

:::

::: {.stepper-caption}
The step: $x$ moves with its slope $x'$ and $y$ moves with its slope $y'$, together.
:::
:::

::: {.stepper-stage}
![](stage_11.png){fig-alt="Stage 11 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

$$z_{3} = \begin{bmatrix}5.66 \\ 2.60\end{bmatrix}$$

[$x_{3} = 5.664$]{.stepper-x}

[$y_{3} = 2.599$]{.stepper-y}

Next step: plug this whole $z$ into odefun.

:::

::: {.stepper-caption}
[$z_{3} = [x_{3};\ y_{3}]$: the next pair of points. Next, all of it goes back into odefun.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_12.png){fig-alt="Stage 12 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 3:** from $z_{3}$ to $z_{4}$

$$z_{3} = \begin{bmatrix}x_{3} \\ y_{3}\end{bmatrix} = \begin{bmatrix}5.66 \\ 2.60\end{bmatrix}$$

[$x_{3} = \mathrm{z_{3} (1)} = 5.66$]{.stepper-x}

[$y_{3} = \mathrm{z_{3} (2)} = 2.60$]{.stepper-y}

$t_{3} = 0.40$

:::

::: {.stepper-caption}
[Step 3: $z_{3}$ is ONE ARRAY, drawn as two points: $x_{3}$ on top and $y_{3}$ below, at the same $t$.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_13.png){fig-alt="Stage 13 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 3:** from $z_{3}$ to $z_{4}$

$\mathrm{odefun}(t_{3}, z_{3})$: plug in

[$x = \mathrm{z(1)} = 5.66$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.60$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(5.66) - (5.66)(2.60) = -3.39$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.60) + 0.2(5.66)(2.60) = 1.64$]{.stepper-y .stepper-indent}

$$\mathrm{odefun}(t_{3}, z_{3}) = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-3.39 \\ 1.64\end{bmatrix}$$

:::

::: {.stepper-caption}
[$\mathrm{odefun}$: plug BOTH $x$ and $y$ into BOTH equations. It returns a slope for $x$ and a slope for $y$.]{.stepper-red}
:::
:::

::: {.stepper-stage}
![](stage_14.png){fig-alt="Stage 14 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 3:** from $z_{3}$ to $z_{4}$

$$z_{4} = z_{3} + \Delta t\, \mathrm{odefun}(t_{3}, z_{3})$$

$$= \begin{bmatrix}5.66 \\ 2.60\end{bmatrix} + 0.20 \begin{bmatrix}-3.39 \\ 1.64\end{bmatrix} = \begin{bmatrix}4.99 \\ 2.93\end{bmatrix}$$

One row at a time:

[$x_{4} = x_{3} + \Delta t\, x'$]{.stepper-x .stepper-indent}

[$= 5.66 + 0.20(-3.39) = 4.99$]{.stepper-x .stepper-indent}

[$y_{4} = y_{3} + \Delta t\, y'$]{.stepper-y .stepper-indent}

[$= 2.60 + 0.20(1.64) = 2.93$]{.stepper-y .stepper-indent}

Both move at the same time, each with its

own slope.

:::

::: {.stepper-caption}
The step: $x$ moves with its slope $x'$ and $y$ moves with its slope $y'$, together.
:::
:::

::: {.stepper-stage}
![](stage_15.png){fig-alt="Stage 15 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 3:** from $z_{3}$ to $z_{4}$

$$z_{4} = \begin{bmatrix}4.99 \\ 2.93\end{bmatrix}$$

[$x_{4} = 4.985$]{.stepper-x}

[$y_{4} = 2.928$]{.stepper-y}

Next step: plug this whole $z$ into odefun.

:::

::: {.stepper-caption}
[$z_{4} = [x_{4};\ y_{4}]$: the next pair of points. Next, all of it goes back into odefun.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_16.png){fig-alt="Stage 16 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 4:** from $z_{4}$ to $z_{5}$

$$z_{4} = \begin{bmatrix}x_{4} \\ y_{4}\end{bmatrix} = \begin{bmatrix}4.99 \\ 2.93\end{bmatrix}$$

[$x_{4} = \mathrm{z_{4} (1)} = 4.99$]{.stepper-x}

[$y_{4} = \mathrm{z_{4} (2)} = 2.93$]{.stepper-y}

$t_{4} = 0.60$

:::

::: {.stepper-caption}
[Step 4: $z_{4}$ is ONE ARRAY, drawn as two points: $x_{4}$ on top and $y_{4}$ below, at the same $t$.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_17.png){fig-alt="Stage 17 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 4:** from $z_{4}$ to $z_{5}$

$\mathrm{odefun}(t_{4}, z_{4})$: plug in

[$x = \mathrm{z(1)} = 4.99$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.93$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(4.99) - (4.99)(2.93) = -4.63$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.93) + 0.2(4.99)(2.93) = 1.46$]{.stepper-y .stepper-indent}

$$\mathrm{odefun}(t_{4}, z_{4}) = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-4.63 \\ 1.46\end{bmatrix}$$

:::

::: {.stepper-caption}
[$\mathrm{odefun}$: plug BOTH $x$ and $y$ into BOTH equations. It returns a slope for $x$ and a slope for $y$.]{.stepper-red}
:::
:::

::: {.stepper-stage}
![](stage_18.png){fig-alt="Stage 18 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 4:** from $z_{4}$ to $z_{5}$

$$z_{5} = z_{4} + \Delta t\, \mathrm{odefun}(t_{4}, z_{4})$$

$$= \begin{bmatrix}4.99 \\ 2.93\end{bmatrix} + 0.20 \begin{bmatrix}-4.63 \\ 1.46\end{bmatrix} = \begin{bmatrix}4.06 \\ 3.22\end{bmatrix}$$

One row at a time:

[$x_{5} = x_{4} + \Delta t\, x'$]{.stepper-x .stepper-indent}

[$= 4.99 + 0.20(-4.63) = 4.06$]{.stepper-x .stepper-indent}

[$y_{5} = y_{4} + \Delta t\, y'$]{.stepper-y .stepper-indent}

[$= 2.93 + 0.20(1.46) = 3.22$]{.stepper-y .stepper-indent}

Both move at the same time, each with its

own slope.

:::

::: {.stepper-caption}
The step: $x$ moves with its slope $x'$ and $y$ moves with its slope $y'$, together.
:::
:::

::: {.stepper-stage}
![](stage_19.png){fig-alt="Stage 19 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 4:** from $z_{4}$ to $z_{5}$

$$z_{5} = \begin{bmatrix}4.06 \\ 3.22\end{bmatrix}$$

[$x_{5} = 4.060$]{.stepper-x}

[$y_{5} = 3.219$]{.stepper-y}

Next step: plug this whole $z$ into odefun.

:::

::: {.stepper-caption}
[$z_{5} = [x_{5};\ y_{5}]$: the next pair of points. Next, all of it goes back into odefun.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_20.png){fig-alt="Stage 20 of 20: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**The same steps, continued to $t = 15$**

Forward Euler repeats these four stages

75 times. Its error builds up: the rabbit

peaks grow to about $11$ instead of $6$.

ode45 plugs $z$ into odefun the same way,

but combines several slopes per step (RK).

:::

::: {.stepper-caption}
Forward Euler with $\Delta t = 0.2$, continued to $t = 15$ (black), vs. ode45 (colour).
:::
:::

