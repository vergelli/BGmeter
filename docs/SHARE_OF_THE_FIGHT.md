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
| Capture the Relic, Chaosball | carrying (captures or points scored, together with the time carrying), kills of the carrier, damage on the carrier, healing on the carrier |
| Domination, Crazy King, King of the Hill | holding (defence points, together with captures), kills of attackers at a point, kills of defenders at a point, healing on defenders |
| Deathmatch | none: the model runs on five variables |

Two counters that measure the same work make one part, so that work is not counted twice. Time carrying and points scored move together in every recorded match of the modes with a carrier (correlation 1.00 in the median Chaosball, 0.95 in the median Capture the Relic), and so do defence points and captures in the modes with points (0.97 in the median Crazy King, 0.84 in the median Domination).

Left out on purpose: medal score, alliance points, experience and every other reward. They are recorded, and they are not merit.

What the counters do not see: shields, damage that a shield absorbed, healing on oneself and overhealing. The model cannot count them.

## The steps

**1. What was done between two samples.**

$$\Delta_{j,v}(i)=\max\{0,\;c_{j,v}(t_i)-c_{j,v}(t_{i-1})\}$$

**2. A common scale.** Each variable is divided by what its best player did over the whole match. The best player of the match counts as one in every variable, so no unit outweighs another.

$$u_v=\max_{k}\sum_i \Delta_{k,v}(i),\qquad x_{j,v}(i)=\frac{\Delta_{j,v}(i)}{u_v}$$

For the objective, each counter $c$ is scaled the same way, the counters of one part $p$ are averaged into that part, the parts that moved in the match ($\Pi$) are averaged, and the result is scaled again by its best player:

$$x_{j,\mathrm{obj}}(i)=\frac{1}{u_{\mathrm{obj}}}\cdot\frac{1}{|\Pi|}\sum_{p\in\Pi}\frac{1}{|p|}\sum_{c\in p}\frac{\Delta_{j,c}(i)}{u_c}$$

A variable that nobody moved in the match is left out of $V$.

**3. Memory.** What a player did fades with a half-life $h$, which depends on the size of the match (45 s up to ten players, 90 s from eleven):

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

## Written out

The same model with nothing folded, for a mode that has the six variables and with the constants in use ($q=\gamma=2$). Everything below is at one sample $i$.

**The share.** The weights are equal, so they cancel between the top and the bottom:

$$P_j=\frac{L_{j,\mathrm{dmg}}^2+L_{j,\mathrm{kills}}^2+L_{j,\mathrm{assists}}^2+L_{j,\mathrm{heal}}^2+L_{j,\mathrm{taken}}^2+L_{j,\mathrm{obj}}^2}{\displaystyle\sum_{k}\Bigl(L_{k,\mathrm{dmg}}^2+L_{k,\mathrm{kills}}^2+L_{k,\mathrm{assists}}^2+L_{k,\mathrm{heal}}^2+L_{k,\mathrm{taken}}^2+L_{k,\mathrm{obj}}^2\Bigr)}$$

**As an inner product.** Put the six levels of a player in a vector $\mathbf{L}_j$ and the weights in $\mathbf{w}=(\tfrac16,\dots,\tfrac16)$. The value of step 4 is the length of that vector under the inner product the weights define:

$$A_j^2=\langle\mathbf{L}_j,\mathbf{L}_j\rangle_{\mathbf{w}}=\tfrac16L_{j,\mathrm{dmg}}^2+\tfrac16L_{j,\mathrm{kills}}^2+\tfrac16L_{j,\mathrm{assists}}^2+\tfrac16L_{j,\mathrm{heal}}^2+\tfrac16L_{j,\mathrm{taken}}^2+\tfrac16L_{j,\mathrm{obj}}^2$$

and the share is $P_j=A_j^2\big/\sum_k A_k^2$.

**A level.** The memory of step 3, unrolled: the start, faded since the first activity, plus everything the player did, each piece faded by how long ago it happened.

$$L_{j,v}(i)=s_v\,2^{-(t_i-t_{i_0})/h}+\sum_{m=i_0}^{i}\frac{\Delta_{j,v}(m)}{u_v}\,2^{-(t_i-t_m)/h},\qquad s_v=\frac{h}{\ln 2}\cdot\frac{1}{N_0\,T}\sum_{k}\sum_{m}\frac{\Delta_{k,v}(m)}{u_v}$$

**The objective, in a mode with a carrier.** Four parts. Carrying is the mean of its two counters; every counter goes against its best player, and the result against its best player:

$$x_{j,\mathrm{obj}}=\frac{1}{u_{\mathrm{obj}}}\cdot\frac14\left(\frac12\Bigl(\frac{\Delta_{j,\mathrm{points}}}{u_{\mathrm{points}}}+\frac{\Delta_{j,\mathrm{carrying}}}{u_{\mathrm{carrying}}}\Bigr)+\frac{\Delta_{j,\mathrm{carrier\ kills}}}{u_{\mathrm{carrier\ kills}}}+\frac{\Delta_{j,\mathrm{carrier\ damage}}}{u_{\mathrm{carrier\ damage}}}+\frac{\Delta_{j,\mathrm{carrier\ healing}}}{u_{\mathrm{carrier\ healing}}}\right)$$

**The objective, in a mode with points to hold.** Four parts, with holding as the mean of its two counters:

$$x_{j,\mathrm{obj}}=\frac{1}{u_{\mathrm{obj}}}\cdot\frac14\left(\frac12\Bigl(\frac{\Delta_{j,\mathrm{defence}}}{u_{\mathrm{defence}}}+\frac{\Delta_{j,\mathrm{captures}}}{u_{\mathrm{captures}}}\Bigr)+\frac{\Delta_{j,\mathrm{attackers\ killed}}}{u_{\mathrm{attackers\ killed}}}+\frac{\Delta_{j,\mathrm{defenders\ killed}}}{u_{\mathrm{defenders\ killed}}}+\frac{\Delta_{j,\mathrm{defenders\ healed}}}{u_{\mathrm{defenders\ healed}}}\right)$$

A part that nobody moved in the match drops out and the 4 becomes the number of parts left; a counter that nobody moved drops out of its part the same way.

**An example with made-up levels.** Three players at one moment:

| Player | damage | kills | assists | healing | taken | objective | sum of squares | share |
|---|---|---|---|---|---|---|---|---|
| fights | 1.0 | 0.9 | 1.0 | 0.0 | 0.5 | 0.2 | 3.10 | 59% |
| heals | 0.1 | 0.0 | 0.0 | 1.0 | 0.7 | 0.2 | 1.54 | 29% |
| does little | 0.5 | 0.3 | 0.3 | 0.0 | 0.4 | 0.0 | 0.59 | 11% |

The three sums add up to 5.23, and each share is its sum over that total.

## Constants

| Constant | Value | Why |
|---|---|---|
| Sample | 5 s | The scoreboard is read every 5 s during the match. |
| Half-life $h$ | 45 s up to ten players, 90 s from eleven | Long enough to hold a fight together, short enough to show who carried and when. In a large match a player fights in bursts: silences of 30 s or more between two hits take 31% of a player's playing time there, against 10% with eight players, and nine in ten silences last under 20 s against under 10 s (damage series of 34 and 82 recorded matches). The silences are twice as long, so the memory is twice as long and keeps the same relation to them. With 45 s in a large match a band halves while its player walks back, and the chart shows who is walking. |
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

Found by that review on 179 recorded matches. Each is a decision still open, and the numbers are in issue #144. The same review found the two pairs of counters that now make one part each; until then carrying and holding counted twice.

- **Three of the six variables move together.** Damage and kills 0.74, damage and assists 0.60, kills and assists 0.60. Healing moves against all three. A player who only heals has one variable to stand out in, and a fighter has three.
- **Damage taken separates least.** The median player takes 58% of what the most beaten player takes; in healing the median player does 7% of the best. And it counts in the player's favour whether they survived it or not.
- **The newer parts of the objective exist only in recent matches.** Damage on the carrier is recorded in 3 of the 11 Chaosball matches, and the kills and healing at a point in half of the matches with points.

## Where each piece comes from

| Piece | Source |
|---|---|
| The share as a ratio with an exponent (step 5) | The ratio form of contest theory, where the exponent measures how decisive the difference in effort is: Tullock (1980), with its axioms in Skaperdas (1996) and Clark and Riis (1998). The same ratio is the choice rule of Luce (1959). |
| The memory with a half-life (step 3) | The exponentially weighted moving average: Hunter (1986). |
| The combination with an exponent (step 4) | The weighted power mean: Hardy, Littlewood and Pólya (1934). |
| Equal weights, compared with weights computed from the data | Weights from contrast and redundancy: Diakoulaki, Mavrotas and Papayannakis (1995). |
| The scale of the best player, the start of the count and the rule for the pauses (steps 2, 3 and 6) | Ours. The reasons and the measurements are in issue #144. |
| Every number in this page | Measured on the matches recorded by the add-on. Tables in issue #144. |

- Clark, D. J. and Riis, C. (1998). Contest success functions: an extension. *Economic Theory*, 11, 201–204. doi:10.1007/s001990050053
- Diakoulaki, D., Mavrotas, G. and Papayannakis, L. (1995). Determining objective weights in multiple criteria problems: the CRITIC method. *Computers & Operations Research*, 22(7), 763–770. doi:10.1016/0305-0548(94)00059-H
- Hardy, G. H., Littlewood, J. E. and Pólya, G. (1934). *Inequalities*. Cambridge University Press.
- Hunter, J. S. (1986). The exponentially weighted moving average. *Journal of Quality Technology*, 18(4), 203–210. doi:10.1080/00224065.1986.11979014
- Luce, R. D. (1959). *Individual Choice Behavior: A Theoretical Analysis*. Wiley.
- Skaperdas, S. (1996). Contest success functions. *Economic Theory*, 7, 283–290. doi:10.1007/BF01213906
- Tullock, G. (1980). Efficient rent seeking. In J. M. Buchanan, R. D. Tollison and G. Tullock (eds.), *Toward a Theory of the Rent-Seeking Society*. Texas A&M University Press.
