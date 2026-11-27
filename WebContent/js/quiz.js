document.addEventListener(
"DOMContentLoaded",
function(){



let currentQuestion=0;


let questions =
document.querySelectorAll(
".question-block"
);


let nextBtn =
document.getElementById("nextBtn");


let prevBtn =
document.getElementById("prevBtn");


let submitBtn =
document.getElementById("submitBtn");


let timerBox =
document.getElementById("timerBox");


let progress =
document.getElementById(
"progressBarInner"
);



if(questions.length==0)
return;



function showQuestion(index){


questions.forEach(
(q,i)=>{

q.classList.remove("active");


if(i==index)
q.classList.add("active");


});


currentQuestion=index;


updateButtons();


updateProgress();


}





function updateButtons(){


if(currentQuestion==0){

prevBtn.style.display="none";

}
else{

prevBtn.style.display="inline-block";

}



if(currentQuestion ==
questions.length-1){


nextBtn.style.display="none";


}
else{


nextBtn.style.display="inline-block";


}


}





nextBtn.onclick=function(){


if(currentQuestion <
questions.length-1){


showQuestion(
currentQuestion+1
);


}


}




prevBtn.onclick=function(){


if(currentQuestion>0){


showQuestion(
currentQuestion-1
);


}


}






function updateProgress(){


let value =
((currentQuestion+1)
/
questions.length)
*100;



progress.style.width =
value+"%";


}






let start =
Date.now();



setInterval(
function(){


let seconds =
Math.floor(
(Date.now()-start)/1000
);



let min =
Math.floor(seconds/60);


let sec =
seconds%60;



timerBox.innerHTML =
(min<10?"0":"")
+min
+":"
+
(sec<10?"0":"")
+sec;



},
1000
);





showQuestion(0);



});