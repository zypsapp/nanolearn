-- Module text for courses 1 to 5, from the vetted outlines. Run after 009. Safe to run again.
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 1, $nl$Start with Gemini: your first chat and its limits$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>Learning objective:</strong> You open Gemini and send a first request. You can say in one sentence why every reply needs checking.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>Welcome. In this module, you open Gemini. You will have your first chat. A chat is one conversation with Gemini. It is like a text message thread.</p>
<p>Gemini is an AI assistant. AI means artificial intelligence. You type a request. Gemini writes a reply. Gemini is not a search engine. A search engine only lists links for you to visit. Gemini is not a person. It can make mistakes. So you check its work in every module.</p>
<p><strong>Step 1. Open Gemini.</strong> Open your web browser. Type this address into it: gemini.google.com. An address takes you to one place on the internet.  You can start without signing in. Signing in lets you save chats and upload files. Upload means sending a file from your device to Gemini. </p>
<p><strong>Step 2. Send your first request.</strong> Look at the text box at the bottom of the page. A text box is an empty box where you type. The message you type to the AI is called a prompt. Type your prompt in the text box. Click Submit, the button that sends it.  Read the reply. Want more? Type a follow-up. A follow-up is a new message in the same chat.</p>
<p><strong>Step 3. Know the limit.</strong> Gemini Apps can make mistakes. Gemini Apps is Google's name for the Gemini service.  Treat every reply as a first draft. Check names, numbers, dates, and anything you send to others.</p>
<p><strong>Step 4. Choose a first task.</strong> Good first tasks are short. They are also easy to check. Try a list, a short message, a plan for the next two hours, or an explanation of a word you do not know.</p>
<p><strong>Step 5. Know about plans.</strong> A plan is a level of service, such as free or paid. Think of it like economy or first class on a flight. Gemini has a free plan. Google's AI plans page lists the free plan at $0 per month with a Google Account.  Dollars are US money. The same page lists paid plans at $4.99, $19.99, and from $99.99 per month, in US dollars.  Prices and limits change. The page shows no prices in your own money. Before you pay, check the price that applies to you on the page.</p>
<p>Your task for this module is in the worksheet. Ask Gemini for a list of tasks you do before lunch. Then cross out any task that does not fit your real day.</p>
<h3 class="lesson-h">Worked examples</h3>
<p><strong>Example 1: Sunita's morning list.</strong> Sunita runs a small stationery shop. A stationery shop sells pens, paper and cards. She types: "I run a small stationery shop. List five tasks I should finish before the lunch rush, in order." The lunch rush is the busy time around lunch. Gemini gives five tasks. The list includes "pack online orders." Sunita has no online orders. So she crosses that one out and keeps the rest. Her list is a starting point, checked by her. </p>
<p><strong>Example 2: Tom's word explanation.</strong> Tom is a college student. He types: "Explain the word 'interest rate' in plain words. Use one simple example." Gemini gives a short explanation with one example. Tom compares it with his textbook. It matches. He copies the explanation into his notes and rewrites it in his own words. </p>
<p><strong>Example 3: Joe's afternoon plan.</strong> Joe is a plumber who works alone. A plumber fixes water pipes and taps. He types: "I have three jobs this afternoon. Make a plan for the next two hours, as a list with times." Gemini gives a timed list. Joe checks each time against his job bookings. He moves one job to the end of the list. He copies the plan into his notes app and leaves for work. </p>
<h3 class="lesson-h">Exercise</h3>
<p>Ask Gemini for five tasks you do before lunch. Cross out any that do not fit your day. Write down how many you kept. Also write one thing you changed.</p>
<h3 class="lesson-h">Check question</h3>
<p>What should you do with a Gemini reply before you act on it?</p>
<p><strong>Answer:</strong> Check it. Look closely at names, numbers, dates, and anything you will send. Gemini can make mistakes.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 2, $nl$Write a prompt that gets useful work$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>Learning objective:</strong> You write a prompt with four parts. The parts are context, task, details and output format. You improve an unclear prompt by editing it.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>A prompt is the message you type to the AI. Unclear prompts get unclear replies. Clear prompts get useful replies. This pattern has four parts.</p>
<p><strong>Part 1. Context.</strong> Tell Gemini who you are. Say what your situation is. Think of it like telling a new colleague about your job. For example: "I run a small stationery shop in a market town."</p>
<p><strong>Part 2. Task.</strong> Say what you want done. Keep it plain. For example: "Write a sign for the door."</p>
<p><strong>Part 3. Details.</strong> Give the facts the reply must use. Think of it like giving a taxi driver the exact address. For example: "We are closed on Sunday for stock count and open again on Monday at 9 am." A stock count means counting the items you have on your shelves.</p>
<p><strong>Part 4. Output format.</strong> Say what shape the answer should take. Think of it like asking for a list instead of a paragraph. For example: "Two lines, friendly tone, under 30 words." Tone means how the message sounds. A table is a grid of rows and columns, like a spreadsheet.</p>
<p>You do not always need all four parts. A quick question needs one or two. Work you will send out needs all four.</p>
<p><strong>If the reply is off, edit your prompt.</strong> Do not start a new chat each time. Click Edit text beside your prompt. Change it. Then click Update. Update makes Gemini write the reply again.  Change one thing at a time. That way you see what helped.</p>
<p>Compare two prompts. "Write a sign" gives a general sign. The longer prompt gives a sign you can use after a check. Here it is: "I run a stationery shop. Write a two-line door sign that says we are closed Sunday for stock count and open Monday at 9 am. Friendly, under 30 words."</p>
<h3 class="lesson-h">Worked examples</h3>
<p><strong>Example 1: Sunita's shop sign.</strong> Sunita first types "Write a sign for my shop." The reply is general. It shows a phone number she does not use. She clicks Edit text. She changes the prompt to the four-part version. She clicks Update. The new sign has the right closing day and time. Before she prints it, she checks the opening time against her rota. A rota is a work schedule. </p>
<p><strong>Example 2: Ravi's bike reply.</strong> Ravi runs a bike repair shop. A customer asks if their bike is ready. Ravi types: "I run a bike repair shop. Reply to a customer who asks if their bike is ready. It will be ready Friday after 2 pm. Friendly, three lines." Gemini gives a three-line reply. Ravi checks the Friday time against his shop book. He changes "ready" to "ready for collection" and sends it. </p>
<p><strong>Example 3: Grace's trip reminder.</strong> Grace teaches Class 5 maths at a primary school. She types: "I teach Class 5 maths. Write a reminder for parents about our trip. Trip on 14 March. Bring a packed lunch. Leave school at 8:15 am. Give three bullet points, friendly tone." Gemini gives three bullet points. Bullet points are short lines in a list. Grace checks the date and time against the school calendar. She prints the reminder for the parents' letter bag. </p>
<h3 class="lesson-h">Exercise</h3>
<p>Pick an unclear request from your work. For example: "write a reply" or "make a list." Rewrite it with all four parts. Write down what the reply gave you. Then write one sentence about what you changed.</p>
<h3 class="lesson-h">Check question</h3>
<p>Which part of a prompt tells Gemini what shape the answer should have?</p>
<p><strong>Answer:</strong> The output format part. For example: a list, a table, a two-line sign, or a word limit.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 3, $nl$Draft and polish messages$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>Learning objective:</strong> You turn rough notes into a clear message. You change its tone with follow-up instructions. You then check the result against the facts.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>Most work messages start as rough notes. Rough notes are messy jottings. Like a list scribbled on the back of an envelope. You know what you want to say. But the words are messy. Gemini can turn your notes into a clear draft. A draft is a first version. You stay in charge of the facts.</p>
<p><strong>Step 1. Write your rough notes.</strong> Keep them plain. Write what happened. Write what you want. Also write any date or amount that is confirmed. Confirmed means you are sure it is true.</p>
<p><strong>Step 2. Ask for a draft.</strong> Give the notes, the reader, and a length limit. A length limit is the most words you want. For example: "Turn these notes into a polite email to a customer. Keep it under 120 words."</p>
<p><strong>Step 3. Give short follow-up instructions.</strong> A follow-up is a short new request. You can ask: "Make it shorter", "More formal", or "Friendlier". More formal means more polite and less casual. Each follow-up changes the same draft. Keep the good parts.</p>
<p><strong>Step 4. Check before you send.</strong> Read the draft next to your facts. Look for a promise you have not agreed to. Look for a date you have not confirmed. Look for a sentence that does not sound like you. If a date is not confirmed, ask Gemini for wording such as "we will confirm by Thursday evening."</p>
<p><strong>Step 5. Keep private details out.</strong> Do not paste other people's private details into your prompt. Replace them with a label, such as "[customer name]." A label is a placeholder, like a blank on a form. Add the real details yourself after you copy the draft.</p>
<h3 class="lesson-h">Worked examples</h3>
<p><strong>Example 1: Sunita's late delivery.</strong> Sunita's notes say: "order late, sorry, new date Thurs maybe Fri, refund if they want." She asks for a polite email under 120 words. She adds: "Do not promise a date. Write 'we will confirm by Thursday evening' instead." The first draft is too formal. She asks for "friendlier and shorter." She checks the refund offer against her shop's refund rule. She changes one line and sends it.</p>
<p><strong>Example 2: Tom's football message.</strong> Tom runs a weekend football club for children. His notes say: "training moved to Saturday 10 am, bring boots, no training if rain." He asks for a friendly message to parents under 80 words. The first draft is long. He types "shorter." The second draft is right. Tom checks the Saturday time against the club calendar. He sends it to the parents.</p>
<p><strong>Example 3: Ana's appointment message.</strong> Ana works at the front desk of a dental clinic. The clinic must move Thursday's appointments because the doctor is sick. Her notes say: "Dr [name] sick, Thu 9 am moved to Fri or Mon, call people, sorry." She types: "Write a polite email to a patient. Say our doctor is unwell. Do not name the doctor. Offer Friday or Monday. Under 100 words." She checks the offered days against the clinic diary. She sends the email. The doctor's name never went into the prompt.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Write rough notes for one message you need to send this week. Ask for a draft. Then give two follow-up instructions. Choose the best version. Check every fact against your notes.</p>
<h3 class="lesson-h">Check question</h3>
<p>Why should you check a drafted message against your facts before you send it?</p>
<p><strong>Answer:</strong> Gemini can write things that are not true. It can also promise things you have not agreed to. You are responsible for what you send.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 4, $nl$Summarise files you already have$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>Learning objective:</strong> You upload a file. You ask for a summary or a table that uses only that file. Then you spot-check the result against the original.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>You often have a long file and little time. Examples: a price list, a supplier email export (emails saved as one file), or a meeting report. A supplier is a company you buy from. An export is a copy of your data saved as one file. Gemini can read a file you upload. It can help you pull out what matters. Pull out means find the key points and list them. A summary is a short version, like the notes from a long meeting.</p>
<p><strong>Step 1. Add the file.</strong> Go to gemini.google.com. Click Add files. Choose your file. Follow the steps on your screen.  To upload a file, you must sign in. </p>
<p><strong>Step 2. Know the limits.</strong> A limit is the most you are allowed. You can attach up to 10 files in one prompt. Attach means add a file to your prompt, like clipping a paper to a letter. The 10-file limit depends on availability. Availability means what the service can offer at the time. Most file types can be up to 100 MB each. MB means megabytes, a unit that measures file size. Each video can be up to 2 GB. GB means gigabytes, a larger unit of file size. </p>
<p><strong>Step 3. Ask for a limited answer.</strong> Start your prompt with "Using only the attached file." This keeps Gemini to the document. Then ask for a short format. For example: five bullet points, or a table with named columns. A column is one up-and-down line of boxes in a table.</p>
<p><strong>Step 4. Spot-check.</strong> Spot-check means you check a few items, not all of them. It is like tasting one spoon of soup before you serve it. Pick three numbers or statements from the reply. Find each one in the original file. If you cannot find one, do not use it.</p>
<p><strong>Step 5. Think before you upload.</strong> Look through the file first. Do not upload files with bank details, ID numbers, or other people's private information. Module 6 explains the privacy settings. These are the controls for your data.</p>
<h3 class="lesson-h">Worked examples</h3>
<p><strong>Example 1: Sunita's supplier price list.</strong> Sunita has a supplier price list. The list is a PDF. A PDF is a file that looks the same on any screen. It is well under 100 MB. She uploads it and writes: "Using only the attached price list, make a table with item name, unit price, and minimum order. If a value is missing, write 'not listed'." Gemini gives back a table with two rows marked "not listed." Sunita checks three rows against the PDF. She finds one price is wrong. She corrects it in her own spreadsheet. A spreadsheet is a file of rows and columns. </p>
<p><strong>Example 2: Kofi's reading notes.</strong> Kofi is a college student. He has a 20-page public article saved as a PDF. He uploads it and types: "Using only the attached file, give me five bullet points on the main ideas." Gemini gives five short points. Kofi checks three points against the page numbers in the article. One point is not in the article. He deletes that point and keeps the other four. </p>
<p><strong>Example 3: Lena's library schedule.</strong> Lena works at a public library. The library has a summer reading schedule saved as a file. She uploads it and types: "Using only the attached file, make a table with event, date, and time." Gemini gives a table with eight rows. Lena checks three rows against the schedule. One time is wrong in the table. She fixes that row and prints the table for the front desk. </p>
<h3 class="lesson-h">Exercise</h3>
<p>Upload one short file with no private data. For example, a public article or a document you made. Ask for a summary in five bullet points. Also ask for a table of its key dates or numbers. Check three items against the file. Write down the result.</p>
<h3 class="lesson-h">Check question</h3>
<p>What should you do after Gemini summarises a file for you?</p>
<p><strong>Answer:</strong> Spot-check some numbers and statements. Compare them with the original file. Do this before you use them.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 5, $nl$Build a working document in Canvas$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>Learning objective:</strong> You start a Canvas document. You edit it yourself. You ask for a common file type. Common means many programs can open it.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>Canvas is a working space inside Gemini. Think of it as a blank sheet you can write on. You build a document there. Instead of a long chat, you get a document you can edit. </p>
<p><strong>Step 1. Start Canvas.</strong> Go to gemini.google.com. Below the text box, click Add Files. Then select Canvas.  You must sign in to Gemini Apps to use Canvas. </p>
<p><strong>Step 2. Describe the document.</strong> Say what it is. Say what sections it needs. A section is one part of the document, like a chapter in a book. Say what format it should be in. For example: "Create a one-page weekly stock check. Include a table with item, count, reorder level, and order by date." A stock check counts what you have on your shelves. A reorder level is the number that tells you to buy more. Think of it like the fuel warning light in a car.</p>
<p><strong>Step 3. Edit directly.</strong> You can change the text yourself. You can also select a part. Select means to highlight it. Then ask Gemini to revise it. Revise means change it. For example, ask it to change the length or tone. </p>
<p><strong>Step 4. Get a file.</strong> When you need a file to share or print, ask for one. Name the format you want. A format is the file type. For example: .docx (a Word file) or .pdf (a file that looks the same on any screen). </p>
<p><strong>Step 5. Check the document.</strong> Read every table row and date. A row is one line across a table. Canvas is a draft space. So you are still the final checker.</p>
<p><strong>Note for learners under 18.</strong> Users under 18 cannot create items from a document. </p>
<h3 class="lesson-h">Worked examples</h3>
<p><strong>Example 1: Sunita's weekly stock check.</strong> Sunita asks Canvas for a one-page weekly stock check. The table has item, count on Monday, reorder level, and order-by date. Gemini builds the table. She edits one row by hand to match the real item name. Then she asks for a short opening checklist under the table. She also asks for a .pdf so she can print it for the shop wall.  </p>
<p><strong>Example 2: Hassan's staff rota.</strong> Hassan runs a small café with three staff. He types: "Create a one-page weekly rota for three staff. Include a table with name, day, start time, and end time." Canvas gives him the table. He edits one shift by hand, because one member is off on Friday. He asks for a .docx file, a Word file, and prints it for the staff room. He checks each shift against the staff agreement.  </p>
<p><strong>Example 3: Mei's book club plan.</strong> Mei runs a book club that meets once a month. She types: "Create a one-page plan for our next four meetings. Include a table with date, book, and host." Canvas gives her a four-row table. She edits one book title by hand. She asks for a .pdf and sends it to the members. She checks every date against the library room booking.  </p>
<h3 class="lesson-h">Exercise</h3>
<p>In Canvas, make a one-page weekly plan. Plan the work you need to finish before lunch. Edit one section by hand. Ask for a .pdf or .docx version. Open it. Check one date or number.</p>
<h3 class="lesson-h">Check question</h3>
<p>What must you do before you can use Canvas?</p>
<p><strong>Answer:</strong> Sign in to Gemini Apps.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('gemini-your-day', 6, $nl$Check, protect and finish$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>Learning objective:</strong> You follow a short checking routine for any Gemini reply. You name the privacy settings. You also name the information that must stay out of prompts.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>You now know the main tools. In this last module, you build a daily routine. You also learn the privacy basics. Privacy means keeping your private information safe.</p>
<p><strong>Your five-step routine.</strong>
1. Write your goal in one line.
2. Ask Gemini with a four-part prompt.
3. Check names, numbers, dates, and promises.
4. Edit the result yourself.
5. Send or save only what you have checked.</p>
<p><strong>Privacy basics.</strong> History is a Gemini setting. A setting is a switch you can turn on or off. Settings is the page where you change these switches. Think of History as a notebook that keeps your past chats. When History is on, your chats save to it. You can turn that setting off. You can also manage or delete your history at any time.  By default, history is deleted automatically after 18 months. By default means the starting setting. You can change that period in Settings. </p>
<p><strong>Human reviewers.</strong> Some chats are read by real people. These people are called human reviewers.  So do not put passwords, bank details, ID numbers, or other people's private information into a prompt. A password is a secret word that opens your account. Keep it secret, like a house key.</p>
<p><strong>Temporary chat.</strong> With a personal Google Account (one for your own use), you can start a Temporary chat. A Temporary chat is like a note you read once and do not file. These chats do not show in your Activity or recent chats. Activity is your record of past use.  A Temporary chat is not a reason to paste sensitive details. Sensitive details means private information, such as bank details.</p>
<p><strong>Final check.</strong> Gemini can make mistakes. It can also be out of date. Out of date means old information.   Gemini can also make up answers that are not true. This is called hallucinating. It is like a student who guesses an exam answer with confident words. Your check is the last step every time.</p>
<h3 class="lesson-h">Worked examples</h3>
<p><strong>Example 1: Sunita's payment reminder.</strong> Sunita's shop assistant, Ben, wants to send a payment reminder. A payment reminder asks a customer to pay. Ben's first prompt included a customer's full phone number and bank details. Sunita stops him. She deletes those details from the prompt. She types: "Draft a payment reminder for [customer name], amount [amount], due [date]." She fills in the real details after she copies the draft. The routine now has a privacy step before any prompt.</p>
<p><strong>Example 2: Omar's lesson change.</strong> Omar runs a driving school. He needs to move a lesson for one of his students. He types: "Draft a short message to [student name] asking to move Tuesday's lesson. Offer two new times. Friendly, under 50 words." Gemini gives a short draft. Omar checks the two new times against his diary. He adds the student's name after he copies the draft. He sends the message. </p>
<p><strong>Example 3: Rosa's routine card.</strong> Rosa is a school secretary. She writes her five-step routine on a card. She adds one rule: no student names in prompts. She adds one check: dates against the school calendar. She keeps the card next to her computer. Each morning, she reads it before she starts.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Write your own five-step routine for your work. Add one checking step that fits your job. Add one privacy rule you will follow. Keep it on a card near your computer.</p>
<h3 class="lesson-h">Check question</h3>
<p>Name one kind of information you should not paste into a Gemini prompt.</p>
<p><strong>Answer:</strong> Passwords, bank details, ID numbers, or other people's private information. Any one of these is a correct answer.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 1, $nl$What ChatGPT is, and what it is not$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>Goal:</strong> You can describe ChatGPT in plain words. You can explain why its answers must be checked.</p>
<h3 class="lesson-h">Lesson</h3>
<p>Welcome to Hello, ChatGPT. This course takes about 69 minutes. It has six short lessons. You can do one lesson a day. Or you can do them all in one sitting.</p>
<p>ChatGPT is a chat tool made by OpenAI. OpenAI is the company that makes it. People use it in many ways:</p>
<ul>
<li>They draft messages. A draft is a first version.</li>
<li>They shorten long text.</li>
<li>They plan a week.</li>
<li>They explain an idea in simple words.</li>
<li>They rewrite a sentence to sound more polite.</li>
</ul>
<p>Here is what ChatGPT is not. It is not a search engine. A search engine finds pages on the internet for you. Think of it like a library index. ChatGPT does not check every fact before it answers. It is not a person who knows your business. It does not know your customers or your bank account. It writes a reply that fits your message. So it can sound sure and still be wrong. Treat every answer as a first draft.</p>
<p>Use this simple test before you rely on an answer. Ask yourself three questions. Would I lose money? Would I lose a customer? Would I get into trouble? If yes, check it. Lesson 6 shows you how.</p>
<p>Think of ChatGPT as a fast helper. This helper has never visited your shop. It can write well. It can sort things quickly. It can offer ideas. You decide what is true. You decide what gets sent.</p>
<p>Two easy habits will help you all through this course. First, say what you want clearly. Second, read every answer before you copy it somewhere. Lesson 3 covers the first habit. Lesson 6 covers the second.</p>
<h3 class="lesson-h">Examples</h3>
<p><strong>Example 1: Meera runs a home bakery.</strong> Meera wants a short Instagram post. Instagram is a photo and video app. The post will announce her new eggless chocolate cake. Eggless means it has no eggs.</p>
<ul>
<li><strong>She typed:</strong> "Write a short, friendly post about my new eggless chocolate cake. Keep it under 60 words."</li>
<li><strong>ChatGPT replied:</strong> Three short drafts.</li>
<li><strong>She did next:</strong> She picked the second draft. She changed the price, because only she knows the right price. She added her delivery area. She checked the facts. Then she decided what to post.</li>
</ul>
<p><strong>Example 2: Ravi repairs bicycles at a small roadside stall.</strong> Ravi wants to tell customers that their bicycle is ready.</p>
<ul>
<li><strong>He typed:</strong> "Write a short, polite text. Tell a customer their bicycle is ready for pickup. Keep it under 25 words."</li>
<li><strong>ChatGPT replied:</strong> One short message.</li>
<li><strong>He did next:</strong> ChatGPT did not know his shop hours. So Ravi added them himself. He read the message once more. Then he sent it.</li>
</ul>
<p><strong>Example 3: Lakshmi teaches science to ten-year-old children.</strong> She needs a simple explanation for her class. Photosynthesis is how plants make food from sunlight.</p>
<ul>
<li><strong>She typed:</strong> "Explain photosynthesis in five simple sentences. My students are ten years old."</li>
<li><strong>ChatGPT replied:</strong> Five short sentences.</li>
<li><strong>She did next:</strong> She checked them against her school textbook. One sentence was unclear. She typed: "Make sentence three simpler." Then she used the rest in class.</li>
</ul>
<h3 class="lesson-h">Try it</h3>
<p>Write down three tasks from your work or home. You want help with these. Then write down one task you would not give to ChatGPT. Say why. Keep this list. You will use it in Lesson 6.</p>
<h3 class="lesson-h">Check question</h3>
<p>True or false: ChatGPT writes smoothly, so its facts are always correct.</p>
<p><strong>Answer:</strong> False. Smooth writing can still have wrong facts. Check anything important before you use it.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 2, $nl$Start your first chat$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>Goal:</strong> You can open a new chat and send a first message. You can explain a normal chat and a Temporary Chat.</p>
<h3 class="lesson-h">Lesson</h3>
<p>Open ChatGPT in your web browser. A web browser is the program you use to visit websites. You can also use the ChatGPT app. Sign in with your account. Signing in means typing your login to get into your account. If you do not have one, make one first. </p>
<p>Each conversation is called a chat. Chats you start stay in your history. Your history is the list of your past chats. Think of it like a call log on a phone. You can open old chats later. They stay until you delete them.</p>
<p>To start fresh, choose New chat. Give each chat a clear name when you can. A clear name helps you find it later.</p>
<p>You also have a choice called Temporary Chat. A Temporary Chat is like a sticky note you throw away. Before you send your first message, you can pick Personalized or Unpersonalized. These are the two settings you can choose from.  </p>
<p>A Temporary Chat stays out of your history unless you save it. It does not create or change memories. A memory is a detail ChatGPT keeps about you, for later use. OpenAI may still keep a copy for up to 30 days. This is for safety, even though the chat is temporary.</p>
<p>Here is a rule for beginners. Use a normal chat for work you want to come back to. Use a Temporary Chat for a one-time question. This works best when you do not want it in your history.</p>
<p>Plans and prices change. Do not trust your memory for them. The pricing page is the company page that lists plans and costs. It lists plans with names such as Free, Go, Plus, Pro, and Business. Check the current options and prices before you buy anything. </p>
<p>Now send your first message. Type a simple message. For example: "Say hello, and tell me in one sentence what you can help me with." Read the reply. Then ask one follow-up question about it. A follow-up is your next message in the same chat. You will repeat this loop in every lesson: send, read, ask again.</p>
<h3 class="lesson-h">Examples</h3>
<p><strong>Example 1: Ananya runs a small tailoring shop.</strong> Tailoring means making and fixing clothes.</p>
<ul>
<li><strong>She typed:</strong> "I run a tailoring shop. List five things you can help me with this week. One line each."</li>
<li><strong>ChatGPT replied:</strong> A list of five lines.</li>
<li><strong>She did next:</strong> She saw that drafting customer messages was useful. Drafting means writing a first version. She deleted the chat later, because it had nothing private in it. Then she opened a Temporary Chat. She asked about fabric care. That means how to wash and store cloth. This kept the question out of her history. </li>
</ul>
<p><strong>Example 2: Ruth is a retired teacher.</strong> She wants to remove a tea stain from a white cotton shirt. Cotton is a soft cloth made from plant fibres.</p>
<ul>
<li><strong>In a Temporary Chat, she typed:</strong> "How do I remove a tea stain from a white cotton shirt? Give me five steps."</li>
<li><strong>ChatGPT replied:</strong> Five short steps.</li>
<li><strong>She did next:</strong> She tried the first step on a small spot. It worked. She did not save the chat, so it stayed out of her history. </li>
</ul>
<p><strong>Example 3: Farid sells fresh juice from a cart near a bus stop.</strong> He wants a name for his new mango drink.</p>
<ul>
<li><strong>He typed:</strong> "Give me five short, fun names for a mango juice drink. I sell it from a cart."</li>
<li><strong>ChatGPT replied:</strong> A list of five names.</li>
<li><strong>He did next:</strong> He liked "Mango Morning." He named this chat "Juice cart names." Later, he found it in his history. </li>
</ul>
<h3 class="lesson-h">Try it</h3>
<ol>
<li>Start a new chat. Send the hello message from this lesson.</li>
<li>Start a Temporary Chat. Ask it the same question. Look at how each one appears in your history.</li>
<li>Write one sentence. Say how the two chats differ.</li>
</ol>
<h3 class="lesson-h">Check question</h3>
<p>What happens to a Temporary Chat that you do not save?</p>
<p><strong>Answer:</strong> It does not show in your history. It does not create or change memories. OpenAI may keep a copy for up to 30 days, for safety.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 3, $nl$Write a request that gets useful results$nl$, 15, $nl$<p><strong>Length:</strong> 15 minutes</p>
<p><strong>Goal:</strong> You can write a request. It has a clear task, enough background, and a format you name.</p>
<h3 class="lesson-h">Lesson</h3>
<p>Most weak answers come from weak requests. A request is the message you type to ChatGPT. Some people call it a prompt. A short request leaves ChatGPT guessing. For example: "write a reply." A guess gives you a general answer. A clear request gives you something you can use.</p>
<p>A useful request has three parts.</p>
<ul>
<li><strong>Part one is the task.</strong> This is what you want done.</li>
<li><strong>Part two is the context.</strong> Context means the background. Who is it for? What happened? What matters?</li>
<li><strong>Part three is the format.</strong> It sets the length, the tone, and the layout. Tone is the feel of the words, such as warm or formal.</li>
</ul>
<p>You can also name a role. A role tells ChatGPT who to act like. For example: "You are a friendly customer care writer for a small restaurant." A role is optional. Task, context, and format do most of the work.</p>
<p>Here is the difference. A vague request says: "Write a reply to a customer." A clear request says:</p>
<blockquote>
<p>"Write a reply to a customer who says the dal was cold when it arrived. Dal is a lentil dish. We run a home tiffin service. A tiffin service sends packed, home-cooked meals. We want to say sorry without blaming the delivery rider. Keep it under 70 words. Make it warm and direct. End with an offer of a replacement meal."</p>
</blockquote>
<p>The clear request tells ChatGPT four things. It gives the situation, the tone, the length, and the next step. You still read the result before you send it. If a detail is wrong, fix it in your next message.</p>
<p>If the answer is not right, do not start over. Tell ChatGPT what to change. Lesson 4 covers this.</p>
<h3 class="lesson-h">Examples</h3>
<p><strong>Example 1: Sunita runs a home tiffin service.</strong> She has about 40 customers a day. WhatsApp is a messaging app. A customer said the dal was cold. She wrote this request:</p>
<ul>
<li><strong>She typed:</strong> "Write a WhatsApp reply to a customer. Their dal was cold on arrival. We run a home tiffin service. Apologise once. Do not blame the delivery partner. Offer a free meal on their next order. Sign off as Sunita. Keep it under 70 words, and warm."</li>
<li><strong>ChatGPT replied:</strong> A short, warm message.</li>
<li><strong>She did next:</strong> She changed the offer to match her real rule. Then she sent it. Her request had the task, the context, and the format.</li>
</ul>
<p><strong>Example 2: Imran owns a small bookshop.</strong> He wants a post for his Saturday sale.</p>
<ul>
<li><strong>His first message:</strong> "Write a post about my sale."</li>
<li><strong>ChatGPT replied:</strong> A general post. It could fit any shop.</li>
<li><strong>His second message:</strong> "Write an Instagram post for my bookshop's Saturday sale. Children's books are 20 percent off, from 10 am to 2 pm. Keep it under 50 words. Make it cheerful. End with a line inviting people to visit."</li>
<li><strong>He did next:</strong> He checked the discount and the times. They were correct. Then he posted it. His second request was clear. The first one was vague.</li>
</ul>
<p><strong>Example 3: Deepa teaches maths to children at home.</strong> She must move a class to a new day.</p>
<ul>
<li><strong>She typed:</strong> "You are a friendly maths tutor. Write a short message to parents. Class moves from Tuesday to Thursday, 5 pm. Keep it under 50 words."</li>
<li><strong>ChatGPT replied:</strong> A short message with a warm opening.</li>
<li><strong>She did next:</strong> She checked the day and the time. She added each child's name by hand. Then she sent the message to the parents.</li>
</ul>
<h3 class="lesson-h">Try it</h3>
<p>Take this unclear request: "Help me with my social media." Rewrite it as a clear request. Include a task, context, and format. Use a real situation from your work or home. Write the new request on the worksheet. Then send it to ChatGPT. Note one thing you would change in the answer.</p>
<h3 class="lesson-h">Check question</h3>
<p>Name the three parts of a clear request.</p>
<p><strong>Answer:</strong> The task (what you want done). The context (who it is for, and what matters). The format (length, tone, or layout).</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 4, $nl$Improve an answer with follow-up messages$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>Goal:</strong> You can use follow-up messages to shorten, change, or check an answer.</p>
<h3 class="lesson-h">Lesson</h3>
<p>Your first answer is rarely your last one. The skill that helps most is the follow-up message. A follow-up is your next message in the same chat.</p>
<p>Here are five follow-ups you can use again and again.</p>
<ol>
<li>"Make this shorter, under 80 words."</li>
<li>"Make it warmer," or "Make it more formal."</li>
<li>"Give me three different versions."</li>
<li>"List the assumptions you made." An assumption is a guess that ChatGPT treats as true.</li>
<li>"What is missing that you would need to know to do this better?"</li>
</ol>
<p>The fourth and fifth follow-ups are very useful. They show you where ChatGPT guessed. If it guessed a price, a location, or a customer detail you never gave, you will see it. Then you can correct it.</p>
<p>Keep the same chat while you work on one task. ChatGPT can use earlier messages in that chat. This helps it understand what you mean. Start a new chat when the topic changes completely. Old chats can carry old guesses. </p>
<p>You do not have to accept the first draft. Ask for changes. Ask for other options. You are the editor. An editor is the person who decides the final words.</p>
<h3 class="lesson-h">Examples</h3>
<p><strong>Example 1: Priya teaches yoga to small groups.</strong> She asked for a four-week class plan for beginners. Yoga is a set of gentle body exercises. The first answer was long. It listed poses she does not teach. A pose is one yoga position.</p>
<ul>
<li><strong>She typed:</strong> "I need a four-week class plan for beginners."</li>
<li><strong>Her first follow-up:</strong> "Remove any pose that needs equipment." Equipment means tools, such as mats or blocks.</li>
<li><strong>Her second follow-up:</strong> "Cut each week to three lines."</li>
<li><strong>Her third follow-up:</strong> "What did you assume about class length?" </li>
<li><strong>ChatGPT said:</strong> It had assumed 60-minute classes.</li>
<li><strong>She did next:</strong> She replied: "My classes are 45 minutes. Update the plan." The final plan was short and ready to use.</li>
</ul>
<p><strong>Example 2: Arjun sells handmade candles online.</strong> He needs a short description for a lavender candle. A product description is the text that tells buyers about an item.</p>
<ul>
<li><strong>He typed:</strong> "Write a product description for a lavender candle. Make it warm and simple."</li>
<li><strong>ChatGPT replied:</strong> A long paragraph.</li>
<li><strong>His follow-ups:</strong> "Make it shorter, under 40 words." Then: "Give me three different versions." </li>
<li><strong>He did next:</strong> He picked the second version. He changed one word so it matched his candle. Then he added it to his online shop.</li>
</ul>
<p>Hmm, "added it to his online shop" — claim about his action; fine.</p>
<p><strong>Example 3: Samuel uses ChatGPT for two different jobs.</strong> First, he wrote a birthday message for his aunt. Later, he needed a letter to his landlord. A landlord is the person who owns the flat he rents.</p>
<ul>
<li><strong>He started a new chat for the letter.</strong> He did not want old guesses from the birthday chat.</li>
<li><strong>He typed:</strong> "Write a short, polite letter to my landlord. The kitchen tap has leaked for two weeks. I want it fixed by Friday."</li>
<li><strong>ChatGPT replied:</strong> A polite letter.</li>
<li><strong>He did next:</strong> He added his name and address by hand. He read the letter once more. Then he sent it. </li>
</ul>
<h3 class="lesson-h">Try it</h3>
<p>Take any answer from earlier in this course, or from your own practice. Send three follow-up messages. One should make it shorter. One should change the tone. One should ask what it assumed. Note which follow-up helped most.</p>
<h3 class="lesson-h">Check question</h3>
<p>An answer is too long to use. What is the best next message?</p>
<p><strong>Answer:</strong> Ask for a shorter version with a word limit. For example: "Cut this to 80 words and keep the three key points."</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 5, $nl$Save time with Memory and custom instructions, safely$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>Goal:</strong> You can explain what Memory and custom instructions do. You can review them or turn them off. You know which private details must never go into a chat.</p>
<h3 class="lesson-h">Lesson</h3>
<p>ChatGPT can remember some details you share. Then you do not have to repeat them each time. This is called Memory. Think of it as a notebook that ChatGPT keeps about you. Memory can help. But you must know what it stores.</p>
<p>You can turn Memory off at any time.</p>
<ol>
<li>Go to Settings.</li>
<li>Then choose Personalization.</li>
<li>Then choose Memory.</li>
</ol>
<p>To see what ChatGPT has saved, open Manage Memory. You can also ask ChatGPT what it remembers about you. Deleting a chat does not erase its memories. So you must delete the memory itself. </p>
<p>Custom instructions are different. They are text you write once. The text tells ChatGPT about you. It also tells ChatGPT how you want answers. For example: "I run a small bakery in Pune. I write in simple English. Keep replies short." New chats use your custom instructions. Old chats keep the instructions they started with. </p>
<p>Now, the most important rule in this lesson. Never put private or sensitive details into a chat. Never put them into Memory. Never put them into custom instructions. Sensitive means secret or personal.</p>
<p>Private details include:</p>
<ul>
<li>Bank account numbers, card numbers, and passwords.</li>
<li>One-time codes. A one-time code is a short code sent to you to prove it is you.</li>
<li>National ID numbers. A national ID number is your official government number. Aadhaar and PAN are examples in India.</li>
<li>Personal details of your customers.</li>
</ul>
<p>Describe your work in general terms instead. Say: "I run a bakery that sells cakes online." Do not say: "My account number is ..."</p>
<p>Before you save anything, ask yourself one question. Would I be fine if this text showed on a shared screen? A shared screen is one that other people can see. If not, leave it out.</p>
<h3 class="lesson-h">Examples</h3>
<p><strong>Example 1: Rohan is a freelance graphic designer.</strong> Freelance means he works for himself, for clients. He designs logos and social media posts for small food businesses.</p>
<ul>
<li><strong>He saved these custom instructions:</strong> "I design logos and social media posts for small food businesses. My clients want simple, friendly replies. Keep my drafts under 100 words." </li>
<li><strong>Later, a client was late paying.</strong> An invoice is a bill for work done. He did not type the client's bank details. He did not type the invoice number.</li>
<li><strong>He typed:</strong> "A client has not paid an invoice that is 20 days late. Draft a polite reminder."</li>
<li><strong>He did next:</strong> ChatGPT drafted the message. He filled in the amount and date himself. Then he sent it.</li>
</ul>
<p><strong>Example 2: Divya runs a small beauty salon in her neighbourhood.</strong> She wants replies that sound friendly and short.</p>
<ul>
<li><strong>She first wrote:</strong> "I run a small beauty salon. I write in simple English."</li>
<li><strong>She then wanted to add:</strong> a customer's phone number. She stopped. A phone number is a personal detail.</li>
<li><strong>She did next:</strong> She rewrote the line: "Keep replies short and friendly." She saved it. </li>
</ul>
<p><strong>Example 3: Leela runs a cloth shop.</strong> She wants ChatGPT to remember that she sells cotton sarees. A saree is a long piece of cloth wrapped as a dress.</p>
<ul>
<li><strong>She checked Manage Memory.</strong> She found an old detail she did not want saved.</li>
<li><strong>She typed:</strong> "What do you remember about me?" </li>
<li><strong>She did next:</strong> She deleted the detail she did not want. She kept the note about her cotton sarees. Then she checked the list once more.</li>
</ul>
<h3 class="lesson-h">Try it</h3>
<p>Write three lines for your custom instructions. Write about your work or home. Use only general information. Then check each line against the privacy rule. Mark any line with a private detail. Rewrite that line.</p>
<h3 class="lesson-h">Check question</h3>
<p>Should you put a customer's bank account number into custom instructions?</p>
<p><strong>Answer:</strong> No. Never put bank details, account numbers, passwords, or personal customer details into a chat, Memory, or custom instructions.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('hello-chatgpt', 6, $nl$Check the answer before you use it$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>Goal:</strong> You can decide when an answer needs checking. You can check a fact against an official or primary source. A primary source is the original place a fact comes from.</p>
<h3 class="lesson-h">Lesson</h3>
<p>You have learned to ask well. You have learned to improve answers. You have learned to keep private details safe. The last skill protects you most. It is checking.</p>
<p>Start by sorting answers into two groups.</p>
<ul>
<li><strong>Group one is low risk.</strong> Low-risk answers include a list of friendly caption ideas. A caption is a short line under a photo. They include a rewrite of a paragraph. They include a list of questions for a meeting. You can use these after a quick read.</li>
<li><strong>Group two is high risk.</strong> High-risk answers include prices. They include legal rules, tax rates, and deadlines. A deadline is the last day to do something. They include medical or safety advice. They include any statement about a named person or company. Check high-risk answers before you act on them.</li>
</ul>
<p>To check a fact, find the official or primary source. For government rules, use the official government website. For a product's price or feature, use the company's own help page or pricing page. A feature is something a product can do. Use the chat answer only as a starting point. Then compare it with the source.</p>
<p>If ChatGPT gives you a link, open it. A link is a web address you can click. Check that the page says what ChatGPT said. Links can be wrong. Pages can change.</p>
<p>When a source disagrees with ChatGPT, trust the source. Then tell the chat the correct information. The rest of the answer will then use the right facts.</p>
<p>Last, remember that you are responsible for what you send. A message to a customer goes out under your name. So does an invoice. So does a tax filing. A tax filing is the yearly form you send to the tax office.</p>
<h3 class="lesson-h">Examples</h3>
<p><strong>Example 1: Kavita runs a small stationery shop.</strong> Stationery means pens, paper, and office supplies.</p>
<ul>
<li><strong>She typed:</strong> "What is the filing deadline for my tax return?" A tax return is the yearly form about your income.</li>
<li><strong>ChatGPT replied:</strong> A date.</li>
<li><strong>She did next:</strong> A missed deadline could cost her money. So she did not send the date to her accountant. An accountant is a person who helps with money and tax. She opened the official government website. She found the deadline on the official page. She wrote the correct date in her calendar. She also told ChatGPT the official date. So the rest of the chat used the right fact.</li>
</ul>
<p><strong>Example 2: Anil runs a small hardware store.</strong> Hardware means tools, nails, and fittings for the home.</p>
<ul>
<li><strong>He typed:</strong> "What does a cordless drill cost online?" A cordless drill is a drill that runs on a battery.</li>
<li><strong>ChatGPT replied:</strong> A price.</li>
<li><strong>He did next:</strong> He opened the store's own pricing page. The price there was different. He used the store's page. He did not repeat the number from the chat.</li>
</ul>
<p><strong>Example 3: Neha runs a small lunch service for office workers.</strong> She cooks rice dishes each morning. Food safety advice is high risk, so she checks it.</p>
<ul>
<li><strong>She typed:</strong> "How long can cooked rice stay in the fridge?"</li>
<li><strong>ChatGPT replied:</strong> A number of hours.</li>
<li><strong>She did next:</strong> She opened her country's official food safety website. The page gave different advice. She trusted the page. She told ChatGPT the official advice. Then she updated her kitchen notes.</li>
</ul>
<h3 class="lesson-h">Try it</h3>
<p>Use your "do not give to ChatGPT" list from Module 1. Use the high-risk idea from this lesson. Choose one fact from an earlier answer. You can use this course or your own practice. Find it on an official or primary source. Record the source name on the worksheet. Record its web address, the link to the page. Record the date you checked it.</p>
<h3 class="lesson-h">Check question</h3>
<p>ChatGPT gives you a tax deadline. What do you do before you act on it?</p>
<p><strong>Answer:</strong> Check the date on an official source first. For example, the government website.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 1, $nl$What connecting really gives Claude$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>Learning objective:</strong> Explain what a connector can reach. Explain what approval settings do. Check them before you connect.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>Welcome. In this course, you connect Claude to three Google apps. They are Gmail, Google Drive and Google Sheets.</p>
<p>Before you click Connect, learn one thing. A connector does not copy your data into Claude. It signs Claude in to your account. Think of it as a visitor badge. The badge lets Claude into the rooms your account can enter.</p>
<p>Claude's help pages say the connector only reaches the Google account you connected. It follows the permissions that account already has. Permissions are the things an account is allowed to see and do. </p>
<p>So the question is not, "Can Claude read my email?" The better question is this. Which emails, files and sheets does this account hold? Which of them should Claude see?</p>
<p>Think about a business account. A shared inbox is an email box that several people use. It may hold customer messages, supplier bills and bank details. A shared Drive folder may hold pay files. If you connect Gmail, Claude can reach everything in that inbox. That includes messages you did not have in mind.</p>
<p>There is a second safety step. It is called approval. Approval means Claude asks you first. Claude's help center says this. Outside Auto mode, Claude asks before it sends, replies, forwards, shares, moves or trashes something. Trashing means putting something in the bin. Auto mode is a setting where Claude can act without asking.</p>
<p>In Auto mode, some actions run without asking. This is true unless an automated check flags them. An automated check is a computer test that looks for risky actions. It is also true unless your organization requires approval. An organization is a company, school or group. The same page warns that the automated check can miss risky actions. </p>
<p>The connector settings page uses other words. It offers three choices for each group of actions Claude can take. They are Always allow, Needs approval and Blocked.  Learn both sets of words. Check the screen you see. Labels can change.</p>
<p>Build this habit. Before you connect any service, do three things.</p>
<p>First, pick the account to connect. Use an account only if its data is fine to share with Claude.</p>
<p>Second, check the approval setting for each tool. Set anything that sends, shares, moves or deletes to Needs approval. Or set the equivalent label. An equivalent label is a different name for the same setting. </p>
<p>Third, write down the date you connected. You will review it in Module 6.</p>
<p>On a team plan, the owner may need to turn these connectors on first. The owner runs the whole team account. Then each member connects their own account. </p>
<p>You can undo a connection. You can turn a connector off in one chat. You can disconnect it in your settings. You can remove it completely. You will practise each step later.</p>
<p>Undoing does not make it harmless, though. Anything Claude read in a chat stays there. It stays until you delete the chat. Deleting a chat also deletes the connector data pulled into that chat. </p>
<p>In the next module, you connect Gmail and Google Drive. Keep your list of approval settings open.</p>
<h3 class="lesson-h">Real-life examples</h3>
<h4>Example 1: Mei Lin's bakery inbox</h4>
<ul>
<li><strong>Asked:</strong> Mei Lin wanted Claude to find a supplier's price change from last month.</li>
<li><strong>Came back:</strong> Before connecting, she checked her inbox. It held orders, supplier bills and customer complaints. It also held pay slips from her accountant. Claude could reach all of it.</li>
<li><strong>Did:</strong> She made two decisions. First, she set up a separate work account. She forwarded only supplier emails to it. Second, she set every send and share action to Needs approval. Now Claude cannot send a reply without her say. </li>
</ul>
<h4>Example 2: Omar Haddad, a school teacher</h4>
<ul>
<li><strong>Asked:</strong> Omar wanted Claude to find his lesson plans from May.</li>
<li><strong>Came back:</strong> He checked the school inbox first. It held student records and letters from parents. He then checked his Drive. A shared folder there held files for other teachers, too.</li>
<li><strong>Did:</strong> He connected Google Drive only. He did not connect Gmail. He moved his lesson plans into one folder. He set share and move actions to Needs approval. </li>
</ul>
<h4>Example 3: Tomas Rivera, a freelance photographer</h4>
<ul>
<li><strong>Asked:</strong> Tomas asked Claude which client folders held photos from June. </li>
<li><strong>Came back:</strong> Claude found three folders. While it worked, Claude asked permission to share one folder. Tomas had not asked for that. Claude asks before it shares when approval is on. </li>
<li><strong>Did:</strong> He said no. He set share actions to Needs approval, following step two. He wrote the date in his notes.</li>
</ul>
<h3 class="lesson-h">Exercise</h3>
<p>List three Google files or email threads. Pick the ones that would worry you most if Claude read them. An email thread is a chain of emails on one topic. For each one, write who else can access it. Then mark which of the three you would keep away from Claude completely.</p>
<h3 class="lesson-h">Check question</h3>
<p>Why check permissions after you connect, not only before?</p>
<p><strong>Answer:</strong> Connecting gives Claude access to that account's data. That access stays within its Google permissions. Check what Claude can reach. Check how each action is approved. Settings can change. You may also have connected without reading the screen closely.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 2, $nl$Connect Gmail and Google Drive$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>Learning objective:</strong> Connect Gmail and Google Drive from your Claude connector settings. Use each one in a chat.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>In this module, you connect two services. Then you ask one question with each.</p>
<p>Open Claude in your web browser. In the left menu, choose Customize. Then choose Connectors. Customize is the page that holds your connectors, skills and plugins. Skills and plugins are extra abilities you can add. </p>
<p>Find Gmail in the list. Select Connect. Claude opens Google's sign-in page. Sign in to the Google account you chose in Module 1. Read the permissions Google shows you. Approve only if they match what you expect.</p>
<p>When it works, the Gmail button changes to Disconnect. Disconnect signs Claude out of Gmail. </p>
<p>Now repeat the steps for Google Drive. The Drive connector works the same way. When its button shows Disconnect, both services are connected.</p>
<p>Connected does not mean on in every chat. You choose for each chat. Select the plus sign at the lower left of the message box. Select Connectors. Turn Gmail or Google Drive on. </p>
<p>A toggle is an on-or-off switch. If you turn the toggle off, Claude stays signed in. Only Disconnect signs Claude out of the service.</p>
<p>Now try Gmail. Turn it on in a new chat. Ask a question that needs email. For example: "Find emails about the spring price list and summarise what changed." Claude searches your mail and answers. Its answers include citations. Citations are links to the emails it used. </p>
<p>Open one cited email. Check the answer against it. Do not trust a summary you have not checked.</p>
<p>Gmail's own help page calls the connector read-only. Read-only means Claude can look but not change things. The page says Claude can search and read email. It cannot create, send or change email. </p>
<p>But the main help article about Google Workspace connectors says something different. It describes approval prompts before send and reply actions.  Until this is settled, do not rely on Claude to send anything. Use Claude as a reader and a drafting helper. Send mail yourself. We come back to this in Module 5.</p>
<p>Now try Drive. Turn it on in a new chat. Ask: "Find the most recent price sheet in my Drive and tell me the rate for the standard service." Check the result against the file.</p>
<p>Two last points. First, Gmail has size limits. An attachment is a file sent with an email. Claude's help page says attachments over about 12 MB cannot be opened. MB means megabytes. It is a unit of file size, like grams for weight. </p>
<p>Second, large mailboxes can be slow. A mailbox is all the email in one account. If you get an error, ask a narrower question. Use a date range or a sender name.</p>
<h3 class="lesson-h">Real-life examples</h3>
<h4>Example 1: Lena Brooks, a home cleaner</h4>
<ul>
<li><strong>Asked:</strong> Lena needed an old quote. A quote is a price offer she sent a client. First, she asked Claude to find the quote email and the client's reply. Then she asked for the rate card. A rate card is a list of prices. </li>
<li><strong>Came back:</strong> Claude returned the quote, with a link to the email. Then it found the rate card and quoted the rate from the file.</li>
<li><strong>Did:</strong> She checked both figures against the originals. Then she sent a new quote to the client.</li>
</ul>
<h4>Example 2: Sam Okafor, a candle seller</h4>
<ul>
<li><strong>Asked:</strong> Sam asked Claude to find the email from her wax supplier about prices this year. </li>
<li><strong>Came back:</strong> Claude listed a May email. It gave a link to the email it used.</li>
<li><strong>Did:</strong> Sam opened the link. The wax price had gone up. She changed her costs before she priced her next batch.</li>
</ul>
<h4>Example 3: Nadia Haddad, a plumbing firm</h4>
<ul>
<li><strong>Asked:</strong> With Gmail and Drive both on in one chat, Nadia asked which price sheet was newest. Then she asked for the email that carried it. </li>
<li><strong>Came back:</strong> Claude named the newest price sheet in her Drive. It gave a link to the email it found about the same sheet.</li>
<li><strong>Did:</strong> She opened both. She compared the rates in each place. They matched. She kept the email link in her records.</li>
</ul>
<h3 class="lesson-h">Exercise</h3>
<p>Connect Gmail and Google Drive. Then ask three questions. Ask one that needs email. Ask one that needs Drive. Ask one that needs both. For each answer, note if the link let you check it. Write one sentence about what went wrong, if anything.</p>
<h3 class="lesson-h">Check question</h3>
<p>Which menu do you use to turn the Gmail connector on for a single chat?</p>
<p><strong>Answer:</strong> Select the plus sign at the lower left of the message box. Select Connectors. Then turn Gmail on.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 3, $nl$Ask Claude about your Drive files$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>Learning objective:</strong> Find and read Google Drive files with Claude. Know the limits on file types, size and images.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>Drive is where most small businesses keep contracts, price lists, reports and templates. A template is a blank file you copy and fill in. It works like a blank form.</p>
<p>With the Drive connector on, Claude can search your Drive. It can list recent files. It can check who a file is shared with. It can read what is in a file. </p>
<p>There are two ways to bring in a file. The first way is to let Claude search. Ask about a topic. Claude looks through your Drive.</p>
<p>The second way is to pick the file yourself. Select the plus sign in the message box. Select Add from Google Drive. The file picker opens. The file picker is the window where you choose a file. Search for the file by name. Then select it. </p>
<p>Picking is safer when you have similar files. You decide exactly what Claude reads.</p>
<p>Know what Claude can read. The Drive help page lists the file types. Claude can read Google Docs, Sheets and Slides. A Doc is a Google text document. A Sheet is a Google spreadsheet. Slides are Google presentations. Claude can read PDFs, which are document files. It can read Word, Excel and PowerPoint files, which come from Microsoft. It can read OpenDocument files, a free file type. It can read PNG and JPEG images, which are picture files. </p>
<p>Other help text says images inside documents are not processed.  Treat images in documents as not read. Put the key figure in the text of the file.</p>
<p>There are two more limits. First, a very large file may reach Claude incomplete. </p>
<p>Second, Claude reads the file's current content each time you send a message. If you edit the file in Drive, the next question sees the change. That is useful. It also means a file can change between two answers. Write down the file's last-edited date in your own records.</p>
<p>Claude's answer is only as good as the file. A contract summary can miss a clause. A clause is one rule in a contract. The clause might sit in a comment, an image or an attached schedule. A comment is a note someone left on the file. A schedule is an extra list added to a contract. Read the clauses that matter yourself.</p>
<p>Someone may ask whether Claude can read comments or suggestions in a file. The answer depends on the connector you use. Suggestions are proposed edits.</p>
<p>The Drive connector page says Claude cannot read a file's comments or suggested edits.  The Docs connector help page describes Claude working with comments in Google Docs.  The two pages differ. So do not rely on either one for an important review. Check the output.</p>
<h3 class="lesson-h">Real-life examples</h3>
<h4>Example 1: Greg Malik, a bookkeeper</h4>
<ul>
<li><strong>Asked:</strong> Greg needed the payment terms and the late fee clause in one client's contract. Payment terms are the rules for when and how a client pays. A late fee is an extra charge for paying late. </li>
<li><strong>Came back:</strong> Claude gave the clause and its section number.</li>
<li><strong>Did:</strong> He checked both against the signed version. The copy in the folder was a draft. Its signature page was a scanned picture. Claude could not read it. </li>
</ul>
<h4>Example 2: Lucía Fernández, a clothing shop owner</h4>
<ul>
<li><strong>Asked:</strong> Lucía asked Claude, "What is our return window for sale items?" A return window is how long a customer can bring an item back. </li>
<li><strong>Came back:</strong> Claude found no answer. The rule sat in a picture inside her Google Doc. Images inside documents are not processed. </li>
<li><strong>Did:</strong> She typed the rule into the text of the document. She asked again. Claude gave the right answer. She checked it against the printed policy.</li>
</ul>
<h4>Example 3: Bea Turner, a wedding planner</h4>
<ul>
<li><strong>Asked:</strong> Bea asked Claude which venues in her venue sheet had room for 120 guests. </li>
<li><strong>Came back:</strong> Claude listed three venues from the sheet. Each one had a room size in the same row.</li>
<li><strong>Did:</strong> She phoned each venue to confirm. She noted the sheet's last-edited date. The sheet changes often.</li>
</ul>
<h3 class="lesson-h">Exercise</h3>
<p>Pick one Google Doc and one Google Sheet from your own Drive. A Doc is a Google text document. A Sheet is a Google spreadsheet. In a new chat, add both with the file picker. Ask for a summary of each. Then check two facts from each summary by opening the file. Write which facts matched and which did not.</p>
<h3 class="lesson-h">Check question</h3>
<p>Can Claude read an image that is pasted inside a Google Doc?</p>
<p><strong>Answer:</strong> No. The help pages say images inside documents are not processed. So put key figures in the text of the file.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 4, $nl$Use Claude in Google Sheets$nl$, 15, $nl$<p><strong>Length:</strong> 15 minutes</p>
<p><strong>Learning objective:</strong> Install the Claude add-on for Google Sheets. Make one edit in the default approval mode. Undo it using version history.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>Connecting Google Sheets works differently from the Drive connector. Claude's help center describes a Sheets add-on. It runs in a sidebar inside the file you have open. A sidebar is a panel at the side of the screen. Think of it as a side menu. The add-on is in beta, an early test version. </p>
<p>First, install it. Open the Claude listing in the Google Workspace Marketplace. A listing is an app's page in the store. Select Install. Choose your Google account. Select Continue. Review the permissions. Select Allow.</p>
<p>If your administrator already installed Claude for you, skip this step. An administrator is the person who manages your company's Google account. </p>
<p>Second, open a sheet. Go to Extensions. Extensions is a menu at the top of the screen. Choose Claude. Then choose Open Claude. If Claude does not appear, reload the file. Reload means refresh the page. Google asks you to allow two permissions the first time. Allow them. Then sign in with your Claude account in the sidebar. </p>
<p>Third, learn what the add-on does. It can explain formulas. It can write and fix formulas. It can build a new tab from an inputs tab. A tab is one sheet inside a spreadsheet file. An inputs tab holds the raw figures. Raw figures are the basic numbers, before any totals. It can clean up messy data, such as dates written in different ways. It can add charts. It can also answer questions without changing the sheet. </p>
<p>Now the safety part. A mode is a setting that changes how Claude behaves. The mode menu in the sidebar starts on Ask before edits. An edit is a change to the sheet. There is also an Accept all edits option. </p>
<p>Keep the default until you trust a task. The help article says changes appear in version history. Version history is Google's record of earlier saved versions. So you can undo changes there. </p>
<p>The add-on has limits. Plan around them.</p>
<ul>
<li>It works only on the file you opened.</li>
<li>It cannot share the file.</li>
<li>It cannot change who owns the file.</li>
<li>Keep the sidebar open while Claude works. If you close it, the task stops.</li>
<li>One action can run up to six minutes. So split big jobs into stages. A stage is one small step of a bigger job.</li>
<li>It cannot create triggers, custom menus or scheduled refreshes. A trigger is an action that starts on its own. A scheduled refresh updates data at set times. Custom menus are menus you add yourself.</li>
<li>It cannot read or edit connected sheets that use BigQuery. BigQuery is a Google database tool. A connected sheet is linked to data outside the sheet. So copy those rows into a regular tab first.</li>
<li>It does not support Word, Excel or PowerPoint files. So convert them to Google formats first. </li>
</ul>
<p>Use Chrome, Edge or Safari. These are web browsers. Firefox is not supported in the beta. </p>
<p>Finally, think about your data. A sheet often holds customer names, prices and pay. The sidebar reads what it needs to answer you. Claude handles what the sidebar reads. So treat the sidebar like any other connector. The help pages do not say how long that content is kept. </p>
<p>Keep personal data out of practice sheets. Work on a copy when you test a new task.</p>
<h3 class="lesson-h">Real-life examples</h3>
<h4>Example 1: Jin Park, an online shop owner</h4>
<ul>
<li><strong>Asked:</strong> Jin keeps monthly expenses in one sheet. He did not understand column F. A column is a line of cells marked with a letter. He asked Claude, "What does column F calculate?" </li>
<li><strong>Came back:</strong> Claude explained the formula. It flagged one cell with a typed number instead of a formula.</li>
<li><strong>Did:</strong> He asked for a summary tab of monthly totals by category. The mode stayed on Ask before edits. So Claude proposed the change and waited. He checked the new tab and accepted it. Later he saw the totals included a refund. A refund is money given back. He opened version history and went back to the earlier version. Then he asked again, with the refund left out. </li>
</ul>
<h4>Example 2: Rosa Delgado, a club treasurer</h4>
<ul>
<li><strong>Asked:</strong> Rosa keeps the membership fees in a sheet. She asked Claude, "Which members have blank cells in the fee column?" </li>
<li><strong>Came back:</strong> Claude listed six names. It changed nothing in the sheet. It only answered the question.</li>
<li><strong>Did:</strong> She checked the list against her bank statement. She typed in the missing payments herself. Then she emailed the members from her own mail app.</li>
</ul>
<h4>Example 3: Ben Carter, a café manager</h4>
<ul>
<li><strong>Asked:</strong> Ben asked Claude to build a tab that adds up weekly milk use. He used the Inputs tab, which holds his daily figures. </li>
<li><strong>Came back:</strong> Claude proposed a new tab with weekly totals. The change waited for Ben's approval.</li>
<li><strong>Did:</strong> He checked two weeks by hand against his delivery notes. The totals matched. He saved a copy of the sheet before he accepted the change.</li>
</ul>
<h3 class="lesson-h">Exercise</h3>
<p>Make a copy of a practice sheet. Do not use your live sheet. A live sheet is one you use for real work. In the copy, open the Claude sidebar. Ask Claude to explain one formula. Then ask it to add a summary tab. Check what it proposes before you accept. Write how you would undo the change if it were wrong. Write where you would look for it.</p>
<h3 class="lesson-h">Check question</h3>
<p>What is the default mode in the Sheets sidebar?</p>
<p><strong>Answer:</strong> Ask before edits.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 5, $nl$A weekly routine across all three$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>Learning objective:</strong> Combine Gmail, Drive and Sheets in one routine. Keep a person in charge of anything that is sent or shared.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>Now combine all three services. Your goal is a routine. A routine is a set of steps you repeat. Run it by hand each week. Do not expect a robot that runs by itself.</p>
<p>Claude does not run on its own schedule. The Sheets add-on cannot create triggers or scheduled refreshes. </p>
<p>Here is a routine that works for many small businesses.</p>
<ul>
<li>Step one. In Sheets, list the unpaid invoices. An invoice is a bill for work done. Include only the ones past their due date. A due date is the day a bill must be paid by.</li>
<li>Step two. In Gmail, find the last email with each client on the list.</li>
<li>Step three. In Drive, check the agreed terms in each client's contract.</li>
<li>Step four. Ask Claude to draft a short reminder for each client. The reminder uses only facts from steps two and three.</li>
<li>Step five. You review every draft. Then you send it from your own email program.</li>
</ul>
<p>Notice who does what. Claude reads and drafts. You decide and send. This matters.</p>
<p>Anthropic is the company that makes Claude. Its pages about Gmail do not agree. The Gmail page says the connector is read-only. The main help article describes approval prompts for send and reply actions. Until the difference is settled, use one simple rule. Do not let Claude send mail for you in this routine. </p>
<p>Label each step with one word: read, draft or act. Any step labelled act needs you to handle it by hand. Sharing a file is an act. So is changing a price, sending a message or deleting a row. A row is one line of a spreadsheet.</p>
<p>Keep a short log. A log is a simple written record. Write the date. Write which client you chased. Write what the draft said. Write whether the client paid. The log shows whether the routine saves time. It also gives you a record if a dispute starts. A dispute is a disagreement.</p>
<p>Last, be honest about the time. The first week will be slower. You check everything then. The routine is worth it only if the checks stay quick.</p>
<h3 class="lesson-h">Real-life examples</h3>
<h4>Example 1: Maya Osei, a freelance designer</h4>
<ul>
<li><strong>Asked:</strong> Each Monday, Maya asked Claude to list unpaid invoices more than fourteen days late. Claude listed four. </li>
<li><strong>Came back:</strong> For each client, Maya turned on Gmail and asked for the last message. Then she turned on Drive and checked the contract for the late-payment clause. Claude drafted four reminders in the chat. Each one quoted the invoice number and the clause. </li>
<li><strong>Did:</strong> She read each reminder. She fixed two dates she knew were wrong. She sent the four reminders from her own mail app. She recorded the four sends in her log.</li>
</ul>
<h4>Example 2: Ruth Abel, a dog-walking business owner</h4>
<ul>
<li><strong>Asked:</strong> Ruth asked Claude which clients had not paid for last month's walks. Her payments sat in one sheet. </li>
<li><strong>Came back:</strong> Claude listed three clients. For each one, Ruth asked Claude to find the last email from that client. </li>
<li><strong>Did:</strong> One client had replied that she was away on holiday. Ruth wrote a short reminder herself for the other two. She read each one before she sent it. She logged all three.</li>
</ul>
<h4>Example 3: Pedro Alvarez, a parent group treasurer</h4>
<ul>
<li><strong>Asked:</strong> Each week, Pedro asked Claude which families had not paid the trip fee. The list was in a sheet. He also asked for the last email from each family. </li>
<li><strong>Came back:</strong> Claude gave a list of five families. It gave a short note on each family's last email.</li>
<li><strong>Did:</strong> He labelled each step read, draft or act. Sending reminders was an act. So he sent them by hand after checking them. He circled the act steps. He wrote his own name next to each one as the checker.</li>
</ul>
<h3 class="lesson-h">Exercise</h3>
<p>Write your own four-step routine. Pick one task you repeat. Examples: chasing payments, a weekly report or checking stock. Label every step read, draft or act. Circle every act. Decide who checks each circled step. Write that person's name or job title.</p>
<h3 class="lesson-h">Check question</h3>
<p>Why will the Sheets add-on not run your routine automatically each week?</p>
<p><strong>Answer:</strong> Its listed limits say it cannot create triggers or scheduled refreshes. So you start the routine by hand.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('connect-claude-work', 6, $nl$Review, disconnect and remove access$nl$, 8, $nl$<p><strong>Length:</strong> 8 minutes</p>
<p><strong>Learning objective:</strong> Check each connection. Disconnect it in Claude. Remove Google-side access.</p>
<h3 class="lesson-h">Lesson script</h3>
<p>Access is only safe if you check it. Access means the right to reach an account's data. This module gives you the steps. It also gives a short routine to repeat every month.</p>
<p>Start in Claude. Go to Customize. Then choose Connectors. Select Gmail or Google Drive under Your connectors. From that page, you can set tool permissions, disconnect or remove. </p>
<p>A three-dot menu is the button with three dots. Disconnect signs Claude out of the service. The connector stays in your list, with a Connect button. Remove takes the connector off your account. Open Remove from the three-dot menu. </p>
<p>Next, remove access on Google's side. Claude's help article gives these steps.</p>
<ol>
<li>Go to myaccount.google.com/connections.</li>
<li>Find the Claude connection.</li>
<li>Open its settings.</li>
<li>Choose Delete all connections. </li>
</ol>
<p>Do this if you want to be sure. Google then stops Claude from signing in with that account. You can also do this if you are leaving the account for good.</p>
<p>For the Sheets add-on, the picture is less clear. The help article explains removal for administrators. An administrator manages the Google account for a company. They open the Google Admin console. This is the control panel for Google Workspace. They go to the Marketplace apps list. They select Claude. Then they choose Uninstall app. Uninstall means remove.</p>
<p>The article does not describe removal for individual users.  If you are an individual user, check your Marketplace apps. See if Claude still shows. Ask your administrator. Check Google's help pages. Do this before you assume the add-on is gone.</p>
<p>Finally, think about chats. Deleting a chat also deletes the connector data pulled into it.  If you shared a chat, delete it when the work is done.</p>
<p>Now run the review. Write down each connected service. Write what it can read. Write how approvals are set. Write the date you last reviewed it. Write whether you removed it.</p>
<p>Repeat the review once a month. Also repeat it after any change of staff or device.</p>
<h3 class="lesson-h">Real-life examples</h3>
<h4>Example 1: Hannah Price, a tutoring business owner</h4>
<ul>
<li><strong>Asked:</strong> Hannah asked herself, "Can the shared laptop still reach my business Drive?" A tutor had just left. She had used that laptop for weeks.</li>
<li><strong>Came back:</strong> The laptop could still reach the Drive. Google still listed a Claude connection on her account. </li>
<li><strong>Did:</strong> She opened Customize, then Connectors. She selected Google Drive and chose Disconnect. She checked the Google connections page and removed the Claude connection there. She deleted the chats that had pulled in tutor payment files. She wrote the date in her access log.</li>
</ul>
<h4>Example 2: Ibrahim Yusuf, a sole trader</h4>
<ul>
<li><strong>Asked:</strong> Ibrahim sold his old laptop. He asked himself, "Which Claude connections are still on my account?"</li>
<li><strong>Came back:</strong> Gmail and Google Drive were both still connected. </li>
<li><strong>Did:</strong> He chose Disconnect for both in Claude. Then he removed the Claude connection on the Google connections page. He deleted the chats he had used for his tax questions. He wrote the date in his review notes. </li>
</ul>
<h4>Example 3: Chen Wei, an office manager at a five-person firm</h4>
<ul>
<li><strong>Asked:</strong> A staff member left. Chen Wei asked, "Does the Claude add-on in our Sheets still show?"</li>
<li><strong>Came back:</strong> She was not the administrator. She could not remove the add-on herself. The help article describes removal by an administrator. </li>
<li><strong>Did:</strong> She asked the administrator to open the Marketplace apps list and uninstall Claude. She wrote the date in the access review. She added the review to her monthly routine. </li>
</ul>
<h3 class="lesson-h">Exercise</h3>
<p>Complete an access review for your own setup. Fill in the table on the worksheet. Write one line for each service. For each service, write its approval setting, what it can read and the review date. Note whether you removed it. If you skip your real account, write what you would do instead.</p>
<h3 class="lesson-h">Check question</h3>
<p>Which Google page lists the connections you can remove?</p>
<p><strong>Answer:</strong> myaccount.google.com/connections, where you open the Claude connection and choose Delete all connections.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 1, $nl$What a sales call is for$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>What you will learn:</strong> A sales call should lead to a clear decision. A clear "no" counts as a good result.</p>
<h3 class="lesson-h">Lesson</h3>
<p>A sales call has one job. It helps you and the buyer make a clear decision. The decision can be yes, no, or a next step. A next step is one action you both agree to take.</p>
<p>A sales call is not a successful pitch. It is also not a deal forced through at any cost.</p>
<p>A research group at Harvard University studies how people make deals. A negotiation is a talk where two sides try to reach a deal. The group describes a fair way to negotiate. It is called principled negotiation. It has four moves [S1].</p>
<ul>
<li>Keep feelings apart from the issue.</li>
<li>Focus on the reasons behind a demand, not the demand itself.</li>
<li>Invent options before you settle. Invent here means think up new choices first.</li>
<li>Agree on fair standards before you argue about numbers [S1].</li>
</ul>
<p>You do not need a formal negotiation for these ideas. They help you run a normal sales call.</p>
<p>Start by splitting two things. The buyer's request is called their position. The reason behind it is called their interest.</p>
<p>A buyer may say, "I need something cheaper." The real need might be fewer missed appointments. Or a front desk that is not overloaded.</p>
<p>If you only argue about the request, you end up haggling. Haggling means arguing back and forth over price. It is like bargaining at a market stall. If you understand the reason, you may find a fair option. One that works for both of you.</p>
<p>Every call needs three goals.</p>
<ol>
<li>Find out if the buyer has the problem your offer solves. If not, say so. Then stop the pitch.</li>
<li>Check that your offer solves that problem. Use its real price and terms.</li>
<li>Leave with a clear decision or a set next step.</li>
</ol>
<p>A call that ends in a no the buyer understands is good. A call that ends in a yes the buyer does not understand is bad. A bad yes often comes back as a refund request, a cancellation or a complaint. (Opinion. No reliable source found.)</p>
<p>Avoid three things.
1. Do not treat silence as agreement. Silence means the buyer says nothing.
2. Do not fill gaps with claims you cannot back up. To back up a claim means to prove it.
3. Do not use pressure. Pressure includes fake deadlines, false scarcity and guilt.</p>
<p>Scarcity means making something seem rare. Urgency means pushing someone to act now. Consumer rules are laws that protect shoppers. Many places treat false urgency as unfair [S3][S4]. False urgency means faking a need to hurry. It is like a sign that says "Sale ends tonight" when it does not.</p>
<p>Sticking to true facts protects the buyer and you.</p>
<p>Before any call, write one sentence. It says what you want to find out. If you cannot write it, you are not ready to call.</p>
<p>Next, open the worksheet and complete Exercise 1.</p>
<h3 class="lesson-h">Three real examples</h3>
<p><strong>Example 1: Meena's first email.</strong> Meena sells online booking for dental clinics. She met Dr. Sana Malik briefly at a conference. Meena then emailed her.</p>
<blockquote>
<p>Subject: 20 minutes on your booking system?</p>
<p>Dr. Malik,</p>
<p>Thank you for your reply at the conference. I would like 20 minutes next week. I want to learn how patients book and change appointments today. If it could help, I will show you the price and terms. If it would not help, I will tell you that too. Would a Tuesday or Thursday afternoon suit you?</p>
<p>Meena Iyer
Iyer Booking Systems</p>
</blockquote>
<p>Why this works: It says why she is calling. It says how long the call lasts. It says a "no" is fine. It makes no claim about results. It sets no deadline.</p>
<p>What happened next: Dr. Malik agreed to a Thursday call.</p>
<p><strong>Example 2: Ben Adeyemi, maths tutor.</strong> Ben teaches maths to school students. He met a parent, Mrs. Lin, at a school open day. He phoned her the next week.</p>
<blockquote>
<p><strong>Ben:</strong> Does your son find maths hard in tests?</p>
<p><strong>Mrs. Lin:</strong> Yes. He freezes during exams.</p>
<p><strong>Ben:</strong> Thank you. Let's check whether my lessons fit that.</p>
<p><strong>Mrs. Lin:</strong> He already has a tutor. I am happy with her.</p>
<p><strong>Ben:</strong> Thank you. That sounds like it is working. I will not call again.</p>
</blockquote>
<p>What happened next: Ben wrote "Not a fit" in his notes. He moved on to his next call. He did not push.</p>
<p><strong>Example 3: Hannah Cole, freelance graphic designer.</strong> A freelancer works for several clients, not one boss. Hannah designs logos and menus. Dan Brooks owns a small cafe.</p>
<blockquote>
<p><strong>Dan:</strong> I want a cheaper logo.</p>
<p><strong>Hannah:</strong> What would a cheaper logo help you do?</p>
<p><strong>Dan:</strong> Customers never read our menu board.</p>
<p><strong>Hannah:</strong> A new logo may not fix that. A new menu design might help. Would you like a quote for it? A quote is a written price offer.</p>
<p><strong>Dan:</strong> Yes, send it.</p>
</blockquote>
<p>What happened next: Hannah sent the menu quote that afternoon. The logo was never discussed again. Dan's position was "cheaper logo." His interest was customers who read the menu.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Write your three goals. Use one sentence each. Then write one answer a buyer could give that means "not a fit." Accept that answer. Do not push.</p>
<h3 class="lesson-h">Check question</h3>
<p><strong>Question:</strong> Which is the best sign that a sales call went well?</p>
<ul>
<li>A. The buyer said yes.</li>
<li>B. A clear decision, yes, no or a next step, based on accurate information.</li>
<li>C. The buyer said they will think about it.</li>
</ul>
<p><strong>Answer:</strong> B. A yes or no helps only if the buyer understood the price, terms and fit. "I will think about it" with no next step is not a decision.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 2, $nl$The five-part call$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>What you will learn:</strong> Run a sales call in five parts. Use this order: opening, agenda, discovery, offer, decision.</p>
<h3 class="lesson-h">Lesson</h3>
<p>A good call has five parts. Do them in this order.</p>
<ol>
<li><strong>Opening.</strong> Say who you are. Say why you are calling. Use one or two sentences.</li>
<li><strong>Agenda and permission.</strong> Say what the call will cover. Say how long it will take. Ask if that works.</li>
<li><strong>Discovery.</strong> Ask about the buyer's situation and problems. Listen fully before you ask the next question.</li>
<li><strong>Offer.</strong> Connect what you sell to the problems the buyer named. Then state the price and terms in full.</li>
<li><strong>Decision and next step.</strong> Ask a direct question. A direct question has clear answers. Agree on one specific next step. Or agree there is none.</li>
</ol>
<p><strong>Opening.</strong> Keep it short and honest. For example: "Thanks for the time. I want to learn how your bookings work today. Then I will see whether our setup would help. If it would not, I will say so."</p>
<p><strong>Agenda.</strong> Asking permission gives the buyer control. That is part of a fair conversation. (Opinion. No reliable source found.)</p>
<p><strong>Discovery.</strong> Ask about the problem first. Then describe your solution. SPIN Selling is a widely used sales method. A sales method is a set of steps for selling. Its makers studied 35,000 sales calls to build it [S6]. That makes it a useful place to read more. This course uses a simpler habit. Ask about the problem first.</p>
<p>Good questions are open. An open question needs more than a yes or no.
- "How do patients book at the moment?"
- "What happens when a booking goes wrong?"</p>
<p>Weak questions push the buyer toward a yes.
- "Would you like to buy today?"
- "Our system is the best, right?"</p>
<p>After the buyer answers, sum up what you heard. To sum up means to repeat the main points briefly. Ask if your summary is right. Fix it if it is wrong.</p>
<p><strong>Offer.</strong> Describe only what the buyer needs for the problem they named. Then state the full price and terms. Module 4 covers this part in detail.</p>
<p><strong>Decision.</strong> Ask a direct question. Include a real "no" as an answer.</p>
<p>"Would you like to go ahead on these terms? Or would you like the written terms first? If it is not the right fit, that is fine to say."</p>
<p>Then agree on a specific next step, with a date. If there is no next step, say so.</p>
<p><strong>Time guide.</strong> On a 20-minute call, spend about 5 minutes on the opening and the questions. Let the buyer talk most of that time. (Opinion. No reliable source found.) Change this for your own market. A market is the group of buyers you sell to.</p>
<p>After every call, list which of the five parts happened. A missing part shows what to fix next time.</p>
<h3 class="lesson-h">Three real examples</h3>
<p><strong>Example 1: Meena and Dr. Malik.</strong> Meena had a 20-minute call with Dr. Malik. Her opening was short and honest.</p>
<blockquote>
<p><strong>Meena:</strong> Thanks for the time, Dr. Malik. I want to learn how appointments work at your clinic today. Then I will see if our setup would help. Does 20 minutes still work?</p>
<p><strong>Sana:</strong> Yes, go ahead.</p>
<p><strong>Meena:</strong> I will cover how bookings happen now. Then where they go wrong. Then the setup, with its price and terms. Then you decide. Is that fine?</p>
<p><strong>Sana:</strong> Fine.</p>
<p><strong>Meena:</strong> How do patients book at the moment?</p>
<p><strong>Sana:</strong> Mostly by phone. The front desk takes the calls.</p>
<p><strong>Meena:</strong> What happens when a booking goes wrong?</p>
<p><strong>Sana:</strong> Double bookings. Last month a patient came in for a crown slot. We had already given it to someone else.</p>
<p><strong>Meena:</strong> What does that cost you when it happens?</p>
<p><strong>Sana:</strong> An empty chair. And the front desk spends an hour sorting it out.</p>
<p><strong>Meena:</strong> So the problem is double bookings, and the front desk time they take. Have I got that right?</p>
<p><strong>Sana:</strong> Yes.</p>
<p><strong>Meena:</strong> Our setup shows online booking to patients. It blocks a slot once someone takes it. What would make this not worth it for you?</p>
<p><strong>Sana:</strong> If patients will not use a website.</p>
<p><strong>Meena:</strong> That is fair. Some patients will always phone, so the front desk stays in the loop. The setup is a one-time USD 300 fee. Support is USD 40 a month. The first-year total is USD 780. Full terms are in writing. Would you like me to send them today? Or would a call with your office manager next week help more?</p>
<p><strong>Sana:</strong> Send the terms. I will reply by Friday.</p>
<p><strong>Meena:</strong> Agreed. I will send them today.</p>
</blockquote>
<p>What happened next: Meena sent the written terms that day. Dr. Malik planned to reply by Friday.</p>
<p><strong>Example 2: Tomas Reyes, bike repair shop owner.</strong> Tomas sells a yearly bike check plan to schools. He phoned Mrs. Kaur, who runs the office at a primary school.</p>
<blockquote>
<p><strong>Tomas:</strong> Thanks for the time, Mrs. Kaur. I want to learn how school bike repairs work today. Then I will see if our plan would help. Does 15 minutes work?</p>
<p><strong>Mrs. Kaur:</strong> Yes.</p>
<p><strong>Tomas:</strong> What happens when a school bike breaks?</p>
<p><strong>Mrs. Kaur:</strong> Parents call me. I phone a shop. It can take a week.</p>
<p><strong>Tomas:</strong> So the wait is the problem. Is that right?</p>
<p><strong>Mrs. Kaur:</strong> Yes.</p>
<p><strong>Tomas:</strong> Our plan includes one safety check a year for each bike. Repairs and parts cost extra. Would you like the price in writing?</p>
<p><strong>Mrs. Kaur:</strong> Yes, please send it.</p>
</blockquote>
<p>What happened next: Tomas sent the price that day. He listed what was not included, too.</p>
<p><strong>Example 3: Ben Adeyemi and Mr. Okoro.</strong> Ben phoned Mr. Okoro, a parent. Mr. Okoro's daughter is 14. Ben wanted to learn what worried him.</p>
<blockquote>
<p><strong>Ben:</strong> Thanks for your time, Mr. Okoro. I want to learn what worries you about maths. Then I will say whether my lessons would help. Is 15 minutes fine?</p>
<p><strong>Mr. Okoro:</strong> Yes.</p>
<p><strong>Ben:</strong> What has changed in your daughter's maths this year?</p>
<p><strong>Mr. Okoro:</strong> Her marks dropped. New teacher, lots of homework.</p>
<p><strong>Ben:</strong> So the marks and the homework are the problem. Have I got that right?</p>
<p><strong>Mr. Okoro:</strong> Yes.</p>
<p><strong>Ben:</strong> I teach in short sessions after school. Would a trial lesson help you decide?</p>
<p><strong>Mr. Okoro:</strong> Yes, next week.</p>
</blockquote>
<p>What happened next: Ben booked a trial lesson for the next week. He said he would send the price with the booking.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Write your opening and agenda in under 60 words. Then write five open questions for your buyer. Mark any question that a yes or no could answer. Rewrite each one you marked.</p>
<h3 class="lesson-h">Check question</h3>
<p><strong>Question:</strong> Which discovery question is best?</p>
<ul>
<li>A. "Would you like to buy today?"</li>
<li>B. "How do patients book at the moment, and what goes wrong?"</li>
<li>C. "Our system is the best, right?"</li>
</ul>
<p><strong>Answer:</strong> B. It asks about the buyer's situation and problem now. A and C push for a yes before the buyer names a need.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 3, $nl$Drafting the script with AI$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>What you will learn:</strong> Draft a call script with an AI assistant. Use facts from your own business. Remove any claim you cannot support.</p>
<h3 class="lesson-h">Lesson</h3>
<p>An AI assistant is a chat tool that writes text for you. It can draft a call script in minutes. A draft is a first version.</p>
<p>Think of the AI as a new helper on their first day. They know nothing about your shop. They do not know your prices, customers or terms. If you give no facts, they fill the gaps. They may write claims that sound right but are false. Your job is to give the facts. Then you check the draft.</p>
<p>A prompt is the message you type to the AI. It holds your instructions.</p>
<p><strong>Step 1: Write your fact sheet first.</strong> A fact sheet is a list of true facts about your offer. Think of it as a recipe card with exact amounts. Include the offer and its price. Include what is included and what is excluded. Excluded means not included. Include billing, renewal, cancellation and refunds. Renewal means the service starts again on its own. Include the buyer's type of business and their problems. Use the fact sheet in Part A of the worksheet.</p>
<p><strong>Step 2: Write the rules in your prompt.</strong> Tell the assistant:
- Use only the facts I give.
- Write [FACT NEEDED] where a fact is missing. This is a label, like a sticky note that says "missing."
- Do not make up numbers, customers, results, discounts or deadlines. A discount is a lower price.
- Use no words that make the offer seem rare or urgent.
- Use the five-part structure from Module 2.</p>
<p><strong>Step 3: Check the draft one line at a time.</strong> Mark each line in one of three ways.
- <strong>From your facts.</strong> Keep it.
- <strong>A question.</strong> Keep it if it helps the buyer talk.
- <strong>An unsupported claim.</strong> A claim with no proof. Delete it, or change it to a question.</p>
<p><strong>Step 4: Read it aloud.</strong> If a line sounds like a promise you could not keep, remove it. (Opinion. No reliable source found.)</p>
<p><strong>Scarcity and urgency.</strong> Do not keep lines like these:
- "Only three spots left."
- "The offer ends tonight."
- "The price rises on Friday."</p>
<p>Keep such a line only if it is true and you can show proof.</p>
<p>Dark patterns are tricks in apps and websites. They push people to act. India's dark patterns guidelines define false urgency. False urgency fakes a need to hurry, to push an immediate purchase [S3]. The EU is the European Union. Its Unfair Commercial Practices Directive is European consumer law. A directive is a type of EU law. Its Annex I is a list attached to the law. It lists banned practices. One banned practice is falsely saying a product is only available for a very limited time. The aim is to force an immediate decision [S4].</p>
<p><strong>Statistics and results.</strong> A statistic is a number from a study or a count. Do not use one unless you have a source to show. Do not use a customer count or a result without proof. If you have none, ask a question instead. Try: "What would a good result look like for you?"</p>
<p><strong>Privacy.</strong> Do not paste a real customer's personal details into an AI tool. Do not paste a private contract either. First, check the tool's data settings. Data settings control how the tool handles what you type. Use placeholders instead, such as [Buyer name]. A placeholder is a stand-in word, like a blank line on a form. (General advice. See <code>verify-list.md</code>.)</p>
<h3 class="lesson-h">Three real examples</h3>
<p><strong>Example 1: Meena's first AI draft.</strong> Meena typed this prompt. Her facts came first. Her rules came next.</p>
<blockquote>
<p>Write a 20-minute sales call script for Iyer Booking Systems. Use only these facts.
Offer: online booking setup for dental clinics.
Setup fee: USD 300, paid once.
Support: USD 40 a month, billed monthly. Cancel any time with 30 days written notice.
Excludes hardware and more than two training sessions.
Setup takes 14 working days after the clinic sends its service list.
Buyer: Dr. Sana Malik, three-chair clinic, has double bookings.
Rules: do not invent numbers, customers, results, discounts or deadlines.
No scarcity or urgency wording.
Use five parts: opening, agenda, discovery questions, offer with price and terms, decision and next step.
Mark any missing fact [FACT NEEDED].</p>
</blockquote>
<p>The AI draft had three lines she could not use.</p>
<blockquote>
<p>"Our setup has helped many clinics cut double bookings by half."</p>
<p>"Only three setup slots are left this month, so I would decide this week."</p>
<p>"If you sign today, you get the first month of support free."</p>
</blockquote>
<p>Meena's review:
- "Helped many clinics cut double bookings by half." This is a made-up statistic and result. <strong>Deleted.</strong>
- "Only three setup slots are left this month." This is made-up scarcity. Her calendar shows no such limit. <strong>Deleted.</strong>
- "First month of support free." This is a term she never offered. <strong>Deleted.</strong> If she offers it later, she must decide it first. Then she adds it to the price block.
- "Save your front desk hours." This promises a result. <strong>Rewritten</strong> as a question: "How much front desk time do double bookings take?"</p>
<p>Her fixed offer line: "The setup is a one-time USD 300 fee. Support is USD 40 a month. I will give you the first-year total and the terms in writing."</p>
<p>What happened next: She used the rewritten question on the call. It opened the talk about the front desk.</p>
<p><strong>Example 2: Ben Adeyemi's tutoring script.</strong> Ben wrote a fact sheet for his maths lessons. He asked the AI for an opening line. The AI wrote two lines he could not prove.</p>
<blockquote>
<p>"Parents love my teaching."</p>
<p>"Only two places are left this term."</p>
</blockquote>
<p>Ben checked his diary. He had four free places. He had no reviews to show. He deleted both lines. He changed the first one to a question: "What would help your son most in maths?"</p>
<p>What happened next: His script kept three true lines. He used the question with his next parent.</p>
<p><strong>Example 3: Hannah Cole's menu script.</strong> Hannah asked the AI to draft a script for a menu design offer. The AI wrote two lines she could not support.</p>
<blockquote>
<p>"My clients see sales rise by half after a new menu."</p>
<p>"Let's book today before my schedule fills."</p>
</blockquote>
<p>Hannah had no proof for the first line, so she deleted it. Her calendar had space all month, so the second line faked urgency. She deleted it too. She wrote a question instead: "What would a new menu change for your cafe?"</p>
<p>What happened next: She used that question to start the talk with Dan. He had said customers never read the board.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Build your own prompt from your fact sheet. Use the rules above. Run the prompt. Mark each line of the draft. Use three labels: "from facts," "question" or "unsupported claim." Delete or rewrite the unsupported ones. Count how many you removed.</p>
<h3 class="lesson-h">Check question</h3>
<p><strong>Question:</strong> The AI draft says, "Only three spots left this month." What should you do?</p>
<ul>
<li>A. Keep it, because it sounds persuasive.</li>
<li>B. Delete it, unless it is true and you can show proof.</li>
<li>C. Change it to "almost sold out".</li>
</ul>
<p><strong>Answer:</strong> B. The original line and option C both fake scarcity. Only a true limit that you can prove is allowed. Even then, do not use it to rush the decision.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 4, $nl$Price and terms, said plainly$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes</p>
<p><strong>What you will learn:</strong> State every cost and term before you ask for a decision. Say them on the call and in writing.</p>
<h3 class="lesson-h">Lesson</h3>
<p>An honest price is the total cost the buyer will pay. It is not the lowest monthly figure you can show.</p>
<p>Drip pricing means showing a low price first. Then you add costs later, one at a time. It is like a leaking tap. The costs drip out slowly. India's dark patterns guidelines define drip pricing. They say it means not revealing the full price. They also say it means revealing cost parts at different stages [S3]. The UK's Competition and Markets Authority, or CMA, is a regulator. A regulator is an official body that enforces the rules. The CMA enforces consumer law in the UK. It says the new consumer law bans drip pricing [S5]. Your sales call should not do this either.</p>
<p><strong>The price block.</strong> A price block is the full list of costs. Say these eight items on every call. Then send them in writing.</p>
<ol>
<li><strong>Upfront cost.</strong> The cost paid at the start. This is the setup fee, deposit or first payment. A deposit is money paid first to hold a place. Say when it is due.</li>
<li><strong>Recurring cost.</strong> A cost that repeats on a schedule, like a gym membership. This is the monthly or yearly fee. Say when billing starts.</li>
<li><strong>First-year total.</strong> Add the upfront cost and twelve months of recurring fees. Or use the period that applies.</li>
<li><strong>Renewal.</strong> Starting again on its own. Say whether it renews. Say how the buyer is told before any change.</li>
<li><strong>Cancellation.</strong> How the buyer stops the service. Give the notice period. This is how early they must say so. Say whether a refund applies.</li>
<li><strong>Refund.</strong> Money given back. State the rules for when money is returned.</li>
<li><strong>Exclusions.</strong> Things not included. Say what they cost if the buyer asks for them.</li>
<li><strong>Tax.</strong> Say "plus any tax that applies." Tax is money added to the price for the government. Check your local tax rules first (see <code>verify-list.md</code>).</li>
</ol>
<p>After you say the block, ask: "Does anything in that need changing before you decide?"</p>
<p><strong>What to avoid:</strong>
- "It is only a few dollars a day." This hides the total.
- "Most people do not read the terms." This is a reason to write terms clearly. It is not a reason to skip them. Terms are the rules of the deal.
- "We will sort out the rest later." If you cannot state a term, find out first. Do not promise it.</p>
<p><strong>Keep it the same everywhere.</strong> The price block on the call, the quote, the invoice and the website should match. A quote is a written price offer. An invoice is a bill. Mismatches often lead to complaints. (Opinion. No reliable source found.)</p>
<h3 class="lesson-h">Three real examples</h3>
<p><strong>Example 1: Meena and Dr. Malik.</strong> Meena said her price section on the call. Here is her version.</p>
<blockquote>
<p>"Here are all the costs. The setup fee is USD 300, paid once before setup starts. Support is USD 40 a month, billed monthly from the first month after setup. The first-year total is USD 780. You can cancel any time with 30 days written notice. If setup is not finished in 14 working days, the setup fee is refunded in full. The 14 days start when you send your service list. This applies only for reasons on our side. Hardware is not included. Training is up to two sessions. Plus any tax that applies. Does anything there need changing before you decide?"</p>
</blockquote>
<p>Now the version Meena rejected:</p>
<blockquote>
<p>"It is only USD 40 a month, which is less than a coffee a day. You will barely notice it. Most of our clients never read the cancellation part."</p>
</blockquote>
<p>That version hides the setup fee. It gives no total. It does not state cancellation. It discourages reading the terms. It is drip pricing, spoken out loud.</p>
<p>What happened next: Dr. Malik asked two questions about the refund. Meena answered each one from the written terms.</p>
<p><strong>Example 2: Tomas Reyes and Mrs. Kaur.</strong> Tomas sells a yearly bike check plan to schools. The plan covers up to 10 bikes.</p>
<blockquote>
<p><strong>Mrs. Kaur:</strong> What is the total?</p>
<p><strong>Tomas:</strong> Nothing up front. The yearly fee is USD 180 for up to 10 bikes. It is billed once a year, at the start of the school year.</p>
<p><strong>Mrs. Kaur:</strong> What is not included?</p>
<p><strong>Tomas:</strong> Repairs and parts. I quote those first. You approve each one before I start.</p>
<p><strong>Mrs. Kaur:</strong> Can I cancel?</p>
<p><strong>Tomas:</strong> Yes. Give 60 days' written notice.</p>
<p><strong>Mrs. Kaur:</strong> Please send me that in writing.</p>
</blockquote>
<p>What happened next: Tomas sent the written terms that afternoon. Mrs. Kaur said she would take them to the school board.</p>
<p><strong>Example 3: Hannah Cole and Dan Brooks.</strong> Hannah's menu design quote was USD 350. Dan asked if that was everything.</p>
<blockquote>
<p><strong>Dan:</strong> Is that everything?</p>
<p><strong>Hannah:</strong> Here is the full list. The price is USD 350. Half is paid to start. Half is paid on delivery. Two rounds of changes are included. Each extra round costs USD 40. Printing is not included. You pay the printer directly.</p>
<p><strong>Dan:</strong> That is clearer than the other quote. I want to compare it first.</p>
<p><strong>Hannah:</strong> Of course. I will send the quote in writing today. I am happy to answer any questions.</p>
</blockquote>
<p>What happened next: Hannah sent the written quote that day. Dan said he would compare it first. Hannah did not push him.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Write your own price block with the eight items above. Write the first-year total as a number. Say the block aloud. Aim for under 90 seconds. If it takes longer, it may be too hard to follow. Simplify it.</p>
<h3 class="lesson-h">Check question</h3>
<p><strong>Question:</strong> The buyer asks for the total cost. Which reply is honest?</p>
<ul>
<li>A. "It depends. Let's talk about that later."</li>
<li>B. State the upfront cost. State the recurring cost. State the first-year total. Then ask whether that works for them.</li>
<li>C. "Most clients never ask about the total."</li>
</ul>
<p><strong>Answer:</strong> B. It gives the full cost in one place. Drip-pricing rules aim to stop hidden costs. A and C avoid the question.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 5, $nl$Handling objections honestly$nl$, 14, $nl$<p><strong>Length:</strong> 14 minutes</p>
<p><strong>What you will learn:</strong> Answer common objections with true facts. Admit when you cannot help. Do not use pressure or made-up offers.</p>
<h3 class="lesson-h">Lesson</h3>
<p>An objection is a reason the buyer gives for saying no. Treat it as information. It tells you what the buyer needs. Do not treat it as a fight to win.</p>
<p><strong>The honest method:</strong>
1. <strong>Listen fully.</strong> Do not start answering while the buyer is still talking.
2. <strong>Name the concern back.</strong> Say it in your own words. For example: "It sounds like cash in the first month is the tight part."
3. <strong>Find the reason behind the request.</strong> A demand like "lower the price" may come from a need. The need might be steady cash flow. Steady cash flow means money comes in on time. Or the need might be certainty about the first three months. Negotiation research separates the stated position from the real interest [S1].
4. <strong>Answer with true facts.</strong> Or say clearly what you cannot change.
5. <strong>Check.</strong> Ask if your answer helps with the concern.</p>
<p>Chris Voss wrote a book on negotiation [S7]. Naming a concern is a technique linked to that book. A technique is a method for doing something. The exact method in the book has not been checked for this course (see <code>verify-list.md</code>).</p>
<p><strong>Common objections and honest answers:</strong>
- <strong>"Too expensive."</strong> Ask what the cost is for. Repeat the price block. Offer only real options you are allowed to give. State their terms. If there is no option, say so.
- <strong>"We already have a tool."</strong> A tool is software that does a job. Ask what the current tool does not cover. If there is a real gap, explain it. If the tool covers the need, say so. Then stop.
- <strong>"Send me something and I'll think."</strong> Ask what they want to think through. Then send the terms that answer that point.
- <strong>"Not now."</strong> Ask when would be better, and why. Agree on a follow-up date. Or agree to stop.
- <strong>"Your competitor is cheaper."</strong> A competitor is another company that sells something similar. Compare what each offer includes. If the cheaper one meets the need, the buyer may choose it.</p>
<p><strong>Rules for honest answers:</strong>
- Do not invent a discount, a bonus or a faster setup. Do not promise what you cannot deliver.
- Do not offer a deadline to change the buyer's mind.
- Do not repeat the same pitch louder. Ask one question instead.
- A "not a fit" answer is a good outcome. It means the offer is wrong for this buyer. Say it, then stop. It protects the buyer's money and your good name. (Opinion. No reliable source found.)</p>
<h3 class="lesson-h">Three real examples</h3>
<p><strong>Example 1: Meena and Dr. Malik.</strong> Dr. Malik raised three objections. Her software vendor is the company that makes the booking tool she already uses.</p>
<blockquote>
<p><strong>Sana:</strong> USD 300 up front is a lot for us right now.</p>
<p><strong>Meena:</strong> It sounds like cash in the first month is the tight part. Is that right?</p>
<p><strong>Sana:</strong> Yes. We had a slow spring.</p>
<p><strong>Meena:</strong> I cannot change the setup fee on this offer. It is paid once. The monthly fee starts only after setup. Tell me which month works better. I will say honestly whether it fits our timetable.</p>
<p><strong>Sana:</strong> We already use a booking tool from our software vendor.</p>
<p><strong>Meena:</strong> So the question is whether it covers online booking and blocks double bookings. Does it?</p>
<p><strong>Sana:</strong> Not really. Patients cannot book online.</p>
<p><strong>Meena:</strong> Then the gap is online booking. If your current tool covers phone and front desk bookings well, you may not need us. I would rather you know that now.</p>
<p><strong>Sana:</strong> Send me something and I will think about it.</p>
<p><strong>Meena:</strong> Happy to send the terms. What would you like to think through? Then I can send the right thing.</p>
<p><strong>Sana:</strong> Whether the monthly fee is worth it.</p>
<p><strong>Meena:</strong> The written terms show the monthly cost and what it covers. If it is not worth it to you, that is a fair answer. I will send the terms now.</p>
</blockquote>
<p>What happened next: Meena sent the terms that day.</p>
<p><strong>Example 2: Ben Adeyemi and Mr. Chen.</strong> Mr. Chen's daughter needs maths help. He had a quote from another tutor. That tutor charges less per hour.</p>
<blockquote>
<p><strong>Mr. Chen:</strong> Another tutor charges less per hour.</p>
<p><strong>Ben:</strong> So the price per hour matters most. Is that right?</p>
<p><strong>Mr. Chen:</strong> Yes.</p>
<p><strong>Ben:</strong> I do not know what she includes. Let's compare them side by side. Mine has four lessons a month. Please check what hers includes.</p>
<p><strong>Mr. Chen:</strong> Oh. My daughter needs regular lessons. Two a month would not be enough.</p>
<p><strong>Ben:</strong> Then the cheaper option may not meet your need. Either choice is fine.</p>
</blockquote>
<p>What happened next: Mr. Chen booked four lessons a month with Ben. He said the cheaper tutor was not right for his daughter.</p>
<p><strong>Example 3: Tomas Reyes and Mrs. Kaur, "not now."</strong> Mrs. Kaur liked the plan. She had no budget this term.</p>
<blockquote>
<p><strong>Mrs. Kaur:</strong> Not this term. The budget is set.</p>
<p><strong>Tomas:</strong> When would be a better time, and why?</p>
<p><strong>Mrs. Kaur:</strong> After the budget review in June. That is when the school checks its spending.</p>
<p><strong>Tomas:</strong> Thank you. I will call you in June. If the answer is still no, I will stop there.</p>
</blockquote>
<p>What happened next: Tomas wrote June in his calendar. He sent no messages before then.</p>
<h3 class="lesson-h">Exercise</h3>
<p>List the five objections you hear most often. Write an honest answer for each. Use two or three sentences. Include at least one answer that says, "this may not be the right fit for you."</p>
<h3 class="lesson-h">Check question</h3>
<p><strong>Question:</strong> The buyer says, "Your competitor is cheaper." Which reply is best?</p>
<ul>
<li>A. "Their quality is low."</li>
<li>B. "Let's compare what each one includes. If the cheaper option meets your need, it is fine to go with them."</li>
<li>C. "I can match their price, but only today."</li>
</ul>
<p><strong>Answer:</strong> B. It invites a fair comparison. It accepts an honest outcome. A makes a claim about a competitor with no proof. C ties a deal to a false deadline.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('the-call-that-closes', 6, $nl$Follow-up and the honest close$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes</p>
<p><strong>What you will learn:</strong> Send a written recap after a call. Ask a direct question about next steps. End the follow-up honestly if the buyer does not reply.</p>
<h3 class="lesson-h">Lesson</h3>
<p><strong>Send the recap the same day.</strong> Write it while the call is fresh. Include what you discussed. Copy the price block word for word from your call. Include what the buyer said they need. Include open questions and the agreed next step. Say what happens if they say no. (Opinion. No reliable source found.)</p>
<p><strong>Close with a direct question.</strong> To close means to ask for a clear decision. A direct question has clear answers, like yes or no. For example: "Would you like to go ahead on these terms?" Avoid pressure questions. One example is "Are you ready to commit?" To commit means to promise to buy. Another is "Shall I book you in before I lose the slot?" That second one invents scarcity. It fakes a sense that a place is almost gone. Never use it.</p>
<p><strong>Follow-up rhythm.</strong> Send one follow-up after the date the buyer agreed. If there is no reply, send one more. It should restate the next step. It should ask if they want to continue. Then stop, unless they reply. (Opinion. No reliable source found.) Repeated messages can feel like pressure. This is true after a clear no, or after silence.</p>
<p><strong>End the sequence well.</strong> A sequence is a series of messages sent in order. A short closing message respects the buyer. For example: "I will stop sending messages now. If you want to revisit this, reply any time." Keep the door open. Mean it.</p>
<p><strong>Let people leave as easily as they joined.</strong> If the buyer wants to cancel, the way out should be clear. It should be as clear as the way in. (Opinion. No reliable source found.) Cancellation rules differ by country. Check the rules for your market before you describe them (see <code>verify-list.md</code>).</p>
<h3 class="lesson-h">Three real examples</h3>
<p><strong>Example 1: Meena and Dr. Malik.</strong> Meena sent this recap the same day as the call.</p>
<blockquote>
<p>Subject: Summary and terms, Iyer Booking Systems</p>
<p>Dr. Malik,</p>
<p>Thank you for your time today. Here is what we covered.</p>
<p><strong>What we discussed:</strong> Double bookings happen when patients phone the front desk. Each one costs an empty chair. It also costs about an hour of front-desk time.</p>
<p><strong>The price:</strong> Setup fee USD 300, paid once before setup starts. Support USD 40 a month, billed monthly from the first month after setup. First-year total USD 780. Cancellation any time with 30 days written notice. If setup is not finished in 14 working days, the setup fee is refunded in full. The 14 days start when you send your service list. This applies only for reasons on our side. Hardware and more than two training sessions are not included. Plus any tax that applies.</p>
<p><strong>Open questions:</strong> How many patients would book online? Which office manager will review the terms?</p>
<p><strong>Next step:</strong> You will reply by Friday.</p>
<p><strong>If the answer is no:</strong> That is fine. Please tell me, and I will stop there.</p>
<p>Meena Iyer
Iyer Booking Systems</p>
</blockquote>
<p>Friday passed. There was no reply. Meena sent one message:</p>
<blockquote>
<p>"Dr. Malik, would you like to go ahead on these terms? Or is it not the right fit? If I do not hear back, I will stop sending messages. Thank you for your time."</p>
</blockquote>
<p>What happened next: Dr. Malik replied on Monday. "Not right now. Thank you." Meena replied, "Thank you. I will stop there. Reply any time."</p>
<p><strong>Example 2: Hannah Cole and Dan Brooks.</strong> Dan agreed to compare quotes and reply by Friday. Hannah sent the recap that same day. It copied her price block word for word.</p>
<blockquote>
<p><strong>The price:</strong> The menu design is USD 350. Half is paid to start. Half is paid on delivery. Two rounds of changes are included. Each extra round costs USD 40. Printing is not included.</p>
<p><strong>If the answer is no:</strong> That is fine. Please tell me, and I will stop there.</p>
</blockquote>
<p>What happened next: Dan replied on Friday. He said yes to the menu design. Hannah sent a written agreement the same day. The agreement listed the same price. They booked a first meeting for the next Tuesday.</p>
<p><strong>Example 3: Tomas Reyes and Mrs. Kaur, in June.</strong> Mrs. Kaur had said to call after the June budget review. On the agreed date, Tomas sent one message.</p>
<blockquote>
<p>"Mrs. Kaur, you asked me to check back after the budget review. Would you like to go ahead? Or is it not the right fit? If I do not hear back, I will stop sending messages. Thank you for your time."</p>
</blockquote>
<p>What happened next: Mrs. Kaur replied. "Thank you, Tomas. We will not go ahead this year." Tomas replied. "Thank you for telling me. I will stop sending messages now. If you want to revisit this, reply any time." He closed the file.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Write a recap email for your own call. Keep it under 150 words. Copy your price block exactly from Module 4. Include an honest "no" option. Then write one follow-up message. Send it if the buyer does not reply by the agreed date.</p>
<h3 class="lesson-h">Check question</h3>
<p><strong>Question:</strong> The buyer goes silent after you sent the proposal (a written offer). What is the best next step?</p>
<ul>
<li>A. Send three messages today.</li>
<li>B. Send one message. Restate the next step. Ask whether they want to continue. Then stop, unless they reply.</li>
<li>C. Tell them the offer ends on Friday.</li>
</ul>
<p><strong>Answer:</strong> B. It follows up once. It asks a direct question. It respects silence. A is pressure. C invents a deadline.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 1, $nl$Find what you pay for$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes (includes exercise)</p>
<p><strong>Goal:</strong> List every paid tool that charges you again and again. Work out what each one costs per year.</p>
<h3 class="lesson-h">Lesson</h3>
<p>You cannot cut what you have not listed. Most people miss a few subscriptions. Small ones are easy to miss. Charges in another currency are easy to miss too. A currency is a type of money, like euros or rupees.</p>
<p>Start with three months of statements. Use your bank app or card app. An app is a program on your phone. Avoid paper copies. They are easy to lose.</p>
<p>Look for the word "subscription." Look for a monthly amount that repeats. Look for a company name you know. The company that sells a product is called the vendor. A vendor is like the shop that sells you the item.</p>
<p>Then check your phone. Apple and Google each have a page. The page lists subscriptions you bought in their stores. Some charges show the store's name, not the vendor's name. Check the store page for these.</p>
<p>Write one row for each tool. A row is one line in your list. Each row needs six things:</p>
<ul>
<li>The tool's name.</li>
<li>The plan you pay for. A plan is one version of the tool, with its own price. Think small, medium or large.</li>
<li>The price for each billing period.</li>
<li>The billing period: monthly or yearly. The billing period is how often you pay.</li>
<li>Who in your home or business uses it.</li>
<li>The last time it was used.</li>
</ul>
<p>The worksheet has columns for these on Sheet 1. Columns run up and down. Each column has a letter at the top.</p>
<p>Next, work out the yearly cost. If you pay monthly, multiply the monthly price by 12. For example: $9.99 x 12 = $119.88. This price is made up for the example. If you pay yearly, use the yearly charge on your statement.</p>
<p>Do not use a promotion price for this step. Module 2 shows what to do with it.</p>
<p>Now sort your rows from highest to lowest yearly cost. The top rows cost the most. Look at them first.</p>
<p>Some tools in this course are common. They are worth checking first:</p>
<ul>
<li>Microsoft lists Microsoft 365 Personal at $9.99 per month, or $99.99 per year .</li>
<li>Dropbox Plus has a regular monthly price of $9.99. That price is crossed out. Crossed out means a line runs through it. Next to it, a promotion shows $7.99 .</li>
<li>Zoom Pro costs per user. It costs $16.99 per month, or $14.16 per month billed yearly . Billed yearly means you pay once a year.</li>
<li>1Password Individual costs $3.99 per month billed yearly. A promotion is running now .</li>
<li>QuickBooks Online Simple Start costs $38 per month. A promotion appears next to it .</li>
</ul>
<p>Last, mark each row: keep, replace or cancel. Keep means you still use it. Replace means you swap it for a free tool. Cancel means you stop the plan and stop paying. For now, mark each row "review". You will decide in Module 2.</p>
<p>Follow one rule before you cancel anything. Ask first if someone else uses the tool. Ask also if it holds their files or passwords. Cancelling without asking can lose their data.</p>
<h3 class="lesson-h">Examples</h3>
<p>The people in these examples are made up. They are not real customers.</p>
<p><strong>Example 1: Sam finds five repeat charges.</strong></p>
<p>Sam runs a tutoring business from home. Sam has one part-time helper. Sam's three months of statements show five repeat charges:</p>
<ul>
<li>Microsoft 365 Personal, billed monthly</li>
<li>Dropbox Plus</li>
<li>Zoom Pro for one host</li>
<li>1Password Individual</li>
<li>QuickBooks Online Simple Start</li>
</ul>
<p>Sam writes one row for each. The helper uses a shared Dropbox folder for lesson files. A shared folder is one that other people can open. So Sam notes this before doing anything else.</p>
<p><strong>Example 2: Priya finds a charge she forgot.</strong></p>
<p>Priya sees a charge of $47.88. It appears once a year. The name on it is short and unclear. Priya checks her phone's list of subscriptions. She finds 1Password Individual.</p>
<p>The price is $3.99 per month, billed yearly . Priya works out the yearly cost:</p>
<ul>
<li>Step 1: 3.99 x 10 = 39.90</li>
<li>Step 2: 3.99 x 2 = 7.98</li>
<li>Step 3: 39.90 + 7.98 = $47.88 per year</li>
</ul>
<p>Priya writes the row. She marks it "review" and decides in Module 2.</p>
<p><strong>Example 3: Tom finds a charge marked "APP STORE".</strong></p>
<p>Tom sees a $9.99 charge on his card statement. It says "APP STORE." The name does not say which app it is. Tom opens his phone's subscription list. It shows Microsoft 365 Personal, billed monthly. The price is $9.99 per month .</p>
<p>Tom works out one year of this charge:</p>
<ul>
<li>Step 1: 9.99 x 10 = 99.90</li>
<li>Step 2: 9.99 x 2 = 19.98</li>
<li>Step 3: 99.90 + 19.98 = $119.88 per year</li>
</ul>
<p>Tom writes the row with "Used by: Tom only."</p>
<h3 class="lesson-h">Exercise</h3>
<p>Fill in rows 1 to 5 of Sheet 1 with your own statements. Have fewer than five repeat charges? Use only the rows you need. Have a paid tool that is not on this list? Add it to a row.</p>
<h3 class="lesson-h">Quick check</h3>
<p>A tool costs $9.99 every month. What is its yearly cost?</p>
<p><strong>Answer:</strong> Step 1: 9.99 x 10 = 99.90. Step 2: 9.99 x 2 = 19.98. Step 3: 99.90 + 19.98 = 119.88. The yearly cost is $119.88.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 2, $nl$Work out a saving you can back up$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes (includes exercise)</p>
<p><strong>Goal:</strong> Work out a yearly saving for one replacement. Show the maths, the price source and the date you checked.</p>
<h3 class="lesson-h">Lesson</h3>
<p>A saving is a number, not a feeling. You can show it to someone. You can also show where it came from. Use this formula. A formula here is a set of steps that gives one answer:</p>
<p>Yearly saving = what you pay now per year, minus what the replacement costs per year.</p>
<p>Follow five rules.</p>
<p>First, use the price on your own statement or at checkout. This gives your current saving. If that price is a promotion, show it separately. For example, Dropbox Plus shows $7.99 per month. The regular $9.99 is crossed out. A footnote explains the 15-month pricing. A footnote is a small note at the bottom of a page . If you pay the promotion price, your current saving is smaller. Write both figures. Say which one applies to you now.</p>
<p>Second, use the regular price when you say what happens after a promotion ends. For example, 1Password Individual shows $2.99 per month billed yearly for the first year. Its regular price is $3.99 .</p>
<p>Third, if a tool is priced per user, multiply by the number of users. Zoom Pro is priced per user . Two users on Pro means two times the price. Multiply by 2.</p>
<p>Fourth, subtract any fee the replacement charges. A fee is an extra charge. A free plan that charges card fees is not free for those payments. A card fee is money taken when someone pays you by card.</p>
<p>Fifth, write down what you lose. A feature is one thing a tool can do. A saving is not worth taking if you lose a feature you need.</p>
<p>Each saving needs three things next to it:</p>
<ul>
<li>The maths.</li>
<li>The source ID. A source ID is a short code, like S1, for one source in sources.md.</li>
<li>The date you checked the price.</li>
</ul>
<p>If you cannot write all three, do not share the saving yet.</p>
<h3 class="lesson-h">Examples</h3>
<p>The people in these examples are made up. They are not real customers.</p>
<p><strong>Example 1: Sam applies the rules to all five tools.</strong></p>
<p>Sam uses the five rules on each tool.</p>
<ul>
<li>Microsoft 365 Personal, monthly plan:</li>
<li>9.99 x 10 = 99.90</li>
<li>9.99 x 2 = 19.98</li>
<li>99.90 + 19.98 = $119.88 per year </li>
<li>Dropbox Plus at the regular monthly price:</li>
<li>9.99 x 10 = 99.90</li>
<li>9.99 x 2 = 19.98</li>
<li>99.90 + 19.98 = $119.88 per year </li>
<li>Zoom Pro billed yearly, one host:</li>
<li>14.16 x 10 = 141.60</li>
<li>14.16 x 2 = 28.32</li>
<li>141.60 + 28.32 = $169.92 per year </li>
<li>1Password at the regular yearly billing:</li>
<li>3.99 x 10 = 39.90</li>
<li>3.99 x 2 = 7.98</li>
<li>39.90 + 7.98 = $47.88 per year </li>
<li>QuickBooks at the regular monthly price:</li>
<li>38 x 10 = 380</li>
<li>38 x 2 = 76</li>
<li>380 + 76 = $456.00 per year </li>
</ul>
<p>Sam adds the five totals. This total uses the yearly Microsoft price of $99.99, not Sam's monthly plan:</p>
<ol>
<li>$99.99 + $119.88 = $219.87</li>
<li>$219.87 + $169.92 = $389.79</li>
<li>$389.79 + $47.88 = $437.67</li>
<li>$437.67 + $456.00 = $893.67</li>
</ol>
<p>The total is $893.67 per year before fees. Sam's Dropbox promotion price is not used. Sam pays the regular price.</p>
<p><strong>Example 2: Ana uses the promotion rule.</strong></p>
<p>Ana pays $7.99 per month for Dropbox Plus now. The $9.99 price is crossed out. A footnote explains the 15-month pricing (see VL-5). Ana writes both figures. Her current saving is smaller.</p>
<p>When the promotion ends, Ana uses the regular price. She works it out:</p>
<ul>
<li>Step 1: 9.99 x 10 = 99.90</li>
<li>Step 2: 9.99 x 2 = 19.98</li>
<li>Step 3: 99.90 + 19.98 = $119.88 per year </li>
</ul>
<p>Ana writes "Regular price after promotion" next to the figure. She writes the date she checked.</p>
<p><strong>Example 3: Ken compares two ways to pay for Zoom.</strong></p>
<p>Ken pays for one Zoom Pro plan, for himself only. He pays monthly. He works out his yearly cost:</p>
<ul>
<li>Step 1: 16.99 x 10 = 169.90</li>
<li>Step 2: 16.99 x 2 = 33.98</li>
<li>Step 3: 169.90 + 33.98 = $203.88 per year </li>
</ul>
<p>Ken also works out the same plan billed yearly:</p>
<ul>
<li>Step 1: 14.16 x 10 = 141.60</li>
<li>Step 2: 14.16 x 2 = 28.32</li>
<li>Step 3: 141.60 + 28.32 = $169.92 per year </li>
</ul>
<p>Ken writes both totals with the source. He uses the total he really pays.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Pick one tool from Sheet 1. Work out its yearly cost with the formula. Write its source ID and today's date next to it. Cannot find the regular price? Write "not confirmed." Leave the saving blank.</p>
<h3 class="lesson-h">Quick check</h3>
<p>Dropbox shows $7.99 per month for the first 15 months. The $9.99 price is crossed out. Sam pays $9.99 per month. What is Sam's yearly saving if Dropbox is cancelled and the replacement costs nothing?</p>
<p><strong>Answer:</strong> Step 1: 9.99 x 10 = 99.90. Step 2: 9.99 x 2 = 19.98. Step 3: 99.90 + 19.98 = 119.88. Sam pays the regular price, so the promotion figure of $7.99 is not used.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 3, $nl$Replace Microsoft 365 with Google Docs and Sheets$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes (includes exercise)</p>
<p><strong>Goal:</strong> Move one document and one spreadsheet to free Google tools. Check what changed. Then decide about the subscription.</p>
<h3 class="lesson-h">Lesson</h3>
<p>Microsoft 365 Personal includes Word, Excel and PowerPoint. Word is for documents. Excel is for spreadsheets. PowerPoint is for slides. It also gives you 1 TB of cloud storage. TB means terabyte. A terabyte is a very large unit of storage, like a huge warehouse for files. Microsoft lists it at $9.99 per month, or $99.99 per year .</p>
<p>Google Docs and Google Sheets are free to use with a Google account. Docs is the writing app. Sheets is the spreadsheet app. Google's page says Docs is free . It says the same for Sheets .</p>
<p>This swap covers writing documents and spreadsheets only. It does not replace Outlook or Teams. Outlook is an email app. Teams is a chat and meeting app. Some Office apps have no Google match. Office apps are the Microsoft apps, such as Word. If you use those, keep Microsoft 365. Or find a separate replacement. This course does not cover email.</p>
<p>Here is how to test the swap:</p>
<ol>
<li>Open Google Docs in your web browser. A web browser is the app you use to visit websites.</li>
<li>Upload one Word file. Upload means send a file from your computer to the internet. Let Docs convert it. Convert means change it into the new format. A format is the file's type and layout. Check the headings, tables, images and page breaks. Headings are titles inside a document. Tables are grids of rows and columns. Images are pictures. Page breaks show where a new page starts.</li>
<li>Upload one Excel file to Sheets. Check the formulas, the charts and any named areas. Formulas are calculations. Charts are drawings of numbers, such as bar pictures. A named area is a group of cells with a name.</li>
<li>Keep your original files. Do not delete them.</li>
<li>Use the Google files for one week of real work.</li>
<li>Only then decide about the Microsoft subscription.</li>
</ol>
<p>Expect some changes. Some formatting may move. Formatting is how text looks, such as bold or size. Bold means thick letters. Some formulas or charts may work differently. Note each change on Sheet 3. If a change breaks a document you need, skip the swap for that job.</p>
<p>Business note: personal Microsoft and Google plans are made for one person. If your business has several users, you may need a business plan. A user is anyone who signs in to use the tool. A business plan is a plan made for companies. A shared domain is a company web address used for everyone's accounts. A domain is like a street address on the internet. Check each vendor's terms before using a free or personal plan for business. Terms are the rules you agree to when you use a tool (see VL-2, VL-16).</p>
<h3 class="lesson-h">Examples</h3>
<p>The people in these examples are made up. They are not real customers.</p>
<p><strong>Example 1: Sam moves lesson plans to Google.</strong></p>
<p>Sam has 12 lesson plans in Word. Sam also has one invoice tracker in Excel. An invoice is a bill you send to a customer. An invoice tracker is a sheet that lists those bills.</p>
<p>Sam uploads the lesson plans. Ten convert cleanly. Two tables lose their borders. Borders are the lines around table cells. Sam fixes them in ten minutes.</p>
<p>The invoice tracker opens in Sheets. The formulas still add up each month's total. Sam keeps the Word and Excel originals in a folder.</p>
<p>After one week, Sam cancels the Microsoft 365 Personal subscription. It is billed monthly at $9.99. The yearly saving works like this:</p>
<ul>
<li>Step 1: 9.99 x 10 = 99.90</li>
<li>Step 2: 9.99 x 2 = 19.98</li>
<li>Step 3: 99.90 + 19.98 = 119.88</li>
<li>Step 4: The replacement costs $0 . $119.88 - $0 = $119.88.</li>
</ul>
<p>Sam's yearly saving is $119.88 . If Sam had paid the yearly plan, the saving would be $99.99 instead.</p>
<p><strong>Example 2: Maria moves a family budget to Sheets.</strong></p>
<p>Maria keeps a family budget in Excel. She also has three Word letters. She uploads all four files. The budget opens in Sheets. Its formulas still work. Maria checks the charts. One chart moves to a new place on the page. She moves it back by hand.</p>
<p>Maria pays the yearly plan. The yearly price is $99.99 . The replacement costs $0 . Her maths:</p>
<ul>
<li>Step 1: $99.99 - $0 = $99.99 per year</li>
</ul>
<p>Maria writes the figure on Sheet 3. She writes the date she checked it.</p>
<p><strong>Example 3: Tom keeps Microsoft 365 for now.</strong></p>
<p>Tom runs a small shop with three staff. Tom uses Outlook every day for email. Outlook has no Google match in this course. So Tom tests only his Word and Excel files. He finds that one spreadsheet's formulas work differently in Sheets. He fixes it in Sheets.</p>
<p>Tom writes "keep" on Sheet 3. He writes "Outlook, no Google match" as the reason. He also reads the business terms (see VL-2). His saving is $0 for now, because he keeps the plan.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Use Sheet 3. Upload one document and one spreadsheet. Write three things that changed or broke. Write how you fixed each one. Then write the yearly saving. Show the maths and source IDs. Still need Office features? Write "keep" and why.</p>
<h3 class="lesson-h">Quick check</h3>
<p>Sam pays Microsoft 365 Personal monthly. Sam replaces it with free Docs and Sheets. What is the yearly saving?</p>
<p><strong>Answer:</strong> Step 1: 9.99 x 10 = 99.90. Step 2: 9.99 x 2 = 19.98. Step 3: 99.90 + 19.98 = 119.88. Step 4: 119.88 - $0 = 119.88. The saving is $119.88 (S1, S3, S4). Both prices were checked on 2026-11-30. Check the figure again at checkout (see VL-1).</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 4, $nl$Replace Dropbox Plus with Google Drive$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes (includes exercise)</p>
<p><strong>Goal:</strong> Check whether your files fit in free storage. Move them only if they fit.</p>
<h3 class="lesson-h">Lesson</h3>
<p>Dropbox has a free Basic plan with 2 GB. It also has a paid Plus plan with 2 TB . GB means gigabyte. TB means terabyte. A gigabyte is one box of storage. A terabyte is much bigger. Think of a whole room of boxes.</p>
<p>Plus costs $9.99 per month at the regular price. A promotion lowers it to $7.99 per month .</p>
<p>Many people pay for 2 TB, but use only a few GB. Check this first.</p>
<p>Every Google account includes up to 15 GB of storage . Google's page does not say how Gmail, Drive and Photos share that space. Gmail is email. Drive holds files. Photos holds pictures. For this module, treat the 15 GB as one shared pool. A pool is one total space that all three use. Think of one shared bucket of water that everyone draws from.</p>
<p>OneDrive is Microsoft's file storage app. It gives 5 GB free .</p>
<p>Follow these steps:</p>
<ol>
<li>Find how much your Dropbox uses. Dropbox shows this in its account settings. Account settings are the pages where you manage your account.</li>
<li>Find how much Google storage you already use.</li>
<li>Add the two numbers.</li>
<li>Leave at least 2 GB free for growth. Growth means new files over time.</li>
<li>If the total is more than 15 GB, you have three choices. You can delete or archive files. Archive means store old files away in a separate place. You can move some files to a hard drive. A hard drive is a box that stores files. Or you can keep Dropbox.</li>
<li>If it fits, download the folders from Dropbox. Download means copy a file from the internet to your computer. Upload them to Google Drive. Upload means send them to the internet. Check a few files. Then keep the Dropbox copy for 30 days before you cancel.</li>
</ol>
<p>If you cancel Plus at the regular monthly price, the saving is:</p>
<ul>
<li>Step 1: 9.99 x 10 = 99.90</li>
<li>Step 2: 9.99 x 2 = 19.98</li>
<li>Step 3: 99.90 + 19.98 = $119.88 per year </li>
</ul>
<p>If you pay for the annual plan, use the annual charge on your statement instead.</p>
<p>Do not move files that other people share with you. Shared files are files other people can open. Ask the owner first. The owner is the person who controls the file. Otherwise they may lose access.</p>
<h3 class="lesson-h">Examples</h3>
<p>The people in these examples are made up. They are not real customers.</p>
<p><strong>Example 1: Sam makes the files fit.</strong></p>
<p>Sam has 9.4 GB of lesson recordings in Dropbox. Sam's Gmail and other Google files use 6.0 GB.</p>
<ul>
<li>Step 1: 9.4 + 6.0 = 15.4 GB. That is 0.4 GB over the 15 GB pool. (15.4 - 15 = 0.4)</li>
<li>Step 2: Sam moves 3.6 GB of old recordings to an external hard drive.</li>
<li>Step 3: Dropbox now holds 9.4 - 3.6 = 5.8 GB.</li>
<li>Step 4: Sam moves that 5.8 GB to Google. Google then holds 5.8 + 6.0 = 11.8 GB.</li>
<li>Step 5: 15 - 11.8 = 3.2 GB free. This is more than the 2 GB Sam wants.</li>
</ul>
<p>Sam then cancels Dropbox Plus. The saving is $119.88 per year .</p>
<p><strong>Example 2: Priya's files fit the first time.</strong></p>
<p>Priya has 4.2 GB in Dropbox. Her Gmail and Drive files use 8.5 GB.</p>
<ul>
<li>Step 1: 4.2 + 8.5 = 12.7 GB.</li>
<li>Step 2: 12.7 + 2 = 14.7 GB. This adds the 2 GB Priya keeps free.</li>
<li>Step 3: 14.7 is at or below 15. So the files fit.</li>
</ul>
<p>Priya checks a few files in Google Drive. She keeps the Dropbox copy for 30 days. Then she cancels Dropbox Plus. Her maths:</p>
<ul>
<li>Step 4: 9.99 x 10 = 99.90</li>
<li>Step 5: 9.99 x 2 = 19.98</li>
<li>Step 6: 99.90 + 19.98 = $119.88 per year </li>
</ul>
<p><strong>Example 3: Ken keeps Dropbox for his biggest folder.</strong></p>
<p>Ken has 14.0 GB in Dropbox. His Google files use 3.0 GB.</p>
<ul>
<li>Step 1: 14.0 + 3.0 = 17.0 GB.</li>
<li>Step 2: 17.0 + 2 = 19.0 GB. This adds the 2 GB Ken keeps free.</li>
<li>Step 3: 19.0 - 15 = 4.0 GB over. Ken must move or delete 4.0 GB first.</li>
</ul>
<p>Ken finds 4.0 GB of old duplicate files. Duplicates are copies of the same file. He deletes them. Now the files fit. Ken still prefers to keep Dropbox for his largest folder. He writes "keep" on Sheet 4 with the reason.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Use Sheet 4. Fill in your Dropbox size, your Google size and the total. Write whether it fits. If it does not fit, write one step that would make it fit. Do not cancel anything until you follow the next module's steps.</p>
<h3 class="lesson-h">Quick check</h3>
<p>Sam has 9.4 GB in Dropbox and 6.0 GB of other Google data. Do they fit in 15 GB?</p>
<p><strong>Answer:</strong> No. Step 1: 9.4 + 6.0 = 15.4 GB. Step 2: 15.4 - 15 = 0.4 GB over. Sam must move or delete some files first.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 5, $nl$Replace Zoom Pro with Google Meet$nl$, 10, $nl$<p><strong>Length:</strong> 10 minutes (includes exercise)</p>
<p><strong>Goal:</strong> Check whether your usual meetings fit the free limit. Set up a Google Meet link for them. A link is a web address that opens the call. Think of it as the address of a meeting room.</p>
<h3 class="lesson-h">Lesson</h3>
<p>Zoom Pro is a paid plan of the Zoom video app. It is priced per user. Monthly billing costs $16.99 per user per month. Yearly billing costs $14.16 per user per month . Zoom's Basic plan allows each meeting only 40 minutes .</p>
<p>Google Meet is Google's video call app. Its free plan allows group meetings up to 60 minutes each, at no cost. A group meeting has three or more people. One-to-one calls have no time limit. One-to-one means two people only .</p>
<p>So the question is not, "Is Meet as good as Zoom?" The question is, "Does my usual meeting fit in 60 minutes?"</p>
<p>Follow these steps:</p>
<ol>
<li>List your last ten meetings. Write how long each one ran.</li>
<li>Count how many group meetings ran longer than 60 minutes.</li>
<li>If none did, Meet fits your needs.</li>
<li>If some did, choose one of three options. Split the long meeting into two shorter ones. Or keep Zoom Pro for those days only, if your plan allows that. Or use Zoom Basic for shorter group calls under 40 minutes.</li>
<li>Create a Google Meet link. Send it. Test it with a friend or helper before a real meeting.</li>
<li>Once it works, cancel Zoom Pro.</li>
</ol>
<p>The saving is per user. That means for each person who pays. For one host on the yearly plan:</p>
<ul>
<li>Step 1: 14.16 x 10 = 141.60</li>
<li>Step 2: 14.16 x 2 = 28.32</li>
<li>Step 3: 141.60 + 28.32 = $169.92 per year</li>
</ul>
<p>For one host on the monthly plan:</p>
<ul>
<li>Step 1: 16.99 x 10 = 169.90</li>
<li>Step 2: 16.99 x 2 = 33.98</li>
<li>Step 3: 169.90 + 33.98 = $203.88 per year </li>
</ul>
<p>Multiply by the number of users who pay for Pro.</p>
<p>Check your own limits too. Google Meet's free plan may limit how many people join a call. We did not check that limit. So do not promise a number of people until you check it (see VL-7).</p>
<h3 class="lesson-h">Examples</h3>
<p>The people in these examples are made up. They are not real customers.</p>
<p><strong>Example 1: Sam splits one long workshop.</strong></p>
<p>Sam runs one-to-one lessons. Each lesson lasts 45 minutes. This fits easily within both limits.</p>
<p>Once a month, Sam runs a 75-minute group workshop. That is longer than Meet's 60-minute group limit . Sam splits the workshop into two 38-minute sessions on the same day. Sam accepts this small change.</p>
<p>Sam then cancels Zoom Pro, which Sam paid for yearly. The saving:</p>
<ul>
<li>Step 1: 14.16 x 10 = 141.60</li>
<li>Step 2: 14.16 x 2 = 28.32</li>
<li>Step 3: 141.60 + 28.32 = 169.92</li>
<li>Step 4: $169.92 - $0 = $169.92 per year </li>
</ul>
<p><strong>Example 2: Mei moves her team's calls to Meet.</strong></p>
<p>Mei leads a team of four. She pays for one Zoom Pro host on the yearly plan. Her last ten meetings all ran under 60 minutes. So they fit Meet's free group limit.</p>
<p>Mei checks the number of people allowed on a free call first. We did not check that limit (see VL-7). Her team has four people. She tests a call with two helpers before the next team meeting.</p>
<p>Her maths for one host:</p>
<ul>
<li>Step 1: 14.16 x 10 = 141.60</li>
<li>Step 2: 14.16 x 2 = 28.32</li>
<li>Step 3: 141.60 + 28.32 = $169.92 per year </li>
</ul>
<p>The Meet replacement costs $0 . So Mei's saving is $169.92 - $0 = $169.92 per year.</p>
<p><strong>Example 3: Lee splits a monthly workshop.</strong></p>
<p>Lee runs a group workshop once a month. Each one lasts 90 minutes. That is longer than Meet's 60-minute group limit . Lee does not fit Meet for this workshop.</p>
<p>Lee chooses one option. Lee splits the workshop into two shorter sessions. Lee's Zoom Pro costs $16.99 per month. Lee pays monthly. Lee's yearly cost is:</p>
<ul>
<li>Step 1: 16.99 x 10 = 169.90</li>
<li>Step 2: 16.99 x 2 = 33.98</li>
<li>Step 3: 169.90 + 33.98 = $203.88 per year </li>
</ul>
<p>Lee writes "split the session" in the option column of Sheet 5.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Use Sheet 5. Log your last ten meetings with their length. Mark each one "fits" or "does not fit". If any group meeting does not fit, write one option you will use.</p>
<h3 class="lesson-h">Quick check</h3>
<p>Sam's group workshop runs for 75 minutes. Can it run on Google Meet's free plan?</p>
<p><strong>Answer:</strong> No. The free plan allows group meetings up to 60 minutes per meeting . Sam can split the session, or keep a paid plan for that day.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 6, $nl$Replace 1Password with Bitwarden Free$nl$, 12, $nl$<p><strong>Length:</strong> 12 minutes (includes exercise)</p>
<p><strong>Goal:</strong> Move your passwords to a free password manager safely. Test them. Cancel the paid plan only after the test works.</p>
<h3 class="lesson-h">Lesson</h3>
<p>1Password Individual costs $3.99 per month if billed yearly. A promotion lowers it to $2.99 per month billed yearly, for the first year. The page offers a 14-day free trial. A free trial is a short test at no cost. We found no free plan .</p>
<p>Bitwarden is another password manager. Its free plan says it is "always free." It allows unlimited passwords and unlimited devices. A device is a phone, tablet or computer. Advanced two-step login is included for every account. Two-step login adds a second check. The check is often a code on your phone. It works like a bank that sends a code before a payment goes through .</p>
<p>Bitwarden's paid Premium plan costs $1.65 per month. Premium is a paid plan with extra features. Billed annually at $19.80 means you pay $19.80 once a year . You do not need Premium to replace 1Password Individual.</p>
<p>Here are the steps:</p>
<ol>
<li>Count what your vault holds. A vault is the safe store inside a password app. Think of it as a locked safe for your passwords. Count logins, notes, documents and passkeys. A passkey is a login that uses your phone or computer instead of a password. Each one needs checking after the move.</li>
<li>Create a Bitwarden account. Choose a long master password. The master password is the one main password that opens your vault. Write it on paper. Keep it somewhere safe. Do not store it in the vault itself.</li>
<li>Export your data from 1Password. Export means save your data into a file. This is the export file. Then import it into Bitwarden. Import means load a file into another app. The exact menu names may change. Follow the current help pages (see VL-10).</li>
<li>Delete the export file as soon as the import works. A password export can be read by anyone who opens it. Do not leave it in email or a shared folder.</li>
<li>Turn on two-step login for your Bitwarden account.</li>
<li>Sign in on every device. Check the ten most important accounts.</li>
<li>Wait 30 days. Then cancel 1Password.</li>
</ol>
<p>Never share your master password. Never send your export file to anyone.</p>
<h3 class="lesson-h">Examples</h3>
<p>The people in these examples are made up. They are not real customers.</p>
<p><strong>Example 1: Sam moves 84 logins.</strong></p>
<p>Sam has 84 saved logins and three secure notes in 1Password. A secure note is a private text note kept in the vault.</p>
<p>Sam imports them into Bitwarden. Then Sam tests twelve important logins on the phone and on the laptop. Two logins need a password reset. Each reset takes about five minutes.</p>
<p>Sam then cancels 1Password. The regular yearly price was:</p>
<ul>
<li>Step 1: 3.99 x 10 = 39.90</li>
<li>Step 2: 3.99 x 2 = 7.98</li>
<li>Step 3: 39.90 + 7.98 = $47.88 </li>
</ul>
<p>Sam's replacement costs $0 . So the saving is $47.88 - $0 = $47.88 per year.</p>
<p><strong>Example 2: Maria tests her ten most important accounts.</strong></p>
<p>Maria has 22 logins. She also has one secure note. Her most important accounts are her bank, her email and her tax account.</p>
<p>Maria imports the file into Bitwarden. She signs in on her phone and her laptop. She tests the ten most important accounts. Eight work at once. Two need a password reset. She writes the test results in Sheet 6. Then she writes today's date as the start of the 30-day wait.</p>
<p>Her saving once the wait ends uses the regular price:</p>
<ul>
<li>Step 1: 3.99 x 10 = 39.90</li>
<li>Step 2: 3.99 x 2 = 7.98</li>
<li>Step 3: 39.90 + 7.98 = $47.88 per year </li>
</ul>
<p><strong>Example 3: Ana uses the first-year promotion.</strong></p>
<p>Ana pays 1Password at the promotion price of $2.99 per month billed yearly. The promotion lasts the first year . Ana writes down both figures. She works out the first-year cost:</p>
<ul>
<li>Step 1: 2.99 x 10 = 29.90</li>
<li>Step 2: 2.99 x 2 = 5.98</li>
<li>Step 3: 29.90 + 5.98 = $35.88</li>
</ul>
<p>Her first-year saving is $35.88 - $0 = $35.88. After the promotion, she uses the regular price. Her yearly saving then is $47.88. She writes both on Sheet 6.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Use Sheet 6. Finish the move checklist. Write the number of logins. Write how many you tested. Write the date you cancelled.</p>
<h3 class="lesson-h">Quick check</h3>
<p>Sam is on the 1Password promotion at $2.99 per month billed yearly. What is the yearly saving once the promotion ends?</p>
<p><strong>Answer:</strong> Use the regular price. Step 1: 3.99 x 10 = 39.90. Step 2: 3.99 x 2 = 7.98. Step 3: 39.90 + 7.98 = 47.88. The saving is $47.88 . The promotion saving of $35.88 applies only in the first year.</p>
<hr />$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
insert into public.course_modules(course_slug, module_no, title, minutes, body_html) values ('cut-subscriptions', 7, $nl$Replace QuickBooks with a free ledger, then cancel$nl$, 14, $nl$<p><strong>Length:</strong> 14 minutes (includes exercise)</p>
<p><strong>Goal:</strong> Choose a free accounting option that fits your invoices and country. Work out the saving after fees. Accounting means keeping track of money. An invoice is a bill you send to a customer. A ledger is a record of money in and money out, like a notebook of payments.</p>
<h3 class="lesson-h">Lesson</h3>
<p>QuickBooks Online Simple Start has a regular price of $38 per month. Beside it, a promotion shows $11.40 per month for three months .</p>
<p>QuickBooks also has a free plan. It costs $0 and covers one user. It gives no accountant access. An accountant is a person who checks money records and taxes. The free plan does not include the phone app. It does not include integrations. Integrations are links to other companies' apps .</p>
<p>Wave's Starter plan has no monthly fee. Wave is an app for accounting and invoices. Card payments cost 2.9% plus $0.60 for each payment on the Starter plan . 2.9% means 2.9 dollars for every 100 dollars.</p>
<p>The Wave pricing page does not list the countries it serves. A notice for users outside the US and Canada could not be read . Check that Wave works where you live before you choose it.</p>
<p>Google Sheets is free . You can make a ledger in Sheets. It can track income and expenses. Income is money coming in. Expenses are money going out. A Sheets ledger cannot send invoices or take payments. So keep your invoices in Docs or another free tool.</p>
<p>Follow these steps:</p>
<ol>
<li>Decide what you need. Do you send invoices? Do you accept card payments? Do you need a bank feed? A bank feed loads your bank payments into the app for you.</li>
<li>Choose one option: QuickBooks Free, Wave Starter, or a Sheets ledger.</li>
<li>List what the option does not do. Write what you will do instead.</li>
<li>Calculate card fees. A card fee is money taken when someone pays you by card. For Wave, the fee on a payment is 2.9% of the amount, plus $0.60. For a $200 card payment, the steps are: 2.9% x 200 = 5.80. Then 5.80 + 0.60 = $6.40.</li>
<li>Export your current QuickBooks data. Keep copies for as long as your local rules require. Local rules are the record-keeping laws in your country. Record-keeping laws say how long you must keep money records.</li>
<li>Cancel QuickBooks only after the new option works for one full billing cycle. A billing cycle is one full payment period, such as one month.</li>
</ol>
<p>This module does not give tax or legal advice. Tax is money owed to the government. Record-keeping and tax rules differ by country. A free ledger may not meet them. If you are not sure, ask a local accountant (see VL-18).</p>
<h3 class="lesson-h">Examples</h3>
<p>The people in these examples are made up. They are not real customers.</p>
<p><strong>Example 1: Sam works out the net saving with Wave.</strong></p>
<p>Sam sends ten invoices a year. Customers pay each one by card. Each invoice is $200. Sam believes Wave works in the US. Sam checks this later (see VL-14). So Sam chooses Wave Starter.</p>
<p>Card fees, for one $200 payment:</p>
<ul>
<li>Step 1: 2.9% x 200 = 5.80</li>
<li>Step 2: 5.80 + 0.60 = $6.40</li>
</ul>
<p>Card fees for ten payments:</p>
<ul>
<li>Step 3: 10 x 6.40 = $64.00 per year</li>
</ul>
<p>QuickBooks saving before fees:</p>
<ul>
<li>Step 4: 38 x 10 = 380</li>
<li>Step 5: 38 x 2 = 76</li>
<li>Step 6: 380 + 76 = $456.00 per year </li>
</ul>
<p>Net saving after fees:</p>
<ul>
<li>Step 7: $456.00 - $64.00 = $392.00 per year</li>
</ul>
<p>This figure does not include fees that QuickBooks charges for card payments. We did not check those fees. Sam keeps the QuickBooks export for the period that local rules require.</p>
<p><strong>Example 2: Ken moves to QuickBooks Free.</strong></p>
<p>Ken works alone. He takes no card payments. He does not need the phone app or accountant access. He chooses QuickBooks Free. It costs $0 and covers one user .</p>
<p>Ken's saving before fees uses the regular monthly price:</p>
<ul>
<li>Step 1: 38 x 10 = 380</li>
<li>Step 2: 38 x 2 = 76</li>
<li>Step 3: 380 + 76 = $456.00 per year </li>
<li>Step 4: $456.00 - $0 = $456.00 before fees</li>
</ul>
<p>Ken writes what he gives up: the phone app and integrations. He asks a local accountant about his country's rules (see VL-18).</p>
<p><strong>Example 3: Priya uses a Sheets ledger and Docs for invoices.</strong></p>
<p>Priya is a freelance designer. She keeps her income and expenses in a Google Sheets ledger. Sheets is free . She cannot send invoices from Sheets. So she writes each invoice in Docs and sends it from there.</p>
<p>Priya's saving before fees is the QuickBooks regular price for one year:</p>
<ul>
<li>Step 1: 38 x 10 = 380</li>
<li>Step 2: 38 x 2 = 76</li>
<li>Step 3: 380 + 76 = $456.00 </li>
<li>Step 4: $456.00 - $0 = $456.00 before fees</li>
</ul>
<p>Priya writes "Docs for invoices" as the way she covers the missing feature.</p>
<h3 class="lesson-h">Exercise</h3>
<p>Use Sheet 7. Enter the number of card payments you take. Enter their average value. Enter the yearly QuickBooks price you pay. Calculate the fee, then the net saving. Write the source IDs.</p>
<h3 class="lesson-h">Quick check</h3>
<p>A $200 invoice is paid by card through Wave Starter. What fee is charged?</p>
<p><strong>Answer:</strong> Step 1: 2.9% x 200 = 5.80. Step 2: 5.80 + 0.60 = 6.40. The fee is $6.40 .</p>$nl$)
  on conflict (course_slug, module_no) do update set title = excluded.title, minutes = excluded.minutes, body_html = excluded.body_html;
