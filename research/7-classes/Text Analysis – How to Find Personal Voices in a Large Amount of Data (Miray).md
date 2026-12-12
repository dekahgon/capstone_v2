This session introduces two of the fundamental text analysis techniques in digital humanities: named entity recognition and topic modeling. During the first part of the session, we will work together to define the tools and their use cases. Then, we’ll discuss the ethical questions around text analysis using the examples found before class. Lastly, we’ll experiment with named entity recognition models to understand the limitations of commercial models and get an introduction to fine-tuning for a specific project.

---
## Reading notes
- **Definition of NER:** a technique to identify and classify specific entities from unstructured data and turn it into structured information so that we can draw insights and machines can understand.
	- **Steps**
		1) Clean data: remove irrelevant text, normalize data and annotate representatives, check if we need to use multilingual programs.
		2) Tokenization: text is broken down into manageable units (words or phrases)
		3) Entity Identification: scan the tokens to determine the entities (an entity can be made of one or more tokens)
			1) Choose the right model (fine-tune it, transfer learning, create a dictionary for this particular context with necessary more niche terms)
		4) Entity Classification: separate the entities into pre-defined categories
		5) Contextual Analysis: using context to make sure step 2 was ok
		6) Post-processing: resolving ambiguities, merging multi-word entities, and validating the detected entities with external knowledge
	- Approaches: Rule-Based Approaches, 
	- Techniques: BIO Tagging, BILOU Tagging, Inside-outside-beginning (IOB) Tagging, Conditional Random Fields (CRFs), Conditional Random Fields (CRFs)
	- **Use cases**
		1) Make search engines more accurate by extracting the important information
		2) Improve content recommendation systems
		3) Allow chatbots to recognize and categorize user queries effectively
		4) Social media monitoring (like track mentions of their brand)
		5) Speed up research and improve patient management
		6) Process legal documents
		7) Extract relevant information from reports, articles, and news
	- **Main challenges**
		- Ambiguity (words that can have multiple meanings)
		- Context dependent (words gain meaning from their context, but that requires a more complex analysis)
		- Multilingual considerations
			- ==How would this look for something like Spanglish

**The concrete steps of applying NER to a dataset**
- *"The additional value of NER and EL is twofold: Entity annotated data enables easier reusability of the data on the one hand, and an improved searchability in the data on the other"*
- **NER outputs:** (like the marks that form part of an entity and which entity category) are exported as JSON files
- **ENTITY LINKING:** connect the named entities to external knowledge base to help  uniquely identify and disambiguate the entity, and even to draw from additional information
	- **Knowledge graphs:** We represent the contextual knowledge in networks where each node is a real world entity and then we can see how they are connected.
		- **Challenges;** Its hard to figure out and make the appropriate classification when the entity isn't in the knowledge graph, there can also be many aliases (or words like the musician, or she instead of saying her name)
			- ==And then you can go into all the things of like, well what is on wikipedia and stuff
		- **The process:** prior probability of a term, surface form matching. Then the raking happens with the dot product of the vector representations of the mention and the candidates. There are new neural network applications.
		- **The results**: then you just add all of that into the JSON file with the BIO tags
- Applying NER and EL together
	- Starting with NER:
		- The first questionsto ask before using a NER system are: What kind of data do I have and what kind of named entities do I want to tag in my data? (consider language, domain and source, the tone of the writing, what are the entity types that we want to tag and link)
			- Choose from the available models the one that we like the most (and always pay attention at how they are working, and if the data they were trained on is similar to the data that you have to gauge how much you will have to train it and test it)
	- **Using large language models for annotation:** give a task, specific instructions and models
		- You can also connect it to the EL: The technique to enhance a model’s knowledge is called retrieval augmented generation, and they can also come in after at the stage of entity disambiguation
	- **Evaluation:**
		- compute precision, recall, and their harmonic mean, the F1-score
		- count true positives, false positives, and false negatives when comparing the model predictionsto the gold-standard annotation
		- These different measurements don't take into account other types of error like taking the wrong class and/or the wrong boundaries

- TOPIC MODELING: powerful unsupervised Machine Learning technique that allows us to analyze large volumes of text data by automatically discovering latent themes or topics within a collection of documents. **A method of computational linguistics that attempts to find words that frequently appear together within a text and then group them into clusters.**
	- extract **hidden semantic structures** from text data that might be otherwise difficult or time-consuming to identify manually.
	- Handle's unstructured data, scalable, helps with insights, document organization and content recommendation
	- 1) Start by doing a part of speech analysis (POS-tagging) to check the importance of each word in the sentence; 2) NER tagging; 3) Dependency parsing, check how the ideas of one word connect to the other
	- Creating biagrams using Gensim’s Phrases, so that words like New York are actually taken as one thing, and finally you attach each word to a number and count how many times it shows up: (word_id, word_count)
	- **There are three methods:** LSI provides a mathematical decomposition, HDP offers a flexible number of topics, and LDA gives a probabilistic distribution of topics

- Topic Modeling Martha Ballard’s Diary
	- The fundamental challenge: introduces more stories than can be easily recovered and absorbed
	- Text mining and the outputs are lists of words that are used in a similar context 
	- With some tinkering, MALLET generated a list of thirty topics comprised of twenty words each, which I then labeled with a descriptive title. Below is a quick sample of what the program “thinks” are some of the topics in the diary:
	- **This is a context with very little data**, and everything works just so perfectly, the matching of the words, the groups of words and Martha's life 
	- **used in conjuction:** When used in conjunction with traditional close reading of the diary and other forms of text mining (for instance, charting Ballard's social network), topic modeling offers a new and valuable way of interpreting the source material.

---
## Study Guide

1. What are Named Entity Recognition (NER) and Topic Modeling, and how do they help humanists analyze historical texts beyond simple keyword searches? 
	    These are two types of analysis (algorithms) that go hand in had with extracting the key information of a text. NER allows you to break the text down and identify the key characters, organizations and locations at play and topic modeling allows you to go through the text and group words that are used in a similar manner.

2. Why do commercial or off-the-shelf NER models often fail when applied to humanities text, and what does fine-tuning a model involve?
	    I suppose that will have something to do with the language used in historical documents being out of used, so the models are not trained to understand certain things that might be relevant. Like they might miss a certain organization, or think that the name of a person is the name of a place because it sounds very old. There can also be issues with recognizing the letters in the old document. Fine tuning is the process of retailoring these programs

3. Sayah outlines a specific processing order for preparing text (e.g., tokenization, lemmatization, stop-word removal). Why is this sequence necessary before generating a topic model? Identify the conscious, subjective decisions the author makes during data preparation.
		Noise Reduction: By removing stopwords, lemmatizing, and creating bigrams, we’ve reduced noise and increased the semantic value of our tokens
		Lemmatization: reducing like dance-ing, dance-d.... into dance
		Here we loose the content, and honestly some of the structure, in the way that you are removing things like "said", well maybe old timey newspapers didn't use said that much
    
4. Considering the integration of spaCy and Gensim, which specific combination of text analysis techniques do you find most useful for your research interests, and why?
    
5. What ethical risks arise when treating human lives, historical archives, and marginalized communities as "data," and how can researchers practice ethical text analysis? Which Data Feminism principles created by Klein and D'Ignazio apply in text analysis?
		The part of data feminism that I read was on considering context, so I'm thinking something like a topic analysis on tweets of black young ppl would highlight themes of violence, when they are actually just quoting a rap song.
