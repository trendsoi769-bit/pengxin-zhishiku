# A CONSTRAINT-BASED FURNITURE DESIGN CRITIC

- 原题名：A CONSTRAINT-BASED FURNITURE DESIGN CRITIC
- 作者：Yeonjoo Oh, Mark D. Gross, Suguru Ishizaki, Ellen Yi–Luen（生卒：未提供）
- 年代：2010
- 来源：Research and Practice in Technology Enhanced Learning
- DOI：https://doi.org/10.58459/rptel.2010.597-122
- OpenAlex：https://openalex.org/W2118804455
- 许可：cc-by-nc-nd
- 获取 URL：this-run-download

## 高精度 VLM+OCR 逐页转录文本



===== OCR page-0001.png =====
Research and Practice in Technology Enhanced Learning
Vol. 5, No. 2 (2010) 97–122
© World Scientific Publishing Company &
Asia-Pacific Society for Computers in Education
DOI: 10.1142/S1793206810000864

A CONSTRAINT-BASED FURNITURE DESIGN CRITIC

YEONJOO OH* and MARK D GROSS†
School of Architecture, Carnegie Mellon University
5000 Forbes Ave, CFA #211
Pittsburgh, Pennsylvania, 15213, USA
*yeonjoo@cmu.edu
†mdgross@cmu.edu

SUGURU ISHIZAKI
Department of English, Carnegie Mellon University
5000 Forbes Ave, BPH #145D
Pittsburgh, Pennsylvania, 15213, USA
suguru@cmu.edu

ELLEN YI-LUEN DO
Colleges of Architecture and Computing
Georgia Institute of Technology, 828 W Peachtree St.
Atlanta, Georgia, 30332, USA
ellendo@gatech.edu

This paper reports on the Furniture Design Critic. We propose a computational model of design critiquing using the program, which as a research tool helps us explain how to select critiquing methods in the consideration of critiquing conditions. Surveying the literature of architectural education, we have identified two dimensions from critiquing comments: (1) delivery types (interpretation, introduction/reminder, example, demonstration, and evaluation) and (2) communication modalities (written comments, graphical annotations, and images). This paper also presents how the Furniture Design Critic system selects particular methods by considering specific conditions such as the user's knowledge level and the interaction history between the user and the system.

Keywords: Design critiquing; constraint-based tutor; delivery types; communication modalities.

1. Introduction

Studio occupies a pedagogically important position in design education. It is the main academic course in any architecture or industrial design program. Students in a studio are subjected to a series of critiquing sessions, in which instructors offer feedback on their work. Many design researchers report that this critiquing process is an essential component in design teaching and learning (Boyer & Mitgang, 1996; Goldschmidt, 2002; Schön, 1985), but no systematic study has been conducted to

===== OCR page-0002.png =====
98 Y. Oh et al.
understand critiquing practice in design. Schön (1985) attempts to describe the
knowledge and skills of design teaching in his book, *The Design Studio*, but much
about design critiquing remains tacit and only very loosely articulated. Design stu-
dio teachers depend on experience from their own education or on intuition, which
Weaver, O’Reilly & Caddick (2000) refer to as "*hit-and-miss*" teaching.
We envision a computer program that could offer effective critique to help indi-
vidual students learn designing. However, our understanding of design critiquing as
yet is too spotty or incomplete to realize this vision. Therefore, as a step in this
direction we aim to develop a systematic framework to account for the decisions
that a critic makes.
We built the Furniture Design Critic system to develop a computational model
of design critiquing. The program provides a framework in which we can describe
and explain how a critic might work, specifically, how a critic might select particular
critiquing methods based on a variety of conditions.
The domain is secondary to our agenda: our main goal is not to build a learning
system for furniture design. Rather, flat-pack furniture design provides a test case
for system development to investigate design critiquing. It is an interesting domain
where students encounter many structural and spatial design issues as they make
stable furniture out of flat materials. For this reason, furniture making is often used
as an early exercise for first-year design and architecture students. Compared to
many other design domains, such as architectural design, the problem space of flat-
pack furniture design is relatively small, so we need not account for the enormous
body of domain knowledge that underlies the larger domain of architectural design.
Still, like architectural design, flat-pack furniture design is an ill-defined and open-
ended domain. Like architectural design, furniture design also entails drawing and
model-making.

2. Research Scope
The purpose of the Furniture Design Critic program is to develop a model of cri-
tiquing that can lead to better teaching and learning of design. However, we are
not — in the first place — concerned with answering the question: “What is ped-
agogically the best method of critiquing?” Nor are we concerned with constructing
a model to predict which critiquing methods will be the most effective for which
students under which conditions. That could be the topic of future research using
the computational model presented here, but at this point, the software is simply a
research tool — a framework in which to formulate alternative strategies of design
critiquing, and implement them in a computational design environment.
Thus, our goal is different from that of most intelligent tutoring system research,
and the reader who seeks here an empirical evaluation of our work will not find it.
The evaluation of this research is not whether it helps design students learn more
effectively or if we have programmed a good mechanism for selecting critiquing
methods.

===== OCR page-0009.png =====
A Constraint-Based Furniture Design Critic 105
However, the student looks puzzled. The student cannot use the given example in
his/her design, because s/he does not know how to apply the example to the current
design and how to represent and explore the design ideas by making drawings.
Thus, providing the example without graphical annotations is not a good choice of
critiquing methods for this particular student. Instead, the teacher can demonstrate
how to design his/her windows differently by dividing the roof into several different
masses and by inclining a window to allow sunlight to enter the living room from
a particular direction. As the teacher verbally demonstrates, the teacher draws
simple perspective diagrams and section drawings. The student now understands
how to use the ideas that the teacher has offered and improves his/her design using
drawings. In this case, the demonstration with graphical annotation is the right
choice of critiquing method for this designer, because the novice designers often
cannot employ the learned knowledge to develop their own designs (Uluoglu, 2000).
Thus, the choice of appropriate critiquing methods is important to help students
improve their work at hand and further learn designing.

5. Furniture Design Critic
Motivated by the richness of critiquing in architectural design studio and the lack
of understanding of design critiquing, specifically context-sensitive critiquing, we
built a constraint-based design critic program. This Furniture Design Critic pro-
gram offers students feedback using five delivery types (interpretation, introduc-
tion/reminder, example, demonstration, and evaluation) and three communication
modalities (written comments, graphical annotations, and images). Based on the
diagnosis of the student’s solution, the model of the student, prior performance, and
the criticism that the student has previously received the Furniture Design Critic
selects a delivery type and modality with which to present a critique.

5.1. System architecture
The Furniture Design Critic is written in MCL (Macintosh Common Lisp) using
OpenGL to provide 3D models and the Lisa (Lisp-based Intelligent Software Agent)
production rule system to reason about a proposed furniture design using previously
stored constraints. The Furniture Design Critic comprises several components: a
Construction Interface, Parser, Pattern Matcher, Design Constraints, Critiquing
Rules, User Model, Pedagogical Module, and Critic Presenter. Figure 2 shows these
components, their relationships, and the information flow among them. This section
follows the process shown in Figure 2 to describe what individual components do
and how the system works.

5.2. Construction interface and parser
A designer starts to design by sketching an axonometric diagram in the Construction
Interface using a stylus and a digitizing tablet. The program records all designer’s

===== OCR page-0018.png =====
114 Y. Oh et al.

Section 5.3). The Graphic Critic highlights relevant furniture parts, draws graphical annotations on a designer's diagram, and presents images by executing function calls stored in the critique-modalities item. The Example Finder selects relevant examples from a library by comparing the symbolic representation of the current design against those of the stored examples. Here, the library is a collection of the designs stored previously in the form of symbolic representations, which contains furniture parts, spatial configurations among them, and a list of constraints that are violated or satisfied. For example, if a designer is designing a table, the program retrieves only the designs considered as tables by analyzing the spatial configurations or the list of violated/satisfied constraints (Figure 3(c)).

We summarize how our program works before presenting an example scenario. A designer makes a design diagram to develop a piece of furniture. The program generates a 3D model based on the sketched diagram. Based on this diagram and 3D model, the Furniture Design Critic recognizes his/her design and finds critiquing opportunities by comparing this design against design constraints. The Pedagogical Module makes decisions about critiquing methods by considering the User Model and the history of states. The Critic Presenter then presents feedback using the selected methods.

## 6. Example

An example represents a particular selection mechanism that the Pedagogical uses to select delivery types and communication modalities. The reason we present this example here is to present a plausible way to describe design critiquing, specifically, how to select critiquing methods in the consideration of critiquing conditions. However, we do not claim that this selection mechanism should be followed or is correct. Rather, through this example, we intend to show that different selection mechanisms can be developed by changing the Critiquing Rules. It is because that the Critiquing Rules decides the performance of the Pedagogical Module. Also these Critiquing Rules are easily modified and added.

### 6.1. A selection mechanism of the Pedagogical Module

Let us now examine how the Pedagogical Module reasons about the selection of a particular set of critiquing methods. Figure 5 shows the four-step reasoning process by which the Pedagogical Module selects a particular set of delivery types and communication modalities. By applying the Critiquing Rules in sequence, the program selects candidate critiquing methods and then in each step boxes the candidates.

In Step 1, the Pedagogical Module looks at the User Model, which represents the designer's knowledge level, strengths and weaknesses, and the methods of critiquing that have proven effective. These characteristics lead the program to select critiquing method candidates.

If the User Model can provide information for selecting critiquing methods the program follows Steps 2, 3, and 4. However, if the User Model does not provide

===== OCR page-0025.png =====
A Constraint-Based Furniture Design Critic 121
revise Design Constraints that represent domain knowledge and are used to identify critiquing opportunities and Critiquing Rules that determine the selection mechanism of the program.

References

ALEVEN, V., ASHLEY, K., LYNCH, C., & PINKWART, N. (2007). Proc. workshop on AIED applications for ill-defined domains. The 13th International Conference on Artificial Intelligence in Education, Los Angeles, CA.
ANDERSON, J. R., CORBETT, A. T., KOEDINGER, K. R., & PELLETIER, R. (1995). Cognitive tutors: lessons learned. The Journal of Learning Sciences, 4(2), 167–207.
ANTHONY, K. H. (1991). Design juries on trial: The renaissance of the design studio. New York: Van Nostrand Reinhold.
BAILEY, R. O. N. (2004). The digital design coach: Enhancing design conversations in architecture education. PhD Dissertation, Victoria University of Wellington.
BOYER, E. L., & MITGANG, L. D. (1996). Building community: A new future for architecture education and practice: The Carnegie Foundation for the Advancement of Teaching.
CHUN, H. W., & MING-KIT LAI, E. (1997). Intelligent critic system for architectural design. IEEE transactions on knowledge and data engineering, 9(4), 625–639.
CORENET. (2009). CORENET e-Plan Check System. 2010, from http://www.corenet.gov.sg/corenet/
FISCHER, G., LEMKE, A. C., MASTAGLIO, T., & MORCH, A. I. (1991). The role of critiquing in cooperative problem solving. ACM Transactions on Information Systems, 9(2), 123–151.
FISCHER, G., McCALL, R., & MORCH, A. I. (1989). Design environments for constructive and argumentative design. The Human Factors in Computing Systems (CHI '89), Austin, Texas (p. 269–275).
FU, M. C., HAYES, C. C., & EAST, E. W. (1997). SEDAR: expert critiquing system for flat and low-slope roof design and review. Journal of Computing in Civil Engineering, 11(1), 60–68.
GERTNER, A. S., & WEBBER, B. L. (1998). TraumaTIQ: online decision support for trauma management. IEEE Intelligent Systems, 13(1), 32–39.
GOLDSCHMIDT, G. (2002). One-on-one: A pedagogic base for design instruction in the studio. The Common Ground Design Research Society International Conference Brunel University (p. 430–437).
GRAESSER, A. C., CHIPMAN, P., HAYNES, B. C., & OLNEY, A. (2005). AutoTutor: An intelligent tutoring system with mixed-initiative dialogue. IEEE Transactions in Education, 48, 612–618.
ICTG (2009). The Intelligent Computer Tutoring Group (ICTG). Retrieved Aug, 20, 2009, from http://ictg.canterbury.ac.nz/
KOEDINGER, K. R., & ANDERSON, J. R. (1997). Intelligent tutoring goes to the big city. International Journal of Artificial Intelligence in Education, 8, 30–43.
MILIK, N., MARSHALL, M., & MITROVIC, A. (2006). Responding to free-form student questions in ERM-tutor. Lecture Notes in Computer Science, 4053, 707–709.
MITROVIC, A. (2002). Normit: A web-enabled tutor for database normalization. The International Conference on Computers in Education (ICCE) (p. 1276–1280).
MITROVIC, A., MARTIN, B., & SURAWEEERA, P. (2007). Intelligent tutors for all: The constraint-based approach. IEEE Intelligent Systems, 22(4), 38–45.
MITROVIC, A., & WEERASINGHE, A. (2009). Revisiting ill-definedness and the consequences for ITSS. The 14th Conference on Artificial Intelligence in Education, Brighton (p. 375–382).

===== OCR page-0026.png =====
122 Y. Oh et al.
Mostow, J., Aist, G., Burkhead, P., Corbett, A., Cuneo, A., Eitelman, S., et al. (2003). Evaluation of an automated reading tutor that listens: Comparison to human tutoring and classroom instruction. Journal of Educational Computing Research, 29(1), 61-117.
Nakakoji, K., Yamamoto, Y., Suzuki, T., Takada, S., & Gross, M. D. (1998). From critiquing to representational talkback: computer support for revealing features in design. Knowledge-Based Systems, 11(7-8), 457-468.
Oh, Y., Do, E. Y.-L., & Gross, M. D. (2004). Intelligent critiquing of design sketches. The AAAI (American Association for Artificial Intelligence) Fall Symposium — Making Pen-based Interaction Intelligent and Natural (p. 127-133), Washington DC.
Oh, Y., Gross, M. D., & Do, E. Y.-L. (2008). Computer-aided Critiquing Systems: Lessons Learned and New Research Directions. Paper presented at the Computer Aided Architectural Design and Research in Asia (CAADRIA) (p. 161–167).
Ohlsson, S. (1994). Constraint-based Student Modeling. In J. E. Greer & G. I. McCalla (Eds.), Student modelling: The key to individualized knowledge-bases instruction (pp. 167–189), Berlin: Springer-Verlag.
Ohlsson, S. (1996). Learning from Performance Errors. Psychological Review, 3(2), 241–262.
Pinkwart, N., Aleven, V., Ashley, K., & Lynch, C. (2007). Evaluating legal argument instruction with graphical representations using LARGO. The 13th International Conference on Artificial Intelligence in Education (p. 100–108), Amsterdam, The Netherlands.
Robbins, J. E. (1998). Design critiquing systems (No. UCI-98-41): Department of Information and Computer Science, University of California, Irvine.
Robbins, J. E., & Redmiles, D. F. (1998). Software architecture critics in the argo design environment. Knowledge-Based Systems, 11(1), 47–60.
Schön, D. A. (1983). The Reflective Practitioner: How Professionals Think in Action. Basic Books Inc.
Schön, D. A. (1985). The Design Studio. London: RIBA.
Simon, H. (1969). The Science of the Artificial. Cambridge: MIT Press.
Solibri,Inc. (2010, 09/13/2007). Solibri Inc. The World Leader in Design Spell Checking. Retrieved 07/12/2010, 2010, from http://www.solibri.com/
Suraweera, P., & Mitrovic, A. (2002). Kermit: A constraint-based tutor for database modeling. Intelligent Tutoring Systems, 2363, 377–387.
Uluoglu, B. (2000). Design knowledge communicated in studio critiques Design Studies, 21(1), 33–58.
VanLehn, K., Lynch, C., Schulze, K., Shapiro, J. A., Shelby, R., Taylor, L., et al. (2005). The Andes physics tutoring system: Five years of evaluations. The 12th International Conference of Artificial Intelligence in Education (p. 678–685).
Wampler, J. (2002). Architecture Studio: Building in Landscapes. Retrieved Jan. 2009, from MIT Open Courseware: http://ocw.mit.edu/OcwWeb/Architecture/4-125Architecture-Studio-Building-in-LandscapesFall2002/CourseHome/index.htm
Weaver, N., O’Reilly, D., & Caddick, M. (2000). Preparation and support of part-time teachers: Designing a tutor training programme fit for architects. In D. Nicol & S. Pilling (Eds.), Changing architectural education: Towards a new professionalism (pp. 265–273), New York: Taylor & Francis Spon Press.
Zakharov, K., Ohlsson, S., & Mitrovic, A. (2005). A feedback micro-engineering in EER-tutor. The Artificial Intelligence in Education (AIED) (p. 718–725), Amsterdam, The Netherlands.