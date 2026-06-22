
#Requires AutoHotkey v2.0
#SingleInstance Force

!1::Send "Project Setup Complete /{Enter 2}PM{Enter}AD{Enter}WCS{Enter 2}/"

!2::Send "Project Setup Complete / {Enter 2}PM{Enter}IC{Enter 2}/"

!3::PasteBlock("
(
Resources reserved, Part 1:
    • Design X/date w/ X Designer
    • Setup X/date w/ X WebDev
)")

!4::PasteBlock("
(
Resources reserved, Part 1:
    • Design X/date w/ X Designer
    • Setup X/date w/ X WebDev
    • Content CMT X Date
    • Content CMS X Date
    `t• X pgs | X mgts
)")

!5::PasteBlock("
(
Resources reserved, Part 1:
    • Design X/date w/ X Designer
    • Content CMT X Date
    • Content CMS X Date
    `t• X pgs | X mgts
)")

!6::PasteBlock("
(
Resources reserved, Part 2:
    • DHP Design X/date w/ X Designer
    • Custom Banners/Additional Design X date w/ X Designer
    • Rec Redesign/Mobile Redesign X date w/ X Designer
    • Launch/Rec Launch/Mobile Launch X date w/ X Designer
)")

!7::PasteBlock("
(
Initial block of training reserved for X date w/ X Trainer
    • Notes from PM (or ""No notes from PM"")
    • If MP add trainer to Slack channel
)")

!8::PasteBlock("
(
Reveal/System Config (1 of X) has been reserved for X date w/ X Trainer
    • Notes from PM (or add ""No notes from PM"")
    • If MP add trainer to Slack channel
)")

!9::PasteBlock("
(
@salesrep - Congrats on your sale. Please fill out the Web Central & Evolve Main Site Handoff Form ASAP to prevent any further delay in getting a PM assigned to this project. Thank you.
)")

!0::PasteBlock("
(
 @salesrep - Congrats on your sale. Please confirm that you have taken the necessary next steps to implement _____ for the customer since the project space created from this opportunity will be deleted. Let us know if you have any questions. Thank you :)
)")

PasteBlock(text) {
    saved := ClipboardAll()
    A_Clipboard := text
    ClipWait 1
    Send "^v"
    Sleep 100
    A_Clipboard := saved
}
