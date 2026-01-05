            #language: pt

            Funcionalidade: Tela de login
            Como cliente da EBAC-SHOP
            Quero fazer o login (autenticação) na plataforma
            Para visualizar meus pedidos

            Contexto:
            Dado que eu acesse a página de autenticação da EBAC-SHOP

            Cenário: Autenticação válida
            Quando eu digitar o usuário "joao@gmail.com.br"
            E a senha "senha@123"
            Então deve redirecionar para a tela de checkout

            Cenário: Usuário inexistente
            Quando eu digitar o usuário "Maria@gmail.com.br"
            E a senha "senha@123"
            Então deve exibir uma mensagem de alerta "Usuário inexistente"

            Cenário: Usuário com senha inválida
            Quando eu digitar o usuário "joao@gmail.com.br"
            E a senha "123456"
            Então deve exibir uma mensagem de alerta "Usuário ou senha inválidos"

            Esquema do Cenário: Autenticar multiplos usuários
            Quando eu digitar o <usuario> e a <senha>
            Então deve exibir a <mensagem> de sucesso

            Exemplos:
            | usuario              | senha       | mensagem     |
            | "joao@gmail.com.br"  | "teste@123" | "Olá João"   |
            | "maria@gmail.com.br" | "teste@123" | "Olá Maria"  |
            | "jose@gmail.com.br"  | "teste@123" | "Olá Jose"   |
            | "marcos@gmail.com"   | "teste@123" | "Olá Marcos" |
