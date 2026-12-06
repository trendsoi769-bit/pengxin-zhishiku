# 3D printing of biomaterials

- 原题名：3D printing of biomaterials
- 作者：Amit Kumar Bandyopadhyay, Susmita Bose, Suman Das（生卒：未提供）
- 年代：2015
- 来源：MRS Bulletin
- DOI：https://doi.org/10.1557/mrs.2015.3
- OpenAlex：https://openalex.org/W2148396549
- 许可：未提供
- 获取 URL：topup-download (direct/proxy)

## 高精度 VLM+OCR 逐页转录文本



===== OCR page-0001.png =====
# 3D printing of biomaterials

Amit Bandyopadhyay, Susmita Bose, and Suman Das,  
Guest Editors

Three-dimensional (3D) printing represents the direct fabrication of parts layer-by-layer, guided by digital information from a computer-aided design file without any part-specific tooling. Over the past three decades, a variety of 3D printing technologies have evolved that have transformed the idea of direct printing of parts for numerous applications. Three-dimensional printing technology offers significant advantages for biomedical devices and tissue engineering due to its ability to manufacture low-volume or one-of-a-kind parts on-demand based on patient-specific needs, at no additional cost for different designs that can vary from patient to patient, while also offering flexibility in the starting materials. However, many concerns remain for widespread applications of 3D-printed biomaterials, including regulatory issues, a sterile environment for part fabrication, and the achievement of target material properties with the desired architecture. This article offers a broad overview of the field of 3D-printed biomaterials along with a few specific applications to assist the reader in obtaining an understanding of the current state of the art and to encourage future scientific and technical contributions toward expanding the frontiers of 3D-printed biomaterials.

## Introduction

Three-dimensional (3D) printing, also known variously as additive manufacturing (AM), layered manufacturing, rapid prototyping (RP), or solid freeform fabrication, represents the direct fabrication of parts layer-by-layer, guided by digital information from a computer-aided design (CAD) file without any part-specific tooling. In 3D printing, CAD models of parts to be manufactured are first sliced in a virtual environment to create a stack of two-dimensional (2D) slices. A 3D printing machine then builds the parts one layer at a time based on the 2D slice information, stacking and joining successive layers to make the final 3D object. Just as the internet has given us the ability to access information and connect with people from different parts of the world, CAD has provided us the ability to create, modify, and, if needed, critique, designs in a virtual world. With the advent of 3D printing, such virtual designs can now be rendered into physical 3D objects that can serve as prototypes or be directly used as functional parts for a variety of applications.

The origins of contemporary 3D printing can be traced back to the 1980s when Hull invented stereolithography (SLA), the first 3D printing technology.$^{1}$ SLA is a process in which an ultraviolet (UV) laser light source is focused onto the surface of a UV-curable liquid monomer bath and scanned in patterns representing slice cross-sections. The scanned monomers undergo photo-induced cross-linking and harden to form the desired 2D cross-sections, while the uncured monomers remain in the bath. Hull was also the first to find a way to allow a CAD file to communicate with the RP system in order to build computer-modeled parts. Hull's patent was approved in 1986, making it the first patent for a 3D printer. The company 3D Systems, founded by Hull, focused on commercializing SLA systems, which were the first commercial 3D printers.$^{2}$

Fast forward to 2014, when the US National Aeronautics and Space Administration launched the first 3D printing machine to the International Space Station to directly build parts in space under zero gravity.$^{3}$ This is also the year when researchers from Oak Ridge National Laboratory built a complete car body using a 3D printing technique known as big area additive manufacturing and partnered with Local Motors to commission and drive a functional car at the International Manufacturing Technology Show.$^{4}$ Three-dimensional printing-based agile manufacturing technologies

---

Amit Bandyopadhyay, School of Mechanical and Materials Engineering, Washington State University, USA; amitband@wsu.edu  
Susmita Bose, School of Mechanical and Materials Engineering, Washington State University, USA; sbose@wsu.edu  
Suman Das, Direct Digital Manufacturing Laboratory, Woodruff School of Mechanical Engineering, and School of Materials Science and Engineering, Georgia Institute of Technology, USA; sumandas@gatech.edu  

DOI: 10.1557/mrs.2015.3

108 ■ MRS BULLETIN • VOLUME 40 • FEBRUARY 2015 • www.mrs.org/bulletin  
© 2015 Materials Research Society

===== OCR page-0002.png =====
3D PRINTING OF BIOMATERIALS
are promoting on-demand production with traditional as well
as innovative designs that are difficult, if not impossible, to
make through conventional manufacturing (CM) approaches.
Three-dimensional printing technologies are also making a sig-
nificant impact in biomedical research—from device designs
to tissue engineering (TE) to bioprinting and drug delivery,
which is the focus of this issue of MRS Bulletin.

Brief history of 3D printing
Several 3D printing technologies were conceived and devel-
oped around the time of the emergence of SLA. Deckard
invented selective laser sintering (SLS) while a graduate
student in Beaman’s group at the University of Texas at
Austin.⁵ SLS uses powder materials spread on a build plate
where a laser selectively sinters the powder in certain areas
based on the CAD file.² A similar powder bed-based con-
cept formed the basis of another technology, 3D printing, at
the Massachusetts Institute of Technology by Sachs’ group.
Inkjet printing was combined with a powder bed, where
a binder was printed onto each successive layer of swept
powder based on CAD slice information. Using this approach,
complex shaped metal, polymer, and ceramic parts could be
printed. However, post-processing or sintering steps were
often required to enhance the final strength of the parts.⁶
Scott and Lisa Crump developed another 3D printing tech-
nology called fused deposition modeling (FDM). FDM
involves heating a thermoplastic filament to a semi-liquid
state, which is then extruded and deposited through a noz-
zle onto a substrate to build parts layer-by-layer based on
the CAD file information.⁷,⁸ Additionally, Sanders released
the first 3D printer based on inkjet printing of thermoplastic
polymers.⁹ Parts with fine features could be made easily using
this approach. These are some of the notable early-stage 3D
printing technologies that were primarily focused on RP for
design verification and visualization.

Over the past 15 years, a variety of new technologies have
evolved that have transformed the idea of RP to AM, where
parts produced by a 3D printer can be directly used for a variety
of applications. In the case of metallic materials, laser-based
or electron beam-based technologies with or without a powder
bed have truly revolutionized industrial applications of these
printers. For biomedical applications, novel fabrication
approaches based on the 3D-Bioplotter or direct ink writing,
laser-assisted bioprinting, and robotic-assisted printing are all in
use for different applications. Table I offers a brief summary of
some of these technologies that are relevant for biomaterials and
their applications toward TE.¹⁰⁻²³ Other technologies related to
metallic printing are covered throughout this issue.

An American Society for Testing and Materials (ASTM)
International committee dedicated to the specification of stan-
dards for AM was formed in 2009.²⁴ This committee,
known as ASTM F42, created a categorization of all 3D print-
ing technologies into seven major groups. Table II shows the
major categories along with the well-known 3D printing tech-
nologies that fit within each category.

Advantages of 3D printing toward biomedical
devices
Three-dimensional printing technology offers significant advan-
tages for biomedical devices and TE due to the ability to manu-
facture low-volume or one-of-a-kind parts on-demand based on
patient-specific needs. For example, surgical implants are cur-
rently manufactured by making a near-net-shape part via forg-
ing, casting, or machining operations, followed by specialized
surface finishing or treatments for the desired surface, mechan-
ical properties, and aesthetic effects, as shown in Figure 1. These
operations require expensive tooling; therefore, patient-specific
or one-of-a-kind implants are costly and are rarely used. Other
challenges such as difficulty in machining of titanium alloys
due to high strength, low modulus of elasticity, and low ther-
mal conductivity compared to steel make it more expensive
to manufacture patient-specific implants from these materials.²⁵
Finally, CM technologies can be energy intensive, producing
significant amounts of materials waste, and are not capable of
easily producing implants with functional gradation.

Three-dimensional printing or AM represents a new option
for the production of a variety of biomedical devices such
as orthopedic implants. Although AM may require final machin-
ing, the AM-based approach allows significant flexibility
toward manufacturing customized, low-volume, complex
implants. Figure 1 compares CM of implants with AM. AM
provides geometrical freedom to designers without manu-
facturing constraints, leading to novel light-weight designs
and potentially reduced part counts for medical implants.
Specifically for medical implants, AM allows for customized
complex shaped functional implants and demand-based
manufacturing—which can offer a significant reduction in
cost and inventory. Since AM does not require any part-
specific tooling, cost per part remains constant for AM.
However, for CM, there is always a fixed cost for tooling
and dies, and therefore, cost per part decreases as the vol-
ume of parts increases until it reaches a minimum. Such
cost analysis forms the basis and rationale for the use of 3D
printing or AM for biomedical devices.

Despite some noteworthy successes, the construction of
human tissue or entire organs with 3D printing or AM con-
tinues to present significant challenges.²⁶⁻²⁹ From plastic sur-
gery to cancer treatment and from treatment of birth defects
to prosthetics for amputees—all areas of medicine are seeking
breakthroughs enabled by 3D printing to enhance quality of
life or to help patients live longer.

We present two examples that illustrate future possibili-
ties. Complex craniofacial titanium implants from computed
tomography images of a fractured skull, shown in Figure 2,
can be fabricated directly using a laser-based AM tech-
nology, Laser Engineered Net Shaping. Another example,
shown in Figure 3, TE scaffolds for bone regeneration can
be produced through SLS of poly(epsilon-caprolactone), a bio-
compatible and bioresorbable polymer, and poly(epsilon-caprolactone)-
hydroxyapatite composites.³⁰,³¹ Furthermore, the scaffolds
can be produced with *a priori* designed mechanical properties

MRS BULLETIN • VOLUME 40 • FEBRUARY 2015 • www.mrs.org/bulletin 109

===== OCR page-0003.png =====
Table I. Three-dimensional printing technologies and their applications in biomaterials.
Technique Process Details Processed Materials for Tissue Engineering Advantages and Disadvantages References
3D plotting/direct ink writing Extrusion-based layer-by-layer deposition A variety of polymers and ceramics have already been used, including polycaprolactone (PCL), hydroxyapatite (HA), bioactive glasses, polylactic acid (PLA)/polyethylene glycol (PEG), and poly(hydroxymethylglycolide-co-ε-caprolactone). Advantage
− Easy to incorporate both drug and biomolecules (proteins and living cells)
Disadvantages
− Post-processing may be needed for some materials.
− Process works well within a certain range of viscosity. 10–13
Laser-assisted bioprinting Coating the desired material on transparent quartz disk (ribbon). The deposition is controlled by laser pulse energy, and resolution is controlled by distance between ribbon/substrate, spot size, and stage movement. A variety of materials, including HA, zirconia, HA/MG63 (osteoblast-like cell), human osteoprogenitor cell (i.e., a cell that has the potential to transform into one that forms bone), and human umbilical vein endothelial cell Advantage
– Ambient and mild condition is suitable for organic and inorganic materials and cells.
Disadvantage
– Homogeneous ribbons are needed. 14, 15
Selective laser sintering A powder bed-based process that partially or completely sinters layer-by-layer using a laser-based heat source. A large variety of polymers, metals, and ceramic materials have been used with this technique, including PCL, HA, PLLA, tricalcium phosphate, and poly(3-hydroxybutyrate). Advantages
– Powder bed is used as support, therefore no need for secondary support structures.
– Can be used for a variety of materials
Disadvantage
– Feature resolution depends on laser-beam diameter. 16, 17
Stereolithography Layer-by-layer fabrication by exposure to photopolymer liquid. Polymer solidifying at the focal point, and un-exposed polymer remains liquid. A large variety of photo-curable polymers Advantage
– Simple and complex designs can be manufactured. Growth factors, proteins, and cells can also be done.
Disadvantage
Only applicable for photopolymers 18, 19
Fused deposition modeling Strands of thermoplastic polymers or polymer/ceramic composites extruded through a tip and deposited layer-by-layer Structural and biopolymers, ceramic-polymer, or metal-polymer composites Advantage
− Easy to use and can be used with a large variety of materials
Disadvantage
− Material restriction related to thermoplastic polymers 20–22
Robotic assisted deposition/robocasting Direct writing of high solids loaded slurry. Good for a variety of ceramics and ceramic-polymer composites. HA/PLA, HA/PCL, and bioactive glass (6P53B)/PCL Advantage
− Good for ceramics
Disadvantage
− May not be useful for different materials 23
to match the desired mechanical performance of the target bone tissue.
It is envisioned that application of 3D printing will revolutionize the field of biomedical devices and TE due to its inherent flexibility in manufacturing complex parts using various materials. However, many challenges still remain, due to a lack of different materials for use in any printer and the inability to manufacture multicomponent structures using commercial printers.

===== OCR page-0006.png =====
3D PRINTING OF BIOMATERIALS
Bioprinting, biofabrication, biomanufacturing?
The need for definitions and norms in additive manufacturing
in the biomedical sciences
Dietmar W. Hutmacher

The additive manufacturing (AM) industry has undergone tremendous growth in its history, which started in 1987 with the first commercialization of stereolithography. With a steady increase in the number of annual Patent Cooperation Treaty patents, the AM industry is poised for significant technological innovations. Further proof of this is seen in the recent exponential increase in three-dimensional (3D) printer and software companies and their range of products, with several in the low-cost market. This is creating opportunities for adoption of this technology by the consumer in a way that has never been economically feasible in the past.

An analysis of several leading reviews as well as industry reports suggest that the so-called "MedTech sector" could be one of the greatest beneficiaries of the application of AM technology, with clear patient, healthcare system, biotechnology, and medical device industry benefits. According to research reports from Transparency Market Research¹ and Roots Analysis,² the global market for 3D printing for medical applications was valued at $360 million in 2012 and is expected to grow at a compounded annual growth rate of 15.4 percent from 2013 to 2019, to reach $970 million by 2019. AM has already been embraced in many surgical specialties, especially orthopedics and neurosurgery. The technology has allowed physicians to create custom-fit medical devices for their patients, and examples of how the technology has directly affected patients include custom orthotic insoles, personalized prosthetics, surgical guides, and one-off implants.³ The application of AM represents one of the most rapidly advancing areas of biomedical sciences in which engineers, scientists, and clinicians are contributing to the future of human health care and, more specifically, to areas of medical devices, tissue engineering (TE), regenerative medicine (RM), and *in vitro* disease model development.⁴

There is an increasing trend of single groups or larger research consortia inventing their own definitions and terminology, which often makes it difficult to find and compare the results of the published work. Therefore, to move the field constructively forward, it is a condition *sine qua non* to clarify terms such as biomanufacturing, biofabrication, bioprinting, and cell printing, which are often used interchangeably in the literature.

AM has become a game-changing technology in the TE and RM fields since the first published application of 3D printing of scaffolds in 1996.⁵,⁶ In contrast to the medical device industry, the TE and RM communities have not adopted AM terminology and have instead invented a new set of terms, such as cell printing, bioprinting, biomanufacturing, and biofabrication. These terms are again used interchangeably. They are based on the principles of AM, and therefore should be defined under American Society for Testing and Materials (ASTM) International and the International Organization for Standardization (ISO) norms.

In this fast-growing, ever-changing industry, terminology evolves rapidly, so the academic and industry AM communities began to work with ASTM International in 2009. Within the working group, a consensus was reached in 2012, and since then, ASTM defined AM as:

"Additive manufacturing is the official industry standard term for all applications of technologies which use a process of joining materials to make objects from *in silico* 3D model data sets, usually layer upon layer, as opposed to subtractive manufacturing methodologies. Synonyms used in the literature are additive fabrication, additive processes, additive techniques, additive layer manufacturing, layer manufacturing, and freeform fabrication, yet with authoritarionism of the working group, the ASTM F2792 has unified the field in respect to terminology."⁷

The ASTM International F42 Committee on Additive Manufacturing Technologies is playing an instrumental role in the advancement of AM. The committee, with a current membership of approximately 215, has four technical subcommittees; all standards developed by F42 are published in the *Annual Book of ASTM Standards*. As of December 2014, ASTM had published 10 industry standards, with many others in development.

Five new standards are focused on AM terminology, testing, data reporting for test specimens, Ti-6Al-4V titanium alloys, and the ASTM Additive Manufacturing File Format as an alternative to STL, which is the file format of the stereolithography computer-aided design software designed by 3D Systems. These standards are important because they will help organizations qualify AM processes and materials faster and less expensively. Most businesses do not fully mature without well-developed industry standards, so the development of AM standards is an important trend, and the biomedical research community working on translational research projects should learn and adapt to such commercially driven governance.

It would be beneficial to the biomedical community, and specifically the TE and RM fields, that a new ASTM/ISO norm is developed or a new sub-norm is defined as "additive biomanufacturing" under ASTM F2792 in order to define the terms biofabrication and bioprinting.

References
1. Transparency Market Research, http://www.transparencymarketresearch. com/3d-printing-industry.html.
2. Roots Analysis, http://www.marketresearch.com/Roots-Analysis-Pvt- Ltd-v3981/3D-Bioprinting-80711 I0/.
3. F.A. Probst, D.W. Hutmacher, D.F. Müller, H.G. Machens, J.T. Schantz, *Handchir Mikrochir Plast Chir*. **42**(6), 369 (2010).
4. P.F. Costa, C. Vaqueffe, J. Baldwin, M. Chihaya, M.E. Gomes, R.L. Reis, G. Theodoropoulos, D.W. Hutmacher, *Biofabrication* **6**(3), 035006 (2014).
5. D.W. Hutmacher, *Biomaterials* **21**(24), 2529 (2000).
6. F.P.W. Melchels, M.A.N. Domingos, T.J. Klein, J. Malda, P.J. Bartolo, D.W. Hutmacher, *Prog. Polym. Sci.* **37**(8), 1079 (2012).
7. ASTM F2792 ASTM F2792-12a, "Standard Terminology for Additive Manufacturing Technologies" (ASTM International, West Conshohocken, PA, 2012), www.astm.org.

Dietmar W. Hutmacher, Institute of Health and Biomedical Innovation, Queensland University of Technology, Australia, Institute for Advanced Studies, Technical University of Munich, Germany; dietmar.hutmacher@qut.edu.au

MRS BULLETIN • VOLUME 40 • FEBRUARY 2015 • www.mrs.org/bulletin ■ 113

===== OCR page-0007.png =====
3D PRINTING OF BIOMATERIALS

In this issue
The articles in this issue of MRS Bulletin discuss 3D printing of different types of biomaterials that are of significant interest, from load-bearing implants to TE to bioprinting. Childers et al. discuss 3D-printed resorbable polymeric scaffolds, primarily made of poly(propylene fumarate), for TE applications. Different 3D printing approaches to make these scaffolds along with the influence of porosity and degradation kinetics on clinical application of these scaffolds are discussed. The article by Vordrjan et al. focuses on 3D printing of different ceramics, their advantages and disadvantages, and their *in vitro* and *in vivo* performance in TE and drug delivery. Regis et al. present 3D printing of porous metallic load-bearing implants, implant mechanical properties, biological properties, and clinical performance to show some of the inherent advantages of AM. The article by Li et al. focuses on bioprinting involving various 3D printing approaches aimed at TE, growth factor delivery, cell delivery, and regeneration of various organs. Finally, the sidebar article by Hutmacher discusses the need for definitions and norms applied to application of AM toward biomedical sciences. This issue offers a broad overview of the field of 3D-printed biomaterials along with a few specific applications that can assist the reader in obtaining an understanding of the current state of the art and to enable future scientific and technical contributions toward expanding the frontiers of 3D-printed biomaterials across a range of length scales.

Future trends
Three-dimensional printing of multi-material structures is one of the most promising future trends. Different materials at different locations in a structure can offer properties that cannot be achieved using monolithic structures. These materials can only be bonded to each other or alloyed during the part building, allowing for compositional variations in the part. For 3D-printed biomaterials, a simple example can help us understand the power of multi-material 3D printing. For total hip prosthesis, implants are made with either Ti6Al4V or CoCrMo alloys. To enhance bone-tissue integration, implants are sometimes coated with porous Ti or Ta metal or calcium phosphate-based ceramics. However, different processing strategies are utilized for the addition of coatings. Using multi-material 3D printing, a calcium phosphate or metal coated hip stem can be directly manufactured from the same machine that can also produce an uncoated sample in the very next run. Therefore, in addition to flexibility in design modifications, the potential of incorporating compositional variations will allow future innovations in advanced materials and structures using 3D printing.

For bioprinting, multi-material structures include cells that can be printed along with organic or inorganic materials to make a fully functional scaffold for TE. Such an approach is gaining considerable attention from a number of researchers, though there are many challenges that need careful attention. For example, cell viability will be key for successful bioprinting operation. Shelf-life of materials with and without cells is another significant issue. Also, due to significant variation in the stiffness of the cells and materials to be deposited, careful process optimization is necessary to build scaffolds that can be used for further *in vitro* or *in vivo* analysis.

Another important criterion is vascularization or new blood vessel network formation, commonly known as angiogenesis. Figure 4 shows new blood vessel formation in 3D-printed-doped tricalcium phosphate TE scaffolds in a rat distal femur model. 3D-printed TE scaffolds should support angiogenesis for functional tissue formation to enhance healing *in vivo*.33-39

Finally, 3D printing combined with drug or protein delivery is becoming popular and is expected to gain more attention in the future. Drug-/protein-loaded biomaterials with a controlled delivery option can be used to treat many diseases.38 In particular, specific drug combinations that are patient-matched and unique can be loaded into a single 3D-printed drug delivery device. However, drug–material and drug–drug interactions during 3D printing are complex topics and will require significant process optimization before actual applications can be realized and approved for patient use.

References
1. C.W. Hull, "Apparatus for Production of Three-Dimensional Objects by Stereolithography," US Patent 4,575,330 (March 11, 1986).
2. 3D Systems Inc., http://www.3dsystems.com/.
3. Made in Space, http://www.madeinspace.us/#section-portal.
4. Manufacturing Demonstration Facility, Oak Ridge National Laboratory, http://web.ornl.gov/sci/manufacturing/media/news/3d-car/.
5. C.R. Deckard, "Method and Apparatus for Producing Parts by Selective Sintering," US Patent 4,863,388 (September 5, 1989).
6. E.M. Sachs, J.S. Haggerty, M.J. Cima, P.A. Williams, "Three-Dimensional Printing Techniques," US Patent 5,204,055 (1993).
7. S.S. Crump, "Apparatus and Method for Creating Three-Dimensional Objects," US Patent 5,121,329 (June 9, 1992).
8. Stratasys Ltd., http://www.stratasys.com.
9. R.C. Sanders Jr., J.L. Forsyth, K.F. Philbrook, "3-D Model Making," US Patent 5,740,051 (April 14, 1998).
10. J.M. Sobral, S.G. Caridade, R.A. Sousa, J.F. Mano, R.L. Reis, *Acta Biomater.* 7, 1009 (2011).
11. C. Wu, Y. Luo, G. Cuniberti, Y. Xiao, M. Gelinsky, *Acta Biomater.* 7, 2644 (2011).

Figure 4. New blood vessel formation in 3D-printed-doped tricalcium phosphate TE scaffolds implanted in a rat distal femur model.

114 MRS BULLETIN • VOLUME 40 • FEBRUARY 2015 • www.mrs.org/bulletin

===== OCR page-0008.png =====
12. H. Seyyednejad, D. Gawlitta, R.V. Kuiper, A. de Bruin, C.F. van Nostrum,
T. Vermonden, W.J. Dhert, W.E. Hennink, Biomaterials 33, 4309 (2012).
13. Q. Fu, E. Saiz, A.P. Tomsia, Acta Biomater. 7, 3547 (2011).
14. A. Doraiswamy, R.J. Narayan, M.L. Harris, S.B. Qadri, R. Modi, D.B. Chrisey,
J. Biomed. Mater. Res. A 80A (3), 635 (2007).
15. B. Guillotin, A. Souquet, S. Catros, M. Ducastella, B. Pippenger, S. Bellance,
R. Baretile, M. Rémy, L. Bordenave, J. Amédée, F. Guillemot, Biomaterials 31,
7250 (2010).
16. J.M. Williams, A. Adewunmi, R.M. Schek, C.L. Flanagan, P.H. Krebsbach,
S.E. Feinberg, S.J. Hollister, S. Das, Biomaterials 26 (23), 4817 (2005).
17. B. Duan, M. Wang, W.Y. Zhou, W.L. Cheung, Z.Y. Li, W.W. Lu, Acta Biomater.
6, 4495 (2010).
18. P.X. Lan, J.W. Lee, Y.J. Seol, D.W. Cho, J. Mater. Sci. Mater. Med. 20, 271 (2009).
19. A. Ronca, L. Ambrosio, D.W. Grijpma, Acta Biomater. 9, 5989 (2013).
20. S.J. Kalita, S. Bose, H.L. Hosick, A. Bandyopadhyay, Mater. Sci. Eng. C
23, (5) 611 (2003).
21. S. Bose, J. Darrell, L. Yang, D.K. Sarkar, H.L. Hosick, A. Bandyopadhyay,
J. Mater. Sci. Mater. Med. 13, 23 (2002).
22. J. Darrell, S. Bose, H.L. Hosick, A. Bandyopadhyay, J. Am. Ceram. Soc.
86 (7), 1076 (2003).
23. J. Russias, E. Saiz, S. Deville, K. Gryn, G. Liu, R.K. Nalla, A.P. Tomsia.
J. Biomater. Mater. Res. Part A 83A, 434 (2007).
24. ASTM International, “Standard Test Methods for Conductivity Type of
Extrinsic Semiconducting Materials (Withdrawn 2003),” available online at
http://www.astm.org/Standards/F42.htm.

25. M. Balazic, J. Kopac, M.J. Jackson, W. Ahmed, Int. J. Nano Biomater. 1 (1),
3 (2007).
26. M.A. Woodruffa, C. Langed, J. Reichertoc, A. Bernerdf, F. Chene, P. Fratzlb,
J.-T. Schantza, D.W. Hutmachera, Mater. Today 15, 430 (2012).
27. J.C. Reichert, A. Cipitria, D.R. Epari, S. Saifzadeh, P. Krishnanikanth, A. Berner,
W.A. Woodruff, H. Schell, M. Mehta, M.A. Schuetz, G.N. Duda, D.W. Hutmacher,
Sci. Transl. Med. 4, 141ra93 (2012).
28. F.P.W. Melchels, M.A.N. Domingos, T.J. Klein, J. Malda, P.J. Bartolo,
D.W. Hutmacher, Prog. Polym. Sci. 37, 1079 (2012).
29. D.W. Hutmacher, J. Mater. Sci. Mater. Med. 24 (11), 2659 (2013).
30. S. Eshraghi, S. Das, Acta Biomater. 8 (8), 3138 (2012).
31. S. Eshraghi, S. Das, Acta Biomater. 6 (7), 2467 (2010).
32. R. Bradley, R.K. Ringeisen, P.K. Pilvko, T.B. Wu, H. Yong, S. Wei, H. Qudus,
D.B. Chrisey, MRS Bull. 38 (10), 834 (2013).
33. G. Fielding, S. Bose, Acta Biomater. 9 (11), 9137 (2013).
34. S. Tarafder, W.S. Dernell, A. Bandyopadhyay, S. Bose, J. Biomed. Mater. Res.
Part B (2014), doi: 10.1002/jbm.b.33239.
35. S. Tarafder, N.M. Davies, A. Bandyopadhyay, S. Bose, Biomater. Sci. 1, 1250
(2013).
36. S. Bose, M. Roy, A. Bandyopadhyay, Trends Biotechnol. 30 (10), 546
(2012).
37. S. Bose, G. Fielding, S. Tarafder, A. Bandyopadhyay, Trends Biotechnol.
31 (10), 594 (2013).
38. S. Bose, S. Tarafder, Acta Biomater. 8 (4), 1401 (2012).
39. S. Tarafder, S. Bose, ACS Appl. Mater. Interfaces 6 (13), 9955 (2014).

3D PRINTING OF BIOMATERIALS
REGISTRATION OPENS SOON!
57th Electronic Materials Conference
June 24-26, 2015 // The Ohio State University // Columbus, OH
www.mrs.org/57th-emc

XRD on a benchtop
www.Rigaku.com/products/xrd/miniflex
Introducing the 5th generation
MiniFlex™ benchtop
diffractometer
• Over 500 patents and 5,000 scientific
publications reference the Rigaku MiniFlex
• MiniFlex 600 has twice the power of
competitive instruments
• Available options include an automatic sample
changer, high-speed 1D detector, noise
reducing monochromator and more

Flow Bar Profile View Peak Table Analysis Bar

PDXL is Rigaku's fully featured powder
diffraction analysis package

Rigaku Corporation and its Global Subsidiaries
www.Rigaku.com | info@Rigaku.com

MRS BULLETIN • VOLUME 40 • FEBRUARY 2015 • www.mrs.org/bulletin ■ 115