<!DOCTYPE html>
<html lang="cs">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>NHL Draft Arena</title>


<link rel="preconnect" href="https://fonts.googleapis.com">

<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap" rel="stylesheet">


<link rel="stylesheet" href="style.css">

</head>


<body>


<div class="background"></div>


<header>

<h1>
🏒 NHL DRAFT ARENA
</h1>

<p>
Fantasy hokejová dražba
</p>

</header>



<main>


<section class="panel">


<h2>
🎩 Moderátor
</h2>


<button class="primary"
onclick="createGame()">

Vytvořit hru

</button>


</section>



<section class="panel">


<h2>
👤 Připojit hráče
</h2>


<input
id="playerName"
placeholder="Tvoje jméno">


<input
id="gamePin"
placeholder="PIN hry">


<button
class="primary"
onclick="joinGame()">

Připojit

</button>


</section>




<section id="game"
class="panel hidden">


<div class="game-header">


<h2>
NHL Draft Room
</h2>


<div class="pin">

PIN:
<span id="pin">
----</span>

</div>


</div>




<div id="content">

</div>



</section>



</main>



<script src="script.js"></script>

</body>

</html>
*{

box-sizing:border-box;

}


body{

margin:0;

font-family:'Inter',sans-serif;

color:white;

min-height:100vh;

background:#050b18;

}



.background{

position:fixed;

inset:0;

background:

radial-gradient(
circle at top,
#123c70,
#050b18 60%
);

z-index:-1;

}



header{

text-align:center;

padding:40px 20px;

}



header h1{

font-size:42px;

font-weight:800;

letter-spacing:2px;

margin-bottom:10px;

}



header p{

opacity:.7;

font-size:18px;

}



main{

max-width:900px;

margin:auto;

padding:20px;

}



.panel{

background:

rgba(255,255,255,.08);

backdrop-filter:

blur(15px);


border:

1px solid rgba(255,255,255,.15);


border-radius:25px;


padding:30px;


margin-bottom:25px;


box-shadow:

0 20px 50px rgba(0,0,0,.4);

}



h2{

font-weight:800;

}



input{

width:100%;

padding:15px;

margin:8px 0;


border-radius:12px;

border:0;


background:#111c30;

color:white;


font-size:16px;

}



button{

cursor:pointer;

border:0;

border-radius:14px;


padding:15px 25px;


font-size:16px;

font-weight:700;


transition:.2s;

}



.primary{

background:

linear-gradient(
135deg,
#1976ff,
#00b8ff
);


color:white;


width:100%;


}


button:hover{

transform:translateY(-2px);

}



.hidden{

display:none;

}



.game-header{

display:flex;

justify-content:space-between;

align-items:center;

}



.pin{

background:#0c2345;

padding:12px 20px;

border-radius:15px;

font-weight:700;

}



.card{

background:

linear-gradient(
135deg,
#ffffff,
#dcecff
);


color:#08101f;


border-radius:20px;


padding:25px;


margin:15px 0;


display:flex;


justify-content:space-between;


align-items:center;


box-shadow:

0 10px 25px rgba(0,0,0,.3);

}



.price{

font-size:25px;

font-weight:800;

color:#006cff;

}


@media(max-width:600px){


header h1{

font-size:30px;

}


.game-header{

flex-direction:column;

gap:15px;

}

}
let role="";
let pin="";


function createGame(){


role="moderator";


pin=Math.floor(
1000+
Math.random()*9000
);


openGame();


}



function joinGame(){


role="player";


pin=document.getElementById(
"gamePin"
).value;


openGame();


}



function openGame(){


document.querySelector(
"#game"
).classList.remove(
"hidden"
);


document.querySelector(
"#pin"
).innerHTML=pin;



document.querySelector(
"#content"
).innerHTML=


role==="moderator"

?

`

<h2>
Vytvoření nabídky
</h2>


<input placeholder="1. hráč">

<input placeholder="2. hráč">

<input placeholder="3. hráč">


<button class="primary">

Spustit kolo

</button>

`

:

`

<h2>
Čekám na nabídku moderátora...
</h2>

`;

}
