# AI — Revision Notes

Original Tech Stack revision notes for IT learners. Practise with fake data only — never paste company data, passwords, tickets with personal details, or secrets into an AI tool.

## Concepts in detail
- **AI vs ML vs Generative AI:** AI is the broad field. Machine learning learns patterns from data. Generative AI creates new text, images, code or audio from a prompt.
- **LLM (Large Language Model):** A model trained on large amounts of text that predicts likely next words/tokens. It sounds fluent, but fluency is not truth — always verify facts, commands and citations.
- **Token:** The small piece of text a model reads/writes (part of a word, a word, or punctuation). Context limits and cost are usually measured in tokens.
- **Context window:** How much text the model can consider at once — your prompt, attached files, chat history and its answer. Bigger window does not mean perfect memory.
- **Prompt:** Your instruction. Good prompt = role + task + context + format + limits. Example: "Act as a Windows support engineer. Explain Event ID 4740 in 5 bullet points for a beginner. No commands that change settings."
- **Embedding:** A numeric representation of meaning. Similar meanings sit close together, so search can find related documents even when exact words differ.
- **RAG (Retrieval-Augmented Generation):** Search trusted documents first, then give the relevant pieces to the model to answer from. RAG grounds answers in your data and allows citations; it does not fix wrong or over-shared source documents.
- **Fine-tuning vs RAG vs prompting:** Prompting changes instructions. RAG changes what data the model can read at answer time. Fine-tuning changes model behaviour with training examples. For most IT knowledge-base work, try prompting + RAG before fine-tuning.
- **Chatbot vs Copilot vs Agent:** Chatbot answers. Copilot assists a person inside an app (draft, summarise, explain). Agent can plan steps and use tools/actions — so an agent needs identity, least-privilege permissions, human approval for risky actions, and audit logs.
- **Hallucination:** A confident but wrong answer — invented command flags, fake links, wrong dates. Defence: ask for sources, verify in official docs, test commands in a lab with read-only/preview first.
- **Multimodal:** Model can work with more than text — images, audio, files. Still verify what it "saw"; small text in screenshots is often misread.

## How AI helps IT support (safe examples)
- Summarise a long ticket thread, draft a user reply, turn notes into a checklist.
- Explain an error message and suggest read-only checks first.
- Draft a PowerShell script — then you review it, test with `-WhatIf`/preview where supported, exclude admin/service/break-glass accounts, and get approval before any change.
- Build study notes, interview questions and lab practise from your own articles.
- Classify tickets (password reset, access request, incident) for a human to confirm.

## Checks / habits
```text
1. Is this data allowed in this AI tool? (public / internal / confidential)
2. Remove names, passwords, keys, customer/company data before prompting.
3. Ask: "Show steps, assumptions, and what to verify."
4. Verify commands in official documentation before running.
5. Test in lab, read-only first, keep an audit note of what AI suggested vs what you approved.
```

## Troubleshooting AI answers
1. **Wrong command/flag:** Check official docs (Microsoft Learn for Windows/Entra/Intune). Do not run it to "see what happens" on production.
2. **Answer ignores your document:** RAG source may be missing, outdated, or permission-trimmed. Check the source file, its date and who can access it.
3. **Copilot shows data a user should not see:** Usually oversharing — the file was already accessible to that user. Fix permissions/labels; AI exposed the problem, it did not create the access.
4. **Agent did too much:** Reduce its permissions, require approval before write/delete/send actions, add logging and a kill switch.
5. **Inconsistent answers:** Lower randomness/temperature if available, give a fixed format and examples, and evaluate with the same test questions each time.

## Interview points
- Explain LLM, token, embedding, RAG and fine-tuning in one line each, with an IT example.
- Chatbot vs Copilot vs Agent — and why agents need identity + approval + audit.
- How you verify an AI-generated script before running it.
- Hallucination example and your defence.
- What data you would never put into a public AI tool, and why.

## Lab practise
Fake data only: build a small RAG-style Q&A from your own blog notes; compare answers with and without source documents; write 10 test questions and score accuracy; practise prompt injection defence on a sample document (see Cybersecurity with AI notes).

## Common mistakes
- Pasting secrets/company data into public tools; trusting fluent answers; giving an agent Global Administrator; no evaluation test set; treating AI summary as the original record; copying commands without checking syntax.

Blog: https://techstack-it.blogspot.com/
Scripts: https://github.com/tech-stack29/tech-stack-scripts
