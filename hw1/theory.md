# Part 2
## Question 1
Given an interval $0 \leq \Delta \lt 1$, consider the grid:

$$G = \{0, \Delta, 2\Delta, ..., \lfloor 1/\Delta \rfloor \Delta, 1\}$$

Then $|G| = \lceil1/\Delta\rceil + 1$

Choose minimum $\^{\theta} \in G$ such that $\^{\theta} \geq \theta^*$ 

We show that $h_{\^{\theta}}$ is realizable.

Notice that $\theta^* \leq \^{\theta} \leq \theta^* + \Delta$.

If $y_t = -1$, then $x_t \leq \theta^* - \Delta \lt \^{\theta}$, so $h_{\^{\theta}}(x_t) = -1$

If $y_t = +1$, then $x_t \geq \theta^* + \Delta \gt \^{\theta}$, so $h_{\^{\theta}}(x_t) = +1$

Thus for all $t$, $h_{\^{\theta}}(x_t) = y_t$. Applying halving gives:

$$M \leq \log_{2}(\lceil1/\Delta\rceil + 1) \in O(\log(1/\Delta))$$