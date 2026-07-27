// index ts
const teriminal = Bun.serve({
    port: 3000,
    fetch(request) {
        //Menambahkan Dekorasi dengan html 
        return new Response(
            ` <html>
            <body style=font"family: sans-serif;
            text-algin: center; margin-top: 100px;
            h1: text-algin:center; ">
            <h1 style="color: #ff4154;">Selamat! </h1>  <p>web Bun + typescript anda berhasil  </P>
            </body>
         
            <html>`,
            {headers: { "content-Type": "text/html" }} // Beritau Browser Bahwa ini Teks html
              );

    }



});






console.log(`🚀Serve web  running on http://localhost:${teriminal.port}`);