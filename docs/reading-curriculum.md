# Reading curriculum: Read Write Inc. (RWI) next steps

This is the source for the Reading subject. The photo of Aziah's school sheet is
[`reference/rwi-progression-chart.jpg`](reference/rwi-progression-chart.jpg).
Aziah is currently in **Group B** (circled on the sheet).

| # | School stage | Group | Next step (from the sheet) | App level id | Status |
|---|---|---|---|---|---|
| 1 | Start of Reception | A | Confidently read the first 16 speed sounds. | `read_a` | Built |
| 2 | | B | Confidently read the first 26 speed sounds and blend sounds into words orally, e.g. say b-i-g, big. | `read_b` | Built |
| 3 | | C | Read simple CVC words using Fred Talk, e.g. s-a-d, sad; p-o-t, pot. | `read_c` | Built |
| 4 | | Ditty | Read special friends sh, ch, th, qu, ng, nk, spot them in words and read the words using Fred Talk. | `read_ditty` | Built |
| 5 | | Red | Read words that contain 4-5 sounds using Fred Talk, e.g. s-t-o-p, stop; j-u-m-p, jump; s-t-a-m-p, stamp. | `read_red` | To do |
| 6 | End of Reception / Start of Year 1 | Green | Read familiar words containing 3-5 sounds speedily. | `read_green` | To do |
| 7 | | Purple | Confidently read the first Set 2 sounds: ay, ee, igh, ow, oo, oo. | `read_purple` | To do |
| 8 | | Pink | Confidently read all Set 2 sounds speedily and identify them in words before reading the word. Read 3-4 letter words speedily. | `read_pink` | To do |
| 9 | | Orange | Read real and nonsense words that contain Set 2 sounds. Read 4-5 letter words speedily. | `read_orange` | To do |
| 10 | End of Year 1 | Yellow | Read Set 3 sounds (ea, oi, a-e, i-e, o-e, u-e) speedily, and read real and nonsense words containing Set 3 sounds. | `read_yellow` | To do |
| 11 | | Blue | Read all Set 1, 2 and 3 speed sounds, and real and nonsense words containing Set 3 sounds. Read a passage at 70-80 words per minute, attempting intonation, to show comprehension. | `read_blue` | To do |
| 12 | | Grey | Read all Set 1, 2 and 3 speed sounds, and real and nonsense words containing Set 3 sounds. Read a passage at 80-90 words per minute with intonation to show some comprehension. | `read_grey` | To do |

## Notes for building the remaining levels

- **Set 1 speed sounds, in RWI teaching order:** m a s d t i n p g o c k u b f e l h sh r j v y w th z ch qu x ng nk.
  The first 16 are Group A and the first 26 are Group B.
- **Set 2:** ay ee igh ow (blow) oo (zoo) oo (look) ar or air ir ou oy.
- **Set 3** includes ea oi a-e i-e o-e u-e aw are ur er ow (cow) ai oa ew ire ear ure, among others.
- **Fred Talk:** say each sound separately, then blend them into the word (c-a-t → cat).
- **Special friends:** two or three letters that make one sound (sh, igh).
- **Nonsense ("alien") words** check real decoding, not memory, so the Orange and later levels should include them.
- Blue and Grey need a timed reading passage, which means a different screen type
  (passage + timer + words-per-minute), not the multiple-choice quiz.
- Level content lives in `lib/data/curriculum.dart`. Replace a `ComingSoonLevel` with a `QuizLevel` to build it.
