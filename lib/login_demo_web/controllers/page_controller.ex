defmodule LoginDemoWeb.PageController do
  use LoginDemoWeb, :controller

  def login(conn, _params) do
    html(conn, """
    <!DOCTYPE html>
    <html lang="en">
    <head>
      <meta charset="UTF-8">
      <title>Login - LoginDemo</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          background: linear-gradient(135deg, #6a0dad, #9b30ff);
          display: flex;
          justify-content: center;
          align-items: center;
          height: 100vh;
          margin: 0;
        }
        .login-container {
          background: white;
          padding: 40px;
          border-radius: 10px;
          box-shadow: 0 10px 25px rgba(0,0,0,0.2);
          text-align: center;
          width: 300px;
        }
        h1 { color: #6a0dad; margin-bottom: 30px; }
        input[type="text"], input[type="password"] {
          width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ccc; border-radius: 5px;
        }
        button {
          background: #6a0dad; color: white; padding: 12px; border: none; border-radius: 5px;
          width: 100%; cursor: pointer; margin-top: 10px; font-size: 16px;
        }
        button:hover { background: #9b30ff; }
      </style>
    </head>
    <body>
      <div class="login-container">
        <h1>Login</h1>
        <form>
          <input type="text" placeholder="Username" />
          <input type="password" placeholder="Password" />
          <button type="submit">Login</button>
        </form>
      </div>
    </body>
    </html>
    """)
  end
end
