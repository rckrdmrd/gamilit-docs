# EPIC-003: Features - Educational Mechanics System

**Epic ID**: EP003
**Last Updated**: 2025-10-28
**Status**: 98% Complete

---

## Overview

The Educational Mechanics System delivers 27 interactive mechanics across 5 pedagogical modules, creating a comprehensive gamified reading comprehension platform. Each mechanic is designed to engage students while developing specific literacy skills aligned with educational standards.

All mechanics are themed around **Marie Curie's biography** to provide consistent, historically rich content that inspires learning.

---

## Feature Architecture

```
Educational Mechanics System
├── Module 1: Literal Comprehension (5 mechanics)
├── Module 2: Inferential Comprehension (5 mechanics)
├── Module 3: Critical Comprehension (5 mechanics)
├── Module 4: Digital Reading Skills (9 mechanics)
├── Module 5: Reading Production (3 mechanics)
└── Base Services (3 systems)
    ├── Scoring & Rewards
    ├── AI Integration Layer
    └── Performance Monitoring
```

---

## MODULE 1: Literal Comprehension
**Objective**: Understand explicit information directly stated in text

### MC-01: Multiple Selection
**Type**: Interactive Quiz
**Complexity**: Basic
**Story Points**: 8 SP
**Status**: ✅ Complete

#### Description
Students identify multiple correct answers from a list of options, testing their ability to recognize explicitly stated facts and details.

#### Learning Objectives
- Identify key facts from text
- Distinguish between correct and incorrect statements
- Build confidence in comprehension

#### Gameplay
1. Display question about Marie Curie passage
2. Show 6-10 answer options (2-4 correct)
3. Student selects multiple answers
4. Immediate feedback with correct answers highlighted
5. Explanation provided for each option

#### Technical Implementation
- **Frontend**: React component with checkbox UI, visual feedback
- **Backend**: Exact set matching validator
- **Data**: Question bank with correct answer combinations
- **Scoring**: Full points for perfect match, partial credit possible

#### Example Question
"Which of the following are true about Marie Curie's early life? (Select all that apply)"
- [ ] Born in Warsaw, Poland (✓)
- [ ] First woman to win a Nobel Prize (✓)
- [ ] Studied medicine in Paris (✗)
- [ ] Worked as a governess (✓)
- [ ] Won three Nobel Prizes (✗)

---

### MC-02: Ordered Sequence
**Type**: Drag & Drop
**Complexity**: Medium
**Story Points**: 13 SP
**Status**: ✅ Complete

#### Description
Students arrange events, steps, or concepts in chronological or logical order by dragging items into sequence.

#### Learning Objectives
- Understand chronological relationships
- Identify cause-effect sequences
- Develop organizational thinking

#### Gameplay
1. Display 5-7 shuffled sequence items
2. Student drags items into correct order
3. Visual position indicators (1, 2, 3...)
4. Submit for validation
5. Partial credit for mostly correct sequences

#### Technical Implementation
- **Frontend**: React DnD library, touch-optimized
- **Backend**: Order comparison algorithm (edit distance)
- **Animations**: Smooth drag feedback, snap-to-position
- **Accessibility**: Keyboard navigation supported

#### Example Sequence
Arrange Marie Curie's achievements in chronological order:
- Discovered radium
- Won first Nobel Prize in Physics
- Became first female professor at Sorbonne
- Won second Nobel Prize in Chemistry
- Founded the Radium Institute

---

### MC-03: Drag Words to Gaps
**Type**: Fill-in-the-Blank
**Complexity**: Medium
**Story Points**: 13 SP
**Status**: ✅ Complete

#### Description
Students complete sentences by dragging words from a word bank into appropriate gaps in the text.

#### Learning Objectives
- Understand vocabulary in context
- Recognize sentence structure
- Apply grammatical knowledge

#### Gameplay
1. Show passage with 5-8 blank gaps
2. Display word bank (correct words + distractors)
3. Student drags words to gaps
4. Words snap into place
5. Incorrect words return to bank
6. Complete all gaps to submit

#### Technical Implementation
- **Frontend**: Custom drag system for mobile optimization
- **Backend**: Gap-word mapping validation
- **Word Bank**: Includes plausible distractors
- **Touch Zones**: Enlarged for mobile usability

#### Example Text
"Marie Curie was born in _____ (Warsaw) in 1867. She studied _____ (physics) and _____ (chemistry) at the Sorbonne. Her research on _____ (radioactivity) led to the discovery of two new _____ (elements)."

Word Bank: Warsaw, Paris, physics, biology, chemistry, mathematics, radioactivity, magnetism, elements, compounds

---

### MC-04: Category Classification
**Type**: Drag & Sort
**Complexity**: Medium
**Story Points**: 13 SP
**Status**: ✅ Complete

#### Description
Students sort items into 2-4 category buckets based on shared characteristics or themes.

#### Learning Objectives
- Identify patterns and relationships
- Classify information logically
- Understand categorical thinking

#### Gameplay
1. Display 8-12 items to classify
2. Show 2-4 category containers
3. Student drags items into appropriate categories
4. Multiple items per category allowed
5. Visual feedback on drop
6. Validate all categorizations

#### Technical Implementation
- **Frontend**: Multi-target drag system
- **Backend**: Category membership validation
- **Visuals**: Color-coded categories
- **Feedback**: Immediate visual confirmation

#### Example Categories
Classify Marie Curie's achievements:

**Scientific Discoveries**:
- Discovery of radium
- Discovery of polonium
- Research on radioactivity
- Isolation of pure radium

**Awards & Honors**:
- Nobel Prize in Physics (1903)
- Nobel Prize in Chemistry (1911)
- First female professor at Sorbonne
- Legion of Honour

**Personal Milestones**:
- Marriage to Pierre Curie
- Birth of daughters Irène and Ève
- Move to Paris
- Opening of Radium Institute

---

### MC-05: Matching Pairs
**Type**: Connection Game
**Complexity**: Medium
**Story Points**: 13 SP
**Status**: ✅ Complete

#### Description
Students connect related items between two columns (e.g., terms to definitions, dates to events, causes to effects).

#### Learning Objectives
- Identify relationships between concepts
- Build associative memory
- Understand connections

#### Gameplay
1. Display 6-8 items in two columns
2. Student clicks/taps items to connect pairs
3. Visual line drawn between connected items
4. Click connection to unmatch
5. Submit when all pairs matched
6. Correct/incorrect pairs highlighted

#### Technical Implementation
- **Frontend**: SVG line drawing component
- **Backend**: Pair relationship validation
- **Visuals**: Animated line connections
- **Mobile**: Touch-optimized tap zones

#### Example Pairs
Match dates to events:

**Dates** → **Events**
- 1867 → Born in Warsaw, Poland
- 1891 → Moved to Paris to study
- 1903 → Won first Nobel Prize
- 1906 → Became professor at Sorbonne
- 1911 → Won second Nobel Prize
- 1934 → Died from radiation exposure

---

## MODULE 2: Inferential Comprehension
**Objective**: Understand implicit information and make logical inferences

### MC-06: Text Analysis
**Type**: Analytical Reading
**Complexity**: High
**Story Points**: 13 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students identify main ideas, themes, and literary devices by analyzing text passages with guided prompts.

#### Learning Objectives
- Identify main ideas and themes
- Recognize literary devices
- Support analysis with evidence

#### Gameplay
1. Display text passage (200-300 words)
2. Show analysis prompts
3. Student highlights relevant text sections
4. Provide written analysis
5. AI validates reasoning quality
6. Show model answer with explanation

#### Technical Implementation
- **Frontend**: Text highlighting UI, annotation tools
- **Backend**: GPT-4 analysis validation
- **AI Prompt**: "Evaluate student's text analysis for accuracy and depth"
- **Feedback**: Specific, constructive guidance

#### Example Prompt
Read this passage about Marie Curie's research:

"Marie Curie's work with radioactive materials was groundbreaking, yet dangerous. Despite warnings about the health risks, she continued her research with minimal protection. Her dedication to science ultimately cost her life, but her discoveries saved countless others."

**Analysis Questions**:
1. What is the main theme of this passage? (Sacrifice, dedication, irony)
2. Identify the literary device used (Irony - her work killed her but saved others)
3. What can we infer about Curie's character? (Determined, selfless, passionate)

---

### MC-07: Predict Outcomes
**Type**: Predictive Reading
**Complexity**: High
**Story Points**: 13 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students predict what happens next in a scenario based on context clues, then compare to actual outcome.

#### Learning Objectives
- Use context to make predictions
- Apply logical reasoning
- Develop forecasting skills

#### Gameplay
1. Show incomplete scenario from Marie Curie's life
2. Present 4-6 possible outcomes
3. Optional: Student writes prediction with reasoning
4. AI evaluates reasoning quality
5. Reveal actual outcome
6. Explain prediction logic

#### Technical Implementation
- **Frontend**: Prediction selection + text input
- **Backend**: GPT-4 reasoning evaluation
- **AI Prompt**: "Assess quality of student's predictive reasoning"
- **Scoring**: Points for correct prediction + reasoning quality

#### Example Scenario
"In 1903, Marie Curie was nominated for the Nobel Prize in Physics along with her husband Pierre and Henri Becquerel. However, the committee initially planned to exclude Marie from the award. Pierre Curie learned of this decision. What do you think happened next?"

**Options**:
A. Pierre accepted the prize without Marie
B. Pierre protested and threatened to decline unless Marie was included
C. Marie accepted being excluded
D. The committee changed their decision without intervention

**Actual Outcome**: B (Pierre's advocacy led to Marie's inclusion)

---

### MC-08: Cause-Effect Relations
**Type**: Relationship Mapping
**Complexity**: Very High
**Story Points**: 21 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students map causes to effects in complex scenarios, identifying direct and indirect causal relationships.

#### Learning Objectives
- Identify causal relationships
- Understand multi-step causation
- Visualize cause-effect chains

#### Gameplay
1. Display cause and effect columns
2. Student connects causes to effects
3. Support multiple causes per effect
4. Support chain reactions (effect becomes cause)
5. AI validates relationship logic
6. Visual relationship diagram generated

#### Technical Implementation
- **Frontend**: Graph visualization component (D3.js)
- **Backend**: GPT-4 causal reasoning validation
- **AI Prompt**: "Evaluate causal relationship mappings for logical accuracy"
- **Visuals**: Interactive directed graph

#### Example Mapping
Map causes to effects in Marie Curie's scientific journey:

**Causes**:
- Discovery of radioactivity by Becquerel
- Marie's curiosity about uranium rays
- Pierre's expertise in crystallography
- Limited lab resources
- WWI outbreak

**Effects**:
- Marie chose radioactivity as research topic
- Marie and Pierre collaborated
- Developed innovative measurement techniques
- Discovered radium and polonium
- Developed mobile X-ray units (petites Curies)

---

### MC-09: Contextualized Inferences
**Type**: Inference Exercise
**Complexity**: High
**Story Points**: 13 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students make inferences about implicit information by analyzing context, tone, and unstated assumptions.

#### Learning Objectives
- Read between the lines
- Identify implicit information
- Support inferences with evidence

#### Gameplay
1. Present scenario with missing information
2. Ask inference questions
3. Student provides inferences with evidence
4. AI evaluates inference quality and evidence strength
5. Show textual evidence supporting inferences
6. Provide counter-examples

#### Technical Implementation
- **Frontend**: Evidence tagging UI, inference input
- **Backend**: GPT-4 inference validation
- **AI Prompt**: "Evaluate student's inference quality and evidence support"
- **Scoring**: Points for valid inference + strong evidence

#### Example Inference Question
Read: "After Pierre's death in 1906, Marie Curie threw herself into her work with renewed intensity. She rarely socialized and worked long hours in the laboratory."

**Inference Questions**:
1. How did Marie likely cope with grief? (Through work/research)
2. What does this suggest about her character? (Resilient, devoted to science)
3. What impact might this have had on her health? (Negative, exhaustion)

Provide evidence from the text to support each inference.

---

### MC-10: Multiple Perspectives
**Type**: Perspective Analysis
**Complexity**: Very High
**Story Points**: 20 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students analyze situations from different viewpoints, considering multiple perspectives and synthesizing balanced understanding.

#### Learning Objectives
- Consider multiple viewpoints
- Understand perspective bias
- Synthesize balanced analysis

#### Gameplay
1. Present multi-perspective scenario
2. Show 3-4 viewpoint cards (flip to reveal)
3. Student analyzes each perspective
4. Compare and contrast views
5. AI validates perspective understanding
6. Synthesize balanced view

#### Technical Implementation
- **Frontend**: Perspective switcher component (card flip animation)
- **Backend**: GPT-4 multi-perspective analysis
- **AI Prompt**: "Evaluate student's understanding of multiple perspectives"
- **Visuals**: Venn diagram for comparison

#### Example Perspectives
Analyze Marie Curie's decision to continue research after radiation exposure warnings:

**Marie's Perspective**: Science must advance; personal risk is secondary to discovery

**Pierre's Perspective**: Concerned for Marie's health but respects her dedication

**Scientific Community**: Admires dedication but worries about safety precedent

**Modern Perspective**: Recognizes heroism but highlights need for safety protocols

**Synthesis Question**: How do these perspectives inform our understanding of scientific ethics?

---

## MODULE 3: Critical Comprehension
**Objective**: Evaluate, critique, and synthesize information

### MC-11: Evaluate Arguments
**Type**: Argument Analysis
**Complexity**: Very High
**Story Points**: 21 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students assess the strength and validity of arguments by identifying premises, assumptions, and conclusions.

#### Learning Objectives
- Identify argument structure
- Evaluate argument strength
- Recognize hidden assumptions

#### Gameplay
1. Present argument with premises and conclusion
2. Student identifies premises, assumptions, conclusion
3. Rate argument strength (1-5 scale)
4. Provide reasoning for evaluation
5. AI validates critical analysis quality
6. Show model evaluation

#### Technical Implementation
- **Frontend**: Argument diagram component (visual structure)
- **Backend**: GPT-4 argument analysis
- **AI Prompt**: "Evaluate student's argument analysis for logical rigor"
- **Visuals**: Argument map with color-coded elements

#### Example Argument
**Claim**: "Marie Curie was the greatest scientist of the 20th century."

**Premises**:
1. She won two Nobel Prizes in different fields
2. Her discoveries led to cancer treatments
3. She overcame significant gender barriers
4. Her work founded new field of atomic physics

**Student Tasks**:
- Identify any hidden assumptions
- Assess strength of each premise
- Evaluate overall argument validity
- Suggest counterarguments

---

### MC-12: Detect Fallacies
**Type**: Logical Reasoning
**Complexity**: High
**Story Points**: 13 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students identify logical fallacies in arguments, learning to recognize flawed reasoning patterns.

#### Learning Objectives
- Recognize common fallacies
- Understand logical reasoning
- Evaluate argument quality

#### Gameplay
1. Display argument with potential fallacy
2. Student highlights suspicious reasoning
3. Select fallacy type from list
4. Explain why it's a fallacy
5. AI validates fallacy detection
6. Provide fallacy definitions and examples

#### Technical Implementation
- **Frontend**: Fallacy selector with definitions
- **Backend**: GPT-4 fallacy detection validation
- **Database**: Fallacy taxonomy (15 common types)
- **Learning**: Progressive difficulty (easy → hard fallacies)

#### Common Fallacies Taught
- Ad hominem
- Straw man
- False dichotomy
- Slippery slope
- Circular reasoning
- Appeal to authority
- Post hoc ergo propter hoc
- Hasty generalization

#### Example
**Argument**: "Marie Curie's research shouldn't be trusted because she was a woman, and women are too emotional for objective science."

**Fallacy**: Ad hominem (attacking the person, not the argument)
**Explanation**: Gender has no bearing on research validity; dismisses work based on personal characteristic rather than evidence.

---

### MC-13: Compare Sources
**Type**: Source Analysis
**Complexity**: Very High
**Story Points**: 21 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students compare information across multiple sources, identifying agreements, contradictions, and synthesizing multi-source information.

#### Learning Objectives
- Compare multiple sources
- Identify agreements and contradictions
- Assess source credibility
- Synthesize information

#### Gameplay
1. Display 2-3 source texts side-by-side
2. Student identifies agreements
3. Student identifies contradictions
4. Assess credibility of each source
5. Synthesize multi-source information
6. AI validates comparison quality

#### Technical Implementation
- **Frontend**: Multi-document viewer (split-pane)
- **Backend**: GPT-4 source comparison analysis
- **AI Prompt**: "Evaluate student's source comparison for thoroughness and accuracy"
- **Visuals**: Comparison matrix with color coding

#### Example Sources
**Source 1**: Biography (popular, simplified)
**Source 2**: Scientific journal (technical, detailed)
**Source 3**: Personal letters (first-hand, subjective)

**Comparison Questions**:
- What facts do all sources agree on?
- Where do sources contradict?
- Which source is most credible for which claims?
- How do you synthesize these into coherent understanding?

---

### MC-14: Fact vs Opinion
**Type**: Statement Classification
**Complexity**: High
**Story Points**: 13 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4 + Google Fact Check

#### Description
Students distinguish factual statements from opinions, learning to identify verifiable claims.

#### Learning Objectives
- Distinguish fact from opinion
- Understand verifiability
- Develop critical reading skills

#### Gameplay
1. Display mixed fact/opinion statements
2. Student classifies each (fact/opinion/mixed)
3. Provide justification for classification
4. AI validates classifications
5. Explain verification methods for facts
6. Show verifiable evidence

#### Technical Implementation
- **Frontend**: Statement classifier UI (swipe or button)
- **Backend**: GPT-4 classification validation + Google Fact Check API
- **AI Prompt**: "Evaluate student's fact/opinion classifications"
- **Fact Checking**: Google Fact Check Tools API for verification

#### Example Statements
1. "Marie Curie won the Nobel Prize in Chemistry in 1911." (FACT - verifiable)
2. "Marie Curie was the greatest scientist ever." (OPINION - subjective)
3. "Marie Curie's research was important because it led to cancer treatment." (MIXED - fact + opinion)
4. "Radiation exposure is dangerous." (FACT - scientifically proven)

---

### MC-15: Synthesize Information
**Type**: Synthesis Exercise
**Complexity**: High
**Story Points**: 12 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students combine information from multiple sources to create new understanding and comprehensive summary.

#### Learning Objectives
- Combine information sources
- Create comprehensive synthesis
- Support with evidence
- Avoid plagiarism

#### Gameplay
1. Present multiple information fragments
2. Student creates synthesis statement
3. Support with evidence from sources
4. AI evaluates synthesis quality
5. Check for completeness and originality
6. Provide model synthesis examples

#### Technical Implementation
- **Frontend**: Synthesis editor with source citation
- **Backend**: GPT-4 synthesis evaluation
- **AI Prompt**: "Evaluate synthesis quality, completeness, and originality"
- **Plagiarism**: Basic similarity check against sources

#### Example Task
Synthesize information about Marie Curie's legacy from these sources:
- Scientific papers about her discoveries
- Historical accounts of her life
- Modern applications of her research
- Testimonials from contemporary scientists

**Synthesis Prompt**: "In 200-300 words, synthesize Marie Curie's lasting impact on science and society, drawing from all sources provided."

---

## MODULE 4: Digital Reading Skills
**Objective**: Navigate and evaluate digital information effectively

### MC-16: Hypertext Navigation
**Type**: Non-Linear Reading
**Complexity**: Medium
**Story Points**: 8 SP
**Status**: ✅ Complete

#### Description
Students navigate hyperlinked content effectively, learning to track information paths and find specific details.

#### Learning Objectives
- Navigate non-linear content
- Track information pathways
- Efficient digital reading strategies

#### Gameplay
1. Display hyperlinked text document (Wikipedia-style)
2. Track student's navigation path
3. Find specific information via links
4. Assess navigation efficiency
5. Generate visual navigation map
6. Compare to optimal path

#### Technical Implementation
- **Frontend**: Custom hypertext component with tracking
- **Backend**: Path analytics and efficiency scoring
- **Visuals**: Interactive navigation map (D3.js)
- **Metrics**: Clicks, time, path efficiency

#### Navigation Challenges
- Find specific fact (e.g., date of Nobel Prize)
- Explore concept (e.g., radioactivity)
- Compare information across pages
- Return to previous information quickly

---

### MC-17: Information Verification
**Type**: Fact Checking
**Complexity**: High
**Story Points**: 13 SP
**Status**: ✅ Complete
**AI Required**: ✅ Google Fact Check API

#### Description
Students verify claims using fact-checking tools and multiple sources, assessing credibility.

#### Learning Objectives
- Verify information claims
- Use fact-checking tools
- Assess source credibility
- Cross-reference sources

#### Gameplay
1. Present claims about Marie Curie to verify
2. Student uses Google Fact Check API
3. Assess source credibility
4. Cross-reference multiple sources
5. Report verification confidence level
6. Explain verification process

#### Technical Implementation
- **Frontend**: Fact-check interface with source display
- **Backend**: Google Fact Check Tools API integration
- **API**: Real-time fact checking queries
- **Scoring**: Accuracy + process quality

#### Example Claims to Verify
1. "Marie Curie won three Nobel Prizes." (FALSE - won 2)
2. "Marie Curie coined the term 'radioactivity.'" (TRUE)
3. "Marie Curie was the first woman to win a Nobel Prize." (TRUE)
4. "Marie Curie died from radiation poisoning in 1945." (PARTLY FALSE - died 1934)

---

### MC-18: Digital Search
**Type**: Search Skills
**Complexity**: Medium
**Story Points**: 8 SP
**Status**: ✅ Complete

#### Description
Students develop effective keyword search strategies within digital documents.

#### Learning Objectives
- Develop search strategies
- Use Boolean operators
- Refine search queries
- Navigate search results

#### Gameplay
1. Search interface within reading environment
2. Student enters search queries
3. Results highlighted in text
4. Navigate through results
5. Boolean operators (AND, OR, NOT)
6. Track search effectiveness

#### Technical Implementation
- **Frontend**: Search UI with highlighting
- **Backend**: Full-text search indexing (Elasticsearch)
- **Features**: Boolean search, fuzzy matching, filters
- **Analytics**: Query effectiveness tracking

#### Search Challenges
- Find all mentions of "radium"
- Find "Nobel Prize" AND "1911"
- Find "research" NOT "university"
- Most efficient query to find specific fact

---

### MC-19: Multimedia Comprehension
**Type**: Multi-Modal Reading
**Complexity**: Medium
**Story Points**: 8 SP
**Status**: ✅ Complete

#### Description
Students integrate understanding across text, images, and video to build comprehensive comprehension.

#### Learning Objectives
- Integrate multiple media types
- Cross-reference information
- Develop media literacy
- Accessibility awareness

#### Gameplay
1. Display multimedia content (text + images + video)
2. Questions spanning multiple media types
3. Cross-reference between media
4. Assess media literacy
5. All content accessible (captions, alt text)

#### Technical Implementation
- **Frontend**: Multimedia player component
- **Backend**: Media asset management
- **Accessibility**: Captions, transcripts, alt text
- **Content**: Historical photos, documentary clips

#### Multimedia Elements
- Biography text
- Historical photographs
- Laboratory videos
- Audio recordings (if available)
- Interactive timelines
- Scientific diagrams

---

### MC-20: Collaborative Annotation
**Type**: Social Reading
**Complexity**: Medium
**Story Points**: 8 SP
**Status**: ✅ Complete

#### Description
Students add and share annotations on shared texts, engaging in collaborative reading.

#### Learning Objectives
- Engage in social reading
- Share insights with peers
- Evaluate peer contributions
- Build reading community

#### Gameplay
1. Highlight text to annotate
2. Add comments and questions
3. Reply to peer annotations
4. Vote on helpful annotations
5. Filter by annotation type
6. Export personal annotations

#### Technical Implementation
- **Frontend**: Annotation overlay UI (Hypothesis-style)
- **Backend**: Real-time annotation sync (WebSockets)
- **Database**: Annotation storage with threading
- **Moderation**: Teacher review capabilities

#### Annotation Types
- Question
- Comment
- Connection
- Clarification
- Vocabulary
- Insight

---

### MC-21: Information Curation
**Type**: Personal Library
**Complexity**: Medium
**Story Points**: 8 SP
**Status**: ✅ Complete

#### Description
Students collect, organize, and share relevant information in personal collections.

#### Learning Objectives
- Curate information effectively
- Organize knowledge
- Tag and categorize content
- Share curated collections

#### Gameplay
1. Bookmark/save important passages
2. Tag saved items
3. Create themed collections
4. Add personal notes
5. Share collections with peers
6. Export to external apps

#### Technical Implementation
- **Frontend**: Bookmark manager UI
- **Backend**: User collection storage
- **Features**: Tagging, search, folders, sharing
- **Export**: PDF, Markdown, Google Drive

#### Collection Examples
- "Marie Curie's Scientific Discoveries"
- "Women in Science"
- "Nobel Prize Winners"
- "Radioactivity Research"

---

### MC-22: Credibility Evaluation
**Type**: Source Criticism
**Complexity**: Medium
**Story Points**: 8 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4 (bias detection)

#### Description
Students assess source credibility and potential bias using systematic evaluation criteria.

#### Learning Objectives
- Evaluate source credibility
- Detect bias indicators
- Assess author credentials
- Consider publication context

#### Gameplay
1. Present source with metadata
2. Evaluate author credentials
3. Assess publication reputation
4. Detect bias indicators
5. Check publication date relevance
6. AI-assisted credibility scoring

#### Technical Implementation
- **Frontend**: Credibility checklist UI
- **Backend**: GPT-4 bias detection
- **AI Prompt**: "Identify potential bias indicators in this source"
- **Scoring**: Weighted credibility factors

#### Credibility Factors
- Author expertise
- Publication reputation
- Date/timeliness
- Citations/references
- Bias indicators
- Fact-checking status

---

### MC-23: Cross-Reference Validation
**Type**: Multi-Source Verification
**Complexity**: High
**Story Points**: 13 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students validate information by cross-referencing multiple sources and identifying consistencies/discrepancies.

#### Learning Objectives
- Cross-reference sources
- Validate claims
- Identify discrepancies
- Synthesize reliable information

#### Gameplay
1. Display claim with potential sources
2. Check claim against each source
3. Track consistency across sources
4. Identify discrepancies
5. AI-assisted source matching
6. Generate validation report

#### Technical Implementation
- **Frontend**: Cross-reference matrix UI
- **Backend**: GPT-4 claim validation
- **AI Prompt**: "Evaluate consistency of this claim across sources"
- **Visuals**: Consistency matrix with color coding

#### Validation Report Includes
- Sources checked
- Consistency rating
- Discrepancies found
- Credibility assessment
- Recommendation (accept/reject/investigate)

---

### MC-24: Digital Synthesis
**Type**: Research Summary
**Complexity**: Low
**Story Points**: 6 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students create structured summaries from digital sources with proper citation.

#### Learning Objectives
- Synthesize digital information
- Cite sources properly
- Avoid plagiarism
- Create structured summaries

#### Gameplay
1. Provide multiple digital sources
2. Student synthesizes key information
3. Create structured summary
4. Cite sources properly
5. AI evaluates synthesis quality
6. Plagiarism check

#### Technical Implementation
- **Frontend**: Summary editor with citation manager
- **Backend**: GPT-4 synthesis evaluation
- **AI Prompt**: "Evaluate synthesis quality and proper citation"
- **Plagiarism**: Text similarity check

#### Summary Structure
- Introduction
- Key points (3-5 bullets)
- Supporting details
- Conclusion
- References (formatted)

---

## MODULE 5: Reading Production
**Objective**: Create original content based on reading comprehension

### MC-25: Creative Writing
**Type**: Creative Response
**Complexity**: Very High
**Story Points**: 21 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students write creative responses based on reading material, demonstrating comprehension through original creation.

#### Learning Objectives
- Express understanding creatively
- Develop writing skills
- Apply reading comprehension
- Demonstrate creativity

#### Gameplay
1. Rich text editor interface
2. Writing prompts based on Marie Curie content
3. Word count targets (200-500 words)
4. AI feedback on creativity and coherence
5. Grammar and style suggestions
6. Save drafts and revisions

#### Technical Implementation
- **Frontend**: TipTap rich text editor
- **Backend**: GPT-4 writing evaluation
- **AI Prompt**: "Evaluate creative writing for creativity, coherence, and comprehension demonstration"
- **Features**: Auto-save, revision history, word count

#### Creative Prompts
- "Write a diary entry from Marie Curie's perspective"
- "Imagine a conversation between Marie and modern scientist"
- "What if Marie Curie had modern technology?"
- "Write a poem about scientific discovery"

---

### MC-26: Argumentative Writing
**Type**: Academic Writing
**Complexity**: Very High
**Story Points**: 21 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students construct evidence-based arguments supported by reading material.

#### Learning Objectives
- Construct logical arguments
- Support claims with evidence
- Consider counterarguments
- Develop academic writing skills

#### Gameplay
1. Argument structure template (CER - Claim, Evidence, Reasoning)
2. Evidence selection from reading passages
3. Counterargument section
4. AI evaluation of argument strength
5. Citation management
6. Optional peer review

#### Technical Implementation
- **Frontend**: Structured argument editor (guided template)
- **Backend**: GPT-4 argument analysis
- **AI Prompt**: "Evaluate argument structure, evidence quality, and reasoning strength"
- **Citations**: Automatic citation formatting

#### Argument Structure
1. **Claim**: Clear thesis statement
2. **Evidence**: 3-5 supporting points from text
3. **Reasoning**: Explanation of how evidence supports claim
4. **Counterargument**: Acknowledge opposing views
5. **Rebuttal**: Address counterarguments
6. **Conclusion**: Synthesize argument

#### Example Prompts
- "Argue whether Marie Curie's risks were justified"
- "Was Marie Curie's greatest contribution scientific or social?"
- "Should scientists prioritize safety or discovery?"

---

### MC-27: Reflective Journaling
**Type**: Personal Reflection
**Complexity**: Medium
**Story Points**: 8 SP
**Status**: ✅ Complete
**AI Required**: ✅ GPT-4

#### Description
Students write personal reflections connecting reading material to their own experiences and thoughts.

#### Learning Objectives
- Connect reading to personal experience
- Develop metacognitive skills
- Track learning growth
- Practice reflective thinking

#### Gameplay
1. Private journaling interface
2. Guided reflection prompts
3. Connection to personal experience
4. AI feedback on reflection depth
5. Growth tracking over time
6. Optional teacher sharing

#### Technical Implementation
- **Frontend**: Journal entry UI (private by default)
- **Backend**: GPT-4 reflection quality assessment
- **AI Prompt**: "Evaluate reflection depth and personal connection quality"
- **Privacy**: Student controls sharing permissions

#### Reflection Prompts
- "What from Marie Curie's life resonates with you?"
- "How has this reading changed your thinking?"
- "What challenges have you overcome, like Marie?"
- "What questions does this reading raise for you?"

#### Growth Tracking
- Reflection depth score over time
- Common themes in reflections
- Reading comprehension growth
- Personal connection strength

---

## BASE SERVICES
**Foundation systems supporting all mechanics**

### Service 1: Scoring & Rewards System
**Story Points**: 15 SP
**Status**: ✅ Complete
**Priority**: CRITICAL

#### Description
Centralized scoring engine that calculates points, awards badges, and tracks student progress across all mechanics.

#### Features
- **Points Calculation**: Base points per mechanic + bonuses
- **Bonus System**:
  - Speed bonus (completion time)
  - Accuracy bonus (first attempt correct)
  - Streak bonus (consecutive days)
  - Perfect completion bonus
- **XP & Levels**: Experience points system with level-up rewards
- **Badges**: 50+ achievement badges
- **Leaderboards**: Class, school, global rankings
- **Analytics**: Comprehensive performance tracking

#### Technical Implementation
- **Backend**: Scoring rule engine (configurable)
- **Database**: Score history, badge awards, leaderboard tables
- **Real-time**: Live leaderboard updates
- **Integration**: EPIC-004 (Progress Tracking) dependency

#### Scoring Formula
```
Total Score = Base Points × Accuracy Multiplier × Speed Bonus × Streak Bonus

Where:
- Base Points: Per mechanic (5-20 points)
- Accuracy Multiplier: 1.0 (perfect), 0.7 (partial), 0.3 (attempt)
- Speed Bonus: 1.0-1.5× (based on completion time vs. average)
- Streak Bonus: 1.0-2.0× (consecutive day multiplier)
```

---

### Service 2: AI Integration Layer
**Story Points**: 13 SP
**Status**: 🔄 TODO (Production API keys pending)
**Priority**: CRITICAL

#### Description
Centralized AI service integration providing intelligent validation, feedback, and adaptive difficulty across all mechanics.

#### Features
- **OpenAI GPT-4 Integration**:
  - Text analysis and validation
  - Natural language processing
  - Contextual feedback generation
  - Prompt template management

- **Google Fact Check API**:
  - Real-time fact verification
  - Source credibility assessment
  - Claim validation

- **Whisper API** (Future):
  - Audio transcription
  - Voice-based mechanics
  - Accessibility features

- **Infrastructure**:
  - Response caching (Redis, 24hr TTL)
  - Rate limiting and request queuing
  - Cost monitoring and alerts
  - Fallback to rule-based validation
  - Error handling and retries

#### Technical Implementation
- **Backend**: AI service abstraction layer
- **Caching**: Redis for API responses (reduce costs)
- **Monitoring**: Cost tracking, usage analytics
- **Fallbacks**: Rule-based validators when AI unavailable

#### Current Status
- Mock AI responses implemented for development
- Production API keys pending (DevOps team)
- Testing infrastructure ready
- Documentation complete

#### AI Prompt Templates (Examples)
```
Text Analysis:
"Evaluate this student's text analysis: [STUDENT_RESPONSE]
Original text: [TEXT]
Analysis prompt: [PROMPT]
Provide: 1) Accuracy score (0-100), 2) Specific feedback, 3) Model answer"

Argument Evaluation:
"Assess this argument for logical strength:
Claim: [CLAIM]
Evidence: [EVIDENCE]
Reasoning: [REASONING]
Provide: 1) Argument strength (1-5), 2) Fallacies identified, 3) Suggestions"
```

---

### Service 3: Performance Monitoring
**Story Points**: 9 SP
**Status**: 🔄 TODO (DataDog setup pending)
**Priority**: HIGH

#### Description
Comprehensive monitoring system tracking technical performance, user experience, and system health.

#### Metrics Tracked

**Technical Performance**:
- API response times (p50, p95, p99)
- AI service latency
- Database query performance
- Error rates and types
- Server resource utilization

**User Experience**:
- Frontend load times
- Mechanic completion times
- User session analytics
- Device/browser distribution
- Accessibility usage

**Business Metrics**:
- Daily/weekly active users
- Mechanic completion rates
- Engagement time
- Feature adoption rates
- Learning outcomes

#### Technical Implementation
- **Infrastructure**: DataDog APM integration
- **Dashboards**: Custom Grafana visualizations
- **Alerts**: Slack notifications for:
  - API response time > 1s
  - Error rate > 1%
  - AI service downtime
  - Server resource > 80%
- **Reporting**: Daily automated reports

#### Performance Budgets
- Page load: < 3s on 4G mobile
- API response: < 500ms (p95)
- AI response: < 2s (p95)
- Error rate: < 0.1%
- Uptime: > 99.5%

#### Current Status
- DataDog account setup pending (IT Ops)
- Basic server logs available
- Performance testing framework ready
- Dashboard designs complete

---

## AI Integration Requirements

### AI Service Usage by Mechanic

| Mechanic | AI Service | Usage Type | Priority |
|----------|-----------|------------|----------|
| MC-06 Text Analysis | GPT-4 | Analysis validation | HIGH |
| MC-07 Predict Outcomes | GPT-4 | Reasoning evaluation | HIGH |
| MC-08 Cause-Effect | GPT-4 | Causal logic validation | HIGH |
| MC-09 Contextualized Inferences | GPT-4 | Inference quality | HIGH |
| MC-10 Multiple Perspectives | GPT-4 | Perspective analysis | MEDIUM |
| MC-11 Evaluate Arguments | GPT-4 | Argument strength | HIGH |
| MC-12 Detect Fallacies | GPT-4 | Fallacy detection | MEDIUM |
| MC-13 Compare Sources | GPT-4 | Source comparison | HIGH |
| MC-14 Fact vs Opinion | GPT-4 + Google | Classification validation | HIGH |
| MC-15 Synthesize Information | GPT-4 | Synthesis evaluation | HIGH |
| MC-17 Information Verification | Google Fact Check | Fact checking | CRITICAL |
| MC-22 Credibility Evaluation | GPT-4 | Bias detection | MEDIUM |
| MC-23 Cross-Reference | GPT-4 | Claim validation | HIGH |
| MC-24 Digital Synthesis | GPT-4 | Synthesis quality | MEDIUM |
| MC-25 Creative Writing | GPT-4 | Writing evaluation | HIGH |
| MC-26 Argumentative Writing | GPT-4 | Argument analysis | HIGH |
| MC-27 Reflective Journaling | GPT-4 | Reflection depth | MEDIUM |

### AI Cost Estimates
- **GPT-4 Usage**: ~500-1000 requests/day (pilot phase)
- **Estimated Cost**: $15-30/day = $450-900/month
- **Budget Allocated**: $500/month
- **Scaling Plan**: Monitor usage, optimize prompts, implement caching

---

## Content Theme: Marie Curie

All 27 mechanics use consistent content themed around Marie Curie's life and work, providing:

- **Historical Context**: Late 19th/early 20th century science
- **Gender Barriers**: Women in STEM challenges
- **Scientific Discovery**: Radioactivity, radium, polonium
- **Personal Sacrifice**: Health risks, dedication
- **Recognition**: Nobel Prizes, academic achievements
- **Legacy**: Impact on science and society

### Content Quality
- Reading level: 6th-8th grade
- Vocabulary: Age-appropriate with scientific terms defined
- Accuracy: Historically verified facts
- Engagement: Compelling narrative with human elements
- Cultural sensitivity: Respectful representation

---

## Implementation Status

### Completed (27/30 Stories)
✅ All 27 mechanics implemented and tested
✅ Frontend: 31/31 components complete (100%)
✅ Backend: 18/20 endpoints complete (90%)
✅ Scoring & Rewards system operational
✅ Mock AI system functional for development
✅ Mobile optimization complete
✅ Accessibility audit passed (WCAG 2.1 AA)

### In Progress (3 Stories)
🔄 AI Integration Layer (US-003-29) - Awaiting production API keys
🔄 Performance Monitoring (US-003-30) - Awaiting DataDog setup

### Pending Work (55 SP)
- Real AI service integration (33 SP)
- Production monitoring setup (22 SP)
- Backend validators for 2 mechanics (20 SP already in 90% backend)
- Final end-to-end testing
- Documentation completion

---

## Technical Debt & Future Work

### Known Issues
- Some validators use regex instead of AI (fallback mode)
- Image optimization pending for faster mobile load
- Offline mode incomplete (PWA basics only)

### Future Enhancements
1. **Custom AI Models**: Train domain-specific models
2. **Voice Interactions**: Expand Whisper integration
3. **Real-time Multiplayer**: Collaborative challenge modes
4. **Content Expansion**: More historical figures
5. **Adaptive Difficulty**: ML-based personalization
6. **Teacher Authoring**: Custom mechanic creation tools

---

**Document Version**: 1.0
**Last Updated**: 2025-10-28
**Next Review**: Epic completion (Feb 19, 2025)
