            #language: pt

            Funcionalidade: Seleções de tamanho, cor e quantidade
            Como cliente da EBAC-SHOP
            Quero configurar meu produto de acordo com meu tamanho e gosto
            E escolher a quantidade
            Para depois inserir no carrinho

            Contexto:
            Dado que eu acesse a pagina do produto

            Cenário: Produto com todas as seleções obrigatorias
            Quando eu selecionar a cor
            E selecionar o tamanho
            E selecionar a quantidade
            Então o botão de compra deve ficar habilitado

            Cenário: Produto sem seleção de tamanho
            Quando eu selecionar a cor
            E a quantidade
            E NÃO selecionar o tamanho
            Então o botão de compra deve ficar desabilitado

            Cenário: Produto sem seleção de quantidade
            Quando eu selecionar a cor
            E selecionar o tamanho
            E NÃO selecionar a quantidade
            Então o produto deve ser adicionado ao carrinho com quantidade igual a 1

            Esquema do Cenário: Validação das seleções do produto
            Dado que eu acesse a pagina do produto
            Quando eu selecionar a <cor>, <tamanho> e <quantidade>
            Então o botão de compra deve ficar <estado-botao>

            Exemplos:
            | cor     | tamanho | quantidade | estado-botao |
            | azul    | M       | 2          | habilitado   |
            | laranja |         | 2          | desabilitado |
            |         | M       | 1          | desabilitado |