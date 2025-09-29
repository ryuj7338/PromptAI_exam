<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<head>
<link rel="stylesheet" href="/resource/common.css" />
<script src="/resource/common.js" defer="defer"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/tailwindcss/2.1.4/tailwind.min.css">
</head>

<%@ include file="../common/head.jspf"%>

<div class="max-w-3xl mt-20 p-6">
	<h1 class="text-2xl font-bold mb-6">질문</h1>

	<!-- 질문 입력 폼 -->
	<form onsubmit="submitQuestion(event)" class="border rounded-lg flex items-center overflow-hidden w-full h-14 mb-6">
		<input type="text" id="questionText" name="questionText" placeholder="질문을 입력하세요 (예: 로그인은 어떻게 하나요?)"
			class="flex-grow px-4 h-full focus:outline-none" required />
		<button type="submit" class="bg-black text-white h-full px-6">Enter</button>
	</form>

	<!-- 답변 영역 -->
	<div class="mt-10 border-2 border-gray-300 rounded-lg p-6 bg-gray-50 shadow-md min-h-[150px]">
		<h2 class="text-lg font-semibold mb-2 text-gray-800">답변</h2>

		<!-- 질문 표시 -->
		<p class="text-sm text-gray-500 mb-2">
			<strong>질문:</strong>
			<span id="displayQuestion">아직 입력된 질문이 없습니다.</span>
		</p>

		<!-- 답변 표시 -->
		<p id="answerContent" class="text-gray-900 whitespace-pre-line italic text-gray-500">아직 입력된 답변이 없습니다.</p>
	</div>

	<script>
		function submitQuestion(event) {
			event.preventDefault();

			const questionText = document.getElementById("questionText").value
					.trim();
			const answerContent = document.getElementById("answerContent");
			const displayQuestion = document.getElementById("displayQuestion");

			if (questionText === "") {
				alert("질문을 입력하세요.");
				return;
			}

			$.post("/usr/article/doQuestion", {
				questionText : questionText
			}, function(data) {
				if (data.resultCode === "S-1") {
					const faq = data.data1; // Faq 객체 전체
					displayQuestion.textContent = faq.question;
					answerContent.textContent = faq.answer;
				} else {
					displayQuestion.textContent = "N/A";
					answerContent.textContent = data.msg;
					alert(data.msg);
				}
			});
		}
	</script>