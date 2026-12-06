# Metallic materials for 3D printing

- 原题名：Metallic materials for 3D printing
- 作者：Suman Das, David L. Bourell, S. S. Babu（生卒：未提供）
- 年代：2016
- 来源：MRS Bulletin
- DOI：https://doi.org/10.1557/mrs.2016.217
- OpenAlex：https://openalex.org/W2530365816
- 许可：未提供
- 获取 URL：topup-download (direct/proxy)

## 高精度 VLM+OCR 逐页转录文本



===== OCR page-0001.png =====
©2016 Materials Research Society MRS BULLETIN • VOLUME 41 • OCTOBER 2016 • www.mrs.org/bulletin 729

===== OCR page-0002.png =====
METALLIC MATERIALS FOR 3D PRINTING

The articles in this issue of MRS Bulletin focus on recent advances in 3D printing of metallic materials. They highlight scientific and technical challenges that need sustained and focused collaborative efforts in order to mature and transition 3D printing of metals for widespread adoption across diverse industries.

### Brief history of metal 3D printing

Modern 3D printing is a recent development, considering that manufacturing dates back to antiquity. While the "age of modern 3D printing" can be considered to have started in 1987, with the first commercially produced 3D printer (SLA-1, 3D Systems), the approach of constructing metal parts using additive approaches dates back over 100 years. The earliest known "cut and stack" approaches to layered part construction was by J.E. Blanther, who patented a process for cutting and stacking sheets of wax plates to create a die set for pressing paper sheets. DiMatteo and Nakagawa later applied this layered approach to metal plates. The process involved cutting sheets of metal using a milling cutter, stacking the pieces to create the object, and then finishing the part to remove the roughness associated with stair-step edges (Figure 1). Another early approach to 3D printing of metals was based on weld overlay, which involves laying down weld beads atop one another to construct a 3D shape. The earliest known example comes from Baker in 1925 (Figure 2). The first use of a modern 3D printer to create a metal part was laser sintering of a copper-solder mixture by Bourell in 1990. The object formed from 72 layers is shown in Figure 3. Indirect approaches to laser sintering of metals using transient polymer binders were commercialized in the mid-1990s. The University of Texas at Austin began work on a direct selective laser sintering (SLS) research system around 1991. Second-generation and third-generation research systems were developed in the mid- to late-1990s.

Das and Beaman patented direct SLS of metals in 2004. Direct metal laser melting was developed in Belgium and Germany. Kruth's group at KU Leuven in Belgium worked with metal laser melting since 1991, and the company Layerwise, acquired by 3D Systems in 2014, was founded specifically to commercialize the formation of metal parts using powder bed processing. Meiners at the Fraunhofer Institute for Laser Technology in Germany was the first to use the term "selective laser melting" (SLM) in a German patent later filed in the United States. High-energy fiber lasers were the principal energy source for this direct metal processing approach. A few years later, SLM Solutions, based on SLM technology, was formed in a split of companies from MCP-HEK in Germany.

Powder bed metal 3D printing using an electron-beam energy source was developed in collaboration with Chalmers University of Technology in Gothenburg, and Arcam AB was founded in Sweden in 1997. The first production model, the EBM S12, was offered in 2002.

<!-- Image (508, 391, 908, 614) -->
Figure 2. Weld overlay approach to 3D printing.

<!-- Image (91, 648, 477, 895) -->
Figure 1. Cut-and-stack approach for production of layered parts.2

<!-- Image (521, 655, 908, 895) -->
Figure 3. The first direct metal part created using 3D printing. The part was approximately 7 cm in diameter.7

730 MRS BULLETIN VOLUME 41 OCTOBER 2016 www.mrs.org/bulletin
https://doi.org/10.1557/mrs.2016.217 Published online by Cambridge University Press

===== OCR page-0005.png =====
Figure 4. (a) Schematic illustration of direct energy deposition process. Adapted with permission from Reference 103. © 2004 Virginia Polytechnic Institute and State University. This process was used to manufacture a clad on an IN718 alloy substrate, followed by detailed characterization performed on the different sections shown in (b). Adapted with permission from Reference 31. © 2003 Emerald Group Publishing Ltd. (c) Macrostructure showing the tell-tale signs of deposition strategy in different cross sections from sample shown in (b). (d) Hardness mapping was performed across all cross sections and shows significant mechanical heterogeneity. (e) In addition, crystallographic heterogeneity across the transverse section was measured using electron backscatter diffraction imaging. (f) Scanning electron micrograph showing micron-scale heterogeneity of alloying elements within the γ dendrites due to solidification segregation. (g-h) High-resolution transmission electron microscope image showing the presence of γ″ microstructure within the γ grain. The identification of γ″ precipitates was further confirmed by high-resolution energy-dispersive spectroscopy (i-j) showing the presence of (i) high niobium concentration and (ii) diffuse aluminum concentrations. Adapted with permission from Reference 31. © 2003 Emerald Group Publishing Ltd.

Based on the previous discussions, the obvious question is: Can we control microstructure evolution in AM using computational modeling and innovative process controls? Raghavan et al. recently answered this question using an EBM AM process.106 First, innovative process control within the equipment that allows the operator to change melting conditions from linear line to spot mode was implemented.107 Then, the line and spot melt pool conditions that shift G (thermal gradient) and R (liquid interface velocities) to alternate between columnar or equiaxed transition regions were designed using a high-performance computational tool (see Figure 5a). With these processing conditions, a build with predominantly columnar (see Figure 5b) or equiaxed (see Figure 5c) microstructure was achieved on demand. Note: this was performed with limited experimental trial-and-error optimization.

The previous demonstration leads to the next question: Is it possible to use model-based process parameters to achieve optimized low-temperature microstructure? Makiewicz et al.108 addressed this question. It is well known that the Ti-6Al-4V builds made by the DED process often lead to poor fatigue properties in the z-direction.109 This phenomenon can be correlated to mechanical (see Figure 6a) and microstructural heterogeneities (see Figure 6b). In this example, the top region of the build predominantly contains a basketweave microstructure (see the keys for microstructures in Figure 6c), while the bottom regions contained a colony microstructure. This abrupt transition was rationalized based on thermal excursions in these regions that were predicted using a computational model. Most of the time, the top regions of the build remain at temperatures higher than the β-transus (the temperature above

===== OCR page-0009.png =====
METALLIC MATERIALS FOR 3D PRINTING
to nonweldable alloys. They highlight the key challenges, includ-
ing residual stresses and distortion, porosity and cracking defects,
and anisotropy in microstructure and mechanical properties.
The Frazier sidebar article discusses the qualification of
AM processes through integrated computational materials
engineering (ICME). Advantages and challenges associated
with this method are described. Finally, a three-tiered strat-
egy adopted by the Naval Air Systems Command (NAVAIR)
to accelerate the implementation of flight-critical metallic
AM parts through ICME Informed Qualification is discussed.
An ICME informed approach to qualification for additive
manufacturing
William E. Frazier (Naval Air Systems Command)
Additive manufacturing (AM) has been characterized as
a potentially disruptive technology. It permits the rapid
fabrication of components from 3D models. The disrup-
tive aspects of the technology are numerous and will
change the business calculus, the logistic supply chain,
component design, and our engineering concepts of part
realization. Unfortunately, the single biggest obstacle to
widespread use of AM parts for structurally critical com-
ponents are the cost and time associated with qualification
and certification. This is where integrated computational
materials engineering can help.
Qualification and certification
The terms qualification and certification are frequently
used interchangeably or in unison in the context of tech-
nology. In this article, qualification refers to the manu-
facturing process used to produce a material and the means
by which reproducible, reliable, mini-
mum design material allowable prop-
erties are ensured. Certification refers
to a specific part and whether it is
fit for use in its intended operational
environment.
A building-block approach has
been used for decades for the quali-
fication and certification of materials
technologies and parts (see Figure 1).¹
This is a tried and true means of
ensuring safety and functionality, but
is intrinsically linear in construct.
The qualification process requires
that three basic questions be answered.²
1. Has the materials technology
been developed and standard-
ized? The process specification
must be “frozen” (i.e., no modi-
fications to key process param-
eters are permitted as these may
affect material properties) and registered in accordance with an industry or military
standard.
2. Has the materials technology been fully character-
ized? That is, have A-Basis mechanical property design
allowables been developed? These values, obtained
through extensive testing of many material samples,
indicate that at least 99% of the population of material
values is expected to exceed the required tolerance
with a 95% confidence level.
3. Has the materials technology been demonstrated?
Representative subcomponent specimens must be
fabricated and tested.
Certification of a part requires that it be tested in its
intended operational environment and, depending upon
the criticality of the component, tested at the system level.
This process can cost millions of dollars and take over a
decade to accomplish.
Analysis Validation
Full-scale
Article
Components
Design-Value
Development
Sub-components
Elements
Materials Property
Evaluation
Coupons
Foundational
Requirement
Frozen and Standardized Material & Process
and Manufacturing Process
USD$100M/4 yrs
USD$10~20M/3 yrs
USD$10~35M/3 hrs
USD$10~35M/3 yrs
USD$8~15M/2 yrs
Figure 1. A building-block representation of the major challenges to qualification/
certification of parts, showing the large cost and time associated with each phase of
this process.
MRS BULLETIN • VOLUME 41 • OCTOBER 2016 • www.mrs.org/bulletin 737

===== OCR page-0012.png =====
29. V.K. Balla, S. Bodhak, S. Bose, A. Bandyopadhyay, Acta Biomater. 6, 3349 (2010).
30. M. Khan, P. Dickens, Gold Bull. 43, 114 (2010).
31. S. Pogosn, P. Fox, C. Sutcliffe, W. O'Neill, Rapid Prototyp. J. 9, 334 (2003).
32. D. Ramirez, L. Murr, E. Martinez, D. Hernandez, J. Martinez, B. Machado, F. Medina, P. Frigola, R. Wicker, Mater. Today 59, 4088 (2011).
33. L.L. Murr, Addit. Manuf. 5, 40 (2015).
34. S. Singh, D. Roy, R. Mitra, R.S. Rao, R. Dayal, R. Raj, I. Manna, Mater. Sci. Eng. A501, 242 (2009).
35. D. Buchbinder, H. Schleifenbaum, S. Heidrich, W. Meiners, J. Bültmann, Phys. Procedia 12, 271 (2011).
36. E. Brandl, U. Heckenberger, V. Holzinger, D. Buchbinder, Mater. Des. 34, 159 (2012).
37. M.A. Pinto, N. Cheung, M.C.F. Ierardi, A. Garcia, Mater. Charact. 50, 249 (2003).
38. A. Takaito, T. Nakamoto, N. Jiko, N. Nomura, Y. Tsutsumi, S. Migita, H. Doi, S. Kurosui, A. Chiba, N. Wakabayashi, Y. Igaraishi, T. Hanawa, J. Mech. Behav. Biomed. Mater. 21, 67 (2013).
39. S. Gaytan, L. Murr, E. Martinez, J. Martinez, D. Machado, D. Ramirez, F. Medina, S. Collins, R. Wicker, Metall. Mater. Trans. A41, 3216 (2010).
40. A. Frenk, W. Kurz, Mater. Sci. Eng. A173, 339 (1993).
41. A.S.C. d'Oliveira, P.S.C. da Silva, R.M. Vilar, Surf. Coat. Technol. 153, 203 (2002).
42. L. Mingxi, H. Yichu, S. Xiuxiong, Appl. Surf. Sci. 233, 201 (2004).
43. W. Lin, C. Chen, Consum. Coat. Technol. 200, 4557 (2006).
44. G.J. Ram, C. Espin, B. Stucker, J. Mater. Sci. Mater. Med. 19, 2105 (2008).
45. Y. Tang, H. Luh, Y. Wong, J. Fuh, L. Lu, X. Wang, J. Mater. Process. Technol. 140, 368 (2003).
46. S. Bhattacharya, G. Ginda, A. Dasgupta, H. Natu, B. Dutta, J. Mazumder, J. Alloys Compd. 599, 6364 (2014).
47. S. Das, M. Wohlert, J.J. Beaman, D.L. Bourell, JOM50, 17 (1998).
48. N. Sateesh, G.M. Kumar, K. Prasad, C. Srinivasa, A. Vinod, Procedia Mater. Sci. 5, 772 (2014).
49. K. Amato, S. Gaytan, L. Murr, E. Martinez, P. Shindo, Acta Mater. 60, 2229 (2012).
50. Z. Wang, K. Guan, M. Gao, Z. Li, X. Chen, Z. Zeng, J. Alloys Compd. 513, 518 (2012).
51. Q. Jia, D. Gu, J. Mater. Sci. 585, 713 (2014).
52. K.A. Mumtaz, P. Erasenthiran, N. Hopkinson, J. Mater. Process. Technol. 195, 77 (2008).
53. J.A. Ramos, J. Murphy, K. Lupo, K. Wood, D.L. Bourell, J.J. Beaman, “Single-Layer Deposition of Nickel Base Superalloy by Means of Selective Laser Melting,” Proc. 13th Solid Freeform Fabrication Symp. (Kluwer Academic, Boston, 2002), p.211.
54. L.N. Carter, C. Martin, P.J. Withers, M.M. Attallah, J. Alloys Compd. 615, 338 (2014).
55. R. Acharya, S. Das, Metall. Mater. Trans. A46, 3864 (2015).
56. R. Acharya, R. Bansal, J.J. Gambone, M.M. Kaplan, G.E. Fuchs, N.G. Rudawski, S. Das, Adv. Eng. Mater. 17, 942 (2015).
57. A. Basak, S. Das, “Microstructural Characterization of MAR-M247 Fabricated through Scanning Laser Epitaxy,” Proc. 27th Annu. Int. Solid Freeform Fabr. Symp. (The University of Texas at Austin, Austin, TX, 2016).
58. A. Basak, S. Das, “Carbide Formation in Additive Manufacturing of Equiaxed Superalloy MAR-M247 Processed through Scanning Laser Epitaxy,” Proc. 27th Annu. Int. Solid Freeform Fabr. Symp. (The University of Texas at Austin, Austin, TX, 2016).
59. A. Basak, S. Das, “Effect of Heat Treatment on the Microstructure of MAR-M247 Processed through Scanning Laser Epitaxy,” presented at the Materials Science & Technology Conference, Salt Lake City, October 23–27, 2016.
60. S. Das, R. Acharya, R. Bansal, J.J. Gambone, “Scanning Laser Epitaxy Process Development for Additive Manufacturing of Turbine Engine Hot-Section Components,” presented at the TMS 144th Annual Meeting and Exhibition, Orlando, FL, 2015.
61. R. Acharya, R. Bansal, J.J. Gambone, S. Das, Metall. Mater. Trans. B45, 2247 (2014).
62. R. Acharya, R. Bansal, J.J. Gambone, S. Das, Metall. Mater. Trans. B45, 2279 (2014).
63. A. Basak, R. Acharya, S. Das, Metall. Mater. Trans. A47, 3845 (2016).
64. A. Basak, S. Das, “An Investigation of Dendritic Segregation in Single-Crystal René N5 Fabricated through Scanning Laser Epitaxy,” Proc. 27th Annu. Int. Solid Freeform Fabr. Symp. (The University of Texas at Austin, Austin, TX, 2016).
65. A. Basak, S. Das, “A Study on the Effects of Substrate Crystallographic Orientation on Microstructural Characteristics of René N5 Processed through Scanning Laser Epitaxy,” Proc. Superalloys (forthcoming).
66. A. Basak, S. Das, “Carbide Formation in Additive Manufacturing of Single-Crystal Superalloy René N5 Processed through Scanning Laser Epitaxy,” presented at the Materials Science & Technology Conference, Salt Lake City, October 23–27, 2016 (forthcoming).
67. A. Basak, R. Acharya, S. Das, “Modeling and Characterization of Microstructure Evolution in Single-Crystal Superalloys Processed through Scanning Laser Epitaxy,” Proc. 32nd Annu. Int. Solid Freeform Fabr. Symp. (The University of Texas at Austin, Austin, TX, 2015), p.1237.
68. E.C. Santos, K. Kida, P. Carroll, R. Vilar, Adv. Mater. Res. 154, 1405 (2011).
69. Z. Liu, H. Qi, J. Mater. Process. Technol. 216, 19 (2015).
70. J. Li, H. Wang, Mater. Sci. Eng. A527, 4823 (2010).
71. M. Gäumann, S. Henry, F. Cléton, J.-D. Wagnière, W. Kurz, Mater. Sci. Eng. A211, 232 (1996).
72. T. Horii, S. Kirihara, Y. Miyamoto, Mater. Des. 30, 1093 (2009).
73. S. Krause, Sulzer Tech. Rev. 4, 4 (2001).
74. L.L. Murr, Addit. Manuf. 5, 40 (2015).
75. M. Ramspurger, L. Mujica-Roncay, I. Lopez-Galilea, R.F. Singer, W. Theisen, C. Körner, Adv. Eng. Mater. 17, 1486 (2015).
76. S. Das, M. Wohlert, J.J. Beaman, D.L. Bourell, JOM50, 17 (1998).
77. L. Thijis, F. Verhaeghe, T. Craeghs, J. Van Humbeeck, J.-P. Kruth, Acta Mater. 58, 3303 (2010).
78. P. Blackwell, A. Wisbey, J. Mater. Process. Technol. 170, 268 (2005).
79. P. Kobryn, S. Semiatin, J. Mater. Process. Technol. 135, 330 (2003).
80. X. Wu, J. Liang, J. Mei, C. Mitchell, P. Goodwin, W. Voice, Mater. Des. 25, 137 (2004).
81. M.N. Ahsan, A.J. Pinkerton, C.R. Moat, J. Shipleyton, Mater. Sci. Eng. A528, 7648 (2011).
82. E. Brandl, A. Schobel, C. Leyens, Mater. Sci. Eng. A532, 295 (2012).
83. K. Puebla, L.E. Murr, S.M. Gaytan, E. Martinez, F. Medina, R.B. Wicker, Sci. Res. 3, 259 (2012).
84. A.A. Antonysamy, J. Meyer, P.B. Prangnell, Mater. Charact. 84, 153 (2013).
85. L. Facchini, E. Magalini, P. Robotti, A. Molinari, Rapid Prototyp. J. 15, 171 (2009).
86. J.I. Gockel, J. Beuth, K. Taminger, Addit. Manuf. 1, 119 (2014).
87. B. Baufeld, O. Van der Biest, R. Gault, Mater. Des. 31, S106 (2010).
88. F. Wang, S. Williams, M. Rush, Int. J. Adv. Manuf. Technol. 57, 591 (2011)
89. B. Baufeld, E. Brandl, O. Van der Biest, J. Mater. Process. Technol. 211, 1148 (2011).
90. F. Martiner, J. Mehren, S.W. Williams, P. Colegrove, F. Wang, J. Mater. Process. Technol. 212, 1377 (2012).
91. L.C. Zhang, D. Klemm, J. Eckert, Y.L. Hao, T.B. Sercombe, Scr. Mater. 65 (1), 21 (2011).
92. E. Chloeus, B. Kuznicka, T. Kurzynowski, B. Dybała, Mater. Charact. 62, 488 (2011).
93. H. Ren, X. Tian, D. Liu, J. Liu, H. Wang, Trans. Nonferrous Met. Soc. China 25, 1856 (2015).
94. L.E. Murr, S.M. Gaytan, A. Cayler, E. Martinez, J.L. Martinez, D.H. Hernandez, B.I. Machado, D.A. Ramirez, F. Medina, S. Collins, R.B. Wicker, Acta Mater. 58, 1887 (2010).
95. S.S. Babu, L. Love, R. Dehoff, W. Peter, T. Watkins, S. Pannala, MRS Bull. 40, 1154 (2015).
96. W. Sames, F.A. List, S. Pannala, R.R. Dehoff, S.S. Babu, Int. Mater. Rev. 61, 315 (2016).
97. S.S. Babu, Mater. Today 14 Craig Scott, 33 (2009).
98. R.C. Reed, H.K.D. Hahnleidun, Acta Metall. Mater. 42, 3663 (1994).
99. D.E. Schick, R.M. Hjalte[illegible], R. Dehoff, P. Collins, M.J. Dapino, J.C. Lipold, Welding J.89 (5), 105s (2010).
100. S. Shimizu, H.T. Fujii, Y.S. Sato, H. Kokawa, M.R. Srikruman, S.S. Babu, Acta Mater. 74, 234 (2014).
101. M. German, A. Bose, Injection Molding of Metals and Ceramics (Metal Powder Industry, Princeton, NJ, 1997).
102. Y. Tian, D. McAlister, H. Colijn, M. Mills, D.F. Fason, M.C. Nordin, S.S. Babu, Metall. Mater. Trans. A35, 4470 (2004).
103. S.M. Kelly, “Thermal and Microstructure Modeling of Metal Deposition Processes with Application to Ti6Al4V,” PhD thesis, Virginia Polytechnic Institute and State University (2004).
104. M.K. Miller, S.S. Babu, M.G. Burke, Mater. Sci. Eng. A327, 84 (2002).
105. K.T. Makiewicz, “Development of Simultaneous Processing Kinetics Microstructure Model with Application to Laser Metal Deposited Ti6Al4V and Alloy 718,” MS thesis, The Ohio State University (2013).
106. N. Raghavan, S.S. Babu, R.R. Dehoff, S. Pannala, S. Simunovic, M.K. Kirka, J. Turner, N. Carlson, Acta Mater. 112, 303 (2016).
107. R.R. Dehoff, W.J. Sames, M.K. Kirka, R. Bilheux, A.S. Tremsin, S.S. Babu, Mater. Sci. Technol. 31, 931 (2015).
108. K.T. Makiewicz, S.S. Babu, M. Keller, A. Chaudhary, “Microstructure Evolution during Laser Additive Manufacturing of Ti6Al4V Alloys,” Proc. Int. Conf. Trends Weld., Res. Chicago, IL, June 2012.
109. P.A. Kobryn, S.L. Semiatin, “Mechanical Properties of Laser-Deposited Ti-6Al-4V,” Proc. 12th Solid Freeform Fabr. Symp. (The University of Texas at Austin, Austin, TX, 2001), p. 179.
110. A. Prabhu, A. Chaudhary, W. Zhang, S.S. Babu, Sci. Technol. Weld. Joining 20, 659 (2015).

===== OCR page-0013.png =====
METALLIC MATERIALS FOR 3D PRINTING

111. L.E. Murr, E. Martinez, S.Gaytan, D. Ramirez, B. Machado, P. Shindo, J. Martinez, F. Medina, J. Wooten, D. Ciscel, U. Ackelid, R. Wicker, Metall. Mater. Trans. A 42A, 3491 (2011).
112. R.B. Dinwiddie, R.R. Dehoff, P.D. Lloyd, L.E. Lowe, J.B. Ulrich, “Thermographic In Situ Process Monitoring of the Electron-Beam Melting Technology Used in Additive Manufacturing,” Proc. SPIE 8705 (2013), 87050M.
113. A. Chaudhary, “Modeling of Laser-Additive Manufacturing Processes,” in ASM Handbook, Volume 22B: Metals Process Simulation (ASM International, Materials Park, OH, 2010), p.240.
114. Y.C. Lim, X. Yu, J.H. Cho, D.F. Farson, S.S. Babu, S. McCracken, B. Flesner, Sci. Technol. Weld. Joining 15 (7), 583 (2010).
115. L. Kolbus, A. Payzant, P. Cornwell, T. Watkins, S.S. Babu, R. Dehoff, C. Duty, Metall. Mater. Trans. A 46(3), 1419 (2015).
116. E. Schwalbach, M. Groeber, “Multi-Model Data Collection and Integration for Metallic Additive Manufacturing,” presented at the AAAS Annual Meeting: Symposium on Integrated Computational Materials Engineering Principles for Additive Manufacturing, San Jose, CA, February 15, 2015.
117. B. Lauwers, F. Klocke, A. Kliunk, A.E. Tekkaya, R. Neugebauer, D. McIntosh, CIRP Ann.-Manuf. Technol. 63 (2), 561 (2014).
118. D.M. Bush, E.V. Roegner, E.L. Colvin, L.N. Mueller, R.J. Rioja, B.H. Bodily, “Methods for Producing Forged Products and Other Worked Products,” US Patent Application, 14,327,218, (2015). ☐

MRS MEMBERSHIP
JOIN OR
RENEW TODAY!
www.mrs.org/membership
Your MRS Membership now includes online access to ALL MRS journals.

High Resolution RBS
National Electrostatics Corporation has added
Ångstrom level, High Resolution RBS to the
RC43 Analysis System for nanotechnology
applications. A single Pelletron instrument
can now provide RBS, channeling RBS,
microRBS, PIXE, ERDA, NRA, and
HR-RBS capability, collecting up to
four spectra simultaneously.
Pelletron accelerators are available
with ion beam energies from below
1 MeV in to the 100 MeV region.

Full wafer
version of the
model RC43
analysis end
station with
High Resolution
RBS Detector.

www.pelletron.com
Phone: 608-831-7600
E-mail: nec@pelletron.com

National Electrostatics Corp.

https://doi.org/10.1557/mrs.2016.217 Published online by Cambridge University Press
MRS BULLETIN • VOLUME 41 • OCTOBER 2016 • www.mrs.org/bulletin ■ 741