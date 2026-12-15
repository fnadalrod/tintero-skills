---
name: outlines-and-flowmaps
description: Use when the user asks Tintero for an outline, a concept map, a mind map or a diagram of causes and consequences from their notes, or asks for something "at a glance". Triggers on "outline this unit", "a concept map of this", "show me how this fits together", "diagram the causes", "outline this document".
---

# Outlines and flow maps

Example request: "A concept map of unit 5, so I can see how the parts connect."
The tool already says how many nodes read well. This skill decides the shape of the content and when a map is the wrong choice.

## 1. Flow map or written outline

- Flow map (`create_flow_map_with_nodes`): when relations carry the meaning (causes, consequences, influence, stages that feed each other), or the user says map, diagram or "at a glance".
- Written outline (`create_doc`, nested list): when the content is mostly a hierarchy of definitions or parts, when it needs more than about 25 nodes, or when the user will edit or print it.
- If unsure, make the map and add the outline as a second document only if the user asks. Do not make both by default.

`get_writing_guidelines` first; it wins over this skill. Read the whole source before drawing.

## 2. Build the hierarchy

1. Find one central idea, a short phrase that names the topic, not the title of the chapter.
2. Choose 3 to 6 branches by concept (causes, consequences, actors, definitions, stages), not by section of the text. If your branches match the headings of the source one to one, regroup.
3. Under each branch, children that are cases or parts of it. Three levels at most. If a child does not answer "is this an example or part of the parent?", move it.
4. Each node is one idea in a few words, 8 at most. Longer detail goes in the optional `text` of the node, not in the label.
5. Every fact comes from the notes. A date or a figure belongs in the node it supports ("Crash, 1929").

## 3. Node or connection

- A node is a thing: an event, an actor, a concept, a process.
- A connection is the relation between two things, and carries a label with a verb: "causes", "forces", "leads to", "replaces", "is part of", "opposes". Never leave the label empty on a causal arrow, and never use "then" for everything.
- Connect only when there is a real relation. Hierarchy alone (parent to child) can use "includes" or be left unlabelled; cross links between branches are the valuable ones, add them when the notes support them.
- Each arrow reads as a sentence: node, label, node. If it does not, the label is wrong.

Bad: a node "Photosynthesis uses light, water and CO2 to make glucose and oxygen in the chloroplast" and arrows with no label.
Good: "Light" drives "Water splitting", "Water splitting" releases "Oxygen", "ATP" fuels "Calvin cycle", "Calvin cycle" produces "Glucose".

## 4. Report

Link the source document through `linkedDocument` when the map comes from one. In the chat: the name of the map, its central idea and how many branches it has. Say honestly if you cut something because of the node cap.
