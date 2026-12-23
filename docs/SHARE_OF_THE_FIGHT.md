# Share of the fight: the model

The chart draws one band per player. The height of a band at a moment is that player's share of the fight at that moment. This page is the definition: what goes in, every step, every constant with its reason, what must always hold, and how it is checked. The code is `core/presence.lua`; the constants are `K.PRESENCE` in `core/constants.lua`.

The model is computed once, after the match, from what was recorded during it. Two players of the same match see the same chart; only the team drawn at the bottom differs.

## What goes in

During a match the add-on reads the scoreboard every 5 seconds. Sample $i$ is taken at time $t_i$. For player $j$ and variable $v$ the scoreboard gives a counter $c_{j,v}(t_i)$ that only grows.

| Variable | Counter of the scoreboard |
|---|---|
| damage | damage done |
| kills | kills |
| assists | assists |
| healing | healing done |
| taken | damage taken |
| objective | several counters, by mode |

The objective is made of parts, and the parts depend on the mode:

| Modes | Parts of the objective |
|---|---|
| Capture the Relic, Chaosball | captures or points scored, time carrying, kills of the carrier, damage on the carrier, healing on the carrier |
| Domination, Crazy King, King of the Hill | defence points, kills of attackers at a point, kills of defenders at a point, healing on defenders, captures |
| Deathmatch | none: the model runs on five variables |

Left out on purpose: medal score, alliance points, experience and every other reward. They are recorded, and they are not merit.

What the counters do not see: shields, damage that a shield absorbed, healing on oneself and overhealing. The model cannot count them.

## The steps

**1. What was done between two samples.**

$$\Delta_{j,v}(i)=\max\{0,\;c_{j,v}(t_i)-c_{j,v}(t_{i-1})\}$$

**2. A common scale.** Each variable is divided by what its best player did over the whole match. The best player of the match counts as one in every variable, so no unit outweighs another.

$$u_v=\max_{k}\sum_i \Delta_{k,v}(i),\qquad x_{j,v}(i)=\frac{\Delta_{j,v}(i)}{u_v}$$

For the objective, each part $p$ is scaled the same way, the parts that moved in the match ($\Pi$) are averaged, and the result is scaled again by its best player:

$$x_{j,\mathrm{obj}}(i)=\frac{1}{u_{\mathrm{obj}}}\cdot\frac{1}{|\Pi|}\sum_{p\in\Pi}\frac{\Delta_{j,p}(i)}{u_p}$$

A variable that nobody moved in the match is left out of $V$.

**3. Memory.** What a player did fades with a half-life $h$:

$$L_{j,v}(i)=L_{j,v}(i-1)\cdot 2^{-(t_i-t_{i-1})/h}+x_{j,v}(i)$$

The count starts at $i_0$, the first sample in which anybody did anything. Every player present then starts at the level an average player holds over the match, so the chart opens even instead of jumping:

$$L_{j,v}(i_0)=\frac{h}{\ln 2}\cdot\frac{1}{N_0\,T}\sum_{k}\sum_i x_{k,v}(i)\;+\;x_{j,v}(i_0)$$

$T$ is the time from the first activity to the last and $N_0$ the number of players present at $i_0$. Before $i_0$ the levels stay at that start. A player who joins later starts at zero.

**4. One value per player.** The variables are weighed the same and combined with an exponent $q$:

$$A_j(i)=\Bigl(\sum_{v\in V}w_v\,L_{j,v}(i)^{q}\Bigr)^{1/q},\qquad w_v=\frac{1}{|V|}$$

**5. The share, with contrast $\gamma$.**

$$P_j(i)=\frac{A_j(i)^{\gamma}}{\sum_{k}A_k(i)^{\gamma}}$$

$P_j(i)$ is the height of the band: between 0 and 1, and the bands of a sample add up to 1.

With the constants in use, $q=\gamma=2$, the two exponents cancel and the share is a ratio of sums of squares:

$$P_j(i)=\frac{\sum_{v}L_{j,v}(i)^2}{\sum_{k}\sum_{v}L_{k,v}(i)^2}$$

**6. The numbers of a player.** The mean share and the peak are taken over the samples in which the match was running at some moment since the sample before. The match records when it runs; what falls outside (before the gates open, between rounds, after the end) is a pause. In a pause nobody adds anything, every level fades at the same rate, and the shares hold still. Pauses are dimmed in the chart and left out of the mean and the peak. A match recorded without its running stretches counts every sample from $i_0$.

A match recorded before the other counters were kept has damage alone. The same steps run on that one variable, and the chart says so.

## Constants

| Constant | Value | Why |
|---|---|---|
| Sample | 5 s | The scoreboard is read every 5 s during the match. |
| Half-life $h$ | 45 s | Long enough to hold a fight together, short enough to show who carried and when. On trial against 60 s, which moves the chart a quarter less and changes no mean by more than 0.4 points on the trial matches. |
| Weights $w_v$ | equal | Constants that ship with the add-on, the same for everybody. Weights computed from the recorded matches by contrast and redundancy come out between 14 and 21% per variable, close to equal. Weights fitted to predict the winner came out with damage negative and no better on matches held out. |
| Exponent $q$ | 2 | What a player stands out in counts more, so the player who does one thing very well holds an even part or more. |
| Contrast $\gamma$ | 2 | Twice the activity, four times the band: whoever carried is hard to miss and whoever did little is a thin line. At 3 the largest band of a large match peaks at 36% of the whole chart. |

## What always holds

These follow from the steps, and the test harness checks each one on made-up matches.

- Every share is between 0 and 1, and the shares of a sample add up to 1.
- The order of the players changes nothing.
- The unit of a variable changes nothing: multiplying everybody's damage by seven gives the same chart.
- Two players with the same record hold the same share.
- Doing more raises the player's own share at that sample, and the memory lets the gain go.
- With nothing new from anybody, the shares hold still.
- A player who joins late has no share before joining.
- At contrast $\gamma$ the shares are the shares at contrast 1 raised to $\gamma$ and divided by their sum.
- The mean and the peak leave the pauses out.

One thing that does not hold, by design: the model describes a finished match. The scale of step 2 and the start of step 3 use totals of the whole match, so what a player did late moves, a little, the shares of early samples.

## How it is checked

There are two different questions, and each has its own check.

**Does the code compute this formula?**

1. In the test harness, the model is compared sample by sample with the formula written out a second time, step by step, on made-up matches (worst gap under $10^{-9}$), together with the properties above.
2. On every recorded match that has the series of each player, the add-on's own code is run outside the game and compared with a separate implementation written in another language and kept outside this repository. They must agree to the thousandth on the mean and the peak of every player, on the samples counted and on the variables used.
3. In the game, the summary stored when a match ends is compared with the model built again when the match is opened (developer build, `/bgmeter probe model`).

**Does the formula count what it should?** No test can answer that; it takes a review of the recorded matches. For every pair of parts inside a variable, and every pair of variables, the correlation across the players of each match: two things that move together are one thing counted twice. For every variable, how far the best player stands from the rest: a variable in which everybody is close to the best separates nobody.

## Known limits

Found by that review on 179 recorded matches. Each is a decision still open, and the numbers are in issue #144.

- **In the modes with a carrier, carrying counts twice.** Time carrying and points scored are the same thing: their correlation is 1.00 in the median Chaosball (11 matches) and 0.95 in the median Capture the Relic (5 matches). Hitting the carrier is one part of five and carrying is two.
- **In the modes with points to hold, holding counts twice.** Defence points and captures: 0.97 in the median Crazy King (44 matches) and 0.84 in the median Domination (64 matches).
- **Three of the six variables move together.** Damage and kills 0.74, damage and assists 0.60, kills and assists 0.60. Healing moves against all three. A player who only heals has one variable to stand out in, and a fighter has three.
- **Damage taken separates least.** The median player takes 58% of what the most beaten player takes; in healing the median player does 7% of the best. And it counts in the player's favour whether they survived it or not.
- **The newer parts of the objective exist only in recent matches.** Damage on the carrier is recorded in 3 of the 11 Chaosball matches, and the kills and healing at a point in half of the matches with points.
