::: {.stepper-stage}
![](stage_01.png){fig-alt="Stage 1 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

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
![](stage_02.png){fig-alt="Stage 2 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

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
![](stage_03.png){fig-alt="Stage 3 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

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
![](stage_04.png){fig-alt="Stage 4 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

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
![](stage_05.png){fig-alt="Stage 5 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

[$k_1 = \mathrm{odefun}(t, z)$ at $t = t_{1} = 0.00$]{.stepper-purple}

[$x = \mathrm{z(1)} = 6.00$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.00$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(6.00) - (6.00)(2.00) = 0.00$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.00) + 0.2(6.00)(2.00) = 1.40$]{.stepper-y .stepper-indent}

[$$k_1 = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}0.00 \\ 1.40\end{bmatrix}$$]{.stepper-purple}

:::

::: {.stepper-caption}
[$k_1 = \mathrm{odefun}(t, z)$: plug BOTH $x$ and $y$ into BOTH equations. It returns a slope for $x$ and a slope for $y$.]{.stepper-purple}
:::
:::

::: {.stepper-stage}
![](stage_06.png){fig-alt="Stage 6 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

[New $z$: half a step from $z_{1}$ with $k_1$]{.stepper-purple}

$$z = z_{1} + \frac{\Delta t}{2}\, k_1 = \begin{bmatrix}6.00 \\ 2.00\end{bmatrix} + 0.25 \begin{bmatrix}0.00 \\ 1.40\end{bmatrix}$$

$$= \begin{bmatrix}6.00 \\ 2.35\end{bmatrix}$$

One row at a time:

[$x = 6.00 + 0.25(0.00) = 6.00$]{.stepper-x .stepper-indent}

[$y = 2.00 + 0.25(1.40) = 2.35$]{.stepper-y .stepper-indent}

at $t = t_{1} + \frac{\Delta t}{2} = 0.25$

:::

::: {.stepper-caption}
[Half a step with $k_1$: $x$ moves with $k_1(1)$ and $y$ moves with $k_1(2)$, together.]{.stepper-purple}
:::
:::

::: {.stepper-stage}
![](stage_07.png){fig-alt="Stage 7 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

[$k_2 = \mathrm{odefun}(t, z)$ at $t = t_{1} + \frac{\Delta t}{2} = 0.25$]{.stepper-green}

[$x = \mathrm{z(1)} = 6.00$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.35$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(6.00) - (6.00)(2.35) = -2.10$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.35) + 0.2(6.00)(2.35) = 1.65$]{.stepper-y .stepper-indent}

[$$k_2 = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-2.10 \\ 1.65\end{bmatrix}$$]{.stepper-green}

:::

::: {.stepper-caption}
[$k_2$: plug the NEW $x$ and $y$ into both equations.]{.stepper-green}
:::
:::

::: {.stepper-stage}
![](stage_08.png){fig-alt="Stage 8 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

[New $z$: half a step from $z_{1}$ with $k_2$]{.stepper-green}

$$z = z_{1} + \frac{\Delta t}{2}\, k_2 = \begin{bmatrix}6.00 \\ 2.00\end{bmatrix} + 0.25 \begin{bmatrix}-2.10 \\ 1.65\end{bmatrix}$$

$$= \begin{bmatrix}5.47 \\ 2.41\end{bmatrix}$$

One row at a time:

[$x = 6.00 + 0.25(-2.10) = 5.47$]{.stepper-x .stepper-indent}

[$y = 2.00 + 0.25(1.65) = 2.41$]{.stepper-y .stepper-indent}

at $t = t_{1} + \frac{\Delta t}{2} = 0.25$

:::

::: {.stepper-caption}
[Back at $z_{1}$: half a step with $k_2$, in $x$ and $y$ together.]{.stepper-green}
:::
:::

::: {.stepper-stage}
![](stage_09.png){fig-alt="Stage 9 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

[$k_3 = \mathrm{odefun}(t, z)$ at $t = t_{1} + \frac{\Delta t}{2} = 0.25$]{.stepper-pink}

[$x = \mathrm{z(1)} = 5.47$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.41$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(5.47) - (5.47)(2.41) = -2.25$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.41) + 0.2(5.47)(2.41) = 1.43$]{.stepper-y .stepper-indent}

[$$k_3 = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-2.25 \\ 1.43\end{bmatrix}$$]{.stepper-pink}

:::

::: {.stepper-caption}
[$k_3$: plug the new $x$ and $y$ into both equations.]{.stepper-pink}
:::
:::

::: {.stepper-stage}
![](stage_10.png){fig-alt="Stage 10 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

[New $z$: a full step from $z_{1}$ with $k_3$]{.stepper-pink}

$$z = z_{1} + \Delta t\, k_3 = \begin{bmatrix}6.00 \\ 2.00\end{bmatrix} + 0.50 \begin{bmatrix}-2.25 \\ 1.43\end{bmatrix}$$

$$= \begin{bmatrix}4.87 \\ 2.72\end{bmatrix}$$

One row at a time:

[$x = 6.00 + 0.50(-2.25) = 4.87$]{.stepper-x .stepper-indent}

[$y = 2.00 + 0.50(1.43) = 2.72$]{.stepper-y .stepper-indent}

at $t = t_{2} = 0.50$

:::

::: {.stepper-caption}
[Back at $z_{1}$: a full step with $k_3$, in $x$ and $y$ together.]{.stepper-pink}
:::
:::

::: {.stepper-stage}
![](stage_11.png){fig-alt="Stage 11 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

[$k_4 = \mathrm{odefun}(t, z)$ at $t = t_{2} = 0.50$]{.stepper-brown}

[$x = \mathrm{z(1)} = 4.87$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.72$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(4.87) - (4.87)(2.72) = -3.50$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.72) + 0.2(4.87)(2.72) = 1.29$]{.stepper-y .stepper-indent}

[$$k_4 = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-3.50 \\ 1.29\end{bmatrix}$$]{.stepper-brown}

:::

::: {.stepper-caption}
[$k_4$: plug the new $x$ and $y$ into both equations.]{.stepper-brown}
:::
:::

::: {.stepper-stage}
![](stage_12.png){fig-alt="Stage 12 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

$$m = \frac{1}{6}(k_1 + 2k_2 + 2k_3 + k_4)$$

$$= \frac{1}{6}\left(\begin{bmatrix}0.00 \\ 1.40\end{bmatrix} + 2\begin{bmatrix}-2.10 \\ 1.65\end{bmatrix}\right.$$

$$\left. +\ 2\begin{bmatrix}-2.25 \\ 1.43\end{bmatrix} + \begin{bmatrix}-3.50 \\ 1.29\end{bmatrix}\right) = \begin{bmatrix}-2.03 \\ 1.47\end{bmatrix}$$

[Top row: $x$. Bottom row: $y$.]{.stepper-muted}

$$z_{2} = z_{1} + \Delta t\, m = \begin{bmatrix}6.00 \\ 2.00\end{bmatrix} + 0.50 \begin{bmatrix}-2.03 \\ 1.47\end{bmatrix}$$

$$= \begin{bmatrix}4.98 \\ 2.74\end{bmatrix}$$

:::

::: {.stepper-caption}
The full step with the weighted average $m$: $x$ moves with $m(1)$ and $y$ moves with $m(2)$, together.
:::
:::

::: {.stepper-stage}
![](stage_13.png){fig-alt="Stage 13 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 1:** from $z_{1}$ to $z_{2}$

$$z_{2} = \begin{bmatrix}4.98 \\ 2.74\end{bmatrix}$$

[$x_{2} = 4.983$]{.stepper-x}

[$y_{2} = 2.737$]{.stepper-y}

Next step: plug this whole $z$ into odefun.

:::

::: {.stepper-caption}
[$z_{2} = [x_{2};\ y_{2}]$: the next pair of points. Next, all of it goes back into odefun.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_14.png){fig-alt="Stage 14 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

$$z_{2} = \begin{bmatrix}x_{2} \\ y_{2}\end{bmatrix} = \begin{bmatrix}4.98 \\ 2.74\end{bmatrix}$$

[$x_{2} = \mathrm{z_{2} (1)} = 4.98$]{.stepper-x}

[$y_{2} = \mathrm{z_{2} (2)} = 2.74$]{.stepper-y}

$t_{2} = 0.50$

:::

::: {.stepper-caption}
[Step 2: $z_{2}$ is ONE ARRAY, drawn as two points: $x_{2}$ on top and $y_{2}$ below, at the same $t$.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_15.png){fig-alt="Stage 15 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

[$k_1 = \mathrm{odefun}(t, z)$ at $t = t_{2} = 0.50$]{.stepper-purple}

[$x = \mathrm{z(1)} = 4.98$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.74$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(4.98) - (4.98)(2.74) = -3.68$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.74) + 0.2(4.98)(2.74) = 1.36$]{.stepper-y .stepper-indent}

[$$k_1 = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-3.68 \\ 1.36\end{bmatrix}$$]{.stepper-purple}

:::

::: {.stepper-caption}
[$k_1 = \mathrm{odefun}(t, z)$: plug BOTH $x$ and $y$ into BOTH equations. It returns a slope for $x$ and a slope for $y$.]{.stepper-purple}
:::
:::

::: {.stepper-stage}
![](stage_16.png){fig-alt="Stage 16 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

[New $z$: half a step from $z_{2}$ with $k_1$]{.stepper-purple}

$$z = z_{2} + \frac{\Delta t}{2}\, k_1 = \begin{bmatrix}4.98 \\ 2.74\end{bmatrix} + 0.25 \begin{bmatrix}-3.68 \\ 1.36\end{bmatrix}$$

$$= \begin{bmatrix}4.06 \\ 3.08\end{bmatrix}$$

One row at a time:

[$x = 4.98 + 0.25(-3.68) = 4.06$]{.stepper-x .stepper-indent}

[$y = 2.74 + 0.25(1.36) = 3.08$]{.stepper-y .stepper-indent}

at $t = t_{2} + \frac{\Delta t}{2} = 0.75$

:::

::: {.stepper-caption}
[Half a step with $k_1$: $x$ moves with $k_1(1)$ and $y$ moves with $k_1(2)$, together.]{.stepper-purple}
:::
:::

::: {.stepper-stage}
![](stage_17.png){fig-alt="Stage 17 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

[$k_2 = \mathrm{odefun}(t, z)$ at $t = t_{2} + \frac{\Delta t}{2} = 0.75$]{.stepper-green}

[$x = \mathrm{z(1)} = 4.06$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 3.08$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(4.06) - (4.06)(3.08) = -4.38$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(3.08) + 0.2(4.06)(3.08) = 0.96$]{.stepper-y .stepper-indent}

[$$k_2 = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-4.38 \\ 0.96\end{bmatrix}$$]{.stepper-green}

:::

::: {.stepper-caption}
[$k_2$: plug the NEW $x$ and $y$ into both equations.]{.stepper-green}
:::
:::

::: {.stepper-stage}
![](stage_18.png){fig-alt="Stage 18 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

[New $z$: half a step from $z_{2}$ with $k_2$]{.stepper-green}

$$z = z_{2} + \frac{\Delta t}{2}\, k_2 = \begin{bmatrix}4.98 \\ 2.74\end{bmatrix} + 0.25 \begin{bmatrix}-4.38 \\ 0.96\end{bmatrix}$$

$$= \begin{bmatrix}3.89 \\ 2.98\end{bmatrix}$$

One row at a time:

[$x = 4.98 + 0.25(-4.38) = 3.89$]{.stepper-x .stepper-indent}

[$y = 2.74 + 0.25(0.96) = 2.98$]{.stepper-y .stepper-indent}

at $t = t_{2} + \frac{\Delta t}{2} = 0.75$

:::

::: {.stepper-caption}
[Back at $z_{2}$: half a step with $k_2$, in $x$ and $y$ together.]{.stepper-green}
:::
:::

::: {.stepper-stage}
![](stage_19.png){fig-alt="Stage 19 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

[$k_3 = \mathrm{odefun}(t, z)$ at $t = t_{2} + \frac{\Delta t}{2} = 0.75$]{.stepper-pink}

[$x = \mathrm{z(1)} = 3.89$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 2.98$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(3.89) - (3.89)(2.98) = -3.80$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(2.98) + 0.2(3.89)(2.98) = 0.83$]{.stepper-y .stepper-indent}

[$$k_3 = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-3.80 \\ 0.83\end{bmatrix}$$]{.stepper-pink}

:::

::: {.stepper-caption}
[$k_3$: plug the new $x$ and $y$ into both equations.]{.stepper-pink}
:::
:::

::: {.stepper-stage}
![](stage_20.png){fig-alt="Stage 20 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

[New $z$: a full step from $z_{2}$ with $k_3$]{.stepper-pink}

$$z = z_{2} + \Delta t\, k_3 = \begin{bmatrix}4.98 \\ 2.74\end{bmatrix} + 0.50 \begin{bmatrix}-3.80 \\ 0.83\end{bmatrix}$$

$$= \begin{bmatrix}3.08 \\ 3.15\end{bmatrix}$$

One row at a time:

[$x = 4.98 + 0.50(-3.80) = 3.08$]{.stepper-x .stepper-indent}

[$y = 2.74 + 0.50(0.83) = 3.15$]{.stepper-y .stepper-indent}

at $t = t_{3} = 1.00$

:::

::: {.stepper-caption}
[Back at $z_{2}$: a full step with $k_3$, in $x$ and $y$ together.]{.stepper-pink}
:::
:::

::: {.stepper-stage}
![](stage_21.png){fig-alt="Stage 21 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

[$k_4 = \mathrm{odefun}(t, z)$ at $t = t_{3} = 1.00$]{.stepper-brown}

[$x = \mathrm{z(1)} = 3.08$]{.stepper-x .stepper-indent}

[$y = \mathrm{z(2)} = 3.15$]{.stepper-y .stepper-indent}

into both equations:

[$x' = 2x - xy$]{.stepper-x .stepper-indent}

[$= 2(3.08) - (3.08)(3.15) = -3.55$]{.stepper-x .stepper-indent}

[$y' = -0.5y + 0.2xy$]{.stepper-y .stepper-indent}

[$= -0.5(3.15) + 0.2(3.08)(3.15) = 0.37$]{.stepper-y .stepper-indent}

[$$k_4 = \begin{bmatrix}x' \\ y'\end{bmatrix} = \begin{bmatrix}-3.55 \\ 0.37\end{bmatrix}$$]{.stepper-brown}

:::

::: {.stepper-caption}
[$k_4$: plug the new $x$ and $y$ into both equations.]{.stepper-brown}
:::
:::

::: {.stepper-stage}
![](stage_22.png){fig-alt="Stage 22 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

$$m = \frac{1}{6}(k_1 + 2k_2 + 2k_3 + k_4)$$

$$= \frac{1}{6}\left(\begin{bmatrix}-3.68 \\ 1.36\end{bmatrix} + 2\begin{bmatrix}-4.38 \\ 0.96\end{bmatrix}\right.$$

$$\left. +\ 2\begin{bmatrix}-3.80 \\ 0.83\end{bmatrix} + \begin{bmatrix}-3.55 \\ 0.37\end{bmatrix}\right) = \begin{bmatrix}-3.93 \\ 0.88\end{bmatrix}$$

[Top row: $x$. Bottom row: $y$.]{.stepper-muted}

$$z_{3} = z_{2} + \Delta t\, m = \begin{bmatrix}4.98 \\ 2.74\end{bmatrix} + 0.50 \begin{bmatrix}-3.93 \\ 0.88\end{bmatrix}$$

$$= \begin{bmatrix}3.02 \\ 3.18\end{bmatrix}$$

:::

::: {.stepper-caption}
The full step with the weighted average $m$: $x$ moves with $m(1)$ and $y$ moves with $m(2)$, together.
:::
:::

::: {.stepper-stage}
![](stage_23.png){fig-alt="Stage 23 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**Step 2:** from $z_{2}$ to $z_{3}$

$$z_{3} = \begin{bmatrix}3.02 \\ 3.18\end{bmatrix}$$

[$x_{3} = 3.018$]{.stepper-x}

[$y_{3} = 3.180$]{.stepper-y}

Next step: plug this whole $z$ into odefun.

:::

::: {.stepper-caption}
[$z_{3} = [x_{3};\ y_{3}]$: the next pair of points. Next, all of it goes back into odefun.]{.stepper-muted}
:::
:::

::: {.stepper-stage}
![](stage_24.png){fig-alt="Stage 24 of 24: the x(t) plot (top) and the y(t) plot (bottom). The text with the figure describes this stage."}

::: {.stepper-panel}
**The same steps, continued to $t = 15$**

RK4 repeats these ten stages 30 times.

Its points lie on top of the ode45 curves.

Forward Euler, even with $\Delta t = 0.2$,

drifts: its rabbit peaks grow to about $11$.

ode45 plugs $z$ into odefun the same way.

:::

::: {.stepper-caption}
RK4 with $\Delta t = 0.5$, continued to $t = 15$ (black), vs. ode45 (colour).
:::
:::

