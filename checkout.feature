            #language: pt

            Funcionalidade: Tela de cadastro - Checkout
            Como cliente da EBAC-SHOP
            Quero concluir meu cadastro
            Para finalizar minha compra

            Contexto:
            Dado que eu acesse a tela de cadastro

            Cenário: Cadastro efetuado com sucesso
            Quando eu preencher todos os campos com dados válidos
            E clicar no botão de finalizar cadastro
            Então o cadastro deve ser realizado com sucesso
            E devo ser levado a tela de Checkout

            Cenário: Usuario ja cadastrado
            Quando eu preencher os campos com um email ja cadastrado
            E clicar no botão de finalizar cadastro
            Então deve ser exibida a mensagem "Usuario ja cadastrado."

            Cenário: Campo de email com formato inválido
            Quando que preencher os campos com um formato de email invalido
            E clicar no botão de finalizar cadastro
            Então deve ser exibida a mensagem "Email inválido"

            Cenário: Cadastro com campos vazios
            Quando eu NÃO preencher os campos corretamente
            E clicar no botão de finalizar cadastro
            Então deve ser exibida a mensagem "Campos obrigatorios nao preenchidos"

            Esquema do Cenário: Validação de cadastro
            Quando eu prencher os campos <email>, <nome> e <senha>
            E clicar no botao de finalizar cadastro
            Então deve exibir uma <mensagem> e me levar a tela de checkout

            Exemplos:

            | email           | nome   | senha    | mensagem                         |
            | "joao@ebac.com" | "João" | "123456" | "Cadastro realizado com sucesso" |
            | "joao@ebac.com" | "João" | "123456" | "Usuario ja cadastrado"          |
            | "joaoebac,com"  | "João" | "123456" | "Email invalido"                 |
            |                 |        |          | "Campos nao preenchidos"         |
