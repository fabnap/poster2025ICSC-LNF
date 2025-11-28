#import "@preview/peace-of-posters:0.5.6" as pop
#import "@preview/xarrow:0.3.0": xarrow

#set page("a1", margin: 2cm)
#pop.set-poster-layout(pop.layout-a1)
#pop.set-theme(pop.psi-ch)
#set text(font: "arial", size: pop.layout-a1.at("body-size"))
#let box-spacing = 1.2em
#set columns(gutter: box-spacing)
#set block(spacing: box-spacing)
#set par(justify: true)

#pop.update-poster-layout(spacing: box-spacing, heading-size: 30pt)



#pop.title-box(
    [
        #set text(fill: white)
        
        // #image("logoUniPG.png", width: 20%)
        // #image("logoINFN.png", width: 20%)
        #v(-2cm )
        #grid(
          columns: 3,
          align: center,
          image("logoUniPG.png", width: 50%),
          image("logoINFN.png", width: 40%),
          image("logoBoost.png", width: 45%)
        )
        #v(-1cm )

        Boosted Objects in Vector Boson Scattering: from classical to Quantum ML prospects
    ],
    authors: [
        #v(-0.5cm)
        #set text(fill: black)
        #underline[Fabrizio Napolitano]#super("1,2"),
        Valentina Mariani#super("1,2")
        and Livio Fanò#super("1,2")
    ],
    institutes: [
        #set text(fill: black, weight: "regular")
        #super("1") Università di Perugia, Dipartimento di Fisica e Geologia, Perugia, Italy
        #super("2") Istituto Nazionale di Fisica Nucleare (INFN), Sezione di Perugia, Perugia, Italy
    ],
  background: box(image("pink-yellow.png", height: 14cm, width: 100%), inset: -3cm, outset: 0pt),
  authors-size: 27pt,
  institutes-size: 19pt,
)


#columns(2,[
  #pop.column-box(heading: "Introduction")[
    Vector Boson Scattering (VBS) processes are key to probe the Electroweak Symmetry Breaking mechanism and search for New Physics at the LHC and future colliders. The experimental study of VBS is challenging due to its small cross section and complex final states. We present (quantum) ML approaches to polarization reconstuction of boosted objects in VBS. 
    
    // #image("xs_all_summary.pdf", width: 70%)

    #grid(
          columns: (2.0fr, 1fr),  // wider left column
          align: left,
          image("xs_all_summary.pdf", width: 100%),
            [
            #v(50pt)
            #set text(size: 0.8em)
            #set par(justify: true)
            Cross sections for selected high energy processes measured by CMS, showing VBS processes as the rarest ones. From @cms2024stairway.
            ]
        )
    
    The Large-R jets are reconstructed with the anti-$k_T$ algorithm with radius parameter $R=0.8$. Their substructure is the key to distinguish between different polarization states of the vector bosons. 
    // #image("polarization.png", width: 60%)
    #grid(
          columns: 2,
          align: left,
          image("polarization.png", width: 100%),
          image("Feynman.png", width: 80%),

        )
    The $cos(theta^*)$ variable is defined as the angle between the direction of the decay product of the vector boson in its rest frame and the direction of the vector boson in the laboratory frame. The distribution of $cos(theta^*)$ is sensitive to the polarization state of the vector boson.
  ]

  #pop.column-box(heading: "Jet Images")[
  
  Jet Images are produced by mapping constituents, applying Gram-Schmidt procedure to define the axes, centering and rotating the jet, pixelating the constituents in a 2D histogram, and normalizing the image. 
  ]
      // replacement of the faulty #pop.bibliography-box

      #pop.column-box(
      heading: [
        #text(
          fill: rgb("#dc005a"),
          weight: "bold",
          size: 20pt,
        )[References]
      ],
    )[
      #text(size: 0.55em)[
        #bibliography("bibliography.bib", title: none)
      ]
    ]
  #colbreak()

  #pop.column-box(heading: "Setup")[
  
  In @elhag2024quantum, $t overline(t)$ vs QCD discrimination was achieved using PCA-reduced $2 times 2$ images. In this work, we use the $2 times 2$ encoded representation of a $50 times 50$ jet image to classify the polarization states of boosted $W$ bosons in VBS events.
      #grid(
          columns: 2,
          rows: 2,
          gutter: 10pt,  
          align: center,
          image("TT.png", width: 100%),
          image("LL.png", width: 100%),
          image("architecture.png", width: 100%,),
          [
            #v(40pt)
            #set text(size: 0.8em)
            #set par(justify: true)
            Top: example of the Gram-Schmidt images and their encoded representation for transverse (left) and longitudinal (right) $W$ bosons. Bottom: Schematic of the Encoder.
          ]

        )  
  ]
  #pop.column-box(heading: "QCNN and results")[
  We implement a Quantum Convolutional Neural Network (QCNN)@guan2021quantum using PennyLane @bergholm2018pennylane to classify the polarization states of boosted $W$ bosons in VBS events. The QCNN architecture consists of convolutional layers, pooling layers, and fully connected layers, designed to capture the spatial hierarchies in the jet images.
      #grid(
          columns: 2,
          image("QCNN.png", width: 100%),
          [
            #v(15pt)
            #set text(size: 0.8em)
            #set par(justify: true)
            The QCNN architecture used for polarization classification.   
            Input encoded with HEE1, SU(2) @vatan2004optimal convolution and Pooling, for a total of 48 parameters.  ]
        )
        #grid(
          columns: 2,
          [
            #v(15pt)
            #set text(size: 0.8em)
            #set par(justify: true)
            Area Under the Curve (AUC) for the QCNN and a classical CNN with similar architecture. The QCNN shows competitive performance with the full $50 times 50$ CNN, despite using significantly fewer parameters, outperforming the classical counterpart with similar parameter count, and achieving faster convergence during training. 
            ],
          image("AUC.png", width: 100%),

        )
  ]
  #pop.column-box(heading: "Outlook")[
    Quantum Computing has the potential to revolutionize data analysis in High Energy Physics, particularly in complex, non-linear tasks like jet substructure analysis. Future work will focus on optimizing QCNN architectures, exploring hybrid quantum-classical models, and application on real LHC data to enhance the understanding of VBS processes reach for New Physics.
  ]


    #pop.column-box(
      heading: [
        #text(
          fill: rgb("#dc005a"),
          weight: "bold",
          size: 20pt,
        )[Acknowledgments]
      ],
    )[
      #text(size: 0.5em,)[
        "BOOST – Boosted Object and Oriented-Space Topologies from VBS\@HL-LHC" - CUP I57G21000110007, finanziato con fondi derivanti dal bando a cascata SPOKE 2 - "Fundamental Research & Space Economy" nell’ambito del progetto PNRR ICSC, codice CN00000013, CUP I53C21000340006 - Missione 4 – Componente 2 – Investimento 1.4 “Potenziamento strutture di ricerca e creazione di "campioni nazionali di R&S su alcune Key Enabling Technologies"
      ]
    ]

  


  // #colbreak()

])

#v(-1em)

#pop.bottom-box(
    heading-box-args: (inset: 1cm, fill: rgb("#dc005a")),

)[
    #box(height: 2em)[#set text(size: 25pt, fill: white, weight: "bold")
    #align(horizon)["ICSC and Spoke 2 - 40 months later" \@LNF, 10-11 Dec 2025          #h(10cm)       fabrizio.napolitano\@unipg.it]]
]
#place(
  bottom + right,
  dx: -15pt,
  dy: -15pt,
  image("qr_code_working.jpg", width: 3cm)
)