## Questions
- How is the management by different agencies impacting the network?
- How can travel time change depending on traffic?


## Steps
Create a network graph of São Paulo streets, each node an intersection. Weight between each attributed by walk time

(multiplex per line) Create a metro and train network with each stop associated to an intersection and the weight assigned by time it takes to go through. (keep track of how much each station has had to move).

Create the bus network (multiplex per line).

Put all the networks together, but with every jump from one transportation to another, take a penalty, because it's a) burdensome b) transfers take time.
Plot and measure an then after that look at demographic data and fractals.





My honest recommendation
Combine ideas 2 and 4, with Salingaros as the theoretical frame.
Here's the specific angle: instead of measuring efficiency and stopping there, you use the multiplex network you're already building and apply two classes of metrics side by side:
Class A — conventional efficiency metrics (average shortest path, global efficiency, betweenness centrality) — these encode the grid's value system
Class B — complexity/richness metrics (degree distribution fit to power law, information entropy of the network, fractal dimension of the spatial layout, robustness to targeted vs. random attack) — these encode Salingaros's value system
The argument of your capstone then becomes: São Paulo's organic bus network scores poorly on Class A but well on Class B. The planned metro scores well on Class A but poorly on Class B. The choice of metric is a political and philosophical act, not a neutral measurement.
That's a real contribution. It's computationally concrete (you have two sets of metrics to implement), philosophically grounded (Weber + Salingaros + complexity theory), and the gap is genuine — nobody has explicitly framed São Paulo's transit analysis this way.
The CS deliverable is: a network analysis pipeline that computes both classes of metrics and visualizes the trade-off. The philosophy deliverable is: an argument that the choice of metric encodes urban values.