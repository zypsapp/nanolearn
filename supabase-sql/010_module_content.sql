-- Module text for the courses, built by tools/coursekit.py from the outlines in nanolearn-drafts.
-- Production lines and fact notes are left out. Run after 009. Safe to run again.
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 1, $nl$Start with Gemini: your first chat and its limits$nl$, 10, $nl$<p class="lesson-goal">You open Gemini, send your first request, and can say in one sentence why every reply needs a check.</p>
<div class="nl-hook"><p>Meenakshi has forty minutes before the school-reopening rush and a list scribbled on the back of a receipt. Her nephew keeps telling her to ask Gemini. But what do you even type? And can you trust what comes back?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll have your first chat with Gemini, and you'll know the one habit that keeps it from embarrassing you.</strong></p>
<h3 class="lesson-h">What Gemini is, and what it isn't</h3>
<p>Gemini is Google's AI helper. AI stands for artificial intelligence, and all you need to know today is that it's software that can read what you type and write back. You ask, the way you'd text a colleague, and it answers in a few seconds.</p>
<p>It doesn't hand you a list of websites the way a Google search does. It writes the answer itself. That's what makes it useful, and it's also why you have to watch it. Google's own help page says Gemini can make mistakes. It can sound very sure of something that's plain wrong.</p>
<p>So here's how we'll work in every module of this course. You type, Gemini writes, you check. Names, numbers, dates and anything you're about to send to another person: those are yours to confirm.</p>
<p>On money: there's a free plan. Google lists it at $0 a month with a Google account. The paid plans on the same page are $4.99, $19.99, and from $99.99 a month, all in US dollars. Prices change, so look at the page yourself before you pay for anything. For this course, free is enough.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Gemini replies to your question in a confident, neat paragraph. What do you do?</p>
<ul><li>A. Use it straight away. It sounds sure.</li><li>B. Check the names, numbers and dates first.</li><li>C. Ask a search engine instead.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Check the names, numbers and dates first.</p><p>Yes. Gemini can sound certain and still be wrong, so the check is yours.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Open your browser and go to gemini.google.com. You can start without signing in.</li><li>Find the box at the bottom of the page. Whatever you type there is called a prompt.</li><li>Type: "I run a small stationery shop. List five tasks I should finish before the lunch rush, in order."</li><li>Tap Submit and read the reply.</li><li>Want something different? Type a follow-up in the same chat, like "Make it four tasks, and put the bank visit first."</li></ul>
<p>Signing in comes later, when you want to save chats or upload a file.</p>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Every reply is a first draft.</strong></p><p>It's quick and often right, and you're the one who decides what goes out.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Meenakshi's morning list.</strong> Meenakshi runs a stationery shop near two schools. She typed the prompt from the steps above. Gemini gave her five tasks, including "pack online orders". She doesn't sell online. She crossed it out, kept the other four, and wrote "check cash float" in its place.</p>
<details><summary>Tarun's word problem</summary><p>Tarun is in his second year of B.Com and his loan chapter kept saying "interest rate". He typed: "Explain the word 'interest rate' in plain words. Use one simple example." The answer matched his textbook, so he copied it into his notes and then rewrote it in his own words for the exam.</p></details>
<details><summary>Joseph's afternoon</summary><p>Joseph is a plumber in Kochi with three jobs after lunch. He typed: "I have three jobs this afternoon. Make a plan for the next two hours, as a list with times." Gemini put the Kaloor job first. Joseph knew that client is never home before four, so he moved it to the end and left.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Sending Gemini's reply without reading it properly.</strong></p><p>Read it once as if you were the customer, and fix anything that isn't true for your business.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Take three minutes. Ask Gemini for five tasks you do before lunch, using your own work in the first sentence.</p>
<p>Copy this and change the first part: "I work as a ______. List five tasks I should finish before lunch, in order."</p>
<p>Cross out anything that doesn't fit your real day. You're done when you've written down how many tasks you kept and one thing you changed.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>What should you do with a Gemini reply before you act on it?</p>
<ul><li>A. Nothing, if it's from the free plan.</li><li>B. Check names, numbers, dates and anything you'll send.</li><li>C. Ask the same question twice.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Check names, numbers, dates and anything you'll send.</p><p>Gemini can make mistakes, and the person who sends the message is you.</p></details>
<p class="nl-next">Next: why "write a sign for my shop" gets you a useless sign, and the four things to add so it doesn't.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 2, $nl$Write a prompt that gets useful work$nl$, 12, $nl$<p class="lesson-goal">You can write a prompt with four parts and fix a weak one by editing it.</p>
<div class="nl-hook"><p>Meenakshi typed "Write a sign for my shop." Gemini gave her a cheerful sign, with a phone number that isn't hers and opening hours she's never kept. What went wrong? It wasn't Gemini's fault, exactly.</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll write a prompt that gets you a usable answer on the first or second try.</strong></p>
<h3 class="lesson-h">The four parts of a good prompt</h3>
<p>Gemini only knows what you tell it. Ask for "a sign" and it has to guess everything else, so it makes things up to fill the gaps. A good prompt fills those gaps for it, and there are four of them.</p>
<p>First, who you are. "I run a small stationery shop in Mysuru." Second, what you want. "Write a sign for the door." Third, the facts it must use. "We're closed on Sunday for stock count and open again on Monday at 9 am." And fourth, the shape of the answer. "Two lines, friendly, under 30 words."</p>
<p>You won't always need all four. A quick question might need one. Anything you'll send to a customer or print needs all four, because that's where a guess costs you.</p>
<p>When a reply comes back wrong, don't start a new chat. Fix the prompt you already wrote. Change one thing at a time, and you'll see exactly what helped.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Which part tells Gemini to keep it "under 30 words, as a list"?</p>
<ul><li>A. Who you are</li><li>B. The facts</li><li>C. The shape</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> C. The shape</p><p>Yes. Length, list or table, and tone all belong in the shape.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Type "Write a sign for my shop" and submit it. Notice how much Gemini had to guess.</li><li>Click Edit text beside your prompt.</li><li>Replace it with: "I run a stationery shop. Write a two-line door sign that says we are closed Sunday for stock count and open Monday at 9 am. Friendly, under 30 words."</li><li>Click Update. Gemini writes the reply again from your new prompt.</li><li>Read it. If one thing is off, edit again and change only that.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Who, what, facts, shape.</strong></p><p>If you leave a gap, Gemini fills it with a guess.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Meenakshi's door sign.</strong> Her first try, "Write a sign for my shop", gave a sign with a stranger's phone number. She clicked Edit text, typed the four-part version and clicked Update. This time the day and time were right. She still checked the opening time against her staff timetable before printing, because her helper Lata starts at 9:30 on Mondays.</p>
<details><summary>Ravi's cycle shop reply</summary><p>A customer messaged Ravi asking if his cycle was ready. Ravi typed: "I run a bike repair shop. Reply to a customer who asks if their bike is ready. It will be ready Friday after 2 pm. Friendly, three lines." He checked Friday against his job book, changed "ready" to "ready for collection", and sent it.</p></details>
<details><summary>Ms Lalremruati's trip reminder</summary><p>She teaches Class 5 maths and had a trip coming up. She typed: "I teach Class 5 maths. Write a reminder for parents about our trip. Trip on 14 March. Bring a packed lunch. Leave school at 8:15 am. Give three bullet points, friendly tone." She checked the date against the school calendar and sent it home in the diaries.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Starting a brand-new chat every time the answer is wrong.</strong></p><p>Click Edit text, change one part of your prompt and click Update, so you can see what made the difference.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Think of a lazy request you'd normally type, like "write a reply" or "make a list". Rewrite it with all four parts.</p>
<p>Copy and fill in: "I am a ______ (who). Write ______ (what). Use these facts: ______. Make it ______ (shape: length, list or paragraph, tone)."</p>
<p>You're done when you've written down what came back and one sentence on what you changed.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Which part of a prompt tells Gemini what shape the answer should have?</p>
<ul><li>A. The output format, or shape</li><li>B. The context</li><li>C. The task</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. The output format, or shape</p><p>The shape is where you ask for a list, a table, a two-line sign or a word limit.</p></details>
<p class="nl-next">Next: your messiest notes, turned into a message you'd be happy to sign.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 3, $nl$Draft and polish messages$nl$, 10, $nl$<p class="lesson-goal">You turn rough notes into a clear message, adjust its tone, and check it against the facts.</p>
<div class="nl-hook"><p>"order late sorry new date thurs maybe fri refund if they want." That's what Meenakshi's notes say. The customer is waiting for a proper reply. How do you get from this to something polite without promising a date you can't keep?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll turn messy notes into a message you'd be happy to sign.</strong></p>
<h3 class="lesson-h">Notes in, draft out, facts checked</h3>
<p>Most work messages start as scribbles. You know what you want to say, you don't have the time to make it sound right. That's a perfect job for Gemini.</p>
<p>Give it three things: your rough notes, who's going to read the message, and how long it should be. "Turn these notes into a polite email to a customer. Keep it under 120 words." Paste your notes underneath.</p>
<p>Then steer it with short follow-ups. "Shorter." "More formal." "Friendlier." Each one changes the same draft, so you keep the parts you liked.</p>
<p>Before you send, read the draft next to your notes. Gemini loves to be helpful, and sometimes that means it promises things. A delivery date you haven't confirmed. A discount you never offered. If a date isn't fixed, tell it to write "we will confirm by Thursday evening" instead.</p>
<p>And one more habit. Don't paste other people's private details into the prompt. Write "[customer name]" and put the real name in yourself after you copy the draft.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Your draft says "Your order will arrive on Thursday." You haven't confirmed Thursday. What now?</p>
<ul><li>A. Send it. Thursday is likely.</li><li>B. Ask Gemini to write "we will confirm by Thursday evening" instead.</li><li>C. Delete the whole draft.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Ask Gemini to write "we will confirm by Thursday evening" instead.</p><p>Yes. Only promise what you've actually confirmed.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Type: "Turn these notes into a polite email to a customer. Keep it under 120 words. Do not promise a date. Write 'we will confirm by Thursday evening' instead."</li><li>On the next line paste your notes, for example: "order late, sorry, new date Thurs maybe Fri, refund if they want."</li><li>Submit and read the draft.</li><li>Type a follow-up such as "friendlier and shorter".</li><li>Compare the draft with your notes, line by line, before you copy it.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Gemini drafts. You promise.</strong></p><p>Nothing goes out that you haven't checked against your own notes.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Meenakshi's late order.</strong> She gave Gemini her notes and asked for a polite email under 120 words, with no promised date. The first draft read like a bank letter, so she typed "friendlier and shorter". Then she checked the refund line against her shop's refund rule, changed one sentence and sent it.</p>
<details><summary>Thomas's football club</summary><p>Thomas runs Saturday football for children in Goa. His notes said: "training moved to Saturday 10 am, bring boots, no training if rain." He asked for a friendly message to parents under 80 words. The first draft rambled, so he typed "shorter". He checked the time against the club calendar and posted it in the parents' WhatsApp group.</p></details>
<details><summary>Anjali at the dental clinic</summary><p>The doctor was unwell and Thursday's appointments had to move. Anjali typed: "Write a polite email to a patient. Say our doctor is unwell. Do not name the doctor. Offer Friday or Monday. Under 100 words." She checked the days against the clinic diary and sent it. The doctor's name never went into the prompt.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Letting the draft promise something you never agreed to.</strong></p><p>Read it against your notes and remove any date, discount or refund you haven't confirmed.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes. Write rough notes for one message you need to send this week, the messier the better.</p>
<p>Copy: "Turn these notes into a polite message to [who]. Keep it under [number] words. Do not promise anything that isn't in my notes." Paste your notes underneath.</p>
<p>Then give two follow-ups, like "shorter" or "more formal". You're done when you've picked the best version and ticked every fact against your notes.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Why check a drafted message against your facts before you send it?</p>
<ul><li>A. Gemini can add things that aren't true or promise things you didn't agree to.</li><li>B. Gemini always gets the tone wrong.</li><li>C. It's only needed for long messages.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. Gemini can add things that aren't true or promise things you didn't agree to.</p><p>You're responsible for what you send, whoever wrote the first draft.</p></details>
<p class="nl-next">Next: a 20-page file, and how to get the five things that matter out of it without reading every page.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 4, $nl$Summarise files you already have$nl$, 12, $nl$<p class="lesson-goal">You upload a file, ask for a summary or table that uses only that file, and spot-check the result.</p>
<div class="nl-hook"><p>Meenakshi's new supplier has sent a 14-page price list. She needs three numbers from it before tomorrow's order. Could Gemini read it for her? Yes. Should she trust every number it gives back?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll pull the useful parts out of a long file. You'll also catch the number Gemini got wrong.</strong></p>
<h3 class="lesson-h">One file, one clear request</h3>
<p>You've got files that are too long to read twice: price lists, meeting minutes, a supplier's terms. Gemini can read one you upload and pull out what matters. You'll need to be signed in to upload anything.</p>
<p>Start your prompt with five words: "Using only the attached file." That keeps Gemini to your document instead of mixing in what it thinks it knows. Then ask for a short shape. Five bullet points. Or a table with the columns you need, like item, price and minimum order.</p>
<p>There are limits. You can attach up to 10 files in one prompt, depending on availability. Most files can be up to 100 MB each, and a video up to 2 GB. A normal PDF is nowhere near that.</p>
<p>Then do what a cook does before serving: taste one spoon. Pick three numbers or statements from the reply and find each one in the original file. If you can't find it, don't use it.</p>
<p>And look through the file before you upload it. Bank details, ID numbers and other people's private information stay out. Module 6 shows you the privacy settings.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Gemini gives you a table of 20 prices from your supplier's PDF. What's the sensible next step?</p>
<ul><li>A. Copy all 20 into your order.</li><li>B. Check three of them against the PDF.</li><li>C. Ask Gemini if it's sure.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Check three of them against the PDF.</p><p>Yes. A quick spot-check catches most mistakes in a minute.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Sign in at gemini.google.com.</li><li>Click Add files and choose your file. Follow the steps on your screen.</li><li>Type: "Using only the attached file, make a table with item name, unit price and minimum order. If a value is missing, write 'not listed'."</li><li>Submit and read the table.</li><li>Open your original file and find three of the numbers. Mark each one right or wrong.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Taste three spoons before you serve.</strong></p><p>Check three numbers from every summary against the original.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Meenakshi's supplier list.</strong> She uploaded the PDF and used the prompt from the steps above. The table came back with two rows marked "not listed". She checked three rows against the PDF and found one price was wrong: Gemini had read ₹48 as ₹84. She fixed it in her own sheet before placing the order.</p>
<details><summary>Kabir's reading notes</summary><p>Kabir is a college student with a 20-page public article as a PDF. He typed: "Using only the attached file, give me five bullet points on the main ideas." He checked three points against the article's pages. One wasn't in the article at all. He deleted it and kept the other four.</p></details>
<details><summary>Leela at the library</summary><p>Leela works at a public library and had the summer reading schedule as a file. She asked for a table of event, date and time, and got eight rows. One time was wrong when she checked. She fixed that row and printed the table for the front desk.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Uploading a file without looking at what's in it.</strong></p><p>Open it first and leave out anything with bank details, ID numbers or other people's private information.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Choose one short file with no private data: a public article, or a document you wrote yourself.</p>
<p>Copy: "Using only the attached file, give me five bullet points on the main points. Then make a table of the key dates or numbers."</p>
<p>You're done when you've checked three items against the file and written down how many were right.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>What should you do after Gemini summarises a file for you?</p>
<ul><li>A. Spot-check some numbers and statements against the original before you use them.</li><li>B. Delete the original file.</li><li>C. Ask for a longer summary.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. Spot-check some numbers and statements against the original before you use them.</p><p>Gemini can misread a file, so you confirm a few items yourself before relying on any of it.</p></details>
<p class="nl-next">Next: a document you can edit, print and pin on the wall, built in one go.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 5, $nl$Build a working document in Canvas$nl$, 12, $nl$<p class="lesson-goal">You start a Canvas document, edit it yourself, and download it as a common file type.</p>
<div class="nl-hook"><p>Every Monday, Meenakshi draws the same stock table by hand on a sheet of paper. It takes her twenty minutes and the lines are never straight. What if she could build it once, fix it herself, and print a clean copy every week?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll build a one-page document in Gemini, change it yourself, and download it to print or share.</strong></p>
<h3 class="lesson-h">A page instead of a chat</h3>
<p>So far everything you've done has been a chat: you ask, Gemini answers, and the answer scrolls away. Canvas is different. It's a working space inside Gemini where you build a document, slides, a small app or code, and it stays put while you change it. You'll need to be signed in.</p>
<p>Describe the document the way you'd brief a helper. What it is, what sections it needs, and what goes in the table. "Create a one-page weekly stock check. Include a table with item, count, reorder level and order-by date." Your reorder level is the count that tells you it's time to buy more.</p>
<p>Then you can change it two ways. Type into it yourself, like any document. Or highlight a part and ask Gemini to rewrite only that bit, shorter or friendlier.</p>
<p>When it's ready, ask for a file. Say which kind: a .docx opens in Word, a .pdf looks the same on every screen and prints cleanly.</p>
<p>One note for younger learners: if you're under 18, you can't create items from a document in Canvas.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You need to print the stock sheet for the shop wall. Which file type should you ask for?</p>
<ul><li>A. .pdf</li><li>B. .csv</li><li>C. No file, a screenshot is fine.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. .pdf</p><p>Yes. A .pdf prints the same on any printer.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Sign in at gemini.google.com.</li><li>Below the box, click Add files, then choose Canvas.</li><li>Type: "Create a one-page weekly stock check. Include a table with item, count, reorder level and order-by date."</li><li>Click into the table and correct one item name yourself.</li><li>Highlight one sentence and ask Gemini to make it shorter.</li><li>Type: "Give me this as a .pdf."</li><li>Open the file and check every date.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Canvas builds the page. You sign it off.</strong></p><p>Read every row and date before it goes on the wall.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Meenakshi's stock sheet.</strong> She asked Canvas for a weekly stock check with item, Monday count, reorder level and order-by date. Gemini wrote "A4 notebooks" where she sells "long notebooks", so she fixed that row by hand. She asked for a short opening checklist under the table, then a .pdf, and taped it to the shelf.</p>
<details><summary>Hussain's café rota</summary><p>Hussain runs a small café in Hyderabad with three staff. He typed: "Create a one-page weekly rota for three staff. Include a table with name, day, start time and end time." Salim is off on Fridays, so Hussain changed that shift himself. He asked for a .docx, checked each shift against what he'd agreed with his staff, and printed it.</p></details>
<details><summary>Mehak's book club</summary><p>Mehak runs a monthly book club. She asked for a one-page plan of the next four meetings with date, book and host. She corrected one title by hand, checked every date against the library room booking, and sent the .pdf to the group.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Printing the document without reading the table.</strong></p><p>Canvas is a draft space, so check every row and date yourself first.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Open Canvas and build a one-page plan for the work you need to finish before lunch.</p>
<p>Copy: "Create a one-page plan for my morning. Include a table with task, time and done."</p>
<p>Change one section yourself, then ask for a .pdf or .docx. You're done when you've opened the file and checked one date or number.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>What must you do before you can use Canvas?</p>
<ul><li>A. Sign in to Gemini.</li><li>B. Buy a paid plan.</li><li>C. Upload a file first.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. Sign in to Gemini.</p><p>Canvas only works when you're signed in to Gemini Apps.</p></details>
<p class="nl-next">Last module: the two-minute check that keeps you safe, and the things you should never type into Gemini.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 6, $nl$Check, protect and finish$nl$, 10, $nl$<p class="lesson-goal">You follow a short checking routine, know the privacy settings, and know what never goes into a prompt.</p>
<div class="nl-hook"><p>Arif wants to send a payment reminder. He's pasted the customer's full phone number and bank details into Gemini to make it "accurate". Meenakshi has spotted it. Is that a problem? Who else might read that chat?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll have a five-step routine for every Gemini task, and you'll know exactly what to keep out of it.</strong></p>
<h3 class="lesson-h">A routine you can keep</h3>
<p>You've learnt the main tools. Let's turn them into a habit, five steps you can run in your head.</p>
<p>One, write your goal in a line. Two, ask Gemini with a four-part prompt. Three, check names, numbers, dates and promises. Four, edit it yourself until it sounds like you. Five, send or save only what you've checked.</p>
<p>The check matters because Gemini can be wrong in two ways. It can be out of date. And it can make up an answer that isn't true, which people call hallucinating. Think of a student who didn't study but writes a confident answer anyway. Your check is the last step every time.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Gemini quotes a rule that changed last year. What happened?</p>
<ul><li>A. Gemini was out of date.</li><li>B. Gemini was hacked.</li><li>C. You typed the prompt wrong.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. Gemini was out of date.</p><p>Yes. Gemini can give old information, which is why step three is a check.</p></details>
<h3 class="lesson-h">Your privacy settings</h3>
<p>Now the privacy side. Gemini has a History setting. When it's on, your chats are saved there. You can turn it off, and you can manage or delete your history whenever you like. If you leave it alone, history deletes itself after 18 months, and you can change that period in Settings.</p>
<p>Some chats are read by human reviewers: real people at Google. So passwords, bank details, ID numbers and other people's private information never go into a prompt. Use a placeholder like "[customer name]" and fill in the real detail yourself afterwards.</p>
<p>If you have a personal Google account, you can also start a Temporary chat. It won't show in your Activity or your recent chats. That's handy for a one-off question, but it's still not a place for bank details.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>If you wouldn't write it on a postcard, don't type it into Gemini.</strong></p><p>Use a placeholder and fill in the real details yourself.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Meenakshi's payment reminder.</strong> She stopped Arif and deleted the phone number and bank details from his prompt. He typed instead: "Draft a payment reminder for [customer name], amount [amount], due [date]." He filled in the real details after copying the draft. Meenakshi added "remove private details" to the top of her routine.</p>
<details><summary>Gurpreet's driving school</summary><p>Gurpreet had to move a learner's Tuesday lesson. He typed: "Draft a short message to [student name] asking to move Tuesday's lesson. Offer two new times. Friendly, under 50 words." He checked both times against his diary, added the name himself and sent it.</p></details>
<details><summary>Rosamma's routine card</summary><p>Rosamma is a school secretary. She wrote the five steps on an index card, then added her own rule: no student names in prompts. She also added her own check: every date against the school calendar. The card lives beside her keyboard.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Thinking a Temporary chat makes it safe to paste private details.</strong></p><p>It keeps the chat out of your history, but private details still stay out of every prompt.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes. Write your own five-step routine for your work. Add one checking step that fits your job and one privacy rule you'll follow.</p>
<p>If you'd like Gemini's help, copy: "I work as a ______. Help me write a five-step routine for checking AI drafts before I send them. Keep each step under ten words."</p>
<p>You're done when the routine is on a card or a note you'll see every morning.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Which of these should you never paste into a Gemini prompt?</p>
<ul><li>A. The name of your shop</li><li>B. A customer's bank details</li><li>C. The word "friendly"</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. A customer's bank details</p><p>Some chats are read by human reviewers, so passwords, bank details, ID numbers and other people's private information stay out.</p></details>
<p class="nl-next">That's the course. Try your routine on one real task every day this week, and see how much of your morning you get back.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 1, $nl$What ChatGPT is, and what it is not$nl$, 10, $nl$<p class="lesson-goal">You can describe ChatGPT in plain words and say why its answers must be checked.</p>
<div class="nl-hook"><p>Meera has baked her first eggless chocolate cakes for sale. Her daughter says ChatGPT can write the Instagram post in ten seconds. Meera's worry is a different one: what if it writes the wrong price?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll know what ChatGPT is good at and where it goes wrong. You'll also learn a three-question test for when to check.</strong></p>
<h3 class="lesson-h">A fast helper who has never seen your shop</h3>
<p>ChatGPT is a chat tool made by a company called OpenAI. You type a message, it types back. People use it to draft messages, shorten long text, plan a week, explain an idea in plain words, or make a sentence sound more polite.</p>
<p>It's very good with words. What it doesn't have is knowledge of your life. It doesn't know your customers, your prices or your bank balance. It also doesn't look every fact up before it answers. It writes the reply that best fits your message, and that reply can sound completely sure and still be wrong.</p>
<p>I find it helps to think of ChatGPT as a quick, clever assistant who has never once visited your shop. Happy to write, sort and suggest. Not the one who decides what's true.</p>
<p>So before you rely on an answer, ask yourself three questions. Could I lose money? Could I lose a customer? Could I get into trouble? If any answer is yes, check it first. Module 6 shows you how.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>ChatGPT's answer is beautifully written. Does that mean the facts are right?</p>
<ul><li>A. Yes, good writing means it checked.</li><li>B. No, it can write smoothly and still be wrong.</li><li>C. Only if you're on a paid plan.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, it can write smoothly and still be wrong.</p><p>Yes. Smooth writing and correct facts are two different things.</p></details>
<h3 class="lesson-h">The three-question test</h3>
<p>Let's try the test on two jobs. A cheerful caption for your cake photo: lose money? No. Lose a customer? Unlikely. Trouble? No. Read it once and post it.</p>
<p>The last date to file your tax return: lose money? Possibly. Trouble? Quite possibly. That one you check on the official website before you write it in your diary.</p>
<p>Most of what you'll use ChatGPT for is the first kind. It's the second kind you need to watch.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>ChatGPT writes. You decide what's true.</strong></p><p>Money, customers or trouble on the line? Check before you use it.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Meera's cake post.</strong> She typed: "Write a short, friendly post about my new eggless chocolate cake. Keep it under 60 words." ChatGPT gave her three drafts. She picked the second, put in the price herself because only she knows it, added "delivery in Kothrud and Karve Nagar", and then posted it.</p>
<details><summary>Biju's cycle stall</summary><p>Biju repairs bicycles at a roadside stall in Thrissur. He typed: "Write a short, polite text. Tell a customer their bicycle is ready for pickup. Keep it under 25 words." The message didn't mention his hours, because ChatGPT didn't know them. He added "open till 8 pm" and sent it.</p></details>
<details><summary>Lakshmi's science class</summary><p>Lakshmi teaches science to ten-year-olds. She typed: "Explain photosynthesis in five simple sentences. My students are ten years old." She checked the sentences against the textbook. Sentence three was confusing, so she typed "Make sentence three simpler" and used the rest in class.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Trusting an answer because it sounds confident.</strong></p><p>Run the three-question test, and check anything that touches money, customers or rules.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes, no ChatGPT needed yet. Write down three tasks from your work or home you'd like help with. Then write one task you would not hand to ChatGPT, and why.</p>
<p>You're done when you have your list of three and your one "not for ChatGPT" task. Keep it: you'll use it in Module 6.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>True or false: ChatGPT writes smoothly, so its facts are always correct.</p>
<ul><li>A. True</li><li>B. False</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. False</p><p>Smooth writing can still carry wrong facts. Check anything important before you use it.</p></details>
<p class="nl-next">Next: your very first chat, and a kind of chat that doesn't stay in your history.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 2, $nl$Start your first chat$nl$, 10, $nl$<p class="lesson-goal">You open a new chat, send a first message, and know when to use a normal chat or a Temporary Chat.</p>
<div class="nl-hook"><p>Ananya runs a tailoring shop and wants to ask ChatGPT a silly-sounding question about washing silk. She doesn't want it sitting in her chat list next to her work. Is there a way to ask once and leave no trace in her history?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll send your first message, and you'll know which kind of chat to use for what.</strong></p>
<h3 class="lesson-h">Chats, history and Temporary Chat</h3>
<p>Every conversation with ChatGPT is called a chat, and the chats you start are kept in your history, a list you can go back to. They stay there until you delete them. When you want a fresh start, choose New chat. Giving a chat a clear name makes it easy to find later.</p>
<p>There's a second kind called Temporary Chat. It stays out of your history unless you save it, and it doesn't create or change anything ChatGPT remembers about you. Before your first message in one, you choose Personalized or Unpersonalized. One thing to know: OpenAI may still keep a copy for up to 30 days, for safety.</p>
<p>So here's my simple rule. Work you'll come back to goes in a normal chat. A one-time question you don't want in your list goes in a Temporary Chat.</p>
<p>About plans: OpenAI lists plans called Free, Go, Plus, Pro and Business. Prices change, so check the pricing page before you buy anything. Free is enough for this course.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You're writing next month's price list and will keep working on it all week. Which chat?</p>
<ul><li>A. A normal chat</li><li>B. A Temporary Chat</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. A normal chat</p><p>Yes. A normal chat stays in your history so you can come back to it.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Open ChatGPT in your browser or the app and sign in. If you don't have an account yet, make one first.</li><li>Choose New chat.</li><li>Type: "Say hello, and tell me in one sentence what you can help me with." Send it and read the reply.</li><li>Ask one follow-up about what it said. That loop, send, read, ask again, is the one you'll use all course.</li><li>Now start a Temporary Chat, ask the same thing, and look at your history. The temporary one isn't there.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Keep it? Normal chat. One-off? Temporary Chat.</strong></p><p>And temporary still means OpenAI may keep a copy for up to 30 days.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Ananya's tailoring shop.</strong> She typed: "I run a tailoring shop. List five things you can help me with this week. One line each." Customer messages looked useful. That chat had nothing private, so she deleted it later. For her silk question she opened a Temporary Chat, and it never showed in her history.</p>
<details><summary>Ruth's tea stain</summary><p>Ruth is a retired teacher in Shillong with a tea stain on a white cotton shirt. In a Temporary Chat she typed: "How do I remove a tea stain from a white cotton shirt? Give me five steps." She tried step one on a small corner first. It worked, and the chat didn't stay in her history.</p></details>
<details><summary>Farid's juice cart</summary><p>Farid sells fresh juice from a cart near a bus stop. He typed: "Give me five short, fun names for a mango juice drink. I sell it from a cart." He liked "Mango Morning", named the chat "Juice cart names", and found it again in his history a week later when he got the board painted.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Putting work you'll need again into a Temporary Chat.</strong></p><p>It won't be in your history next week, so use a normal chat and give it a clear name.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes. Start a new chat and send: "Say hello, and tell me in one sentence what you can help me with."</p>
<p>Then start a Temporary Chat and ask the same question. Look at your history.</p>
<p>You're done when you've written one sentence saying how the two chats differ.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>What happens to a Temporary Chat that you don't save?</p>
<ul><li>A. It stays in your history forever.</li><li>B. It stays out of your history and doesn't create or change memories, though OpenAI may keep a copy for up to 30 days.</li><li>C. It's deleted the moment you close it, with no copy anywhere.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. It stays out of your history and doesn't create or change memories, though OpenAI may keep a copy for up to 30 days.</p><p>That's what OpenAI's help page says about Temporary Chat, including the 30-day safety copy.</p></details>
<p class="nl-next">Next: why "write a reply" gets you a reply nobody could use, and the three things that fix it.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 3, $nl$Write a request that gets useful results$nl$, 15, $nl$<p class="lesson-goal">You can write a request with a clear task, enough background and a named format.</p>
<div class="nl-hook"><p>Sunita runs a home tiffin service with about 40 customers a day. This morning one of them wrote: "Dal was cold." She typed "write a reply" into ChatGPT and got something that could have come from a bank. What was missing?</p></div>
<p class="nl-promise"><strong>In fifteen minutes you'll turn a vague request into one that gets you a message you can send.</strong></p>
<h3 class="lesson-h">Task, context, format</h3>
<p>Most weak answers come from weak requests. The message you type is your request (you'll also hear people call it a prompt). If it says only "write a reply", ChatGPT has to guess everything, and a guess gives you something general.</p>
<p>A useful request has three parts. The task: what you want done. The context: who it's for, what happened, what matters. And the format: how long, what tone, what layout. Tone is how it feels to read: warm, formal, cheerful.</p>
<p>You can add a role if you like, such as "You are a friendly customer care writer for a small restaurant." It helps a little. Task, context and format do most of the work.</p>
<p>Here's Sunita's clear version: "Write a reply to a customer who says the dal was cold when it arrived. We run a home tiffin service. We want to say sorry without blaming the delivery rider. Keep it under 70 words. Make it warm and direct. End with an offer of a replacement meal."</p>
<p>That tells ChatGPT the situation, the tone, the length and the next step. If one detail comes back wrong, don't start again. Fix it in your next message.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>"Keep it under 70 words, warm and direct." Which part is that?</p>
<ul><li>A. Task</li><li>B. Context</li><li>C. Format</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> C. Format</p><p>Yes. Length and tone are format.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Send a vague request: "Write a post about my sale." Look at how general it is.</li><li>Now send: "Write an Instagram post for my bookshop's Saturday sale. Children's books are 20 percent off, from 10 am to 2 pm. Keep it under 50 words. Make it cheerful. End with a line inviting people to visit."</li><li>Compare the two replies.</li><li>Check the discount and the times against what you actually planned.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Task, context, format.</strong></p><p>A vague request gets a general answer. Tell it what, who for, and how.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Sunita's cold dal.</strong> She typed: "Write a WhatsApp reply to a customer. Their dal was cold on arrival. We run a home tiffin service. Apologise once. Do not blame the delivery partner. Offer a free meal on their next order. Sign off as Sunita. Keep it under 70 words, and warm." The reply was good, but her real rule is a free sabzi, not a whole meal. She changed that line and sent it.</p>
<details><summary>Imran's bookshop sale</summary><p>His first message, "Write a post about my sale", gave a post that could fit any shop in the country. His second named the shop, the Saturday, children's books at 20 percent off and 10 am to 2 pm. He checked the discount and times with his partner, then posted it.</p></details>
<details><summary>Deepa's maths class</summary><p>Deepa tutors children at home and had to move a class. She typed: "You are a friendly maths tutor. Write a short message to parents. Class moves from Tuesday to Thursday, 5 pm. Keep it under 50 words." She checked the day and time, added each child's name by hand, and sent it to the parents.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Typing a one-line request and blaming ChatGPT for the bland answer.</strong></p><p>Add who it's for, what happened and how long it should be, and ask again.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Take this vague request: "Help me with my social media." Rewrite it for a real situation from your work or home.</p>
<p>Copy and fill in: "Write ______ (task) for ______ (who it's for). Here's what happened: ______. Keep it ______ (length), ______ (tone)."</p>
<p>Send it. You're done when you've written down one thing you'd change in the answer.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Name the three parts of a clear request.</p>
<ul><li>A. Task, context, format</li><li>B. Greeting, question, thank-you</li><li>C. Role, price, date</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. Task, context, format</p><p>The task says what to do, the context says who it's for and what matters, and the format sets length, tone and layout.</p></details>
<p class="nl-next">Next: the first answer is rarely the last. Five follow-up messages that fix almost anything.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 4, $nl$Improve an answer with follow-up messages$nl$, 10, $nl$<p class="lesson-goal">You use follow-up messages to shorten, change or check an answer.</p>
<div class="nl-hook"><p>Priya asked for a four-week yoga plan for beginners. ChatGPT gave her two pages, full of poses that need blocks and straps she doesn't own. Should she start again from scratch?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll have five follow-up messages that turn a so-so answer into one you can use.</strong></p>
<h3 class="lesson-h">Five follow-ups to keep handy</h3>
<p>The first answer is rarely the one you use. What makes the difference is your next message in the same chat, the follow-up.</p>
<p>Here are five I use all the time:</p>
<ul><li>"Make this shorter, under 80 words."</li><li>"Make it warmer", or "Make it more formal."</li><li>"Give me three different versions."</li><li>"List the assumptions you made."</li><li>"What is missing that you would need to know to do this better?"</li></ul>
<p>The last two are the clever ones. An assumption is something ChatGPT guessed and then treated as true. Ask for them, and you'll see where it filled in a price, a place or a customer detail you never gave it. Then you correct it.</p>
<p>Stay in the same chat while you're working on one task. ChatGPT can use your earlier messages in that chat to understand what you mean. When the topic changes completely, start a new chat, so old guesses don't creep into new work.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You want to see what ChatGPT guessed without being told. Which follow-up?</p>
<ul><li>A. "Make it warmer."</li><li>B. "List the assumptions you made."</li><li>C. "Give me three versions."</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. "List the assumptions you made."</p><p>Yes. It shows you the guesses, so you can correct them.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Type: "I need a four-week class plan for beginners."</li><li>Follow up: "Remove any pose that needs equipment."</li><li>Follow up: "Cut each week to three lines."</li><li>Follow up: "What did you assume about class length?"</li><li>Correct anything it got wrong in one more message.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Don't start over. Follow up.</strong></p><p>And when the topic changes, start a fresh chat.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Priya's yoga plan.</strong> After her first request she sent "Remove any pose that needs equipment", then "Cut each week to three lines", then "What did you assume about class length?" ChatGPT said it had assumed 60-minute classes. Hers are 45. She replied "My classes are 45 minutes. Update the plan," and the final version fitted on one page.</p>
<details><summary>Arjun's lavender candle</summary><p>Arjun sells handmade candles online. He asked for "a product description for a lavender candle, warm and simple" and got a long paragraph. He followed up with "Make it shorter, under 40 words", then "Give me three different versions." He picked the second, changed "soy" to "beeswax" because that's what he uses, and put it on his shop page.</p></details>
<details><summary>Samuel's two jobs</summary><p>Samuel wrote a birthday message for his aunt in one chat. Then he needed a letter to his landlord about a leaking kitchen tap. He started a new chat, so the birthday cheer wouldn't leak in. He typed: "Write a short, polite letter to my landlord. The kitchen tap has leaked for two weeks. I want it fixed by Friday." He added his name and flat number by hand and sent it.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Accepting the first draft because asking again feels rude.</strong></p><p>You're the editor: ask for shorter, warmer or different until it's right.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes. Take any answer you've had so far in this course and send three follow-ups: one to make it shorter, one to change the tone, and "List the assumptions you made."</p>
<p>You're done when you've noted which follow-up helped most.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>An answer is too long to use. What's the best next message?</p>
<ul><li>A. Start a new chat and ask again.</li><li>B. Ask for a shorter version with a word limit.</li><li>C. Copy it and cut it yourself in another app.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Ask for a shorter version with a word limit.</p><p>A follow-up such as "Cut this to 80 words and keep the three key points" fixes it in the same chat.</p></details>
<p class="nl-next">Next: how to stop typing "I run a bakery in Pune" every single time, without telling ChatGPT anything you'll regret.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 5, $nl$Save time with Memory and custom instructions, safely$nl$, 12, $nl$<p class="lesson-goal">You can explain Memory and custom instructions, review or switch them off, and name what must never go into a chat.</p>
<div class="nl-hook"><p>Divya is tired of telling ChatGPT "I run a small beauty salon" every time. She's about to save that line, and then she starts typing a regular customer's phone number after it, "so it knows her". Should she?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll set ChatGPT up to know the basics about you, and you'll know exactly what to keep out.</strong></p>
<h3 class="lesson-h">Memory and custom instructions</h3>
<p>ChatGPT can remember some details you share, so you don't have to repeat them. That's called Memory. You can switch it off any time: go to Settings, then Personalization, then Memory. To see what it has saved, open Manage Memory, or ask it, "What do you remember about me?"</p>
<p>One thing surprises people. Deleting a chat doesn't erase the memories that came from it. If you want a memory gone, delete the memory itself.</p>
<p>Custom instructions are different. They're a few lines you write once, telling ChatGPT about you and how you like your answers. For example: "I run a small bakery in Pune. I write in simple English. Keep replies short." New chats use them. Older chats keep the instructions they started with.</p>
<p>Both save you time. Both also mean something you typed is kept and reused, so be choosy about what goes in.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You deleted an old chat. Is the memory ChatGPT made from it gone too?</p>
<ul><li>A. Yes, deleting the chat deletes it.</li><li>B. No, you have to delete the memory itself.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, you have to delete the memory itself.</p><p>Yes. Memories stay until you delete them in Manage Memory.</p></details>
<h3 class="lesson-h">What never goes in</h3>
<p>Now the most important rule in this course. Some things never go into a chat, into Memory or into custom instructions.</p>
<p>That means bank account and card numbers, passwords and the one-time codes you get by SMS. It also means ID numbers such as Aadhaar and PAN, and your customers' personal details.</p>
<p>Describe your work in general terms instead. "I run a bakery that sells cakes online" is perfect. "My account number is..." never.</p>
<p>Before you save anything, ask yourself one question: would I be fine seeing this on a screen in a room full of people? If not, leave it out.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Describe your work, not your secrets.</strong></p><p>Nothing private goes into a chat, Memory or custom instructions.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Divya's salon.</strong> She saved "I run a small beauty salon. I write in simple English." She'd started adding a customer's phone number and stopped. She replaced it with "Keep replies short and friendly", which was what she really wanted, and saved that instead.</p>
<details><summary>Rohan's late invoice</summary><p>Rohan is a freelance designer who makes logos and posts for small food businesses. His custom instructions say: "I design logos and social media posts for small food businesses. My clients want simple, friendly replies. Keep my drafts under 100 words." When a client was 20 days late paying, he typed: "A client has not paid an invoice that is 20 days late. Draft a polite reminder." No bank details, no invoice number. He filled in the amount and date himself.</p></details>
<details><summary>Sarojini's saree shop</summary><p>Sarojini sells cotton sarees in Madurai. She opened Manage Memory and asked, "What do you remember about me?" There was an old note about her son's school she didn't want kept. She deleted it, kept the one about cotton sarees, and checked the list once more.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Thinking deleting a chat cleans up everything.</strong></p><p>Memories stay until you delete them in Manage Memory, so check that list now and then.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Write three lines for your own custom instructions, about your work or home, in general terms only.</p>
<p>Then hold each line up to the rule: would it be fine on a shared screen? Rewrite any line that isn't.</p>
<p>You're done when all three lines pass. Save them in ChatGPT only if you want to.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Should you put a customer's bank account number into custom instructions?</p>
<ul><li>A. Yes, if it saves time.</li><li>B. No, never.</li><li>C. Only in a Temporary Chat.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, never.</p><p>Bank details, account numbers, passwords and customers' personal details never go into a chat, Memory or custom instructions.</p></details>
<p class="nl-next">Last module: ChatGPT gives you a tax date. How do you know it's the right one?</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 6, $nl$Check the answer before you use it$nl$, 12, $nl$<p class="lesson-goal">You can decide when an answer needs checking and check a fact against an official or original source.</p>
<div class="nl-hook"><p>Kavita asked ChatGPT for the last date to file her tax return. It gave her a date, quickly and confidently. She was about to forward it to her accountant. What should she do first?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll know which answers need checking, and how to check one in under two minutes.</strong></p>
<h3 class="lesson-h">Low risk and high risk</h3>
<p>You've learnt to ask well, to improve answers and to keep private things out. This last habit is the one that protects you most.</p>
<p>Sort every answer into one of two piles. Low risk: caption ideas for a photo, a rewritten paragraph, questions for a meeting. Read it once and use it.</p>
<p>High risk: prices, legal rules, tax rates, deadlines, medical or safety advice, and anything said about a named person or company. Those you check before you act.</p>
<p>To check, go to where the fact comes from. Government rules: the official government website. A product's price or feature: that company's own help or pricing page. Treat ChatGPT's answer as a starting point.</p>
<p>If it gives you a link, open it and make sure the page really says that. Links can be wrong and pages change.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Which of these needs checking before you use it?</p>
<ul><li>A. Five caption ideas for your cake photo</li><li>B. The GST rate on your product</li><li>C. A friendlier version of your thank-you note</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. The GST rate on your product</p><p>Yes. Tax rates are high risk, so you check them on the official source.</p></details>
<h3 class="lesson-h">When the source disagrees</h3>
<p>Sometimes the official page says something different from ChatGPT. When that happens, the source wins, every time. Then tell the chat the correct information, so the rest of its answers use the right fact.</p>
<p>And remember who's signing. A message to a customer goes out under your name. So does an invoice, and so does a tax filing. ChatGPT helped you write it. You're the one responsible for it.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>When the source and ChatGPT disagree, the source wins.</strong></p><p>Then tell ChatGPT the right fact so it stops repeating the wrong one.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Kavita's tax date.</strong> Kavita runs a stationery shop in Nagpur. A missed deadline could cost her money, so she didn't forward ChatGPT's date. She found the date on the official government website and wrote it in her calendar. Then she told ChatGPT the official date, so the rest of the chat used it.</p>
<details><summary>Anil's cordless drill</summary><p>Anil runs a hardware store and asked what a cordless drill costs online. ChatGPT gave him a price. He opened the store's own pricing page and it was different. He used the store's figure and never repeated the chat's number to a customer.</p></details>
<details><summary>Neha's lunch service</summary><p>Neha cooks rice dishes every morning for office workers. She asked how long cooked rice can stay in the fridge. Food safety is high risk, so she checked her country's official food safety website. It said something different. She trusted the page, told ChatGPT the official advice, and updated the notes on her kitchen wall.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Treating a link from ChatGPT as proof.</strong></p><p>Open it and make sure the page says what ChatGPT claimed, because links can be wrong.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Go back to the "not for ChatGPT" task you wrote in Module 1, or pick one high-risk fact from an answer you've had.</p>
<p>Find it on an official or original source. You're done when you've written down the source's name, its web address and the date you checked it.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>ChatGPT gives you a tax deadline. What do you do before you act on it?</p>
<ul><li>A. Ask ChatGPT if it's sure.</li><li>B. Check it on an official source, such as the government website.</li><li>C. Use it, since tax dates rarely change.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Check it on an official source, such as the government website.</p><p>Deadlines are high risk. The official source decides, not the chat.</p></details>
<p class="nl-next">That's the course. Use ChatGPT for one real task each day this week, and run the three-question test every time.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 1, $nl$What connecting really gives Claude$nl$, 10, $nl$<p class="lesson-goal">You can explain what a connector reaches and how approvals work, and you check both before you connect.</p>
<div class="nl-hook"><p>Nasreen's cursor is on "Connect Gmail". She wants Claude to find one supplier's price change. Then she glances at her inbox: orders, complaints, her accountant's payslips, a bank statement. If she clicks, which of those can Claude read?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll know exactly what you hand over when you connect an app. You'll also have three checks to do before you click.</strong></p>
<h3 class="lesson-h">A visitor badge, not a copy</h3>
<p>A connector doesn't copy your data into Claude. It signs Claude in to your account, a bit like a visitor badge that opens every door your account can open. Claude's help pages say it reaches only the Google account you connected, and follows the permissions that account already has.</p>
<p>So the useful question isn't "Can Claude read my email?" It's "What's in this account, and should Claude see all of it?"</p>
<p>A business inbox might hold customer messages, supplier bills and bank details. A shared Drive folder might hold staff pay files. Connect Gmail and Claude can reach everything in that inbox, including things you weren't thinking about when you clicked.</p>
<p>If you're on a team plan, the owner may need to switch these connectors on first. Then each member connects their own account.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You connect your shop's Gmail. Which emails can Claude reach?</p>
<ul><li>A. Only the ones you mention in the chat.</li><li>B. Whatever that Gmail account can reach.</li><li>C. None, until you forward them.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Whatever that Gmail account can reach.</p><p>Yes. It follows that account's permissions, so it can reach the whole inbox.</p></details>
<h3 class="lesson-h">Approvals</h3>
<p>The second safety step is approval, which means Claude asks you before it does something. Anthropic's help centre says that outside Auto mode, Claude asks before it sends, replies, forwards, shares, moves or trashes anything.</p>
<p>In Auto mode, some actions run without asking, unless an automated check flags them or your organisation requires approval. The same page warns that the automated check can miss risky actions.</p>
<p>The connector settings page uses different words. For each group of actions it gives you three choices: Always allow, Needs approval and Blocked. Learn both sets of words, and trust the screen in front of you, because labels change.</p>
<p>So before you connect anything, do three things. Pick an account whose data you're happy for Claude to see. Set anything that sends, shares, moves or deletes to Needs approval. And write down the date you connected, because you'll review it in Module 6.</p>
<p>You can undo a connection later. But anything Claude read in a chat stays in that chat until you delete the chat. Deleting the chat also deletes the connector data pulled into it.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Choose the account. Set approvals. Write the date.</strong></p><p>Do all three before you click Connect.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Nasreen's bakery inbox.</strong> Her inbox held orders, supplier bills, complaints and her accountant's payslips. She set up a separate work account and forwarded only supplier emails to it. Then she set every send and share action to Needs approval, so Claude can't send a reply without her say-so.</p>
<details><summary>Mr Thangaraj, school teacher</summary><p>He wanted Claude to find his lesson plans from May. The school inbox held student records and parents' letters, and a shared Drive folder held other teachers' files. He connected Google Drive only, moved his plans into one folder, and set share and move actions to Needs approval.</p></details>
<details><summary>Vikram, photographer</summary><p>Vikram asked Claude which client folders held photos from June. Claude found three, and then asked permission to share one of them, which he hadn't asked for. He said no, set share actions to Needs approval, and noted the date.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Connecting your main inbox because it's the one you're signed in to.</strong></p><p>Look at what's in it first, and use a separate account if it holds things Claude shouldn't see.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes, no clicking yet. List three email threads or Google files that would worry you most if Claude read them. Next to each, write who else can already see it.</p>
<p>You're done when you've marked which ones you'd keep away from Claude completely.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Why check permissions after you connect, and not only before?</p>
<ul><li>A. Because Claude deletes old emails.</li><li>B. Because settings can change, and you may have clicked through without reading the screen.</li><li>C. You don't need to check after.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Because settings can change, and you may have clicked through without reading the screen.</p><p>Connecting gives Claude your account's reach. Checking afterwards confirms what it can see and how each action is approved.</p></details>
<p class="nl-next">Next: actually connecting Gmail and Drive, and asking Claude a question that sends it digging through both.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 2, $nl$Connect Gmail and Google Drive$nl$, 12, $nl$<p class="lesson-goal">You connect Gmail and Drive from your Claude settings and use each one in a chat.</p>
<div class="nl-hook"><p>Sushma's client says, "You quoted me less last time." Sushma is sure she didn't. The old quote is in an email from March, and her rate card is in Drive. She has two minutes before the client gets annoyed. Could Claude find both while she's still on the call?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll connect Gmail and Drive, and get answers that link back to the email or file they came from.</strong></p>
<h3 class="lesson-h">Connecting, and switching on per chat</h3>
<p>Connecting happens once, in your settings. Open Claude in your browser, choose Customize in the left menu, then Connectors. Find Gmail and select Connect. Google's sign-in page opens. Sign in to the account you chose in Module 1, read the permissions Google lists, and approve only if they match what you expect.</p>
<p>When it works, the Gmail button changes to Disconnect. Do the same for Google Drive.</p>
<p>Being connected doesn't switch it on everywhere. You choose per chat. Tap the plus sign at the lower left of the message box, choose Connectors and turn Gmail or Google Drive on. Turning that switch off keeps Claude signed in. Only Disconnect signs it out.</p>
<p>When Claude answers from your email, it gives you citations, links to the emails it used. Open one and check the answer against it. A summary you haven't checked is only a guess.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You turned Gmail off for this chat. Is Claude still signed in to your Gmail?</p>
<ul><li>A. Yes, only Disconnect signs it out.</li><li>B. No, it's signed out now.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. Yes, only Disconnect signs it out.</p><p>Yes. The per-chat switch only controls this chat.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>In Claude, choose Customize, then Connectors.</li><li>Select Connect next to Gmail, sign in to Google, read the permissions and approve.</li><li>Do the same for Google Drive.</li><li>Start a new chat. Tap the plus sign, choose Connectors and turn Gmail on.</li><li>Ask: "Find emails about the spring price list and summarise what changed."</li><li>Open one of the linked emails and check the answer against it.</li><li>In another chat, turn Drive on and ask: "Find the most recent price sheet in my Drive and tell me the rate for the standard service."</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">What Gmail can and can't do</h3>
<p>Anthropic's Gmail help page calls the connector read-only: Claude can search and read your email, but can't create, send or change it. Their main help article on Google Workspace connectors describes approval prompts before send and reply actions. The two pages don't agree. Until they do, use Claude to read and draft, and send your mail yourself.</p>
<p>Two practical limits. Attachments over about 12 MB can't be opened. And large mailboxes can be slow. If you get an error, ask a narrower question with a date range or a sender's name.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Claude finds it. You open the link.</strong></p><p>Check every answer against the email or file it cites.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Sushma's old quote.</strong> With Gmail on, she asked Claude to find the quote email and the client's reply, then switched Drive on and asked for her rate card. Claude linked to the March email and quoted the rate from the file. She checked both against the originals, read the figure to the client, and sent a fresh quote that afternoon.</p>
<details><summary>Sapna's candle wax</summary><p>Sapna makes candles in Jaipur. She asked Claude to find this year's email from her wax supplier about prices. It linked to an email from May. She opened it: the wax price had gone up. She redid her costs before pricing the Diwali batch.</p></details>
<details><summary>Noorjahan's plumbing firm</summary><p>With Gmail and Drive both on in one chat, Noorjahan asked which price sheet was newest and which email it came with. Claude named the sheet and linked the email. She opened both, compared the rates, found they matched, and saved the email link in her records.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Using Claude's summary without opening the email it came from.</strong></p><p>Click the citation and check the figure, especially prices and dates.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Connect Gmail and Google Drive. Then ask three questions: one that needs email, one that needs Drive, and one that needs both.</p>
<p>For the email one, try: "Find the last email from [supplier name] about prices and tell me what they said."</p>
<p>You're done when you've noted, for each answer, whether the link let you check it, and one thing that went wrong if anything did.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Where do you turn the Gmail connector on for a single chat?</p>
<ul><li>A. The plus sign at the lower left of the message box, then Connectors.</li><li>B. Gmail's own settings page.</li><li>C. You can't. It's on everywhere once connected.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. The plus sign at the lower left of the message box, then Connectors.</p><p>Connecting is done once in Customize, but you switch it on per chat from the plus sign and Connectors.</p></details>
<p class="nl-next">Next: what Claude can and can't read inside your Drive files, including the picture it will quietly skip.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 3, $nl$Ask Claude about your Drive files$nl$, 10, $nl$<p class="lesson-goal">You find and read Drive files with Claude and know its limits on file types, size and pictures.</p>
<div class="nl-hook"><p>Anita asked Claude, "What's our return window for sale items?" Claude said it couldn't find one. But Anita knows it's there, right in her policy document. So what did Claude miss?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll get Claude to read the right Drive file, and you'll know the three things it can't see.</strong></p>
<h3 class="lesson-h">Two ways to bring in a file</h3>
<p>Drive is where most small businesses keep contracts, price lists, reports and blank forms. With the Drive connector on, Claude can search your Drive, list recent files, check who a file is shared with, and read what's inside.</p>
<p>There are two ways to bring a file in. Ask about a topic and let Claude search. Or pick the file yourself: tap the plus sign in the message box, choose Add from Google Drive, search for the file by name in the window that opens and select it.</p>
<p>Pick it yourself when you have several similar files, such as three versions of the same contract. Then you decide exactly what Claude reads.</p>
<p>Claude can read Google Docs, Sheets and Slides, PDFs, Word, Excel and PowerPoint files, OpenDocument files, and PNG and JPEG images.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You have "Rate card 2025", "Rate card 2026" and "Rate card 2026 FINAL" in Drive. What's the safer way to ask?</p>
<ul><li>A. Let Claude search for "rate card".</li><li>B. Pick "Rate card 2026 FINAL" yourself with Add from Google Drive.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Pick "Rate card 2026 FINAL" yourself with Add from Google Drive.</p><p>Yes. When files look alike, choosing the file yourself removes the guesswork.</p></details>
<h3 class="lesson-h">What Claude can't see</h3>
<p>Now the blind spots. Anthropic's help text says images inside documents aren't processed. So a rule that's a photo pasted into your Doc is invisible to Claude. Type the important figures into the text.</p>
<p>A very large file may reach Claude incomplete. And Claude reads the file's current version each time you send a message. That's handy, but it means a file can change between two answers. Note the file's last-edited date in your own records.</p>
<p>Comments and suggested edits are where the pages disagree. The Drive connector page says Claude can't read them. The Docs connector page describes Claude working with comments in Google Docs. So for any important review, don't count on either.</p>
<p>Claude's answer is only as good as the file. A contract clause hiding in a comment, a picture or an attached schedule can be missed. Read the clauses that matter yourself.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>If it's in a picture, Claude can't read it.</strong></p><p>Type key figures into the text of the file.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Anita's returns policy.</strong> Her rule for sale items was in a photo pasted into her Google Doc, and images inside documents aren't processed. She typed the rule into the document's text and asked again. Claude answered "7 days, exchange only", which matched the printed policy at the counter.</p>
<details><summary>Gopal, bookkeeper</summary><p>Gopal needed the payment terms and late-fee clause from a client's contract. Claude gave the clause and its section number. When he checked, the file in the folder was a draft, and its signature page was a scanned picture Claude couldn't read. He asked the client for the signed copy.</p></details>
<details><summary>Bhavna, wedding planner</summary><p>Bhavna asked which venues in her venue sheet could take 120 guests. Claude listed three, each with its capacity from the same row. She phoned all three to confirm and noted the sheet's last-edited date, because she updates it every week.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Assuming Claude read the whole document, pictures and comments included.</strong></p><p>Check the parts that matter yourself, especially anything in images, comments or attachments.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Choose one Google Doc and one Google Sheet from your Drive. In a new chat, add both with Add from Google Drive.</p>
<p>Copy: "Summarise each of these files in five bullet points. Include any dates and figures."</p>
<p>You're done when you've checked two facts from each summary against the file and written which matched.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Can Claude read an image that's pasted inside a Google Doc?</p>
<ul><li>A. Yes, always.</li><li>B. No, images inside documents aren't processed.</li><li>C. Only if it's a PNG.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, images inside documents aren't processed.</p><p>The help pages say images inside documents aren't processed, so put key figures in the text.</p></details>
<p class="nl-next">Next: Claude inside a spreadsheet, writing formulas for you, and the setting that makes it ask before it changes a single cell.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 4, $nl$Use Claude in Google Sheets$nl$, 15, $nl$<p class="lesson-goal">You install the Claude add-on for Sheets, make one edit in the default mode, and undo it with version history.</p>
<div class="nl-hook"><p>Jaspreet built his expenses sheet two years ago with his cousin's help. Column F works. Nobody remembers how. Now he wants monthly totals by category, and he's scared of breaking the one sheet his accounts depend on. Can Claude help without wrecking it?</p></div>
<p class="nl-promise"><strong>In fifteen minutes you'll have Claude working inside a spreadsheet, asking before every change, with a way to undo anything.</strong></p>
<h3 class="lesson-h">Install and open the add-on</h3>
<p>Sheets works differently from Drive. Instead of a connector, there's a Claude add-on that runs in a side panel inside the file you have open. It's in beta, which means an early test version.</p>
<p>To install it, open the Claude listing in the Google Workspace Marketplace and select Install. Choose your Google account, select Continue, look over the permissions and select Allow. If your company's administrator has already installed it for you, skip this.</p>
<p>To open it, open a sheet and go to Extensions, then Claude, then Open Claude. If Claude isn't there, reload the page. The first time, Google asks for two permissions. Allow them, then sign in to Claude in the side panel.</p>
<p>It can explain formulas, write and fix them, and build a new tab from your raw figures. It can tidy messy data, like dates typed three different ways. It can add charts, and answer questions without touching the sheet.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You opened a sheet, but Claude isn't in the Extensions menu. What first?</p>
<ul><li>A. Reinstall Google Chrome.</li><li>B. Reload the page.</li><li>C. Give up on the add-on.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Reload the page.</p><p>Yes. Anthropic's help page says to reload the file if Claude doesn't appear.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Make a copy of your sheet and work on the copy.</li><li>Go to Extensions, then Claude, then Open Claude.</li><li>Check the mode menu says Ask before edits.</li><li>Ask: "What does column F calculate?"</li><li>Ask: "Make a summary tab of monthly totals by category."</li><li>Look at the change Claude proposes before you accept it.</li><li>To undo, open version history and go back to the earlier version.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The safe setting and the limits</h3>
<p>The mode menu in the side panel starts on Ask before edits. There's also Accept all edits. Keep the first until you trust a task. Changes show up in version history, Google's record of earlier saved versions, so you can undo them there.</p>
<p>Some limits to plan around. It works only on the file you opened, and it can't share the file or change who owns it. Keep the side panel open while Claude works: close it and the task stops. One action can run for up to six minutes, so split big jobs into stages. It can't create triggers, custom menus or scheduled refreshes. It can't read or edit connected sheets that use BigQuery, so copy those rows into a normal tab first. And it doesn't work on Word, Excel or PowerPoint files, so convert them to Google formats first.</p>
<p>Use Chrome, Edge or Safari. Firefox isn't supported in the beta.</p>
<p>Last, your data. A sheet often holds customer names, prices and salaries, and the side panel reads what it needs to answer you. Anthropic's pages don't say how long that's kept. Test new tasks on a copy, with personal data taken out.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Work on a copy. Keep Ask before edits on.</strong></p><p>Version history is your undo button.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Jaspreet's spice shop.</strong> He asked, "What does column F calculate?" Claude explained the formula and flagged one cell where someone had typed a number over it. He asked for a monthly summary tab; with Ask before edits on, Claude proposed it and waited. He accepted, then noticed the totals included a ₹2,300 refund. He went back in version history and asked again with refunds left out.</p>
<details><summary>Mrs D'Souza, club treasurer</summary><p>She keeps the residents' association fees in a sheet. She asked, "Which members have blank cells in the fee column?" Claude listed six names and changed nothing. She checked them against the bank statement, typed in two payments that had come in, and messaged the rest herself.</p></details>
<details><summary>Rahul, café manager</summary><p>Rahul asked Claude to build a tab adding up weekly milk use from his Inputs tab of daily figures. The new tab waited for his approval. He checked two weeks by hand against the dairy's delivery slips, saved a copy of the sheet, and then accepted.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Trying a new task on your live sheet with Accept all edits on.</strong></p><p>Use a copy and Ask before edits until the task has worked a few times.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Five minutes. Make a copy of a practice sheet. In the copy, open the Claude side panel.</p>
<p>Ask: "Explain the formula in [cell]." Then ask: "Add a summary tab that totals [column] by [category]."</p>
<p>You're done when you've checked the proposed change before accepting, and written where you'd go to undo it.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>What's the default mode in the Sheets side panel?</p>
<ul><li>A. Accept all edits</li><li>B. Ask before edits</li><li>C. Read only</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Ask before edits</p><p>It starts on Ask before edits, so Claude proposes each change and waits for you.</p></details>
<p class="nl-next">Next: putting Gmail, Drive and Sheets together into a Monday routine that chases late payments in fifteen minutes.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 5, $nl$A weekly routine across all three$nl$, 12, $nl$<p class="lesson-goal">You combine Gmail, Drive and Sheets in one routine, with a person in charge of anything sent or shared.</p>
<div class="nl-hook"><p>Every Monday Mansi spends an hour chasing payments. She opens her invoice sheet, hunts for each client's last email, digs out the contract to check the late-fee clause, and writes four awkward reminders. Could Claude do the digging, so she only does the deciding?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll build a weekly routine where Claude reads and drafts, and you stay the one who decides and sends.</strong></p>
<h3 class="lesson-h">A routine you run</h3>
<p>Claude doesn't run on its own schedule, and the Sheets add-on can't create triggers or scheduled refreshes. So this is a routine you start by hand each week, the same way, in the same order.</p>
<p>Here's one that works for a lot of small businesses. In Sheets, list the invoices past their due date. In Gmail, find the last email with each of those clients. In Drive, check the agreed terms in each client's contract. Ask Claude to draft a short reminder for each one, using only the facts from those emails and contracts. Then you read every draft and send it from your own email.</p>
<p>Look at who does what. Claude reads and drafts. You decide and send. Anthropic's pages disagree on whether the Gmail connector can send mail, so in this routine, Claude never sends anything for you.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>In this routine, who sends the reminders?</p>
<ul><li>A. Claude, through the Gmail connector.</li><li>B. You, from your own email, after reading each draft.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. You, from your own email, after reading each draft.</p><p>Yes. Claude drafts, you check and send.</p></details>
<h3 class="lesson-h">Read, draft, act</h3>
<p>Give every step of your routine one label: read, draft or act. Any step labelled act is yours to do by hand. Sharing a file is an act. So is changing a price, sending a message or deleting a row.</p>
<p>Keep a short log, too. The date, which client you chased, what the reminder said, and whether they paid. It shows you whether the routine is saving time, and it's a record if there's ever a dispute.</p>
<p>Be honest with yourself about week one. It'll be slower, because you're checking everything. The routine is worth keeping only if the checks get quick.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Claude reads and drafts. You decide and send.</strong></p><p>Every step labelled "act" is done by a person.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Mansi's Monday.</strong> She asked Claude to list invoices more than fourteen days late from her sheet: four clients. For each, she turned on Gmail for the last message and Drive for the late-payment clause. Claude drafted four reminders quoting the invoice number and clause. She corrected two dates she knew were wrong, sent all four from her own email, and logged them.</p>
<details><summary>Shalini's dog-walking business</summary><p>Shalini asked which clients hadn't paid for last month's walks. Claude listed three from her payments sheet, then found each one's last email. One client had written to say she was away in Manali. Shalini wrote short reminders to the other two herself and logged all three.</p></details>
<details><summary>Mr Banerjee, parents' group treasurer</summary><p>Each week he asks which families haven't paid the trip fee, and for each family's last email. Claude gave five names with a note on each. He labelled every step read, draft or act, and circled the acts. He wrote his own name beside each as the checker, and sent the reminders by hand.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Letting Claude send messages because it drafted them.</strong></p><p>Read every draft, fix what's wrong, and send it yourself.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Pick one task you repeat every week: chasing payments, a weekly report, checking stock. Write it as four steps.</p>
<p>Label each step read, draft or act, and circle every act. You're done when you've written the name or job title of the person who checks each circled step.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Why won't the Sheets add-on run your routine automatically each week?</p>
<ul><li>A. It's switched off on weekends.</li><li>B. It can't create triggers or scheduled refreshes.</li><li>C. It needs a paid plan for that.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. It can't create triggers or scheduled refreshes.</p><p>Those are listed limits of the add-on, so you start the routine by hand.</p></details>
<p class="nl-next">Last module: a staff member leaves, a laptop gets sold. How do you make sure Claude can't still reach your files?</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 6, $nl$Review, disconnect and remove access$nl$, 8, $nl$<p class="lesson-goal">You check each connection, disconnect it in Claude and remove Google's side of the access.</p>
<div class="nl-hook"><p>A tutor left Hema's tutoring centre on Friday. He used the shared laptop for weeks, and Claude on that laptop is connected to the centre's Drive, the one with every tutor's pay. Is it still connected? How would Hema even find out?</p></div>
<p class="nl-promise"><strong>In eight minutes you'll know how to see every connection, switch it off, and make sure Google has switched it off too.</strong></p>
<h3 class="lesson-h">Disconnect and remove, in Claude and in Google</h3>
<p>Access is only safe if someone checks it. Start in Claude: Customize, then Connectors, then select Gmail or Google Drive under Your connectors. From there you can set permissions, disconnect or remove.</p>
<p>Disconnect signs Claude out of the service, and the connector stays in your list with a Connect button. Remove takes it off your account; you'll find it in the menu with three dots.</p>
<p>Then close the door on Google's side. Go to myaccount.google.com/connections, find the Claude connection, open its settings and choose Delete all connections. Google then stops Claude signing in with that account.</p>
<p>The Sheets add-on is less clear. Anthropic's help page only explains removal for administrators: Google Admin console, the Marketplace apps list, select Claude, Uninstall app. It doesn't say how an individual user removes it. If that's you, check your Marketplace apps and ask your administrator before you assume it's gone.</p>
<p>And chats. Deleting a chat also deletes the connector data pulled into it. If you shared a chat, delete it when the work is done.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You want to be sure Google won't let Claude sign in with your account again. Where do you go?</p>
<ul><li>A. myaccount.google.com/connections</li><li>B. Gmail's spam folder</li><li>C. Claude's chat history</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. myaccount.google.com/connections</p><p>Yes. Open the Claude connection there and choose Delete all connections.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>In Claude, go to Customize, then Connectors.</li><li>Select the service and choose Disconnect. Use Remove, in the three-dot menu, to take it off completely.</li><li>Go to myaccount.google.com/connections.</li><li>Find Claude, open its settings and choose Delete all connections.</li><li>Delete any chats that pulled in files you'd rather not keep.</li><li>Write the date in your access log.</li></ul>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Check access every month, and every time someone leaves.</strong></p><p>Disconnect in Claude, delete in Google, and write the date down.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Hema's shared laptop.</strong> The laptop could still reach the Drive, and Google still listed a Claude connection on her account. She disconnected Drive in Customize, Connectors, and removed the Claude connection on Google's connections page. Then she deleted the chats that had pulled in tutor pay files, and wrote the date in her access log.</p>
<details><summary>Ismail, sole trader</summary><p>Ismail sold his old laptop and checked his connections. Gmail and Google Drive were both still connected. He disconnected both in Claude, removed the connection on Google's page, deleted the chats about his tax questions, and noted the date.</p></details>
<details><summary>Ms Lepcha, office manager</summary><p>When a staff member left her five-person firm, she checked whether the Claude add-on still showed in their Sheets. She isn't the administrator, so she couldn't remove it herself. She asked the administrator to uninstall it from the Marketplace apps list. Then she wrote the date in her review and added the check to her monthly routine.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Disconnecting in Claude and assuming that's the end of it.</strong></p><p>Also delete the connection at myaccount.google.com/connections, and delete chats that hold pulled-in data.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Fill in an access review for your own setup, one line per service: what it can read, how approvals are set, today's date, and whether you removed it.</p>
<p>If you'd rather not touch your real account, write what you would do instead. You're done when every service has a line and a date.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Which Google page lists the connections you can remove?</p>
<ul><li>A. myaccount.google.com/connections</li><li>B. drive.google.com/settings</li><li>C. The Gmail inbox</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. myaccount.google.com/connections</p><p>Open the Claude connection there and choose Delete all connections.</p></details>
<p class="nl-next">That's the course. Put a monthly reminder in your phone for your access review, and try the payments routine next Monday.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 1, $nl$What a sales call is for$nl$, 10, $nl$<p class="lesson-goal">You know that a good sales call ends in a clear decision, and that a clear "no" counts.</p>
<div class="nl-hook"><p>Kishore was thrilled. Forty minutes of talking and the customer finally said yes. Three weeks later the customer asked for a refund, angry, saying he'd never understood the monthly fee. Was that first yes a win at all?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll know what a sales call is really for, and why a clear no is better than a confused yes.</strong></p>
<h3 class="lesson-h">The one job of a sales call</h3>
<p>A sales call has one job: to help you and the buyer reach a clear decision. That can be yes, no, or one next step you both agree on.</p>
<p>Every call needs three goals. Find out whether the buyer has the problem your offer solves, and if they don't, say so and stop. Check that your offer, at its real price and terms, actually solves that problem. And leave with a clear decision or a set next step.</p>
<p>A no the buyer understands is a good call. A yes the buyer doesn't understand is a bad one. In my experience a confused yes comes back as a refund request, a cancellation or a complaint.</p>
<p>Three things to avoid. Don't treat silence as agreement. Don't fill gaps with claims you can't prove. And don't use pressure: fake deadlines, pretending something is about to run out, or guilt. Many countries treat false urgency as unfair to buyers, including India, whose guidelines on misleading online designs name it.</p>
<p>Before every call, write one sentence: what do I want to find out? If you can't write it, you're not ready to call.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Which call went best?</p>
<ul><li>A. The buyer said yes but wasn't sure what the monthly fee was.</li><li>B. The buyer understood the price and said no.</li><li>C. The buyer said "I'll think about it" and you set no next step.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. The buyer understood the price and said no.</p><p>Yes. A clear, informed no is a good result.</p></details>
<h3 class="lesson-h">What they ask for, and why</h3>
<p>A research group at Harvard University that studies deal-making describes a fair way to negotiate, called principled negotiation. It has four moves. Keep feelings apart from the issue. Focus on the reasons behind a demand, not the demand itself. Think up options before you settle. And agree on fair standards before you argue about numbers.</p>
<p>You don't need a formal negotiation to use the second one. A buyer says, "I need something cheaper." That's what they're asking for. Why they're asking might be fewer missed appointments, or a front desk that's drowning in calls.</p>
<p>Argue only about the request and you end up haggling like it's a vegetable market. Understand the reason, and you may find an option that works for both of you.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>A clear no beats a confused yes.</strong></p><p>Aim for a decision the buyer understands, whatever it is.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Revathi's first email.</strong> Revathi had met Dr. Malik briefly at a dental conference. She wrote:<br>Subject: 20 minutes on your booking system?<br>"Dr. Malik, thank you for your reply at the conference. I'd like 20 minutes next week to learn how patients book and change appointments today. If it could help, I'll show you the price and terms. If it wouldn't help, I'll tell you that too. Would a Tuesday or Thursday afternoon suit you? Revathi Iyer, Iyer Booking Systems"<br>It says why she's calling, how long it takes and that no is fine, with no claims and no deadline. Dr. Malik agreed to Thursday.</p>
<details><summary>Anirudh, maths tutor</summary><p>Anirudh met a parent, Mrs. Fernandes, at a school open day and phoned her the next week.<br>Anirudh: "Does your son find maths hard in tests?"<br>Mrs. Fernandes: "Yes. He freezes during exams."<br>Anirudh: "Thank you. Let's see whether my lessons fit that."<br>Mrs. Fernandes: "He already has a tutor. I'm happy with her."<br>Anirudh: "That sounds like it's working. I won't call again."<br>He wrote "not a fit" in his notes and moved on. He didn't push.</p></details>
<details><summary>Zoya, freelance designer</summary><p>Zoya designs logos and menus. Kunal owns a small café in Pune.<br>Kunal: "I want a cheaper logo."<br>Zoya: "What would a cheaper logo help you do?"<br>Kunal: "Customers never read our menu board."<br>Zoya: "A new logo may not fix that. A new menu design might. Would you like a quote for that?"<br>Kunal: "Yes, send it."<br>What Kunal asked for was a cheaper logo. What he needed was customers who read the menu. Zoya sent the menu quote that afternoon.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Treating a buyer's silence as a yes.</strong></p><p>Ask a direct question and wait for a real answer, even if it's no.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes. For your own next sales call, write your three goals, one sentence each.</p>
<p>Then write one answer a buyer might give that means "not a fit", and how you'll accept it without pushing. If you'd like AI help, ask your assistant: "I sell [your offer]. List five honest reasons a buyer might not be a good fit."</p>
<p>You're done when you have three goals and one "not a fit" answer you're happy to accept.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Which is the best sign that a sales call went well?</p>
<ul><li>A. The buyer said yes.</li><li>B. A clear decision, yes, no or a next step, based on accurate information.</li><li>C. The buyer said they'll think about it.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. A clear decision, yes, no or a next step, based on accurate information.</p><p>A yes or no helps only if the buyer understood the price, terms and fit. "I'll think about it" with no next step isn't a decision.</p></details>
<p class="nl-next">Next: a call in five parts, and the one question that gets a busy clinic owner talking.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 2, $nl$The five-part call$nl$, 12, $nl$<p class="lesson-goal">You run a call in five parts, in order: opening, agenda, discovery, offer, decision.</p>
<div class="nl-hook"><p>Two patients are standing at Dr. Malik's reception, both holding slips for the 11 o'clock crown appointment. Revathi's booking system could stop this. But if she opens her call with "Our system is the best", will Dr. Malik even listen?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll have a five-part shape for any sales call, so you always know what comes next.</strong></p>
<h3 class="lesson-h">The five parts</h3>
<p>A good call has five parts, in this order.</p>
<p>Opening: who you are and why you're calling, in a sentence or two. "Thanks for the time. I want to learn how your bookings work today, then see whether our setup would help. If it wouldn't, I'll say so."</p>
<p>Agenda: what you'll cover, how long it takes, and "Does that work for you?" Asking puts the buyer in control, and I find that alone makes the call friendlier.</p>
<p>Discovery: ask about their situation and problems, and listen to the whole answer before the next question.</p>
<p>Offer: connect what you sell to the problems they named, then give the full price and terms. Module 4 is all about that.</p>
<p>Decision: a direct question, with no as a real choice. "Would you like to go ahead on these terms, or would you like the written terms first? If it's not the right fit, that's fine to say." Then agree one next step with a date, or agree there isn't one.</p>
<p>After every call, tick which parts happened. The missing one is what you practise next.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>"Would you like to buy today?" Is that a good discovery question?</p>
<ul><li>A. Yes, it's direct.</li><li>B. No, it pushes for a yes before you know their problem.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, it pushes for a yes before you know their problem.</p><p>Yes. Discovery is for learning about their situation, so ask open questions first.</p></details>
<h3 class="lesson-h">Questions that open people up</h3>
<p>Ask about the problem before you describe your solution. SPIN Selling, a widely used sales method whose makers studied 35,000 sales calls, is a good place to read more. This course keeps it simpler: problem first.</p>
<p>Good questions are open, which means they need more than a yes or no. "How do patients book at the moment?" "What happens when a booking goes wrong?"</p>
<p>Weak questions push towards a yes. "Would you like to buy today?" "Our system is the best, right?"</p>
<p>When they've answered, sum up what you heard and ask if you've got it right. Fix it if you haven't.</p>
<p>On a 20-minute call, I'd spend about five minutes on the opening and questions, with the buyer doing most of the talking. Adjust that for your own buyers.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Ask before you offer.</strong></p><p>Sum up their problem, check you've got it right, then talk about your product.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Revathi's 20-minute call.</strong> Here's the heart of it.<br>Revathi: "Thanks for the time, Dr. Malik. I want to learn how appointments work at your clinic, then see if our setup would help. Does 20 minutes still work?"<br>Dr. Malik: "Yes, go ahead."<br>Revathi: "How do patients book at the moment?"<br>Dr. Malik: "Mostly by phone. The front desk takes the calls."<br>Revathi: "What happens when a booking goes wrong?"<br>Dr. Malik: "Double bookings. Last month a patient came for a crown slot we'd already given away."<br>Revathi: "What does that cost you?"<br>Dr. Malik: "An empty chair, and an hour of the front desk's time sorting it out."<br>Revathi: "So the problem is double bookings, and the front-desk time they eat. Have I got that right?"<br>Dr. Malik: "Yes."<br>Revathi: "Our setup lets patients book online and blocks a slot once it's taken. What would make this not worth it for you?"<br>Dr. Malik: "If patients won't use a website."<br>Revathi: "That's fair. Some patients will always phone, so the front desk stays involved. The setup is a one-time ₹15,000, support is ₹2,000 a month, and the first-year total is ₹39,000. Would you like the full terms in writing today, or would a call with your office manager help more?"<br>Dr. Malik: "Send the terms. I'll reply by Friday."<br>She sent them that day.</p>
<details><summary>Tenzing's bike plan</summary><p>Tenzing runs a bike repair shop in Gangtok and sells a yearly check-up plan to schools. He phoned Mrs. Kaur, who runs a primary school office.<br>Tenzing: "What happens when a school bike breaks?"<br>Mrs. Kaur: "Parents call me, I phone a shop, and it can take a week."<br>Tenzing: "So the wait is the problem. Is that right?"<br>Mrs. Kaur: "Yes."<br>Tenzing: "Our plan includes one safety check a year for each bike. Repairs and parts cost extra. Would you like the price in writing?"<br>He sent it that day, with what wasn't included listed too.</p></details>
<details><summary>Anirudh and Mr. Bhatia</summary><p>Mr. Bhatia's daughter is fourteen.<br>Anirudh: "What has changed in your daughter's maths this year?"<br>Mr. Bhatia: "Her marks dropped. New teacher, lots of homework."<br>Anirudh: "So the marks and the homework are the problem. Have I got that right?"<br>Mr. Bhatia: "Yes."<br>Anirudh: "I teach short sessions after school. Would a trial lesson help you decide?"<br>He booked the trial for the next week and said he'd send the price with the booking.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Describing your product before the buyer has told you their problem.</strong></p><p>Ask, listen, sum up, and only then connect your offer to what they said.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Write your opening and agenda in under 60 words, then five open questions for your buyer.</p>
<p>Mark any question that could be answered with a plain yes or no, and rewrite it. Stuck? Ask your AI assistant: "I sell [offer] to [type of buyer]. Suggest eight open questions about their current problems. No yes-or-no questions."</p>
<p>You're done when you have an opening, an agenda and five open questions.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Which discovery question is best?</p>
<ul><li>A. "Would you like to buy today?"</li><li>B. "How do patients book at the moment, and what goes wrong?"</li><li>C. "Our system is the best, right?"</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. "How do patients book at the moment, and what goes wrong?"</p><p>It asks about the buyer's situation and problem. The other two push for a yes before the buyer has named a need.</p></details>
<p class="nl-next">Next: AI writes your script in two minutes, and slips in three lies you'll need to catch.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 3, $nl$Drafting the script with AI$nl$, 12, $nl$<p class="lesson-goal">You draft a call script with an AI assistant using your own facts, and remove every claim you can't support.</p>
<div class="nl-hook"><p>Revathi asked AI to write her sales script. It was good, really good. Then she reached this line: "Our setup has helped many clinics cut double bookings by half." She's never measured that. Nobody has. Where did it come from?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll get a solid script from AI, and you'll catch every line it made up before a buyer hears it.</strong></p>
<h3 class="lesson-h">Facts first, then rules</h3>
<p>An AI assistant can draft a call script in minutes. But it's like a new helper on their first day: it doesn't know your prices, your customers or your terms. If you don't give it facts, it fills the gaps with claims that sound right and aren't.</p>
<p>So start with a fact sheet: a list of true facts about your offer. The price, what's included and what isn't, billing, renewal, cancellation and refunds, plus the buyer's kind of business and their problem. Part A of the worksheet has a template.</p>
<p>Then put rules in your request, the message you type to the AI. Use only the facts I give you. Write [FACT NEEDED] wherever a fact is missing. Don't make up numbers, customers, results, discounts or deadlines. No words that make the offer sound rare or urgent. Use the five parts from Module 2.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Your fact sheet doesn't include a delivery time. The AI should...</p>
<ul><li>A. Guess a likely delivery time.</li><li>B. Write [FACT NEEDED] in that spot.</li><li>C. Leave delivery out without telling you.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Write [FACT NEEDED] in that spot.</p><p>Yes. A marked gap is easy to fill. A guess is easy to miss.</p></details>
<h3 class="lesson-h">Check every line</h3>
<p>Now go through the draft one line at a time and give each line one of three labels. From my facts: keep it. A question: keep it if it helps the buyer talk. An unsupported claim, meaning something you can't prove: delete it, or turn it into a question.</p>
<p>Then read it aloud. Any line that sounds like a promise you couldn't keep goes.</p>
<p>Watch for lines like "Only three spots left", "Offer ends tonight" or "The price goes up on Friday". Keep one only if it's true and you can show proof. India's guidelines on misleading online designs define false urgency as faking a need to hurry, to push someone into buying straight away. The EU's consumer law lists falsely saying something is available only for a very limited time as a banned practice.</p>
<p>Statistics and results need a source you can show. If you haven't got one, ask a question instead: "What would a good result look like for you?"</p>
<p>And privacy: don't paste a real customer's personal details or a private contract into an AI tool before checking its data settings. Write [Buyer name] instead.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>If you can't prove it, don't say it.</strong></p><p>Delete it, or turn it into a question.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Revathi's first draft.</strong> Her request started with her facts, then her rules: "Write a 20-minute sales call script for Iyer Booking Systems. Use only these facts. Offer: online booking setup for dental clinics. Setup fee: ₹15,000, paid once. Support: ₹2,000 a month, billed monthly. Cancel any time with 30 days' written notice. Excludes hardware and more than two training sessions. Setup takes 14 working days after the clinic sends its service list. Buyer: Dr. Sana Malik, three-chair clinic, has double bookings. Rules: do not invent numbers, customers, results, discounts or deadlines. No scarcity or urgency wording. Use five parts: opening, agenda, discovery questions, offer with price and terms, decision and next step. Mark any missing fact [FACT NEEDED]."<br>The draft still had three lines she couldn't use: "Our setup has helped many clinics cut double bookings by half" (made-up result: deleted), "Only three setup slots are left this month" (her calendar has no such limit: deleted) and "If you sign today, you get the first month of support free" (she never offered that: deleted). It also said "Save your front desk hours", which she turned into a question: "How much front-desk time do double bookings take?" That question opened the best part of her call.</p>
<details><summary>Anirudh's tutoring script</summary><p>The AI wrote "Parents love my teaching" and "Only two places are left this term." Anirudh had no reviews to show and four free places in his diary. He deleted both and wrote a question instead: "What would help your son most in maths?"</p></details>
<details><summary>Zoya's menu script</summary><p>The AI wrote "My clients see sales rise by half after a new menu" and "Let's book today before my schedule fills." She had no proof of the first and an empty calendar all month. Both went. She asked Kunal instead: "What would a new menu change for your café?"</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Reading the AI's script out on a call without checking every line.</strong></p><p>Label each line from my facts, question or unsupported, and remove the unsupported ones.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Five minutes. Fill in your fact sheet, then copy this request and paste your facts where shown:</p>
<p>"Write a 20-minute sales call script for [business]. Use only these facts: [paste fact sheet]. Do not invent numbers, customers, results, discounts or deadlines. No scarcity or urgency wording. Use five parts: opening, agenda, discovery questions, offer with price and terms, decision and next step. Mark any missing fact [FACT NEEDED]."</p>
<p>Label every line of the draft. You're done when you've deleted or rewritten every unsupported claim and counted how many there were.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>The AI draft says "Only three spots left this month." What should you do?</p>
<ul><li>A. Keep it. It sounds persuasive.</li><li>B. Delete it, unless it's true and you can show proof.</li><li>C. Change it to "almost sold out".</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Delete it, unless it's true and you can show proof.</p><p>Both the original and "almost sold out" fake scarcity. Only a true limit you can prove is allowed, and even then don't use it to rush the buyer.</p></details>
<p class="nl-next">Next: "It's only ₹67 a day." Why that line can lose you the customer, and what to say instead.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 4, $nl$Price and terms, said plainly$nl$, 10, $nl$<p class="lesson-goal">You say every cost and term before you ask for a decision, on the call and in writing.</p>
<div class="nl-hook"><p>The poster said ₹999 a month. Then came the joining fee, the locker fee, the "maintenance charge" and the GST. Harish signed up feeling clever and left feeling cheated. Would you ever do that to your own buyer, even by accident?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll be able to say your whole price, every cost and rule, in under ninety seconds.</strong></p>
<h3 class="lesson-h">No dripping</h3>
<p>An honest price is the total the buyer will pay, not the smallest monthly figure you can find.</p>
<p>There's a name for showing a low price and then adding costs one by one: drip pricing, like a leaking tap. India's guidelines on misleading online designs define it as not revealing the full price up front, or revealing parts of the cost at different stages. In the UK, the Competition and Markets Authority, the body that enforces consumer law there, says the new law bans it. Your sales call shouldn't do it either.</p>
<p>Three lines to never say. "It's only a few rupees a day," because it hides the total. "Most people don't read the terms," because that's a reason to write them clearly, not to skip them. And "We'll sort out the rest later": if you can't state a term, find out before the call.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>The buyer asks, "So what's the total?" Which answer is honest?</p>
<ul><li>A. "Let's talk about that later."</li><li>B. "₹15,000 up front, ₹2,000 a month, so ₹39,000 in the first year."</li><li>C. "It's less than a cup of chai a day."</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. "₹15,000 up front, ₹2,000 a month, so ₹39,000 in the first year."</p><p>Yes. Upfront, monthly and the first-year total, in one breath.</p></details>
<h3 class="lesson-h">The eight-item price block</h3>
<p>Say these eight things on every call, then send them in writing. I call it the price block.</p>
<ul><li>What's paid up front, such as a setup fee or deposit, and when it's due.</li><li>What repeats, monthly or yearly, and when billing starts.</li><li>The first-year total: upfront plus twelve months, or whatever period applies.</li><li>Renewal: does it renew on its own, and how will the buyer be told before anything changes?</li><li>Cancelling: how to stop, how much notice, and whether any refund applies.</li><li>Refunds: exactly when money comes back.</li><li>What's not included, and what it costs if they want it.</li><li>Tax: "plus GST where it applies". Check your own tax position first.</li></ul>
<p>Then ask: "Does anything in that need changing before you decide?"</p>
<p>And keep it the same everywhere: the call, the quote, the invoice and your website should all match. Mismatches are where complaints start.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Say the total before you ask for the yes.</strong></p><p>Eight items, every call, then the same eight in writing.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Revathi's price block.</strong> On the call she said: "Here are all the costs. The setup fee is ₹15,000, paid once before setup starts. Support is ₹2,000 a month, billed from the first month after setup. The first-year total is ₹39,000. You can cancel any time with 30 days' written notice. If setup isn't finished within 14 working days of you sending your service list, you get the setup fee back. That's for delays on our side. Hardware isn't included, and training is up to two sessions. Plus GST where it applies. Does anything there need changing before you decide?"<br>The version she threw away: "It's only ₹2,000 a month, less than a coffee a day. You'll barely notice it. Most clients never read the cancellation part." That hides the setup fee, gives no total, skips cancellation and discourages reading the terms. Dr. Malik asked two questions about the refund, and Revathi answered both from the written terms.</p>
<details><summary>Tenzing and Mrs. Kaur</summary><p>His plan covers up to 10 bikes.<br>Mrs. Kaur: "What's the total?"<br>Tenzing: "Nothing up front. The yearly fee is ₹9,000 for up to 10 bikes, billed once at the start of the school year."<br>Mrs. Kaur: "What's not included?"<br>Tenzing: "Repairs and parts. I quote those first, and you approve each one before I start."<br>Mrs. Kaur: "Can I cancel?"<br>Tenzing: "Yes, with 60 days' written notice."<br>He sent it in writing that afternoon, and she took it to the school committee.</p></details>
<details><summary>Zoya and Kunal</summary><p>Zoya's menu design quote was ₹12,000.<br>Kunal: "Is that everything?"<br>Zoya: "Here's the full list. ₹12,000, half to start and half on delivery. Two rounds of changes included; each extra round is ₹1,500. Printing isn't included, you pay the printer directly."<br>Kunal: "That's clearer than the other quote. I want to compare first."<br>Zoya: "Of course. I'll send it in writing today."<br>She didn't push.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Leading with the smallest number to make the price sound easy.</strong></p><p>Give the upfront cost, the repeating cost and the first-year total together.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Write your own price block with all eight items, and write the first-year total as a number.</p>
<p>If you want AI to tidy the wording, ask: "Rewrite these price terms as something I can say aloud in under 90 seconds. Keep every number and rule exactly as given: [paste]."</p>
<p>Say it aloud with a timer. You're done when it's under 90 seconds; if it's longer, simplify it.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>The buyer asks for the total cost. Which reply is honest?</p>
<ul><li>A. "It depends. Let's talk about that later."</li><li>B. The upfront cost, the repeating cost and the first-year total, then "Does that work for you?"</li><li>C. "Most clients never ask about the total."</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. The upfront cost, the repeating cost and the first-year total, then "Does that work for you?"</p><p>It gives the full cost in one place, which is exactly what rules against drip pricing are meant to protect.</p></details>
<p class="nl-next">Next: "Too expensive." "We already have someone." "Send me something." Honest answers to the five nos you hear most.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 5, $nl$Handling objections honestly$nl$, 14, $nl$<p class="lesson-goal">You answer common objections with true facts, say clearly when you can't help, and never use pressure or made-up offers.</p>
<div class="nl-hook"><p>"₹15,000 up front is a lot for us right now." Dr. Malik means it. Revathi could invent a discount, a "today only" deal, a free month. Any of those might get a yes. Would it be the right yes?</p></div>
<p class="nl-promise"><strong>In fourteen minutes you'll have honest answers to the five reasons buyers say no, including when to say "this isn't for you".</strong></p>
<h3 class="lesson-h">The honest method</h3>
<p>An objection is the reason a buyer gives for saying no. Treat it as information about what they need, not a fight to win.</p>
<p>Five steps. Listen to the whole thing; don't start answering while they're still talking. Name the concern back in your own words: "It sounds like cash in the first month is the tight part." Find the reason behind the request: "lower the price" might really mean "money needs to come in steadily", or "we need to be sure about the first three months". That's the same split between what people ask for and why, from negotiation research. Then answer with true facts, or say plainly what you can't change. And check: "Does that help with what you were worried about?"</p>
<p>Naming a concern back is often linked to Chris Voss's book on negotiation. We haven't checked the exact method in the book, so treat this as our simple version.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>The buyer says the price is too high. What's your first move?</p>
<ul><li>A. Offer a discount straight away.</li><li>B. Ask what the cost is a problem for, and name it back.</li><li>C. Repeat the benefits, louder.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Ask what the cost is a problem for, and name it back.</p><p>Yes. Find out what's really tight before you answer.</p></details>
<h3 class="lesson-h">Five common nos</h3>
<p>"Too expensive." Ask what the cost is a problem for, repeat the price block, and offer only real options you're allowed to give, with their terms. If there's no option, say so.</p>
<p>"We already have something." Ask what it doesn't cover. If there's a real gap, explain it. If their current tool covers the need, say so and stop.</p>
<p>"Send me something and I'll think about it." Ask what they want to think through, then send the terms that answer that.</p>
<p>"Not now." Ask when would be better, and why. Agree a follow-up date, or agree to stop.</p>
<p>"Your competitor is cheaper." Compare what each offer includes. If the cheaper one meets the need, the buyer may well choose it, and that's fine.</p>
<p>Never invent a discount, a bonus or a faster setup. Never offer a deadline to change someone's mind. Never repeat the same pitch louder; ask one question instead. A "not a fit" is a good outcome: it protects the buyer's money and your good name.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Answer the worry, not the words.</strong></p><p>Use true facts, and say "this may not be right for you" when it isn't.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Revathi and Dr. Malik.</strong> Three objections in one call.<br>Dr. Malik: "₹15,000 up front is a lot for us right now."<br>Revathi: "It sounds like cash in the first month is the tight part. Is that right?"<br>Dr. Malik: "Yes. We had a slow summer."<br>Revathi: "I can't change the setup fee on this offer. The monthly fee starts only after setup. Tell me which month works better, and I'll say honestly whether it fits our timetable."<br>Then: "We already use a booking tool from our software vendor."<br>Revathi: "Does it let patients book online and block double bookings?"<br>Dr. Malik: "Not really. Patients can't book online."<br>Revathi: "Then online booking is the gap. If your tool handles phone and front-desk bookings well, you may not need us, and I'd rather you know that now."<br>And: "Send me something and I'll think about it."<br>Revathi: "Happy to. What would you like to think through, so I send the right thing?"<br>Dr. Malik: "Whether the monthly fee is worth it."<br>Revathi: "The written terms show the monthly cost and what it covers. If it's not worth it to you, that's a fair answer."<br>She sent the terms that day.</p>
<details><summary>Anirudh and Mr. Rao</summary><p>Mr. Rao had a quote from a tutor who charges less per hour.<br>Anirudh: "So the price per hour matters most?"<br>Mr. Rao: "Yes."<br>Anirudh: "I don't know what she includes. Mine is four lessons a month. Could you check what hers covers?"<br>Mr. Rao: "Oh. Hers is two a month. My daughter needs more than that."<br>Anirudh: "Then the cheaper option may not meet your need. Either choice is fine."<br>Mr. Rao booked four lessons a month with Anirudh.</p></details>
<details><summary>Tenzing hears "not now"</summary><p>Mrs. Kaur liked the plan but had no budget this term.<br>Mrs. Kaur: "Not this term. The budget is set."<br>Tenzing: "When would be better, and why?"<br>Mrs. Kaur: "After the budget review in June."<br>Tenzing: "I'll call you in June. If it's still no then, I'll stop there."<br>He wrote June in his diary and sent nothing before then.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Inventing a "today only" discount to rescue the sale.</strong></p><p>Offer only real options you're allowed to give, with their terms, or let the buyer go.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Five minutes. List the five objections you hear most. Write an honest answer to each in two or three sentences, and make at least one of them "this may not be the right fit for you."</p>
<p>To practise, ask your AI assistant: "Play a buyer for [your offer] who says '[objection]'. After my reply, tell me if I used any pressure or made any claim I didn't prove."</p>
<p>You're done when all five answers are written and one is a "not a fit".</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>The buyer says, "Your competitor is cheaper." Which reply is best?</p>
<ul><li>A. "Their quality is low."</li><li>B. "Let's compare what each one includes. If the cheaper option meets your need, it's fine to go with them."</li><li>C. "I can match their price, but only today."</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. "Let's compare what each one includes. If the cheaper option meets your need, it's fine to go with them."</p><p>It invites a fair comparison and accepts an honest result. A attacks a competitor without proof; C ties the deal to a false deadline.</p></details>
<p class="nl-next">Last module: the buyer has gone quiet. How many messages is too many?</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 6, $nl$Follow-up and the honest close$nl$, 12, $nl$<p class="lesson-goal">You send a written recap after a call, ask a direct question about next steps, and stop honestly if the buyer doesn't reply.</p>
<div class="nl-hook"><p>Six messages. "Just checking in." "Any update?" "Hello??" No reply to any of them. Somewhere around the third one, the buyer stopped thinking about the offer and started thinking about blocking the number. When should you have stopped?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll write a recap that gets a clear answer, and you'll know exactly when to stop following up.</strong></p>
<h3 class="lesson-h">The same-day recap</h3>
<p>Send a written recap the same day, while the call is fresh. Put in what you discussed and what the buyer said they need. Add your price block, copied word for word from the call. Then any open questions, the next step you agreed, and what happens if the answer is no.</p>
<p>Then close with a direct question, one with a clear yes or no. "Would you like to go ahead on these terms?" Avoid pressure questions such as "Are you ready to commit?", and never write "Shall I book you in before I lose the slot?" That one invents scarcity.</p>
<p>If you want AI help, give it your notes and price block and ask for a recap under 150 words, copying the price block exactly. Then check every number against your own terms.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>In the recap, how should you write the price?</p>
<ul><li>A. Round it off so it looks simpler.</li><li>B. Copy the price block word for word from the call.</li><li>C. Leave it out. They heard it on the call.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Copy the price block word for word from the call.</p><p>Yes. The written price must match what you said.</p></details>
<h3 class="lesson-h">When to stop</h3>
<p>Here's the rhythm I'd use. Send one follow-up after the date the buyer agreed. If there's no reply, send one more that restates the next step and asks whether they want to continue. Then stop, unless they write back. More than that starts to feel like pressure, whether they've said no or gone quiet.</p>
<p>End it kindly: "I'll stop sending messages now. If you want to come back to this, reply any time." And mean it.</p>
<p>One more principle. If a buyer wants to cancel later, leaving should be as easy as joining was. Cancellation rules differ by country, so check the rules for your market before you describe them.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Follow up once, then once more, then stop.</strong></p><p>Leave the door open, and mean it.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Revathi's recap.</strong> She sent this the same day:<br>Subject: Summary and terms, Iyer Booking Systems<br>"Dr. Malik, thank you for your time today. What we discussed: double bookings happen when patients phone the front desk, and each one costs an empty chair and about an hour of front-desk time. The price: setup fee ₹15,000, paid once before setup starts. Support ₹2,000 a month, billed from the first month after setup. First-year total ₹39,000. Cancel any time with 30 days' written notice. If setup isn't finished within 14 working days of you sending your service list, you get the setup fee back. That's for delays on our side. Hardware and more than two training sessions are not included. Plus GST where it applies. Open questions: how many patients would book online, and which office manager will review the terms? Next step: you'll reply by Friday. If the answer is no: that's fine. Tell me, and I'll stop there. Revathi Iyer"<br>Friday passed with no reply. She sent one message: "Dr. Malik, would you like to go ahead on these terms, or is it not the right fit? If I don't hear back, I'll stop sending messages. Thank you for your time." On Monday Dr. Malik wrote, "Not right now. Thank you." Revathi replied, "Thank you. I'll stop there. Reply any time."</p>
<details><summary>Zoya and Kunal say yes</summary><p>Kunal had agreed to compare quotes and reply by Friday. Zoya's recap copied her price block exactly: ₹12,000, half to start and half on delivery, two rounds of changes included, ₹1,500 for each extra round, printing not included, and "If the answer is no, that's fine." On Friday Kunal said yes. She sent a written agreement with the same price that day, and they met the next Tuesday.</p></details>
<details><summary>Tenzing in June</summary><p>On the agreed date he sent one message: "Mrs. Kaur, you asked me to check back after the budget review. Would you like to go ahead, or is it not the right fit? If I don't hear back, I'll stop sending messages." She replied, "Thank you, Tenzing. We won't go ahead this year." He wrote back, "Thank you for telling me. I'll stop now. If you want to revisit this, reply any time," and closed the file.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Chasing a quiet buyer with message after message.</strong></p><p>Send one follow-up and one more, then a kind closing line, and stop.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Five minutes. Write a recap email for your own call, under 150 words, with your price block copied exactly from Module 4 and an honest "if it's no" line.</p>
<p>Then write the one follow-up you'd send if the buyer doesn't reply by the agreed date. You're done when both are ready to send.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>The buyer goes silent after you send a written offer. What's the best next step?</p>
<ul><li>A. Send three messages today.</li><li>B. Send one message that restates the next step and asks whether they want to continue, then stop unless they reply.</li><li>C. Tell them the offer ends on Friday.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Send one message that restates the next step and asks whether they want to continue, then stop unless they reply.</p><p>It follows up once, asks a direct question and respects silence. A is pressure; C invents a deadline.</p></details>
<p class="nl-next">That's the course. You finish when you have an honest script, a price block under 90 seconds, five honest answers and a recap ready for your next call.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 1, $nl$Find what you pay for$nl$, 12, $nl$<p class="lesson-goal">You list every tool that charges you again and again, and work out what each costs in a year.</p>
<div class="nl-hook"><p>Tushar found a $9.99 charge on his card. Every month. The statement just says "APP STORE". He has no idea which app it is, and he's been paying it for at least a year. How many of these do you have?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll have every repeat payment on one list, with what each one costs you in a year.</strong></p>
<h3 class="lesson-h">Hunting down the charges</h3>
<p>You can't cut what you haven't listed, and almost everyone misses a few. The small ones slip by, and so do charges in dollars or euros.</p>
<p>Open three months of statements in your bank or card app. Look for the word "subscription", for the same amount repeating, and for company names you recognise.</p>
<p>Then check your phone. Apple and Google each have a page listing the subscriptions you bought through their app stores. That matters, because some charges show the store's name, not the app's.</p>
<p>Give every tool its own row. Write its name, the plan you're on and the price. Add whether you pay monthly or yearly, who uses it, and when it was last used. Sheet 1 of the worksheet has these columns ready.</p>
<p>Before you cancel anything, ask whether someone else uses it, or keeps their files or passwords in it. Cancelling without asking can lose their data.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>A charge on your card just says "APP STORE". Where do you find out what it is?</p>
<ul><li>A. Ignore it, it's probably small.</li><li>B. Your phone's list of subscriptions.</li><li>C. Ring the bank.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. Your phone's list of subscriptions.</p><p>Yes. The app store's subscription page names the app behind the charge.</p></details>
<h3 class="lesson-h">What it costs in a year</h3>
<p>Now turn every row into a yearly cost. If you pay monthly, multiply by 12. A $9.99 monthly charge is 9.99 × 12 = $119.88 a year. Doing it by hand? Do 9.99 × 10 = 99.90, then 9.99 × 2 = 19.98, and add them: 119.88. If you pay yearly, use the yearly amount on your statement.</p>
<p>Don't use a special offer price yet. Module 2 deals with those.</p>
<p>Sort the rows from most expensive to least, and start at the top. Mark every row "review" for now. You'll decide keep, replace or cancel in Module 2.</p>
<p>Here are the five in this course, at US prices. Microsoft lists Microsoft 365 Personal at $9.99 a month or $99.99 a year. Dropbox Plus shows a regular $9.99 a month, crossed out, with an offer of $7.99 beside it. Zoom Pro is $16.99 a month per user, or $14.16 a month if billed yearly. 1Password Individual is $3.99 a month billed yearly, with an offer running. QuickBooks Online Simple Start is $38 a month, with an offer beside it.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Every repeat charge gets a row.</strong></p><p>Name, plan, price, how often, who uses it, last used.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Tushar's "APP STORE" charge.</strong> He opened his phone's subscription list. It was Microsoft 365 Personal, billed monthly at $9.99, from a laptop he no longer has. A year of it is 9.99 × 12 = $119.88. He wrote the row with "used by: Tushar only" and marked it "review".</p>
<details><summary>Shabnam's five charges</summary><p>Shabnam runs a tutoring business from home with one part-time helper. Her three months of statements showed five repeat charges. They were Microsoft 365 Personal (monthly), Dropbox Plus, Zoom Pro for one host, 1Password Individual and QuickBooks Online Simple Start. Her helper keeps lesson files in a shared Dropbox folder, so Shabnam noted that before doing anything else.</p></details>
<details><summary>Pooja's forgotten charge</summary><p>Pooja saw $47.88 once a year under a short, unclear name. Her phone's subscription list showed 1Password Individual, at $3.99 a month billed yearly: 3.99 × 12 = $47.88. She wrote the row and marked it "review".</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Cancelling a subscription before asking who else uses it.</strong></p><p>Check whether anyone keeps files or passwords in it first.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Five minutes. Fill in rows 1 to 5 of Sheet 1 from your own statements. Fewer than five repeat charges? Use only the rows you need. A paid tool that isn't in this course? Add it anyway.</p>
<p>If you'd like AI help, paste a few lines of your statement (with account numbers removed) and ask: "Which of these look like repeat subscriptions? List name, amount and how often."</p>
<p>You're done when every repeat charge has a row and a yearly cost.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>A tool costs $9.99 every month. What's its yearly cost?</p>
<ul><li>A. $99.90</li><li>B. $119.88</li><li>C. $109.89</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. $119.88</p><p>9.99 × 12 = 119.88. (9.99 × 10 = 99.90, plus 9.99 × 2 = 19.98.)</p></details>
<p class="nl-next">Next: why "I'll save a lot" isn't a saving, and how to write one you can prove.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 2, $nl$Work out a saving you can back up$nl$, 10, $nl$<p class="lesson-goal">You work out the yearly saving for one swap and show the sums, the price source and the date you checked.</p>
<div class="nl-hook"><p>Aarti tells her husband that dropping Dropbox will save them $120 a year. He asks one question: "We're on that cheaper offer, aren't we?" Suddenly she isn't sure. Is it $120 or not?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll be able to write a saving that holds up when someone asks "how do you know?"</strong></p>
<h3 class="lesson-h">One formula, five rules</h3>
<p>A saving is a number you can show someone, with where it came from. The formula is simple: what you pay now in a year, minus what the replacement costs in a year.</p>
<p>Five rules keep it honest. One: use the price on your own statement or at checkout. If you're on an offer, write both figures and say which one you pay now. Dropbox Plus, for example, shows $7.99 a month with the regular $9.99 crossed out, and a note at the bottom about 15-month pricing.</p>
<p>Two: when you talk about after an offer ends, use the regular price. 1Password Individual shows $2.99 a month billed yearly for the first year; the regular price is $3.99.</p>
<p>Three: if a tool is priced per user, multiply by the number of users. Zoom Pro is priced per user, so two people on Pro is twice the price.</p>
<p>Four: take away any fee the replacement charges. A free plan that takes a cut of card payments isn't free for those payments.</p>
<p>Five: write down what you lose. A saving isn't worth it if you lose something you need.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Zoom Pro costs $14.16 a month per user, billed yearly. Two people in your office use it. What's the yearly cost?</p>
<ul><li>A. $169.92</li><li>B. $339.84</li><li>C. $28.32</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. $339.84</p><p>Yes. 14.16 × 12 = 169.92 per user, and two users is 339.84.</p></details>
<h3 class="lesson-h">Three things next to every saving</h3>
<p>Every saving you write needs three things beside it: the sums, the source (a short code like S1, from the course's sources list, or the web page you used), and the date you checked the price.</p>
<p>If you can't write all three, don't share the saving yet. Write "not confirmed" and leave it blank.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>No source, no saving.</strong></p><p>Write the sums, the source and the date, or leave it blank.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Aarti's Dropbox.</strong> She pays the offer price, $7.99 a month, with $9.99 crossed out and a note about 15-month pricing. She wrote both figures and that her saving today is the smaller one. For after the offer ends she used the regular price: 9.99 × 12 = $119.88 a year, and wrote "regular price after offer" and the date she checked.</p>
<details><summary>Shabnam's five tools</summary><p>At regular prices: Microsoft 365 monthly, 9.99 × 12 = $119.88; Dropbox Plus, 9.99 × 12 = $119.88; Zoom Pro billed yearly for one host, 14.16 × 12 = $169.92; 1Password, 3.99 × 12 = $47.88; QuickBooks, 38 × 12 = $456.00. Using Microsoft's yearly price of $99.99 for the total: $99.99 + $119.88 + $169.92 + $47.88 + $456.00 = $893.67 a year before fees. She pays Dropbox's regular price, so the offer figure isn't used.</p></details>
<details><summary>Kiran's two ways to pay Zoom</summary><p>Kiran pays Zoom Pro monthly for himself: 16.99 × 12 = $203.88 a year. Billed yearly it would be 14.16 × 12 = $169.92. He wrote both, with the source, and used the one he actually pays.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Using the regular price when you're actually on a cheaper offer.</strong></p><p>Write both, and say which one you pay today.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Four minutes. Pick one tool from Sheet 1 and work out its yearly saving with the formula. Write the source and today's date beside it.</p>
<p>Can't find the regular price? Write "not confirmed" and leave the saving blank. You're done when one tool has a saving with all three things beside it, or an honest blank.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Dropbox shows $7.99 a month for the first 15 months, with $9.99 crossed out. Shabnam pays $9.99 a month. If she cancels and the replacement is free, what's her yearly saving?</p>
<ul><li>A. $95.88</li><li>B. $119.88</li><li>C. $24.00</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. $119.88</p><p>She pays the regular price, so 9.99 × 12 = 119.88. The $7.99 offer isn't what she pays.</p></details>
<p class="nl-next">Next: your first real swap. Twelve Word files, one Excel sheet, and what happens to the tables.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 3, $nl$Replace Microsoft 365 with Google Docs and Sheets$nl$, 12, $nl$<p class="lesson-goal">You move one document and one spreadsheet to free Google tools, check what changed, and then decide about the subscription.</p>
<div class="nl-hook"><p>Shabnam's Microsoft 365 renews next week. She mostly uses Word for lesson plans and Excel for one invoice tracker. Google Docs and Sheets are free. But what if her tables come out wonky and her formulas stop adding up?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll test the swap on your own files, safely, before you cancel anything.</strong></p>
<h3 class="lesson-h">What you get and what you don't</h3>
<p>Microsoft 365 Personal gives you Word, Excel and PowerPoint, plus 1 TB of online storage. Microsoft lists it at $9.99 a month or $99.99 a year in the US.</p>
<p>Google Docs, for writing, and Google Sheets, for spreadsheets, are free with a Google account. Google's own pages say so for both.</p>
<p>This swap covers documents and spreadsheets only. It doesn't replace Outlook for email or Teams for chat and meetings, and some Office apps have no Google match. If you depend on those, keep Microsoft 365 or find a separate replacement. This course doesn't cover email.</p>
<p>One note for businesses. Personal plans from Microsoft and Google are meant for one person. If several people in your business use them, you may need a business plan. Read each company's terms before using a free or personal plan for work.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You use Outlook every day for work email. Does this swap replace it?</p>
<ul><li>A. Yes, Google Docs handles email.</li><li>B. No, this swap covers documents and spreadsheets only.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, this swap covers documents and spreadsheets only.</p><p>Yes. If you rely on Outlook, keep Microsoft 365 for now or find a separate email swap.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Open Google Docs in your browser and upload one Word file. Let Docs convert it.</li><li>Check the headings, tables, pictures and page breaks.</li><li>Upload one Excel file to Sheets. Check the formulas, charts and any named ranges.</li><li>Keep your original files. Don't delete them.</li><li>Use the Google versions for one week of real work.</li><li>Only then decide about the Microsoft subscription.</li></ul>
<p>Expect a few changes: some formatting may shift, and some formulas or charts may behave differently. Note each one on Sheet 3. If a change breaks a document you need, skip the swap for that job.</p>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Test for a week before you cancel.</strong></p><p>Keep the originals until you're sure.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Shabnam's lesson plans.</strong> She uploaded 12 lesson plans and her invoice tracker. Ten plans converted cleanly; two tables lost their borders, which took ten minutes to fix. The tracker's formulas still added up each month. She kept the Word and Excel originals in a folder. After a week she cancelled her monthly plan: 9.99 × 12 = $119.88, minus $0 for Google, saves $119.88 a year. On the yearly plan it would have been $99.99.</p>
<details><summary>Mariam's family budget</summary><p>Mariam uploaded her Excel family budget and three Word letters. The budget's formulas worked; one chart jumped to a different spot and she dragged it back. She'd been paying the yearly plan, so her saving is $99.99 − $0 = $99.99 a year. She wrote it on Sheet 3 with the date.</p></details>
<details><summary>Tushar keeps Microsoft for now</summary><p>Tushar runs a small shop with three staff and lives in Outlook. He tested only his Word and Excel files, fixed one spreadsheet whose formulas behaved differently, and wrote "keep: Outlook, no Google match" on Sheet 3. He also read the business terms. His saving for now is $0, and that's a perfectly good answer.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Cancelling Microsoft the same day you upload your files.</strong></p><p>Use the Google versions for a week of real work, then decide.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Five minutes. Upload one document and one spreadsheet. Write three things that changed or broke, and how you fixed each.</p>
<p>Then write the yearly saving with the sums and sources. Still need Office features? Write "keep" and why. You're done when Sheet 3 has a saving or a "keep" with a reason.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Shabnam pays Microsoft 365 Personal monthly and swaps to free Docs and Sheets. What's her yearly saving?</p>
<ul><li>A. $99.99</li><li>B. $119.88</li><li>C. $9.99</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. $119.88</p><p>9.99 × 12 = 119.88, minus $0 for Google. Check the figure again at checkout.</p></details>
<p class="nl-next">Next: you're paying for 2 TB of storage. How much are you actually using?</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 4, $nl$Replace Dropbox Plus with Google Drive$nl$, 10, $nl$<p class="lesson-goal">You check whether your files fit in free storage, and move them only if they do.</p>
<div class="nl-hook"><p>Pooja pays for 2 TB of Dropbox. She's checked how much she uses: 4.2 GB. That's like renting a whole godown to store one suitcase. Could her files fit somewhere free?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll know, with one sum, whether your files fit in free storage.</strong></p>
<h3 class="lesson-h">The 15 GB sum</h3>
<p>Dropbox has a free Basic plan with 2 GB and a paid Plus plan with 2 TB. Plus is $9.99 a month at the regular price, or $7.99 with the current offer. Plenty of people pay for 2 TB and use a few GB, so check that first.</p>
<p>Every Google account includes up to 15 GB of storage. Google's page doesn't say exactly how Gmail, Drive and Photos share it. So in this module we treat 15 GB as one shared pool for all three. (Microsoft's OneDrive gives 5 GB free, if you were wondering.)</p>
<p>Here's the sum. Find how much your Dropbox uses, in its account settings. Find how much Google storage you already use. Add them, and add 2 GB spare for new files. If the answer is 15 GB or less, it fits.</p>
<p>If it doesn't fit, you have three choices: delete or archive old files, move some to an external hard drive, or keep Dropbox.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Dropbox uses 4.2 GB. Your Google account uses 8.5 GB. With 2 GB spare, do they fit in 15 GB?</p>
<ul><li>A. Yes, 14.7 GB.</li><li>B. No, 16.7 GB.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. Yes, 14.7 GB.</p><p>Yes. 4.2 + 8.5 + 2 = 14.7, which is under 15.</p></details>
<h3 class="lesson-h">Moving safely</h3>
<p>If it fits, download your folders from Dropbox and upload them to Google Drive. Open a few files to check them. Then keep the Dropbox copy for 30 days before you cancel.</p>
<p>Cancelling Plus at the regular monthly price saves 9.99 × 12 = $119.88 a year. If you pay yearly, use the yearly charge on your statement instead.</p>
<p>And don't move files other people share with you. Ask the owner first, or they may lose access.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Do the sum before you move a single file.</strong></p><p>Dropbox plus Google plus 2 GB spare must come to 15 GB or less.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Pooja's files.</strong> Dropbox 4.2 GB plus Google 8.5 GB is 12.7 GB; with 2 GB spare, 14.7 GB. It fits. She moved the files, checked a few, kept the Dropbox copy for 30 days, then cancelled Plus: 9.99 × 12 = $119.88 a year saved.</p>
<details><summary>Shabnam makes it fit</summary><p>She had 9.4 GB of lesson recordings in Dropbox and 6.0 GB in Google: 15.4 GB, 0.4 GB over. She moved 3.6 GB of old recordings to an external hard drive, leaving 5.8 GB to move. Google then held 5.8 + 6.0 = 11.8 GB, leaving 3.2 GB free, more than the 2 GB she wanted. She cancelled Plus and saved $119.88 a year.</p></details>
<details><summary>Kiran keeps one folder in Dropbox</summary><p>Kiran had 14.0 GB in Dropbox and 3.0 GB in Google: 17.0 GB, or 19.0 with spare, 4.0 GB over. He found 4.0 GB of duplicate files and deleted them, so it would fit. But he decided to keep Dropbox for his biggest folder and wrote "keep" on Sheet 4 with his reason.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Moving files that someone else shares with you.</strong></p><p>Ask the owner first, so nobody loses access.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes. On Sheet 4, write your Dropbox size, your Google size, the total with 2 GB spare, and whether it fits.</p>
<p>If it doesn't, write one step that would make it fit. Don't cancel anything yet. You're done when you have a yes or no, and a next step if it's no.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Shabnam has 9.4 GB in Dropbox and 6.0 GB of other Google data. Do they fit in 15 GB?</p>
<ul><li>A. Yes, with room to spare.</li><li>B. No, they're 0.4 GB over.</li><li>C. Yes, exactly.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, they're 0.4 GB over.</p><p>9.4 + 6.0 = 15.4 GB, which is 0.4 GB over. She has to move or delete some files first.</p></details>
<p class="nl-next">Next: your meetings, timed. Does Google Meet's free limit fit how long you actually talk?</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 5, $nl$Replace Zoom Pro with Google Meet$nl$, 10, $nl$<p class="lesson-goal">You check whether your usual meetings fit the free limit, and set up a Google Meet link for them.</p>
<div class="nl-hook"><p>Dolma pays for Zoom Pro so her team of four can have their Monday calls. Google Meet is free. But she's heard the free version cuts you off. After how long? And is that long enough for her team?</p></div>
<p class="nl-promise"><strong>In ten minutes you'll know whether your meetings fit Google Meet's free limit, using your own last ten calls.</strong></p>
<h3 class="lesson-h">The 60-minute question</h3>
<p>Zoom Pro is priced per user: $16.99 a month billed monthly, or $14.16 a month billed yearly. Zoom's free Basic plan limits each meeting to 40 minutes.</p>
<p>Google Meet's free plan allows group meetings, three or more people, of up to 60 minutes each. One-to-one calls have no time limit.</p>
<p>So the useful question is "Does my usual meeting fit in 60 minutes?" List your last ten meetings and how long each ran. Count the group meetings that went over an hour. If none did, Meet fits.</p>
<p>If some did, you have three options. Split the long meeting into two shorter ones. Keep Zoom Pro for those days, if your plan allows. Or use Zoom Basic for group calls under 40 minutes.</p>
<p>One more thing: Meet's free plan may also limit how many people can join. We haven't checked that number, so test with your real group size before you promise anyone anything.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Your weekly team call has five people and usually runs 50 minutes. Does it fit Meet's free plan?</p>
<ul><li>A. Yes, it's under 60 minutes.</li><li>B. No, group calls aren't free.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. Yes, it's under 60 minutes.</p><p>Yes, on time it fits. Test it once with five people to be sure about numbers.</p></details>
<h3 class="lesson-h">Try it yourself</h3>
<ul><li>Go to meet.google.com and create a new meeting link.</li><li>Copy the link and send it to a friend or helper.</li><li>Join from your phone or a second device and test sound and video.</li><li>Once it works for a real meeting, cancel Zoom Pro.</li></ul>
<p>For one host on Zoom's yearly billing, the saving is 14.16 × 12 = $169.92 a year. On monthly billing it's 16.99 × 12 = $203.88. Multiply by the number of people who pay for Pro.</p>
<p>Apps change their buttons from time to time. If your screen looks different, look for the nearest match, or write to connect.nanolearn@gmail.com and we'll update this lesson.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Time your last ten meetings before you decide.</strong></p><p>Under 60 minutes, Meet fits. Over, split it or keep Zoom for that day.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Dolma's team calls.</strong> Her last ten meetings all ran under 60 minutes. She doesn't know Meet's free limit on people, so she tested a call with two helpers before the team's Monday meeting. It worked. She pays for one Zoom Pro host, yearly: 14.16 × 12 = $169.92, minus $0 for Meet, saves $169.92 a year.</p>
<details><summary>Shabnam splits a workshop</summary><p>Her one-to-one lessons last 45 minutes, which fits either way. Once a month she runs a 75-minute group workshop, over Meet's 60-minute group limit. She split it into two 38-minute sessions on the same day, then cancelled Zoom Pro, which she'd paid yearly: $169.92 a year saved.</p></details>
<details><summary>Lalit's long workshop</summary><p>Lalit runs a 90-minute group workshop every month, too long for Meet's free group limit. He chose to split it into two shorter sessions. He'd been paying Zoom Pro monthly, 16.99 × 12 = $203.88 a year, and wrote "split the session" in the option column of Sheet 5.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Cancelling Zoom before testing Meet with your real group.</strong></p><p>Run one test call with the people who'll actually join.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Three minutes. On Sheet 5, log your last ten meetings and how long each ran. Mark each "fits" or "doesn't fit".</p>
<p>If any group meeting doesn't fit, write the option you'll use. You're done when all ten are marked.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Shabnam's group workshop runs 75 minutes. Can it run on Google Meet's free plan?</p>
<ul><li>A. Yes, there's no limit.</li><li>B. No, free group meetings go up to 60 minutes.</li><li>C. Only on a phone.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, free group meetings go up to 60 minutes.</p><p>She can split the session, or keep a paid plan for that day.</p></details>
<p class="nl-next">Next: moving every password you own to a new app, without losing a single one.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 6, $nl$Replace 1Password with Bitwarden Free$nl$, 12, $nl$<p class="lesson-goal">You move your passwords to a free password manager safely, test them, and cancel only after the test works.</p>
<div class="nl-hook"><p>Mariam has just exported all 22 of her passwords into one file. She's about to email it to herself "to be safe". Bank, email, income tax login, all in one attachment. Should she press send?</p></div>
<p class="nl-promise"><strong>In twelve minutes you'll know how to move your passwords to a free app without ever leaving them exposed.</strong></p>
<h3 class="lesson-h">What each app offers</h3>
<p>1Password Individual costs $3.99 a month billed yearly. There's an offer of $2.99 a month billed yearly for the first year, and a 14-day free trial. We found no free plan.</p>
<p>Bitwarden is another password app. Its free plan is described as "always free", with unlimited passwords and unlimited devices, and advanced two-step login on every account. Two-step login is the extra check you already know from your bank: a code on your phone before anything goes through.</p>
<p>Bitwarden also has a paid Premium plan at $1.65 a month, billed annually at $19.80. You don't need it to replace 1Password Individual.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>Do you need Bitwarden Premium to replace 1Password Individual?</p>
<ul><li>A. Yes, the free plan is too limited.</li><li>B. No, the free plan is enough.</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. No, the free plan is enough.</p><p>Yes. Free has unlimited passwords and devices.</p></details>
<h3 class="lesson-h">The move, step by step</h3>
<ul><li>Count what's in your vault, the locked store inside the password app: logins, notes, documents and passkeys. Each needs checking after the move.</li><li>Create a Bitwarden account with a long master password, the one password that opens everything. Write it on paper, keep it somewhere safe, and never store it inside the vault.</li><li>Export your data from 1Password and import it into Bitwarden. Menu names change, so follow the current help pages.</li><li>Delete the export file the moment the import works. Anyone who opens it can read every password. Never email it, never leave it in a shared folder.</li><li>Turn on two-step login for Bitwarden.</li><li>Sign in on every device, and check your ten most important accounts.</li><li>Wait 30 days, then cancel 1Password.</li></ul>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>The export file is the most dangerous file you'll ever make.</strong></p><p>Import it, then delete it straight away. Never email it.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Mariam's 22 passwords.</strong> She didn't press send. She imported the file into Bitwarden, deleted the export, and signed in on her phone and laptop. Of her ten most important accounts, including bank, email and income tax, eight worked straight away and two needed a password reset. She wrote the results on Sheet 6 and today's date as the start of her 30-day wait. After that, 3.99 × 12 = $47.88 a year saved.</p>
<details><summary>Shabnam's 84 logins</summary><p>She had 84 logins and three secure notes. After importing, she tested twelve important logins on her phone and laptop; two needed a reset, about five minutes each. Then she cancelled 1Password: $47.88 a year at the regular price, minus $0 for Bitwarden.</p></details>
<details><summary>Aarti on the first-year offer</summary><p>Aarti pays the offer price, $2.99 a month billed yearly, for the first year: 2.99 × 12 = $35.88. So her first-year saving is $35.88, and after the offer ends it's $47.88 a year. She wrote both on Sheet 6.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Emailing the password export to yourself as a backup.</strong></p><p>Import it, delete it at once, and keep your master password on paper instead.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Five minutes to fill in, longer to do the move itself. On Sheet 6, write how many logins you have and how many you tested after the move. Add the date you'll cancel, 30 days after the move.</p>
<p>You're done when the checklist is filled in, even if the move happens this weekend.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>Shabnam is on the 1Password offer at $2.99 a month billed yearly. What's her yearly saving once the offer ends?</p>
<ul><li>A. $35.88</li><li>B. $47.88</li><li>C. $19.80</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. $47.88</p><p>After the offer, use the regular price: 3.99 × 12 = 47.88. The $35.88 saving applies only in the first year.</p></details>
<p class="nl-next">Last module: the biggest saving of the lot, and the card fee that quietly eats part of it.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 7, $nl$Replace QuickBooks with a free ledger, then cancel$nl$, 14, $nl$<p class="lesson-goal">You choose a free accounting option that fits your invoices and your country, and work out the saving after fees.</p>
<div class="nl-hook"><p>QuickBooks costs Shabnam $456 a year, her biggest subscription by far. A free app would save all of it. Except the free app charges a fee every time a customer pays by card. So how much would she really save?</p></div>
<p class="nl-promise"><strong>In fourteen minutes you'll pick a free accounting option and work out your real saving, card fees and all.</strong></p>
<h3 class="lesson-h">Three free options</h3>
<p>QuickBooks Online Simple Start has a regular price of $38 a month, with an offer of $11.40 a month for three months beside it.</p>
<p>There are three free options. QuickBooks has its own free plan: $0, one user, no accountant access, no phone app and no links to other companies' apps.</p>
<p>Wave's Starter plan has no monthly fee, but card payments cost 2.9% plus $0.60 each. Wave's pricing page doesn't list the countries it serves, and we couldn't read its notice for users outside the US and Canada. So check that Wave works where you live before you choose it.</p>
<p>Or keep a ledger, a simple record of money in and money out, in Google Sheets, which is free. It can't send invoices or take payments, so you'd write invoices in Docs or another free tool.</p>
<p>Start with what you need. Do you send invoices? Take card payments? Want your bank payments loaded in automatically? Then pick the option, and write down what it won't do and what you'll do instead.</p>
<h3 class="lesson-h">Quick tap</h3>
<p>You work alone, take no card payments and don't need the phone app. Which option is the simplest fit?</p>
<ul><li>A. QuickBooks Free</li><li>B. Keep QuickBooks Simple Start</li><li>C. Wave, for its card payments</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> A. QuickBooks Free</p><p>Yes. One user, no card fees to worry about, and it's $0.</p></details>
<h3 class="lesson-h">Fees, records and when to cancel</h3>
<p>If customers pay you by card, work out the fees. On Wave, a $200 card payment costs 2.9% of 200, which is $5.80, plus $0.60: $6.40.</p>
<p>Before you leave QuickBooks, export your data and keep the copies for as long as the rules where you live require. Then cancel only after the new option has worked for one full billing cycle, such as a whole month.</p>
<p>This module isn't tax or legal advice. Record-keeping and tax rules differ by country, and a free ledger may not meet them. If you're unsure, ask a local accountant or CA.</p>
<h3 class="lesson-h">The rule</h3>
<div class="nl-rule"><p><strong>Free minus fees is the real saving.</strong></p><p>Work out the card fees, and keep your records for as long as the law asks.</p></div>
<h3 class="lesson-h">Real examples</h3>
<p><strong>Shabnam's real saving.</strong> She sends ten invoices a year of $200 each, all paid by card. She chose Wave Starter, though she still has to check Wave works where she is. One payment's fee: 2.9% × 200 = 5.80, plus 0.60 = $6.40. Ten payments: $64.00 a year. QuickBooks at the regular price: 38 × 12 = $456.00. Net saving: $456.00 − $64.00 = $392.00 a year. That doesn't count any fees QuickBooks charges for card payments, which we didn't check. She kept her QuickBooks export.</p>
<details><summary>Kiran moves to QuickBooks Free</summary><p>Kiran works alone, takes no card payments, and needs neither the phone app nor accountant access. QuickBooks Free costs $0 for one user. His saving: 38 × 12 = $456.00, minus $0, so $456.00 before fees. He wrote down what he gives up, the phone app and integrations, and booked a call with his CA about record-keeping.</p></details>
<details><summary>Pooja's Sheets ledger</summary><p>Pooja is a freelance designer. She keeps income and expenses in a free Google Sheets ledger, and since Sheets can't send invoices, she writes each one in Docs. Her saving: $456.00 a year before fees. She wrote "Docs for invoices" as how she covers the missing piece.</p></details>
<h3 class="lesson-h">The common mistake</h3>
<div class="nl-mistake"><p><strong>Cancelling QuickBooks before exporting your records.</strong></p><p>Export first, keep the copies as long as the rules require, and cancel after one full billing cycle.</p></div>
<h3 class="lesson-h">Your turn</h3>
<p>Five minutes. On Sheet 7, enter how many card payments you take in a year, their average value, and the yearly QuickBooks price you pay. Work out the fees, then the net saving, and write the sources.</p>
<p>You're done when you have a net saving figure, or a note saying which option you'd pick and why.</p>
<h3 class="lesson-h">Check before you finish</h3>
<p>A $200 invoice is paid by card through Wave Starter. What fee is charged?</p>
<ul><li>A. $5.80</li><li>B. $6.40</li><li>C. $0.60</li></ul>
<details class="nl-answer"><summary>See the answer</summary><p><strong>Answer:</strong> B. $6.40</p><p>2.9% × 200 = 5.80, plus 0.60 = 6.40.</p></details>
<p class="nl-next">That's the course. Add up your savings on the worksheet, and put a reminder in your phone to check your statements again in three months.</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
