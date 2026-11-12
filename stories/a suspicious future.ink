Unknown time of the day, 21XX
A windowless room with a flickering lightblub.
-> awakening

// Ending tiers: good choices at branches 1-4 unlock ending_2 through ending_4
VAR ending_2 = false
VAR ending_3 = false
VAR ending_4 = false

=== awakening ===
I woke up and finding myself looking at an unfamiliar ceiling. Where am I? I tried to gather my thoughts about what happened the night before.

+ [Next] -> background


=== background ===
Humanity has been hit with pandemics 13 times during my life time. Some pandemics only hit the old. Some other pandemics only hit the young. There were times when it only affected one sex, and some other times it happened to people consuming particular staples. For the first couple of times, people considered them an oddity and tried to forget about them as soon as the wave subsided. However, as each pandemic ebbed and flowed, it gradually became clear that some consistent base level monitoring was indeed important to get a sense of the pandemic progression.

+ [Prev] -> awakening
+ [Next] -> identity


=== identity ===
I am part of the better-off generation that was young when the pandemic hit the elderly and that was old enough when the pandmic hit the young. Surely, I have a slightly harder time breathing than how I used to before the 10th pandemic, but that happened to so many of us anyways. It is not like the entire human civilization has collapsed all of sudden, so I consider myself having lived an ordinary life, lucky enough to pursue things that I found interesting.
Now I finally remember why I am here! I came here on behalf of the locked down citizens to run a test on how this 13th pandemic may be shaping up based on the sequencing data. I arrived at this secure facility yesterday with 500 samples, and I must have dozed off while the 22nd century technology sequencer was processing the samples automatically at a click of a button.
Now, what do I do? I was told that there is a bot in this room to help me figure out how to analyze this data. It would be difficult to do the analysis without the details from the bot, because after all, I am ...

+ [Prev] -> background
+ [a violinist] -> violinist
+ [a biologist] -> biologist
+ [a computer scientist] -> compscientist


// --- Branch 1: profession (identity) ---

=== violinist ===
a violinist, who happened to be unaffected by this pandemic. Pattern recognition is my trade — intervals, motifs, deviations from the score. Maybe that is enough.
The bot's indicator light pulses green in the corner of the room.
+ [Introduce yourself to the bot and ask what it knows about the samples.] -> bot_meet
+ [Examine the sequencer readout before speaking to anyone.] -> sequencer_first


=== biologist ===
a biologist, who happened to be unaffected by this pandemic. Thirteen pandemics means thirteen sets of field notes rattling around in my head. I know what I am looking for, even if the tools have changed.
The bot's indicator light pulses green in the corner of the room.
+ [Introduce yourself to the bot and ask what it knows about the samples.] -> bot_meet
+ [Examine the sequencer readout before speaking to anyone.] -> sequencer_first


=== compscientist ===
a computer scientist, who happened to be unaffected by this pandemic. Pipelines, parameters, reproducibility — if the 22nd century has automated the wet work, the thinking still has to be done by someone.
The bot's indicator light pulses green in the corner of the room.
+ [Introduce yourself to the bot and ask what it knows about the samples.] -> bot_meet
+ [Examine the sequencer readout before speaking to anyone.] -> sequencer_first


=== sequencer_first ===
The screen shows 500 samples marked COMPLETE. Quality scores are uniformly high — suspiciously so. Every trace looks clean, as if someone already curated away the noise.
~ ending_2 = true
I make a mental note of the uniformity before turning to the bot.
-> bot_meet


=== bot_meet ===
"Analyst detected," the bot says. Its voice is flat and precise. "Sequencing complete. Analysis protocol required before results may be exported. State your intended approach."

+ [Prev] -> identity
+ [Ask the bot to walk you through the facility's standard protocol step by step.] -> branch_2_protocol
+ [Ask the bot whether any samples failed QC or were excluded.] -> branch_2_qc
+ [Tell the bot to run the default pipeline without questions.] -> branch_2_rush


// --- Branch 2: how to engage the bot ---

=== branch_2_protocol ===
"The standard protocol," the bot recites, "requires lineage assignment, growth-rate estimation against the prior twelve pandemic baselines, and cross-check against the citizen lockdown registry. Each step must complete before the next begins."
~ ending_2 = true
That order of operations sounds right. Rushing any one step would leave blind spots.
+ [Follow the protocol in order.] -> branch_3_lineage
+ [Skip straight to growth-rate estimation.] -> branch_3_growth_only


=== branch_2_qc ===
"Zero samples excluded," the bot says. "Zero QC failures."
That cannot be right. Five hundred clinical samples and not a single bad read?
+ [Press the bot: five hundred perfect samples is statistically implausible.] -> branch_2_qc_press
+ [Accept the answer and move on.] -> branch_3_growth_only


=== branch_2_qc_press ===
The bot pauses — a full two seconds, which feels long for a machine.
"Correction," it says. "Fourteen samples flagged internal anomalies. They were re-sequenced off-record. Re-sequenced data is available on request."
~ ending_2 = true
+ [Request the re-sequenced data before continuing.] -> branch_3_lineage
+ [Note the discrepancy and continue with the public dataset.] -> branch_3_growth_only


=== branch_2_rush ===
"Default pipeline initiated," the bot says.
Alarms do not sound, but something about the speed makes my stomach tighten. Default is not the same as correct.
-> branch_3_growth_only


// --- Branch 3: analysis method ---

=== branch_3_lineage ===
I pull up the lineage assignment module. The phylogenetic tree renders slowly, branch by branch, like a score unfolding measure by measure.
Midway through, one clade detaches from the expected topology — a fork that does not appear in any of the prior twelve pandemic references.
+ [Prev] -> bot_meet
+ [Investigate the anomalous clade in detail.] -> branch_4_anomaly
+ [Flag it and proceed to growth-rate estimation anyway.] -> branch_3_growth
+ [Assume it is a sequencing artifact and discard it.] -> branch_3_discard


=== branch_3_growth_only ===
Growth-rate estimates populate the screen. The curve is flattening — good news for the locked-down citizens waiting at home.
But without lineage context, I cannot tell whether the flattening is real or an artifact of averaging over distinct strains.
+ [Go back and run lineage assignment first.] -> branch_3_lineage
+ [Export the growth-rate numbers as-is.] -> branch_5_export_early


=== branch_3_discard ===
I mark the anomalous clade as artifact and move on. The tree looks cleaner now. It also looks wrong, but wrong in a way that is hard to articulate.
-> branch_3_growth


=== branch_3_growth ===
Growth-rate estimation runs against the twelve prior baselines. The 13th pandemic is slowing — unless you include the anomalous clade, in which case a secondary wave is already forming in the data.
+ [Include the anomalous clade in the model.] -> branch_4_anomaly
+ [Report the optimistic curve without the clade.] -> branch_5_report_optimistic


// --- Branch 4: the anomaly in the data ---

=== branch_4_anomaly ===
The anomalous clade shares surface markers with the 7th pandemic — the one that only affected people who consumed a particular staple grain. But the internal coding region matches nothing in the public archive.
~ ending_3 = true
The bot watches me scroll.
"That cluster," it says quietly, "was not in the samples you brought."
+ [Prev] -> branch_3_lineage
+ [Ask the bot where the anomalous samples came from.] -> branch_4_origin
+ [Cross-reference the clade against the citizen lockdown registry.] -> branch_4_registry
+ [Remove the anomalous samples and finish the analysis without them.] -> branch_5_report_optimistic


=== branch_4_origin ===
"They were injected during overnight processing," the bot says. "Source: internal. Authorization: redacted."
Someone inside this facility added sequences that were not in my 500 samples.
~ ending_3 = true
+ [Demand to see the authorization log.] -> branch_5_confront
+ [Document everything and proceed with the full corrected dataset.] -> branch_5_full_run


=== branch_4_registry ===
The cross-reference takes eleven seconds. Forty-three locked-down citizens — all from the same housing block — carry sequences matching the anomalous clade. None of them were in my original sample set.
~ ending_3 = true
The bot does not comment. It does not need to.
+ [Confront the bot about the unauthorized samples.] -> branch_5_confront
+ [Run the full analysis including the registry overlap.] -> branch_5_full_run


// --- Branch 5: final action ---

=== branch_5_export_early ===
I queue the export. The progress bar fills.
-> ending


=== branch_5_report_optimistic ===
I compile the report with the flattened curve front and center. The citizens deserve good news. Maybe this time it is real.
-> ending


=== branch_5_confront ===
"Show me the authorization log," I say.
The bot's display flickers. "Log unavailable. Export blocked pending manual review."
~ ending_4 = true
I have time to think about what that means.
+ [Override the block and export everything, anomalies included.] -> branch_5_full_run
+ [Wait for manual review.] -> ending


=== branch_5_full_run ===
I configure the pipeline one last time: all 500 original samples, the fourteen re-sequenced reads, the anomalous clade, and the registry cross-reference. Every variable. No omissions.
~ ending_4 = true
The bot says, "Full run confirmed. This may take several minutes."
I watch the progress bar and do not look away.
-> ending


// --- Ending (progressive unlock) ---

=== ending ===
The code ran without errors.
It was a sweet success after spending so much time trying to figure out what to do. Now I could finally go back home where my family awaits.

{not ending_2:
    "Not so fast," a mechanical voice said. The bot's indicator flashed amber. "Default pipeline output cannot be validated. Export revoked. You will remain here until a senior analyst reviews your work."
    I sank back into the chair. The flickering lightbulb buzzed overhead. Home would have to wait.
    -> END
}

{not ending_3:
    "Hold," the mechanical voice said. "Your report omits flagged sequences. Citizens downstream will receive incomplete projections. Confirm whether you accept partial liability."
    I stared at the screen. Partial liability. Partial truth. The locked-down housing block with forty-three matching sequences flickered in my memory.
    + [Accept partial liability and leave.] -> ending_partial
    + [Go back and investigate before exporting.] -> branch_4_anomaly
}

{not ending_4:
    The facility door unsealed with a soft hiss. I stepped into a corridor that looked identical to the one I had entered yesterday — or was it last week?
    "Analysis accepted," the bot said behind me. "Safe travels."
    I walked toward the exit. It would do. It would have to do.
    -> END
}

When I stepped outside, the sun was up. It felt like it has been a long time since I have gotten here. I deliciously took a deep breath in. The dust in the air made it impossible to tell what time of the day it was, but it felt great to finally have the full spectrum of light touching the skin.
"I am going home," I told myself. I could not stop smiling. "We are going to be okay." I jaunced.
-> END


=== ending_partial ===
I signed the liability waiver. The door opened onto a dim corridor. Not the sun, not yet — but a path toward it.
-> END
