-- ============================================================================
-- QuizMaster Pro - Sample Question Data
-- 70 questions total: 10 each for HTML, CSS, JavaScript, Java, SQL, C, DSA
-- ============================================================================

-- ================================= HTML ====================================
INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'What does HTML stand for?', 'Hyper Text Markup Language', 'High Tech Modern Language', 'Hyperlink and Text Markup Language', 'Home Tool Markup Language', 1, 'HTML stands for Hyper Text Markup Language, the standard language for creating web pages.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'Which tag is used to define an unordered list?', '<ul>', '<ol>', '<li>', '<dl>', 1, 'The <ul> tag defines an unordered (bulleted) list, while <li> defines each list item.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'Which attribute specifies alternate text for an image?', 'alt', 'src', 'title', 'longdesc', 1, 'The alt attribute provides alternate text if the image cannot be displayed.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'What is the correct HTML element for the largest heading?', '<h6>', '<heading>', '<h1>', '<head>', 3, '<h1> represents the largest and most important heading; <h6> is the smallest.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'Which tag is used to create a hyperlink?', '<link>', '<a>', '<href>', '<hlink>', 2, 'The <a> (anchor) tag with an href attribute is used to create hyperlinks.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'What is the correct HTML tag for inserting a line break?', '<break>', '<lb>', '<br>', '<newline>', 3, 'The <br> tag inserts a single line break and does not require a closing tag.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'Which doctype declaration is used for HTML5?', '<!DOCTYPE html5>', '<!DOCTYPE HTML PUBLIC>', '<!DOCTYPE html>', '<!HTML5>', 3, 'HTML5 uses the simple declaration <!DOCTYPE html>.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'Which HTML element is used to specify a footer for a document?', '<bottom>', '<footer>', '<section>', '<foot>', 2, 'The <footer> element defines a footer for a document or section.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'Which input type is used for email addresses?', 'text', 'mail', 'email', 'address', 3, 'The type="email" input provides built-in validation for email addresses.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'HTML', 'What does the <tr> tag represent inside a table?', 'Table row', 'Table data', 'Table header', 'Table root', 1, '<tr> defines a table row, which can contain <td> or <th> cells.');

-- ================================= CSS =====================================
INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'What does CSS stand for?', 'Cascading Style Sheets', 'Creative Style Sheets', 'Computer Style Sheets', 'Colorful Style Sheets', 1, 'CSS stands for Cascading Style Sheets, used to style HTML documents.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'Which property is used to change the background color of an element?', 'color', 'bgcolor', 'background-color', 'bg-color', 3, 'The background-color property sets the background color of an element.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'How do you select an element with id "demo"?', '.demo', '*demo', '#demo', 'demo', 3, 'The hash symbol (#) is used to select elements by their id attribute.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'Which CSS property controls the text size?', 'font-style', 'text-size', 'font-size', 'text-style', 3, 'The font-size property sets the size of the text/font.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'Which value of the position property fixes an element relative to the browser viewport?', 'relative', 'absolute', 'fixed', 'static', 3, 'position: fixed positions an element relative to the viewport, so it stays in place when scrolling.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'What is the default value of the display property for a <div> element?', 'inline', 'block', 'inline-block', 'none', 2, 'By default, a <div> is a block-level element, so it renders as "block".');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'Which property creates space between an element''s border and its content?', 'margin', 'padding', 'spacing', 'border-spacing', 2, 'Padding adds space inside an element, between its content and its border.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'Which CSS layout module provides a two-dimensional, grid-based layout system?', 'Flexbox', 'Grid', 'Float', 'Table', 2, 'CSS Grid Layout is specifically designed for two-dimensional (row and column) layouts.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'How do you make text bold using CSS?', 'font-weight: bold;', 'text-bold: true;', 'font: bold;', 'style: bold;', 1, 'The font-weight property with value "bold" makes text bold.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'CSS', 'Which symbol is used to select elements by class name in CSS?', '#', '.', '*', '&', 2, 'A period (.) prefix is used to select elements based on their class attribute.');

-- ============================== JAVASCRIPT ==================================
INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'Which keyword declares a block-scoped variable in JavaScript?', 'var', 'let', 'define', 'dim', 2, 'The "let" keyword declares a variable that is scoped to the nearest enclosing block.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'How do you write a single-line comment in JavaScript?', '<!-- comment -->', '// comment', '** comment **', '# comment', 2, 'Double slashes (//) are used for single-line comments in JavaScript.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'Which method converts a JSON string into a JavaScript object?', 'JSON.parse()', 'JSON.stringify()', 'JSON.toObject()', 'JSON.convert()', 1, 'JSON.parse() parses a JSON string and returns the corresponding JavaScript value/object.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'What does typeof "5" return in JavaScript?', 'number', 'string', 'boolean', 'undefined', 2, 'Since "5" is written in quotes, it is treated as a string, not a number.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'Which operator checks for strict equality (value and type) in JavaScript?', '==', '=', '===', '!=', 3, 'The === operator compares both value and type without type coercion.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'Which function is used to parse a string into an integer?', 'parseInt()', 'Integer.parse()', 'toInt()', 'Number.parse()', 1, 'parseInt() parses a string and returns an integer.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'What is the correct syntax to create a function in JavaScript?', 'function myFunc() {}', 'function:myFunc() {}', 'create myFunc() {}', 'def myFunc():', 1, 'Functions are declared using the "function" keyword followed by a name and parentheses.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'Which array method adds one or more elements to the end of an array?', 'push()', 'pop()', 'shift()', 'unshift()', 1, 'push() adds new elements to the end of an array and returns the new length.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'What does DOM stand for?', 'Document Object Model', 'Data Object Model', 'Document Order Model', 'Dynamic Object Model', 1, 'DOM (Document Object Model) represents the page so programs can change structure, style and content.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'JavaScript', 'Which keyword is used to declare a constant in JavaScript?', 'var', 'let', 'const', 'static', 3, 'The "const" keyword declares a block-scoped variable whose value cannot be reassigned.');

-- ================================= JAVA =====================================
INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'Which keyword is used to inherit a class in Java?', 'implements', 'extends', 'inherits', 'super', 2, 'The "extends" keyword is used for class inheritance in Java.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'What is the default value of a boolean variable in Java?', 'true', 'false', 'null', '0', 2, 'Uninitialized boolean instance variables default to false in Java.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'Which method is the entry point of a Java application?', 'start()', 'main()', 'run()', 'init()', 2, 'The public static void main(String[] args) method is the entry point of a Java program.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'Which of these is NOT a primitive data type in Java?', 'int', 'boolean', 'String', 'char', 3, 'String is a class (reference type) in Java, not a primitive data type.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'Which construct is used to handle exceptions in Java?', 'try-catch', 'if-else', 'switch-case', 'for-loop', 1, 'try-catch blocks are used to catch and handle exceptions in Java.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'Which keyword prevents a class from being subclassed?', 'static', 'final', 'abstract', 'const', 2, 'A class declared "final" cannot be extended/subclassed.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'Which collection class allows duplicate elements and maintains insertion order?', 'HashSet', 'ArrayList', 'TreeSet', 'HashMap', 2, 'ArrayList allows duplicates and preserves the order in which elements were inserted.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'What is the size of an int in Java?', '8 bits', '16 bits', '32 bits', '64 bits', 3, 'In Java, an int is always a 32-bit signed two''s complement integer.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'Which keyword is used to create an object in Java?', 'new', 'create', 'object', 'this', 1, 'The "new" keyword allocates memory and creates a new instance of a class.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'Java', 'Which access modifier makes a member accessible only within its own class?', 'public', 'protected', 'private', 'default', 3, 'The "private" access modifier restricts access to within the declaring class only.');

-- ================================= SQL ======================================
INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which SQL statement is used to extract data from a database?', 'GET', 'SELECT', 'EXTRACT', 'OPEN', 2, 'The SELECT statement is used to query and retrieve data from a database table.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which clause is used to filter records in SQL?', 'WHERE', 'FILTER', 'HAVING', 'IF', 1, 'The WHERE clause filters rows based on a specified condition.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which keyword is used to sort the result-set in SQL?', 'SORT BY', 'ORDER BY', 'GROUP BY', 'ARRANGE BY', 2, 'ORDER BY sorts the result set by one or more columns, ascending or descending.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which SQL statement is used to update existing data in a table?', 'SAVE', 'MODIFY', 'UPDATE', 'CHANGE', 3, 'The UPDATE statement modifies existing records in a table.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which function returns the number of rows that match a criterion?', 'SUM()', 'COUNT()', 'TOTAL()', 'NUMROWS()', 2, 'COUNT() returns the number of rows matching a specified condition.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which keyword combines rows from two or more tables based on a related column?', 'JOIN', 'MERGE', 'LINK', 'COMBINE', 1, 'JOIN clauses combine rows from two or more tables based on a related column between them.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which clause is used with aggregate functions to filter groups?', 'WHERE', 'HAVING', 'GROUP', 'FILTER', 2, 'HAVING filters groups created by GROUP BY, whereas WHERE filters individual rows.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which SQL command is used to remove a table completely, including its structure?', 'DELETE', 'REMOVE', 'DROP', 'TRUNCATE', 3, 'DROP TABLE removes the entire table structure along with its data from the database.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'What does a PRIMARY KEY constraint ensure?', 'Uniquely identifies each row', 'Allows null values', 'Sorts the table', 'Encrypts the data', 1, 'A PRIMARY KEY uniquely identifies each row in a table and cannot contain NULL values.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'SQL', 'Which SQL keyword is used to insert new records into a table?', 'ADD', 'INSERT INTO', 'CREATE', 'PUT', 2, 'INSERT INTO is used to add new rows of data into a table.');

-- ================================== C =======================================
INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'Which function is used to print output in C?', 'printf()', 'print()', 'cout', 'echo()', 1, 'printf() is the standard library function used to print formatted output in C.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'Which header file is required for standard input/output functions in C?', '<stdlib.h>', '<stdio.h>', '<string.h>', '<math.h>', 2, '<stdio.h> declares the standard input/output functions such as printf and scanf.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'Which symbol is used to declare a pointer variable in C?', '&', '*', '#', '@', 2, 'The asterisk (*) symbol is used to declare a pointer variable in C.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'What is the typical size of an int data type on most modern 32/64-bit systems in C?', '1 byte', '2 bytes', '4 bytes', '8 bytes', 3, 'On most modern systems, an int occupies 4 bytes (32 bits), though this is compiler/platform dependent.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'Which keyword is used to define a constant value in C?', 'const', 'final', 'static', 'define', 1, 'The "const" keyword declares a variable whose value cannot be changed after initialization.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'Which loop structure is guaranteed to execute its body at least once?', 'for', 'while', 'do-while', 'foreach', 3, 'A do-while loop checks its condition after the loop body runs, so it always executes at least once.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'Which operator is used to access a structure member through a pointer?', '.', '->', '::', '&', 2, 'The arrow operator (->) is used to access members of a structure through a pointer to it.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'Which function is used to allocate memory dynamically in C?', 'malloc()', 'alloc()', 'new()', 'calloc_mem()', 1, 'malloc() dynamically allocates a block of memory of a specified size on the heap.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'What does the "break" statement do inside a loop?', 'Skips one iteration', 'Terminates the loop', 'Restarts the loop', 'Pauses the loop', 2, 'The break statement immediately terminates the nearest enclosing loop or switch statement.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'C', 'Which of these is the correct way to declare a function prototype in C?', 'int add(int, int);', 'function add(int, int);', 'int add[int, int];', 'declare int add(int, int);', 1, 'A function prototype declares the return type, name and parameter types, ending with a semicolon.');

-- ================================= DSA ======================================
INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'Which data structure follows FIFO (First In First Out) order?', 'Stack', 'Queue', 'Tree', 'Graph', 2, 'A Queue processes elements in First In First Out order, like a real-world line.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'What is the time complexity of binary search on a sorted array?', 'O(n)', 'O(log n)', 'O(n log n)', 'O(1)', 2, 'Binary search halves the search space each step, giving it O(log n) time complexity.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'Which data structure follows LIFO (Last In First Out) order?', 'Queue', 'Stack', 'Linked List', 'Array', 2, 'A Stack processes elements in Last In First Out order, like a stack of plates.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'What is the worst-case time complexity of Bubble Sort?', 'O(n)', 'O(log n)', 'O(n^2)', 'O(n log n)', 3, 'Bubble Sort compares and swaps adjacent elements repeatedly, giving O(n^2) worst-case complexity.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'Which tree traversal visits the root node between visiting the left and right subtrees?', 'Preorder', 'Inorder', 'Postorder', 'Level order', 2, 'Inorder traversal visits left subtree, then root, then right subtree.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'Which data structure is used internally to implement recursion via the call stack?', 'Queue', 'Stack', 'Array', 'Graph', 2, 'Function calls are pushed onto a call stack, which follows the Stack (LIFO) data structure.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'What is the space complexity of an algorithm that uses a fixed number of variables regardless of input size?', 'O(n)', 'O(1)', 'O(log n)', 'O(n^2)', 2, 'Using a constant amount of extra memory regardless of input size is O(1) space complexity.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'Which sorting algorithm generally has the best average-case time complexity?', 'Bubble Sort', 'Selection Sort', 'Quick Sort', 'Insertion Sort', 3, 'Quick Sort has an average-case time complexity of O(n log n), making it efficient for large datasets.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'A connected graph with no cycles is called a?', 'Tree', 'Stack', 'Queue', 'Hash table', 1, 'A connected, acyclic graph is by definition a Tree.');

INSERT INTO QUESTIONS (QUESTION_ID, SUBJECT, QUESTION, OPTION1, OPTION2, OPTION3, OPTION4, CORRECT_OPTION, EXPLANATION)
VALUES (QUESTIONS_SEQ.NEXTVAL, 'DSA', 'Which data structure is commonly used to implement a priority queue efficiently?', 'Array', 'Linked List', 'Heap', 'Stack', 3, 'A Heap (binary heap) efficiently supports insertion and extraction of the min/max element, ideal for priority queues.');

COMMIT;
