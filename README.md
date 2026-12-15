<div align="center">

![Animated night scene: a light circles a small studio under the stars.](art/studio-motion.gif)

**Choose a path through my work**

[01　LANGUAGE](#01--language--context)　 ·　 [02　SYSTEMS](#02--models--delivery)　 ·　 [03　BUILDING](#03--software--people)

</div>

## 01 / Language & context

**When a sentence can mean more than one thing, what does a machine need to understand it?**

The [Nepali contextual ambiguity corpus](https://huggingface.co/datasets/Crypticluminary/nepali-contextual-ambiguity-swar-maya-v1) explores that question with 152 utterance groups and synthetic speech. It is AI-assisted and provisional; it is not a human-validated gold benchmark.

<details>
<summary>Open the research note</summary>

The same words can point to different meanings depending on context. The dataset is an experiment in reviewing those differences, not proof that a speech model understands them.

[Explore the dataset ↗](https://huggingface.co/datasets/Crypticluminary/nepali-contextual-ambiguity-swar-maya-v1)

</details>

## 02 / Models & delivery

**A model becomes more useful when another program can ask it a question.**

[Intent Service Lab](https://github.com/CrypticLuminary/intent-service-lab) is a small educational classifier served through an HTTP API. It has tests, a container definition, and a GitHub Actions workflow. The model is trained on toy phrases, so it is a demonstration—not a production classifier.

<details>
<summary>Open the engineering note</summary>

A request arrives at the API → the service checks its input → a simple Naive Bayes model chooses a label. Automated tests and a container smoke check run in GitHub Actions.

[Read the project and try it ↗](https://github.com/CrypticLuminary/intent-service-lab)

</details>

## 03 / Software & people

**Some projects start with a practical problem: how do a group of people organize something together?**

[Misty](https://github.com/CrypticLuminary/Misty) explores private shared media storage and asynchronous processing. It is pre-alpha, and its architecture is still evolving.

The [Guest House Management System](https://github.com/CrypticLuminary/Guest-House-Management-System) is a collaborative C++ and SQLite reservation project.

<details>
<summary>Open the project note</summary>

Misty is an ongoing system-design and implementation project. The guest-house project is earlier collaborative work. Both are useful ways to explore how software is structured around real users and data.

</details>

---

<div align="center">

Prajwal · Computer Engineering · Nepal  
[More experiments on Hugging Face ↗](https://huggingface.co/Crypticluminary)

</div>
