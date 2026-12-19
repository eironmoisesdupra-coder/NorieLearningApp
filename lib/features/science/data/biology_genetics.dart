part of 'biology.dart';

final _mendel = _topic(
    'bio3.inheritance.mendel',
    'Mendelian Inheritance & Pedigrees',
    'Two parents without a visible trait have a child who shows it. A recessive allele can travel unseen through a family.',
    guess: _q(
        'Can a person carry an allele without showing its recessive trait?',
        'Yes, as a heterozygote',
        'No',
        'Only without DNA',
        'A dominant allele can mask the recessive phenotype.'),
    goals: [
      'Use segregation to predict genotype probabilities.',
      'Infer possible genotypes from a family tree.'
    ],
    concept: (
      'Alleles separate',
      'An allele is a version of a gene. In a simple autosomal model, AA and Aa show the dominant phenotype; aa shows the recessive one. An Aa individual is heterozygous. The two alleles segregate during meiosis, so each gamete receives A or a with equal probability.'
    ),
    check: (
      'Does dominant mean more common?',
      'No. Dominance describes the heterozygote, not population frequency.'
    ),
    application: (
      'Read a pedigree',
      'A pedigree links relatives across generations. Shaded symbols show the specified trait. In this model every aa person shows it and no new variants arise. An aa child received a from each parent. Unshaded parents must then both be Aa. Four equally likely combinations follow.'
    ),
    diagram: [
      ('Parent 1 gives A', 'With A → AA; with a → Aa'),
      ('Parent 1 gives a', 'With A → Aa; with a → aa'),
      ('Aa × Aa', '1 AA : 2 Aa : 1 aa')
    ],
    example: (
      'Two unshaded parents have one shaded child and one unshaded child. Under the autosomal recessive model, what is the probability the unshaded child carries a?',
      'The shaded child is aa, so both parents supplied a. Neither parent shows the trait, so each must be Aa. Their four equally likely combinations are AA, Aa, aA and aa.',
      'The other child is unshaded: remove aa from the possibilities. Two of the three remaining combinations are carriers. Aa and aA are the same genotype reached in two ways.',
      '2/3 given the unshaded phenotype. Without that information, the carrier probability would be 2/4.'
    ),
    guided: (
      'Of the unshaded offspring of two carriers, two in three are expected to be Aa. Only those carriers can pass on a.',
      'An Aa parent passes a half the time. An aa parent always passes a. Multiply the probabilities along this path.',
      _q(
          'In this model an unshaded individual from Aa × Aa has a child with an aa partner. What is the probability their child is aa?',
          '1/3',
          '1/2',
          '2/3',
          'The unshaded parent is Aa with probability 2/3, otherwise AA. Only the Aa case can produce aa: 2/3 × 1/2 × 1 = 1/3.')
    ),
    traps: [
      (
        'One in four guarantees one child in four.',
        'Each birth has its own probability.'
      ),
      ('A dominant phenotype proves AA.', 'Aa also shows it.')
    ],
    recap:
        'Segregation gives one allele per gamete. Use family evidence to narrow genotypes before calculating probabilities.',
    practice: [
      _q('Which genotype is heterozygous?', 'Aa', 'AA', 'aa',
          'The alleles differ.'),
      _q(
          'What does shading indicate in a pedigree?',
          'Specified phenotype',
          'Always a carrier',
          'Always dominant',
          'The key defines the observed trait.'),
      _q('Which gamete allele can AA contribute?', 'A only', 'a only',
          'Both together', 'Both parental copies are A.'),
    ],
    mastery: [
      _q('Aa × Aa: probability of dominant phenotype?', '3/4', '1/2', '1/4',
          'AA and both Aa combinations qualify.'),
      _q('AA × aa: offspring genotype?', 'All Aa', 'All AA', 'Half aa',
          'Each receives A and a.'),
      _q(
          'An unshaded parent has an aa child in the recessive model. Parent genotype?',
          'Aa',
          'AA',
          'aa',
          'The parent supplied a but does not show the trait.'),
      _q(
          'Which observation alone cannot distinguish AA from Aa?',
          'Dominant appearance',
          'An aa child',
          'An aa parent',
          'Both genotypes show the dominant phenotype.'),
      _q(
          'Two carriers already have an aa child. Next child’s chance of aa?',
          '1/4',
          'Zero',
          '3/4',
          'Earlier outcomes do not change parental segregation.'),
    ],
    daily: [
      _q('Two independent children of Aa parents both show aa. Probability before either birth?',
          '1/16', '1/8', '1/2', 'Multiply 1/4 × 1/4.'),
      _q('Someone shows a dominant trait and has an aa parent. What must their genotype be?',
          'Aa', 'AA', 'aa', 'They inherited a and must also carry A.'),
    ],
    speed: [
      _q('A version of a gene?', 'Allele', 'Tissue', 'Gamete',
          'Alleles are alternative forms.'),
      _q('Observable trait?', 'Phenotype', 'Genotype', 'Centromere',
          'Phenotype describes what is expressed.'),
      _q('Separation of two alleles into gametes?', 'Segregation', 'Dominance',
          'Fertilization', 'Gametes receive one allele each.'),
    ]);

final _patterns = _topic(
    'bio3.inheritance.patterns',
    'Non-Mendelian Trait Patterns',
    'Pink flowers can have red and white offspring. The parental alleles have not blended away.',
    guess: _q(
        'Which pattern gives an intermediate heterozygote?',
        'Incomplete dominance',
        'Complete dominance',
        'Codominance',
        'The phenotype lies between the two homozygotes.'),
    goals: [
      'Distinguish incomplete dominance, codominance and multiple alleles.',
      'Explain continuous variation using genes and environment.'
    ],
    concept: (
      'Look at the heterozygote',
      'In a snapdragon model RR is red, WW white and RW pink. This is incomplete dominance. In codominance both products are separately evident. In the usual ABO model, Iᴬ and Iᴮ each specify a different red-cell antigen, while i specifies neither. IᴬIᴮ expresses both.'
    ),
    check: (
      'Does pink mean R and W have merged?',
      'No. An RW plant still contributes R or W separately.'
    ),
    application: (
      'More than two possibilities',
      'ABO has three common alleles in the population but each diploid individual normally has two. By contrast, polygenic traits reflect several genes. Height varies continuously because many genetic effects combine with environmental influences such as nutrition.'
    ),
    diagram: [
      ('Type A', 'IᴬIᴬ or Iᴬi'),
      ('Type B', 'IᴮIᴮ or Iᴮi'),
      ('Type AB', 'IᴬIᴮ → both antigens'),
      ('Type O', 'ii → neither A nor B')
    ],
    example: (
      'Can a type A and type B parent have a type O child?',
      'In the standard ABO model a type O child is ii, so each parent must pass i. Type A could be IᴬIᴬ or Iᴬi; type B could be IᴮIᴮ or Iᴮi.',
      'Only Iᴬi × Iᴮi works. The equally likely outcomes are IᴬIᴮ, Iᴬi, Iᴮi and ii. With either parent homozygous here, ii would be impossible.',
      'Yes, with probability 1/4 for that pair of genotypes.'
    ),
    guided: (
      'List the four equally likely combinations from RW × RW. Count RW and WR separately.',
      'Exclude white WW before calculating the fraction that are pink.',
      _q(
          'Two pink RW plants have offspring with RR red, RW pink or WW white. Among nonwhite offspring, what fraction should be pink?',
          '2/3',
          '1/2',
          '1/3',
          'RR, RW, WR and WW have equal probabilities. Of the three nonwhite combinations, RW and WR are pink, giving 2/3.')
    ),
    traps: [
      (
        'Codominance means an intermediate.',
        'Both products remain recognizable.'
      ),
      (
        'Three ABO alleles means three per person.',
        'The population has three; an individual normally carries two.'
      )
    ],
    recap:
        'Intermediate expression differs from simultaneous expression. Multiple alleles concern one gene; polygenic traits involve several.',
    practice: [
      _q('Which ABO genotype shows both antigens?', 'IᴬIᴮ', 'Iᴬi', 'ii',
          'Both antigen alleles are expressed.'),
      _q('Which example is polygenic?', 'Human height', 'The simple ABO model',
          'One snapdragon locus', 'Many genes contribute to height.'),
      _q('RR × WW in the snapdragon model gives what colour?', 'Pink', 'Red',
          'White', 'All receive R and W.'),
    ],
    mastery: [
      _q(
          'A heterozygote displays distinct red and white hairs. Pattern?',
          'Codominance',
          'Incomplete dominance',
          'Only red dominant',
          'Both colours are separately visible.'),
      _q('AB and O parents: which types are expected in the usual model?',
          'A or B', 'AB or O', 'Only O', 'Iᴬ or Iᴮ pairs with i.'),
      _q('RW × WW: chance of white?', '1/2', '1/4', 'Zero',
          'The RW parent contributes W half the time.'),
      _q(
          'Why can genetically similar people differ in height?',
          'Environmental influences',
          'All height genes vanish',
          'ABO alone controls height',
          'Nutrition can influence growth.'),
      _q(
          'What distinguishes multiple alleles from polygenic inheritance?',
          'Many variants at one locus',
          'Many loci required',
          'No inheritance',
          'Multiple alleles concern a single gene location.'),
    ],
    daily: [
      _q(
          'Two type A parents have an O child in the usual model. What follows?',
          'Both carry i',
          'Both are IᴬIᴬ',
          'Neither carries i',
          'Each supplied an i allele.'),
      _q(
          'Why can a red flower reappear among offspring of two pink flowers?',
          'Each can transmit R',
          'Pink permanently erases W',
          'All offspring must be red',
          'Two R alleles can reunite as RR.'),
    ],
    speed: [
      _q('Both alleles separately visible?', 'Codominance', 'Recessiveness',
          'Linkage', 'Both products are expressed.'),
      _q('Usual type O genotype?', 'ii', 'Iᴬi', 'IᴬIᴮ',
          'Neither A nor B antigen is specified.'),
      _q('Trait influenced by many genes?', 'Polygenic', 'Single-locus',
          'Haploid', 'Polygenic means multiple genes contribute.'),
    ]);

final _chromosomes = _topic(
    'bio3.inheritance.chromosomes',
    'Chromosomal Inheritance & Linkage',
    'Two traits can travel together more often than independent assortment predicts.',
    guess: _q(
        'Which genes tend to be inherited together?',
        'Nearby genes on one chromosome',
        'Genes on unrelated chromosomes',
        'All dominant genes',
        'Nearby loci are less likely to be separated by crossing over.'),
    goals: [
      'Explain linkage and recombination using chromosome behaviour.',
      'Trace X-linked inheritance and chromosome separation errors.'
    ],
    concept: (
      'Genes have addresses',
      'A locus is a position on a chromosome. Different chromosome pairs assort independently. Linked loci on the same chromosome can travel together, although crossing over can separate them. Recombinant frequency equals recombinant outcomes divided by all outcomes. Nondisjunction is different: chromosomes or sisters fail to separate properly, changing chromosome number.'
    ),
    check: (
      'Is crossing over the same as nondisjunction?',
      'No. Exchange reshuffles segments; nondisjunction misallocates chromosomes.'
    ),
    application: (
      'Follow the chromosome',
      'In a simplified XX/XY pedigree, an XY parent passes X to XX offspring and Y to XY offspring. An XY child receives their X from the XX parent. At a typical X-linked locus with no Y counterpart, one recessive copy can therefore show in an XY individual.'
    ),
    diagram: [
      ('XX parent: XᴬXᵃ', 'Egg carries Xᴬ or Xᵃ'),
      ('XY parent: XᴬY', 'Sperm carries Xᴬ or Y'),
      ('Among XY children', '½ XᴬY and ½ XᵃY')
    ],
    example: (
      'Of 200 gametes, 18 are Ab and 22 aB. Original combinations were AB and ab. Recombinant percentage?',
      'New combinations total 18 + 22 = 40.',
      'Divide by all 200 and multiply by 100.',
      '20% recombinant.'
    ),
    guided: (
      'Consider XY offspring only.',
      'Their X comes from the heterozygous parent.',
      _q(
          'For XᴬXᵃ and XᴬY, what fraction of XY children inherit Xᵃ?',
          '1/2',
          '1/4',
          'None',
          'Half the eggs carry Xᵃ; conditioning on XY fixes the Y contribution.')
    ),
    traps: [
      ('Linked genes never separate.', 'Crossing over can separate loci.'),
      (
        'XY children receive paternal X.',
        'In the model the XY parent supplies Y to those children.'
      )
    ],
    recap:
        'Chromosome location shapes inheritance. Crossing over can break linkage; nondisjunction changes chromosome counts.',
    practice: [
      _q('What is a locus?', 'Chromosome position', 'Cell type', 'Gamete count',
          'It gives a gene’s address.'),
      _q('What reshuffles linked alleles?', 'Crossing over', 'Translation',
          'Diffusion', 'Homologues exchange segments.'),
      _q('Which chromosome does an XY parent normally pass to XX offspring?',
          'X', 'Y', 'Both', 'An XX offspring receives an X from each parent.'),
    ],
    mastery: [
      _q(
          'Which pair most closely follows independent assortment?',
          'Loci on different chromosome pairs',
          'Adjacent loci on one chromosome',
          'Two copies of one allele',
          'Different pairs orient independently.'),
      _q('Original haplotypes Ab and aB: which is recombinant?', 'AB', 'Ab',
          'aB', 'AB joins alleles from different original combinations.'),
      _q('30 recombinants among 300 total. Frequency?', '10%', '30%', '90%',
          '30/300 = 0.10.'),
      _q(
          'A gamete has an extra chromosome after failed separation. Cause?',
          'Nondisjunction',
          'Normal crossing over',
          'Codominance',
          'Two copies travelled to the same pole.'),
      _q(
          'Why can one recessive X allele show in XY individuals?',
          'No corresponding allele on Y at that locus',
          'All X alleles are dominant',
          'XY means two X copies',
          'There is no masking allele at this locus.'),
    ],
    daily: [
      _q(
          'One locus pair has 4% recombination, another 15% in the same region. Which suggests closer linkage?',
          '4% pair',
          '15% pair',
          'They are equivalent',
          'Less separation suggests closer linkage.'),
      _q('An n + 1 gamete unites with a normal n gamete. Total?', '2n + 1',
          '2n − 1', 'n + 1', 'Adding the counts retains the extra chromosome.'),
    ],
    speed: [
      _q('Genes travelling together on one chromosome?', 'Linked', 'Unrelated',
          'Always recessive', 'Linked loci share a chromosome.'),
      _q('Failed chromosome separation?', 'Nondisjunction', 'Translation',
          'Differentiation', 'Copies fail to separate normally.'),
      _q(
          'New combination of inherited alleles?',
          'Recombinant',
          'Always parental',
          'Nucleoid',
          'Recombination reshuffles existing variants.'),
    ]);

final _dna = _topic(
    'bio3.inheritance.dna',
    'DNA Structure, Replication & Repair',
    'Two strands of DNA carry a built-in relationship: knowing one tells you which bases belong across from it.',
    guess: _q('Which base normally pairs with guanine in DNA?', 'Cytosine',
        'Thymine', 'Adenine', 'G and C form complementary pairs.'),
    goals: [
      'Relate complementary strands to DNA copying.',
      'Distinguish proofreading, repair and lasting sequence changes.'
    ],
    concept: (
      'Two antiparallel strands',
      'A DNA nucleotide contains deoxyribose, phosphate and a base. Sugar and phosphate form the outer backbone. Bases face inward, paired by hydrogen bonds: A with T and G with C. The backbones run in opposite directions, labelled 5′ to 3′ and 3′ to 5′.'
    ),
    check: (
      'Does a high A percentage imply equally high G?',
      'No. A matches T; G matches C in paired DNA.'
    ),
    application: (
      'Information survives copying',
      'Replication is semiconservative: each original strand serves as a template for a new partner. DNA polymerase builds new DNA in the 5′ to 3′ direction. Proofreading can correct copying errors as they occur. Repair systems can correct remaining mismatches or damage. An uncorrected change may become a stable mutation.'
    ),
    diagram: [
      ('Original duplex', 'Old strand 1 + old strand 2'),
      ('Daughter duplex A', 'Old 1 + new complement'),
      ('Daughter duplex B', 'Old 2 + new complement')
    ],
    example: (
      'Paired DNA has 30% A. What fraction is G?',
      'T is also 30%, leaving 40% for G and C.',
      'G and C occur equally, so divide by two.',
      '20% G.'
    ),
    guided: (
      'C and G percentages match.',
      'Subtract both from 100% before halving.',
      _q('Paired DNA has 22% C. What percentage is T?', '28%', '22%', '56%',
          'G + C = 44%; A and T split 56%.')
    ),
    traps: [
      ('Each new duplex is entirely new.', 'Each retains one original strand.'),
      (
        'Every mismatch is permanent.',
        'Proofreading and repair can correct many errors.'
      )
    ],
    recap:
        'Complementarity and opposite strand directions underpin semiconservative copying. Correction mechanisms improve fidelity without guaranteeing perfection.',
    practice: [
      _q('DNA backbone components?', 'Sugar and phosphate', 'A and T only',
          'Amino acids', 'Alternating sugars and phosphates form each strand.'),
      _q(
          'What joins complementary bases across strands?',
          'Hydrogen bonds',
          'Peptide bonds',
          'Cell walls',
          'Hydrogen bonds link the paired bases.'),
      _q('Which direction does new DNA grow?', '5′ to 3′', '3′ to 5′',
          'Neither', 'Polymerase extends the 3′ end.'),
    ],
    mastery: [
      _q(
          'Which phrase defines antiparallel DNA?',
          'Opposite backbone directions',
          'Identical base order',
          'No base pairing',
          'One strand runs opposite its partner.'),
      _q('After one replication, how many old strands in each duplex?', 'One',
          'Two', 'None', 'Semiconservative copying retains one template.'),
      _q('A paired molecule has 18% T. What percentage is C?', '32%', '18%',
          '64%', 'A + T = 36%; half the remaining 64% is C.'),
      _q(
          'Which process catches a copying error during synthesis?',
          'Proofreading',
          'Translation',
          'Segregation',
          'Proofreading checks newly added bases.'),
      _q(
          'Why can an intact partner help repair a damaged strand?',
          'Pairing indicates the expected base',
          'It lacks information',
          'Both strands are identical',
          'A complementary base constrains the missing information.'),
    ],
    daily: [
      _q('Paired DNA has 600 base pairs, 200 of them A–T. How many cytosines?',
          '400', '800', '200', 'The remaining 400 pairs each contain one C.'),
      _q(
          'After two copying rounds, how many of four duplexes still contain an original strand?',
          'Two',
          'Four',
          'One',
          'The two starting strands persist in separate duplexes.'),
    ],
    speed: [
      _q('Sugar in DNA?', 'Deoxyribose', 'Ribose', 'Sucrose',
          'Deoxyribose is part of each DNA nucleotide.'),
      _q('DNA partner of adenine?', 'Thymine', 'Uracil', 'Cytosine',
          'A pairs with T in DNA.'),
      _q(
          'Copying with one old strand retained?',
          'Semiconservative',
          'Conservative',
          'Dispersive',
          'Each duplex inherits one intact template.'),
    ]);

final _expression = _topic(
    'bio3.genes.expression',
    'Gene Expression: From DNA to Protein',
    'A nucleus stores DNA, yet many proteins are made at ribosomes outside the nucleus. What carries the information?',
    guess: _q('Which molecule delivers a coding message?', 'mRNA', 'Glucose',
        'Amino acid', 'Messenger RNA carries a transcribed copy.'),
    goals: [
      'Distinguish transcription, RNA processing and translation.',
      'Relate codon counts to polypeptide length.'
    ],
    concept: (
      'A message, not another genome',
      'Transcription makes RNA using one DNA strand as a template. RNA contains ribose and uses uracil instead of thymine. In a typical eukaryotic protein-coding gene, the first transcript includes introns that are removed during splicing. Joined exons remain in the mature message, which can leave the nucleus.'
    ),
    check: (
      'Which segments remain after splicing?',
      'Exons are joined; introns are removed.'
    ),
    application: (
      'Read in groups of three',
      'A ribosome reads mRNA codons, each containing three bases. A transfer RNA has an anticodon that pairs with a codon and delivers its amino acid. The usual start codon sets the reading frame and specifies methionine. A stop codon signals release without adding an amino acid. The chain then folds.'
    ),
    diagram: [
      ('Nucleus', 'DNA → initial RNA → spliced mRNA'),
      ('Ribosome', 'Start → amino acid codons → stop'),
      ('Protein', 'Amino acid chain → folded structure')
    ],
    example: (
      'A coding region has 31 codons including one final stop. Initial chain length?',
      'Count the start because it contributes an amino acid.',
      'Exclude the stop: 31 − 1.',
      '30 amino acids before processing.'
    ),
    guided: (
      'Divide bases by three.',
      'Remove one terminal stop from the count.',
      _q('A start-through-stop region contains 45 bases. Initial amino acids?',
          '14', '15', '44', '45/3 = 15 codons including one stop.')
    ),
    traps: [
      (
        'All mature mRNA bases encode amino acids.',
        'Untranslated regions and stop signals do not.'
      ),
      (
        'Translation makes RNA.',
        'Transcription makes RNA; translation makes a chain.'
      )
    ],
    recap:
        'A DNA template supplies an RNA message. Splicing joins exons. Ribosomes use codons and tRNAs to build a polypeptide.',
    practice: [
      _q('What produces an RNA transcript?', 'Transcription', 'Replication',
          'Translation', 'Transcription copies information into RNA.'),
      _q('What carries an amino acid to a ribosome?', 'tRNA', 'DNA backbone',
          'Glucose', 'A charged tRNA delivers its amino acid.'),
      _q('Where does translation occur?', 'Ribosome', 'Cell wall', 'DNA helix',
          'Ribosomes join amino acids.'),
    ],
    mastery: [
      _q('What pairs with a codon during translation?', 'Anticodon', 'Intron',
          'Whole chromosome', 'The complementary anticodon is on tRNA.'),
      _q(
          'What distinguishes RNA processing from translation?',
          'Processing can remove introns',
          'Processing joins amino acids',
          'Processing makes chromosomes',
          'Splicing modifies RNA before translation.'),
      _q(
          'What does a stop codon contribute?',
          'A release signal',
          'An extra amino acid',
          'An intron',
          'The ribosome releases the chain.'),
      _q('A 60-base region starts at start and ends at the single stop. Initial chain length?',
          '19', '20', '59', '60/3 − 1 = 19.'),
      _q(
          'Why does a start position matter?',
          'It sets codon grouping',
          'It doubles DNA',
          'It removes every exon',
          'Triplets are interpreted relative to that starting point.'),
    ],
    daily: [
      _q(
          'Why might a mature RNA be shorter than the initial transcript?',
          'Introns were removed',
          'Every exon was duplicated',
          'RNA became DNA',
          'Splicing joins retained segments.'),
      _q(
          'A chain contains 12 amino acids before processing. Bases from start through one stop?',
          '39',
          '36',
          '13',
          '12 coding triplets and a stop require 13 × 3 bases.'),
    ],
    speed: [
      _q('Bases per codon?', 'Three', 'Two', 'Four', 'Codons are triplets.'),
      _q('RNA base used instead of thymine?', 'Uracil', 'Adenine', 'Guanine',
          'RNA normally uses U in place of T.'),
      _q('RNA segments removed by splicing?', 'Introns', 'Exons', 'Anticodons',
          'Introns are removed from the initial transcript.'),
    ]);

final _regulation = _topic(
    'bio3.genes.regulation',
    'Gene Regulation & Mutations',
    'A skin cell and a nerve cell have nearly the same DNA but make different sets of proteins.',
    guess: _q(
        'What best explains this contrast?',
        'Different gene activity',
        'Different genetic codes',
        'Only neurons have DNA',
        'Cell identity depends on which genes are expressed.'),
    goals: [
      'Separate regulation of expression from changes in DNA sequence.',
      'Interpret possible effects of naturally occurring variants.'
    ],
    concept: (
      'How much product?',
      'Regulatory proteins can promote or reduce transcription. Cells also control how long messages last and how often ribosomes translate them. A hormone response can change the amount of a protein without changing the underlying DNA sequence.'
    ),
    check: (
      'Does more mRNA prove a new mutation?',
      'No. Transcription or RNA lifetime may have changed.'
    ),
    application: (
      'Sequence and consequence',
      'A mutation is a lasting change in DNA sequence. Different codons can specify the same amino acid. A coding substitution may therefore be synonymous, change an amino acid or introduce an early stop. An insertion or deletion not divisible by three can shift a coding frame. Effects depend on location and protein function.'
    ),
    diagram: [
      ('Synonymous', 'Same amino acid'),
      ('Missense', 'Different amino acid'),
      ('Nonsense', 'Premature stop'),
      ('Regulatory variant', 'Possible change in amount or timing')
    ],
    example: (
      'Two groups share the same amino acid sequence for a protein. One has less of the corresponding mRNA. Does that prove slower transcription?',
      'The unchanged sequence tells us about amino acid order, not how much mRNA is present. Message abundance depends on both production and breakdown.',
      'Slower transcription could lower mRNA abundance, but faster mRNA breakdown could also explain the difference even if transcription stayed the same.',
      'No. A lower amount does not identify which rate changed.'
    ),
    guided: (
      'Compare the amino acids, not just the bases.',
      'Check whether a stop replaces an amino acid.',
      _q(
          'A substitution replaces one amino acid with another without ending translation. Class?',
          'Missense',
          'Nonsense',
          'Synonymous',
          'One amino acid identity changed.')
    ),
    traps: [
      (
        'All mutations are harmful.',
        'Consequences range from neutral to harmful or beneficial in context.'
      ),
      (
        'Every DNA difference changes an amino acid.',
        'Several codons can encode the same amino acid.'
      )
    ],
    recap:
        'Regulation changes when and how much product appears. Sequence variants can affect expression, amino acid order or neither.',
    practice: [
      _q(
          'Which process makes more RNA copies?',
          'Increased transcription',
          'Reduced translation alone',
          'Protein folding',
          'Transcription produces RNA.'),
      _q('Which coding change creates a premature stop?', 'Nonsense',
          'Missense', 'Synonymous', 'A stop replaces a coding signal.'),
      _q(
          'What can prolong a message’s availability?',
          'Slower RNA breakdown',
          'Faster RNA breakdown',
          'No transcription ever',
          'A longer-lived message persists.'),
    ],
    mastery: [
      _q(
          'A changed codon retains its amino acid. Classification?',
          'Synonymous',
          'Missense',
          'Nonsense',
          'The amino acid meaning is unchanged.'),
      _q(
          'A naturally occurring one-base coding deletion disrupts downstream triplets. Why?',
          'Reading frame shifts',
          'It removes exactly one codon',
          'Every codon has one base',
          'The missing base changes downstream grouping.'),
      _q(
          'A protein increases while mRNA amount stays steady. Which is possible?',
          'More translation per message',
          'New DNA is required',
          'Translation must have stopped',
          'A message can be translated repeatedly.'),
      _q(
          'Which change is regulation without mutation?',
          'Temporary transcription increase with unchanged DNA',
          'Permanent base substitution',
          'Loss of a DNA segment',
          'Only activity changed.'),
      _q(
          'Why does a missense label alone not predict severity?',
          'Position and chemistry matter',
          'Every substitution stops translation',
          'Proteins have identical roles',
          'A replacement may or may not disrupt function.'),
    ],
    daily: [
      _q(
          'Why can a DNA difference outside a coding region still matter?',
          'It may affect transcription timing',
          'It must encode a stop',
          'It always changes every protein',
          'Regulatory regions can influence expression.'),
      _q(
          'A natural three-base coding deletion leaves downstream triplets aligned. Why?',
          'Three bases span one triplet length',
          'No DNA changed',
          'Translation uses pairs',
          'A multiple of three preserves the downstream frame.'),
    ],
    speed: [
      _q('Lasting DNA sequence change?', 'Mutation', 'Diffusion', 'Respiration',
          'Mutation changes genetic sequence.'),
      _q(
          'Substitution changing one amino acid to another?',
          'Missense',
          'Nonsense',
          'Synonymous',
          'The codon now specifies a different residue.'),
      _q('Control of when genes are expressed?', 'Gene regulation',
          'Segregation', 'Osmosis', 'Regulation adjusts expression.'),
    ]);

final _ethics = _topic(
    'bio3.genes.ethics',
    'Biotechnology Ethics & Genetic Privacy',
    'A scholarship sponsor wants access to students’ private genetic risk reports. The reports give probabilities, not diagnoses.',
    guess: _q(
        'Does a higher genetic risk establish a future outcome?',
        'No, risk is probabilistic',
        'Yes, always',
        'Only for students',
        'Many outcomes also depend on environment and other factors.'),
    goals: [
      'Distinguish informed consent, privacy and fairness.',
      'Interpret absolute risk and weigh benefits against harms.'
    ],
    concept: (
      'Whose decision?',
      'Genetic information may reveal something about relatives as well as the individual. Informed consent requires understandable information about purpose, access, risks and choices, with freedom to decline. Consent to one use does not automatically cover a new purpose. Removing names can reduce risk but cannot guarantee anonymity.'
    ),
    check: (
      'Is a signed form enough if refusal would cost a scholarship?',
      'No. A serious penalty undermines voluntary choice.'
    ),
    application: (
      'Who benefits and who bears risk?',
      'Justice concerns fair distribution of benefits and burdens. Privacy concerns control over personal information. A claimed benefit should be weighed against uncertainty, discrimination and unequal access. Relative risk compares by division; absolute difference subtracts rates over the same period.'
    ),
    diagram: [
      ('Illustrative group A', '2 in 100 over ten years'),
      ('Illustrative group B', '4 in 100 over ten years'),
      ('Relative comparison', '4 ÷ 2 = twice the risk'),
      ('Absolute difference', '4% − 2% = 2 percentage points')
    ],
    example: (
      'A headline says risk doubled from 2% to 4%. Does that mean most people in B had the outcome?',
      'Four of 100 had the outcome, so 96 did not.',
      'Doubling describes a ratio, not certainty.',
      'No. Report both the baseline and the two-point difference.'
    ),
    guided: (
      'Identify the original purpose.',
      'Compare it with the proposed new use.',
      _q(
          'A family agreed to counselling only. Is public release included?',
          'No, the purpose differs',
          'Yes, any consent covers all use',
          'Yes, if convenient',
          'Permission for counselling does not imply permission to publish.')
    ),
    traps: [
      (
        'No names means no privacy concern.',
        'Rare information can still identify families.'
      ),
      (
        'A group risk predicts one person exactly.',
        'A probability is not a diagnosis.'
      )
    ],
    recap:
        'Check voluntary choice, purpose, privacy and fair access. Interpret genetic risks with a baseline and uncertainty.',
    practice: [
      _q('Which value protects a voluntary decision?', 'Autonomy', 'Profit',
          'Popularity', 'Autonomy respects informed choice.'),
      _q('Which issue concerns unequal access?', 'Justice', 'Codominance',
          'Replication', 'Justice concerns who benefits.'),
      _q(
          '5% to 8%: absolute increase?',
          '3 percentage points',
          '13 percentage points',
          '8 percentage points',
          'Subtract the baseline.'),
    ],
    mastery: [
      _q(
          'Why might a public report affect relatives?',
          'They share inherited variants',
          'They share every trait',
          'Their consent is automatic',
          'Shared inheritance can reveal family information.'),
      _q(
          'A mandatory disclosure is called voluntary. What contradicts the claim?',
          'Refusal carries a penalty',
          'Risks are explained',
          'Choices are available',
          'Penalties create pressure to agree.'),
      _q('Risk goes from 1 in 100 to 3 in 100. Relative risk?', 'Threefold',
          'Twofold', 'Certain', '3% divided by 1% is 3.'),
      _q(
          'A benefit reaches only wealthy households while others carry costs. Main concern?',
          'Unfair distribution',
          'Protein structure',
          'Genetic certainty',
          'Burdens and benefits are unevenly shared.'),
      _q(
          'Why is excluding someone solely on predicted genetic risk problematic?',
          'It treats uncertain risk as destiny',
          'Predictions are always exact',
          'Privacy has no relevance',
          'It can create discrimination without evidence of actual ability.'),
    ],
    daily: [
      _q(
          'Two headlines report doubled risk: 1% to 2% and 10% to 20%. Which absolute rise is larger?',
          '10% to 20%',
          '1% to 2%',
          'Equal increases',
          'Ten percentage points exceed one.'),
      _q(
          'A report omits names but describes the only family with a rare trait in a village. What remains?',
          'Potential identification',
          'Guaranteed anonymity',
          'Automatic consent',
          'Context can reveal identity.'),
    ],
    speed: [
      _q('Free and informed agreement?', 'Consent', 'Coercion',
          'Discrimination', 'Consent requires understanding and choice.'),
      _q('Fair sharing of benefits?', 'Justice', 'Linkage', 'Secrecy',
          'Justice concerns equitable distribution.'),
      _q('Absolute difference from 4% to 9%?', '5 percentage points',
          '13 percentage points', '9 percentage points', '9 − 4 = 5.'),
    ]);
