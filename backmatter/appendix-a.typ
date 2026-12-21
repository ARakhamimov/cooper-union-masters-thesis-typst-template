#import "../template/template.typ": *

// Appendices are written like chapters; numbers read A.1, A.2, ...
= Supplementary Material <app-supplement>

#lorem(80)

#numbered($ integral_0^1 x^2 dif x = 1/3 $) <eq-integral>

// A full source file: #source-listing(read("../code/main.py"), "python")
#source-listing("import numpy as np\n\nx = np.linspace(0, 1, 11)\ny = x**2\nprint(np.trapezoid(y, x))", "python")
