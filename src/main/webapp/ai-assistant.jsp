 
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Career Assistant | SkillBridge</title>

    <link rel="stylesheet" href="css/style.css">

    <style>
        .ai-page {
            min-height: 100vh;
            background: #080d1b;
            color: #f1f5f9;
        }

        .chat-container {
            max-width: 850px;
            margin: 45px auto;
            padding: 30px;
            background: #111a2e;
            border: 1px solid #26334d;
            border-radius: 18px;
            box-shadow: 0 15px 40px rgba(0,0,0,.3);
        }

        .chat-heading {
            margin-bottom: 25px;
        }

        .chat-heading h1 {
            color: #38bdf8;
            font-size: 30px;
            margin-bottom: 10px;
        }

        .chat-heading p {
            color: #94a3b8;
            line-height: 1.6;
        }

        .history-label {
            color: #94a3b8;
            font-size: 12px;
            margin-bottom: 10px;
            letter-spacing: .5px;
        }

        .chat-box {
            height: 450px;
            overflow-y: auto;
            padding: 20px;
            background: #080d1b;
            border: 1px solid #26334d;
            border-radius: 12px;
            margin-bottom: 20px;
            scrollbar-width: thin;
            scrollbar-color: #475569 #080d1b;
        }

        .chat-box::-webkit-scrollbar {
            width: 8px;
        }

        .chat-box::-webkit-scrollbar-thumb {
            background: #475569;
            border-radius: 10px;
        }

        .message {
            padding: 14px 18px;
            margin: 12px 0;
            border-radius: 12px;
            max-width: 90%;
            line-height: 1.7;
            font-size: 15px;
            overflow-wrap: anywhere;
        }

        .user-message {
            background: linear-gradient(135deg, #4338ca, #7c3aed);
            color: white;
            margin-left: auto;
            white-space: pre-wrap;
        }

        .ai-message {
            background: #192541;
            color: #e2e8f0;
            margin-right: auto;
            border: 1px solid #26334d;
        }

        .ai-message h1,
        .ai-message h2,
        .ai-message h3 {
            color: #38bdf8;
            margin: 16px 0 9px;
            line-height: 1.4;
        }

        .ai-message h1 { font-size: 21px; }
        .ai-message h2 { font-size: 19px; }
        .ai-message h3 { font-size: 17px; }

        .ai-message p {
            margin: 9px 0;
        }

        .ai-message ul,
        .ai-message ol {
            padding-left: 25px;
            margin: 10px 0;
        }

        .ai-message li {
            margin: 6px 0;
        }

        .ai-message strong {
            color: #ffffff;
        }

        .ai-message code {
            background: #080d1b;
            color: #7dd3fc;
            padding: 3px 6px;
            border-radius: 5px;
        }

        .ai-message pre {
            background: #080d1b;
            padding: 12px;
            border-radius: 8px;
            overflow-x: auto;
            margin: 10px 0;
        }

        .ai-message hr {
            border: none;
            border-top: 1px solid #475569;
            margin: 15px 0;
        }

        .chat-form {
            display: flex;
            gap: 12px;
        }

        .chat-form input {
            flex: 1;
            min-width: 0;
            padding: 15px;
            background: #080d1b;
            color: white;
            border: 1px solid #334155;
            border-radius: 10px;
            outline: none;
            font-size: 15px;
        }

        .chat-form input:focus {
            border-color: #6366f1;
        }

        .chat-form input::placeholder {
            color: #64748b;
        }

        .chat-form button {
            padding: 14px 25px;
            background: linear-gradient(135deg, #6366f1, #8b5cf6);
            color: white;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
        }

        .chat-form button:disabled {
            opacity: .6;
            cursor: not-allowed;
        }

        .back-link {
            display: inline-block;
            margin-top: 22px;
            color: #38bdf8;
            text-decoration: none;
            font-weight: 600;
        }

        .back-link:hover {
            color: #a78bfa;
        }

        @media(max-width: 600px) {
            .chat-container {
                margin: 20px 12px;
                padding: 18px;
            }

            .chat-heading h1 {
                font-size: 24px;
            }

            .chat-box {
                height: 400px;
            }

            .chat-form {
                flex-direction: column;
            }

            .chat-form button {
                width: 100%;
            }
        }
    </style>
</head>

<body class="ai-page">

<header>
    <h2>SkillBridge</h2>
    <nav>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="my-resumes">My Resumes</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="chat-container">

    <div class="chat-heading">
        <h1>AI Career Assistant 🤖</h1>
        <p>Ask me anything about your career, skills and learning path!</p>
    </div>

    <div class="history-label">YOUR CONVERSATION HISTORY</div>

    <div class="chat-box" id="chatBox">
        <div class="message ai-message">
            Hello! Welcome to SkillBridge AI Career Assistant.
            How can I help you today?
        </div>
    </div>

    <form class="chat-form" id="chatForm">
        <input
            type="text"
            id="question"
            name="question"
            placeholder="Ask your career question..."
            required
        >

        <button type="submit" id="sendButton">Send</button>
    </form>

    <a href="dashboard.jsp" class="back-link">
        ← Back to Dashboard
    </a>

</main>

<script>
    const chatForm = document.getElementById("chatForm");
    const chatBox = document.getElementById("chatBox");
    const questionInput = document.getElementById("question");
    const sendButton = document.getElementById("sendButton");

    // Safely format basic Markdown in AI responses.
    function renderMarkdown(text, element) {

        let html = String(text || "");

        // Escape HTML first to prevent scripts or HTML injection.
        html = html.replace(/&/g, "&amp;")
                   .replace(/</g, "&lt;")
                   .replace(/>/g, "&gt;")
                   .replace(/"/g, "&quot;")
                   .replace(/'/g, "&#39;");

        // Code blocks
        html = html.replace(/```([\s\S]*?)```/g,
            "<pre><code>$1</code></pre>");

        // Inline code
        html = html.replace(/`([^`]+)`/g,
            "<code>$1</code>");

        // Headings
        html = html.replace(/^### (.*)$/gm, "<h3>$1</h3>");
        html = html.replace(/^## (.*)$/gm, "<h2>$1</h2>");
        html = html.replace(/^# (.*)$/gm, "<h1>$1</h1>");

        // Bold and italic
        html = html.replace(/\*\*(.*?)\*\*/g, "<strong>$1</strong>");
        html = html.replace(/\*(.*?)\*/g, "<em>$1</em>");

        // Horizontal lines
        html = html.replace(/^---+$/gm, "<hr>");

        // Lists
        html = html.replace(/^[*-] (.*)$/gm, "<li>$1</li>");
        html = html.replace(/^\d+\. (.*)$/gm, "<li>$1</li>");

        // Wrap consecutive list items in a list
        html = html.replace(/((?:<li>.*?<\/li>\s*)+)/gs,
            "<ul>$1</ul>");

        // Paragraphs and line breaks
        html = html.split(/\n{2,}/).map(block => {
            block = block.trim();

            if (!block) return "";

            if (/^<(h[1-3]|ul|ol|pre|hr)/.test(block)) {
                return block.replace(/\n/g, "<br>");
            }

            return "<p>" + block.replace(/\n/g, "<br>") + "</p>";
        }).join("");

        element.innerHTML = html;
    }

    function addMessage(text, type) {
        const message = document.createElement("div");
        message.className = "message " + type;

        if (type === "ai-message") {
            renderMarkdown(text, message);
        } else {
            message.textContent = text;
        }

        chatBox.appendChild(message);
        chatBox.scrollTop = chatBox.scrollHeight;

        return message;
    }

    // Load previous conversations from the database.
    async function loadHistory() {

        try {
            const response = await fetch("ai-assistant", {
                method: "GET"
            });

            if (!response.ok) {
                throw new Error("Unable to load chat history");
            }

            const history = await response.json();

            chatBox.innerHTML = "";

            if (!Array.isArray(history) || history.length === 0) {
                addMessage(
                    "Hello! Welcome to SkillBridge AI Career Assistant. How can I help you today?",
                    "ai-message"
                );
                return;
            }

            history.forEach(chat => {
                addMessage(chat.question, "user-message");
                addMessage(chat.answer, "ai-message");
            });

            chatBox.scrollTop = chatBox.scrollHeight;

        } catch (error) {
            console.error("Chat history error:", error);
            chatBox.innerHTML = "";
            addMessage(
                "Welcome to SkillBridge AI Career Assistant. Ask me your career questions!",
                "ai-message"
            );
        }
    }

    // Send a new question to Gemini.
    chatForm.addEventListener("submit", async function(event) {

        event.preventDefault();

        const question = questionInput.value.trim();

        if (!question) return;

        addMessage(question, "user-message");

        questionInput.value = "";
        sendButton.disabled = true;

        const loadingMessage = addMessage(
            "AI is thinking...",
            "ai-message"
        );

        try {
            const response = await fetch("ai-assistant", {
                method: "POST",
                headers: {
                    "Content-Type": "application/x-www-form-urlencoded"
                },
                body: new URLSearchParams({
                    question: question
                })
            });

            const answer = await response.text();

            if (response.ok) {
                renderMarkdown(answer, loadingMessage);
            } else {
                loadingMessage.textContent = "Error: " + answer;
            }

        } catch (error) {
            loadingMessage.textContent =
                "Unable to connect to AI Assistant.";
        } finally {
            sendButton.disabled = false;
            questionInput.focus();
            chatBox.scrollTop = chatBox.scrollHeight;
        }
    });

    // Load history when page opens.
    loadHistory();
</script>

</body>
</html>
