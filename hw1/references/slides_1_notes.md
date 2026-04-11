# Week 1 Slide Notes Relevant to HW1

## Part B.1: Discretization and Halving
- Slide 47/58: continuous 1D thresholds can force infinitely many mistakes because an adversary exploits arbitrarily fine precision.
- Slide 48/58: discretizing thresholds into a finite grid restores a logarithmic Halving mistake bound.

## Part B.2: Margin and Perceptron
- Slides 45-46/58: thresholds fit into the broader linear-predictor viewpoint once a feature map is chosen.
- Slides 51-55/58: margin definition, Perceptron update rule, and the mistake bound `M <= R^2 / gamma^2`.

## Part B.3: Interpretation
- Slide 49/58: discretization and Perceptron measure different kinds of complexity.
- Slide 56/58: the central lesson is that margin captures geometric difficulty even when the hypothesis class is infinite.

## Part C: Experimental Framing
- Slides 50-55/58 give the exact algorithm and theorem that the implementation section is designed to test.
