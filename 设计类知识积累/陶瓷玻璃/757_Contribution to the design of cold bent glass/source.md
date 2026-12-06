# Contribution to the design of cold bent glass

- 原题名：Contribution to the design of cold bent glass
- 作者：Maximilian Laurs, Markus Feldmann（生卒：未提供）
- 年代：2025
- 来源：Glass Structures & Engineering
- DOI：https://doi.org/10.1007/s40940-024-00289-6
- OpenAlex：https://openalex.org/W4406216897
- 许可：cc-by
- 获取 URL：topup-download (direct/proxy)

## 高精度 VLM+OCR 逐页转录文本



===== OCR page-0001.png =====
Glass Struct. Eng. (2025) 10:2
https://doi.org/10.1007/s40940-024-00289-6

RESEARCH PAPER

# Contribution to the design of cold bent glass

Maximilian Laurs · Markus Feldmann

---

Received: 2 May 2024 / Accepted: 9 October 2024 / Published online: 9 January 2025
© The Author(s) 2025

**Abstract** Traditionally, curved façade geometries can be achieved by the means of hot bending glass or tessellation of the underlying geometry into plane parts, or even combinations of aforementioned. While the first method is not cost, nor energy efficient, for it relies on a heating process and requires bending moulds for every geometry, the second requires a vast amount of opaque substructure, opposing the aim of translucent façade structures. Contrary to these methods, the cold bending of glass omits those detrimental side effects of modern façade design. So, a promising technique was developed by elastically applying the curvature at ambient temperature. Nevertheless, the widespread use is still opposed by surmounted imponderables, like advanced calculation models utilizing FEAs and missing experience in the application of this method. This paper gives an extensive overview of the state of the art, like realized structures, deformation criteria and cold bending associated stress development, while also prompting a new analytical approach for the calculation of stresses in cold bent glasses. Moreover, a time-dependent buckling phenomenon on laminated glasses is discussed. In conclusion, aspects of the upcoming informative annex of the prEN 19100 (Eurocode 10 to be) on cold bending are discussed.

**Keywords** Cold bent glass · Research review · Analytical approach · Standardization

## 1 Introduction to cold bending of glass

The practice of the bending of glass components into their desired shape without the use of thermal processes (re-softening of glass during bending by own weight or force) has now been used and further investigated for more than twenty years. During this period, the cold bending of glass has been used in a multitude of façade or roof projects, each with their own varying demand on the geometry and therefore the cold bending method itself and the glass component.

The process family of general cold bending can therein be differentiated into two genera, namely lamination bending and permanent cold bending. The former is characterised by the fact that the initially elastically applied deformation is maintained by a subsequently produced shear bond between two or more glass panes. Because of the time-dependent stiffness of the shear interlayer, this procedure is connected to a so-called spring-back effect. Therefore, the façade structure needs to accommodate for the geometry of the glass pane, with creep and relaxation effects being accounted for. This effect was the subject of extensive studies in Galuppi and Royer-Carfagni (2015). The time dependent behaviour of the glass pane is herein only of importance during the production stage, but not during the built-in state.

M. Laurs (✉) · M. Feldmann
Institute of Steel Construction, RWTH Aachen University,
Aachen, Germany
e-mail: laurs@stb.rwth-aachen.de

Springer

===== OCR page-0002.png =====
2 Page 2 of 12 px_auth_seq and

This is the decisive difference to the latter process, the permanent cold bending, which is the main subject of this article, wherein time-dependent features of this procedure are highlighted for the first time. It is characterized in such that the glass is bent in a given substructure and time-dependent behaviour can result in changes of deformation, stress state and resulting forces on the substructure. The method can be categorized by the following characteristics:

- Curvature of aspired geometry single curved vs. double curved
- Application of geometry bent into frame vs. bent with frame
- Glass components monolithic vs. laminated vs. IGU

From single curved laminated glasses in roofs (Vakar 2012, Fildhuth 2014) without requirements on thermal performance, over single curved IGUs in facades (Eekhout 2010), also fulfilling energy efficiency requirements, the requirements for cold-bent elements have steadily increased over time. Subsequently, more complex geometries with curvatures in more than one direction were developed. Prominent examples are the Turning Torso in Malmö (Voller 2004) or the Evolution Tower in Moscow (Nikandrov 2016), see Fig. 1. Both utilised the hypar form realized by a glass pane, which has one corner of its initial flat geometry moved out of the plane containing the remaining three corners. The most recent and prominent example might be the Opus in Dubai, facilitating both, hot and cold bending techniques, in its complex façade geometry (Koltay 2016). In the case of the most complex facades, the mechanical design of cold bent glass structures also has to go hand in hand with considerations of panelization, developability and optimization, as shown in Gavril (2020).

The work of Gavril also marks one of the latest findings of extensive research activity conducted parallel to the built examples. Starting from Staaks (2003), van Heerwijnen et al. (2004) and Vakar & Gaal (2004), who investigated point supported glass panels and, for the first time, discovered a deformation induced stability issue of the regularity of the panes’ geometry development, which they then approximated with a lattice model. Over Datsiou (2017) and Galuppi et al. (2018), extending these findings on numerical investigations, including linearly supported geometries. Outstanding research has therein been done by Galuppi et al. (2014) stating, that the linear Kirchhoff–Love plate theory (Kirchhoff (1850)) is not sufficient to describe the observed behaviour, but a formulation of higher order needs to be applied—choosing the second order von-Karman plate theory. In order to calculate stresses and deformations therein, the prescribed deformation figure needs to adequately reflect the in-situ deformations. Galuppi chose the formulation of a hypar (w = cxy), whereby the straightness of the edges is implicitly required. This approach proved unfeasible for deformations of higher magnitude. Nevertheless, an analogous model, comprised of the superposition of two cylinders being bent into the desired hypar shape, which was able to predict the required bending forces sufficiently, but could not predict the buckling point, was developed. This approach was then picked up by Nehring (2019) who proposed in his dissertation the use of this function, or its derivations respectively, to calculate the membrane stresses in the glass pane. His analytical explanations then concluded, that a formulation of higher order was inevitable to realise the numerically calculated stress distributions. Despite a violation of the geometric boundary conditions, it was then still possible to achieve good agreement of numerical and analytical stress distributions. Nevertheless, a derivation of the buckling point via a variation of the systems potential was not possible, but experimental determinations of the buckling point were provided.

Today, the most recent research focuses on the transfer of the above-mentioned insights onto the typical glass components, with laminated glass and insulating glazing units (IGUs), or combinations thereof, being the most prominent ones. To be mentioned are the works of Muja et al. (2021)—numerical approach—and Santi & Royer-Carfagni (2024)—analytical approach—on single curved laminated glass. Where Santi uses fractional approaches and a description of the interlayer time-dependent viscoelastic behaviour via power laws, while validating their analytical approach on a numerical model enabling Prony-series, in order to consider the time-dependent material behaviour. IGUs were thoroughly investigated by Beer (2015) and Pölzl (2016), both emphasizing the stresses occurring in the edge seal following the bending process. Thereby focussing on the load capacity of the edge seal, but struggling with singularities in the vicinity of the panes’ corners. Therefore, already then, hand calculation methods have been promoted. Sitte et al. (2021) provided such method,

Springer

===== OCR page-0005.png =====
Contribution to the design of cold bent glass Page 5 of 12 2

===== OCR page-0008.png =====
the help of these, one can raise the level of $\Delta\phi$ to $\phi$. A simple example of one step, where C is a constant that needs to be evaluated later, is given below. The procedure of linear composition of basic transcendental functions has to be exercised for
$$\Delta^{-1}\sinh(qx) = \frac{1}{q^{2}}\sinh(qx) + C \quad (8)$$
By deriving $\phi$ twice from x, one obtains the function for $\sigma_{yy}$ in the mid-plane of the pane. Respectively, $\sigma_{xx}$ is obtained by deriving $\phi$ twice from y, and $\tau_{xy}$ from two derivations of $\phi$, once from x and once from y.
The factors $a, b, p$ and $q$ can then be determined via the respective boundary conditions of the problem at hand. They can also be fitted onto the result of a numerical experiment, to validate the assumed deformation function. This was done via a Python program utilizing the function “scipy.optimize.curve_fit()”. This function takes the function from Eq. (6) fitting it to a given set of data, in this case the numerical results on every node in the mid-plane of the glass pane, and minimizes the error using a non-linear least squares algorithm, starting from an initial guess. The minimization of the error is performed by the use of a so-called Levenberg–Marquardt algorithm (see Scipy (2024)).
The result of the optimization can be seen in Fig. 5. The complete normalized deformation figure of plate with aspect ratio $a \times b = 1000 \times 1000mm^{2}$ and a thickness of $d = 4mm$ and a corner deflection of $dZ = 40mm$ is shown on the right side. On the left side the discrete fit of the function along the diagonal and along one edge (for x = 1.0) is shown.
To check the goodness-of-fit of the optimized model, the deformation of the analytical model along significant paths is compared to the numerical model. Therefore, the coefficient of determination R² is used, providing a measure of how well the numerical outcomes are replicated by the analytical model. It is calculated with the following formula.
$$R^{2} = 1 - \frac{\sum_{i}(w_{i}(x_{i},y_{i}) - \omega_{fit,i}(x_{i},y_{i}))^{2}}{\sum_{i}(w_{i}(x_{i},y_{i}) - \overline{w})^{2}} \quad (9)$$
where $w_{i}(x,y)$ is the discrete deformation value at the point i with the coordinates $x_{i}$ and $y_{i}$ from the numerical calculation and $\omega_{fit,i}(x_{i},y_{i})$ is the deformation at the point i calculated with the fitted model. Moreover, $\overline{w}$ is the arithmetic mean of the deformation values of

the numerical model along the investigated paths. The investigated paths are:
• Along the diagonals $(w(x = y)$ and $w(x = -y))$ • Along the free edges $(w(\frac{a}{2},y)$ and $w(x$, $\frac{a}{2}))$
The quality of the fit is found to be very good, which leads to $R^{2} \sim 1$ (see Fig. 5).
The development of the parameters a,b,p and q has been subject to the ongoing research. The deformation constraint at the corners of a normalized element with half-edge length of 1 leads to a simplification of the formula, revealing an expression of a in dependency of q. Therefore,
$$w(x = \pm 1, y = \pm 1) = \pm 1 \quad (10)$$
yields,
$$a = \frac{1}{\sinh(q)} \quad (11)$$
The factor p has been found to be in close proximity off $\pi$ and was chosen this way in an attempt to narrow down the possible optimization results. With 2 parameters left ($q$&$b$) a relation of the parameters to the corner displacement could be found. Figure 6 shows the result of the carried-out optimizations. Every marker therein stands for a deformation state to which the derived formula was fitted, all with coefficients of determination close to 1 for the mentioned paths.
It can be seen, that the magnitude of parameter b rises with higher cold bending amplitude. Following a non-linear behaviour, it could be linearized after deformation magnitudes larger than 5-times the plates thickness. In the middle of Fig. 6 it becomes obvious, that this hold true for all three investigated thicknesses. Also, the parameter q seems to follow a linear behaviour from approximately the same deformation magnitudes than the parameter b. Nevertheless, here, a thickness influence is obvious that could not be sufficiently explained yet.
The liability limit of the semi-analytical function is still the buckling limit $dZ_{crit}$. This would be reached at $dZ/d = 16.3$ following Staaks (2003). After the onset of buckling, the geometry loses one symmetry plane and evolves in a way the presented formula cannot describe sufficiently.
Nevertheless, the formula will be helpful, when trying to determine the exact buckling point with energy

===== OCR page-0011.png =====
The connoted stress distribution might lead to unsafe
assessments, when only the limit states (full shear cou-
pling or no shear coupling) are assessed. The shown
research on laminated glasses highlights a problem that
is rarely discussed, but should be part of every cold
bending design process.
Finally, a new analytical approach for the deform-
ation figure of point supported glasses was proposed and
evaluated. It was found to have good agreement with
numerical models that were validated on experimental
results in earlier research.
The upcoming work will be to evaluate the stresses
of the newly proposed deformation function and then
pinpoint the free values concretely to boundary condi-
tions.

Acknowledgements The presented results were developed
within the framework of the research project “BEKAGLA”, IGF-
No.22697 N. The project was funded by the Arbeitsgemeinschaft
industrieller Forschungsvereinigungen “Otto von Guericke” e.V.
(AiF) from funds of the Federal Ministry of Economic Affairs
and Energy (BMWi) on the basis of a decision of the German
Bundestag. The project is conducted by the Institute of Steel
Structures of the RWTH Aachen University.
Funding Open Access funding enabled and organized by Pro-
jekt DEAL.
Data availability Not applicable.
Declaration
Conflict of interest On behalf of all authors, the corresponding
author states that there is no conflict of interest.
Open Access This article is licensed under a Creative
Commons Attribution 4.0 International License, which permits
use, sharing, adaptation, distribution and reproduction in any medium
or format, as long as you give appropriate credit to the original
author(s) and the source, provide a link to the Creative
Commons licence, and indicate if changes were made. The images
or other third party material in this article are included in the
article’s Creative Commons licence, unless indicated otherwise
in a credit line to the material. If material is not included in the
article’s Creative Commons licence and your intended use is
not permitted by statutory regulation or exceeds the permitted use,
you will need to obtain permission directly from the copyright
holder. To view a copy of this licence, visit http://creativecomm
ons.org/licenses/by/4.0/.

References
ABAQUS Documentation. http://130.149.89.49:2080/v2016/
books/us[b/default.htm (2024). Accessed 01 Jan 2024
Beer,B.: Structural silicone sealed cold-bent glass-high-rise
projects experience leading to a new design concept. In:
Proceedings of glass performance days, Tampere (2015)
Datsiou, K.C.: Design and performance of cold bent glass. Doc-
toral Thesis, University of Cambridge (2017). https://doi.org/
10.17863/CAM.15628
Demontis, P., Endress, J., Nardini, V., Vernier, A.: Design and
durability of cold-bent insulating glass units. Challenging
glass 8 conference Proceedings (2022). https://doi.org/
10.47982/cgc.8.378
Driel, van T., Noteboom, C., Overend, M.: Investigations on the
cold bending behaviour of a double glazing unit with a rigid
edge-spacer frame. Challenging Glass 8 Conference Pro-
ceedings (2022). https://doi.org/10.47982/cgc.8.422
Eekhout, M., Niderehe, S.: The cold bent glass roof of the vic-
toria & Albert Museum, London. In: Challenging Glass 2 –
Conference on Architectural and Structural Applications
of Glass (2010). https://doi.org/10.7480/cgc.2
Feldmann, M., Laurs, M.: Numerische und experimentelle Analyse
des Tragverhaltens von kaltgebogenem Glas. Baustatik –
Bau实践 15 Conference Proceedings (2024).
Fieldhuth, T., Knippers, J., Bindju-Odzili, F., Baldassini, N., Pen-
netier, S.: Recovery behaviour of laminated cold bent glass
-numerical analysis and testing. In: Challenging Glass 4 &
COST Action TU905 Final Conference (2014). https://doi.org/
10.7480/cgc.4
Galuppi, L., Massimiani, S., Royer-Carfagni, G.: Buckling phe-
nomena in double curved old-bent glass. Int J Non-Linear
Mech (2014). https://doi.org/10.1016/j.ijnonlinmec.2014.
03.015
Galuppi, L., Royer-Carfagni, G.: Buckling of three-layered com-
posite beams with viscoelastic interaction. Comp Struct
(2014). https://doi.org/10.1016/j.compstruct.2013.08.006
Galuppi, L., Royer-Carfagni, G.: Cold-lamination-bending of
glass: sinusoidal is better than circular. Comp Part B (2015).
https://doi.org/10.1016/j.compositesb.2015.04.024
Galuppi, L., Di Biase, P., Schaaf, B., Richter, C., Hoffmeister,
B., Feldmann, M., Royer-Carfagni, G.: Hybrid steel-glass
cell: cold-twisting and buckling phenomena. Chall Glass
Confer Archit Appl Glass (2018). https://doi.org/10.
7480/cgc.6.2149
GavrFil, K.: Interactive freeform architectural design with nearly
developables and cold bent glass. Doctoral Thesis, Technis-
che Universität Wien (2020). https://doi.org/10.34726/hss.
2020.82428
van Herwijnen, F., Staaks, D., Eekhout, M.: Cold bent glass
sheets in façade structures. Struct Eng Int (2004). https://
doi.org/10.2749/101686604779763630
Kirchhoff, G.R.: Über das Gleichgewicht und die Bewegung
einer elastischen Scheibe. Journal für die Reine und Ange-
wandte Mathematik 40 (1850)
Koltay, A.: Building the opus–case study and history of a double
curved glazed dubai project. Challenging Glass 5 – Con-
ference on architectural and structural applications of glass
(2016). https://doi.org/10.7480/cgc.5

Page 11 of 12 2
Springer

===== OCR page-0012.png =====
Kuraray: Trosifol Architectural Glazing. https://www.trosifol.com/applications-products/architecture (2024). Accessed 01 Jan 2024
Langosch, K., Feldmann, M.: VSG-Glasstützen unter kombinierter Langzeit- und Kurzzeitbelastung. Glasbau 2012 Conference Proceedings (2012). https://doi.org/10.1002/stab.201290059
Laurs, M., Schaal, B., Di Biase, P., Feldmann, M.: Numerical and Experimental Investigations on the Inherent Stress State of Cold-bent Glass. Challenging Glass 7 Conference Proceedings (2020). https://doi.org/10.7480/cgc.7.4503
Muja, E., Hänig, J., Rooprai, M., Stelzer, I., Weller, B. (2021): Cold bent laminated glass application – numerical research. Engineered transparency 2021. Glass in architecture and structural engineering. https://doi.org/10.1002/cepa.1857
Nehring, G.: Bemessung und Formfindung von kaltgebogenen Schalenstrukturen aus Dünn glas. Doctoral Thesis, University of the Armed Forces Munich (2019). https://athen-forschung.unibw.de/128318
Nikandrov, P.: Upward spiral: the story of the evolution tower. CTBUH J - Issue III (2016)
Pourmohammad, N., Kraus, M.A., Schneider, J., Siebert, G.: Relationship between strain energy and fracture pattern morphology of thermally tempered glass for the prediction of the 2D macro-scale fragmentation of glass. Glass Struct. Eng. (2019). https://doi.org/10.1007/s40940-018-0009-1
Pölzl, F.: Mechanical behavior of cold-bent insulating glass units. Master’s Thesis, Graz University of Technology (2016)
prEN 19100–2:2023(E): Design of glass structures–Part 2: Out-of-plane loaded glass components. European Committee for Standardization (2023)
Santi, L., Royer-Carfagni, G.: Viscoelastic modeling via fractional calculus of the cold bending of laminated glass. Eng Struct (2024). https://doi.org/10.1016/j.engstruct.2024.117756
Scherer, T., Scherer, C., Wittwer, W.: Twisted Tower – A Feasibility Study for Cold-Bent Insulating Glass Units with an Elastic Edge Seal. Engineered Transparency 2021. Glass in Architecture and Structural Engineering (2021). https://doi.org/10.1002/cepa.1642
SciPy Python documentation: https://docs.scipy.org/doc/scipy/reference/generated/scipy.optimize.curve_fit.html (2024). Accessed 01 Jan 2024
Sika AG: Sealing and bonding in facades – competence compendium. https://industry.sika.com/en/home/building-components/facade.html (2024). Accessed 01 Jan 2024
Sitte, S., Hayez, V., Kimberlain, J., Mirgon, M., Feng, J.: Structural silicone joint behaviour study for cold bent glass. Glass Struct. Eng. (2021). https://doi.org/10.1007/s40940-020-00125-7
Staaks, D.: Koud torderen van glaspanelen in blobs. Master’s Thesis, Eindhoven University of Technology (2003). https://research.tue.nl/nl/studentTheses/koud-torderen-van-glaspanelen-in-blobs
Vakar, L., Gaal, M.: Cold Bendable, Laminated Glass – New Possibilities in Design. Structural Engineering International 14 (2) (2004). https://doi.org/10.2749/101686604777963946
Vakar, L., van Wolfswinkel, J., Snijder, B. (2012): Cold-bent laminated glass and steel canopy for a bus station next to Amsterdam central station. In: Proceedings 18th IABSE Congress, Innovative Infrastructures–Towards Human Urbanism. https://doi.org/10.2749/222137912805110303
Voller, K.: Usage of cold bent glass panes as an approximation for doublecurved surfaces. CTBUH conference proceedings (2004)
Zhang, X., Liang, J., Huang, D.: Study on the mechanical response of anticlastic cold bending insulating glass and its coupling effect with uniform load. PLoS ONE (2021). https://doi.org/10.1371/journal.pone.0250463
Publisher’s Note Springer Nature remains neutral with regard to jurisdictional claims in published maps and institutional affiliations.