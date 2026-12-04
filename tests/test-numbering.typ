#import "@local/modern-cug-report:0.1.3": *
#show: doc => template(doc, footer: "", header: "", num-style: "1-1")

= 1 L1
== 1.1 L2
== 1.2 L2

#figure(
  "图占位符",
  caption: []
) <fig_1>

#figure(
  caption: [],
  table(
    columns: 7, // (2.0cm, 1.9cm, 1.55cm),
    rows: (0.8cm, 0.8cm),
    align: (horizon),
    
  ),
) <table_1>

$ x $ <eq_1>

如图#[@fig_1]，... 

如表#[@table_1]，... 

如式#[@eq_1]，...

= 2 L1
== 2.1 L2
== 2.2 L2

#figure(
  caption: [],
  table(
    columns: 7, // (2.0cm, 1.9cm, 1.55cm),
    rows: (0.8cm, 0.8cm),
    align: (horizon),
  ),
) <table_>

$ x $

#figure(
  "图占位符",
  caption: [],
) <fig_>

