# language: pt

Funcionalidade: Administrar livros no Hub de Leitura
Como um administrador do sistema Hub de Leitura
Quero adicionar, editar e remover livros
Para que eu possa manter o catálogo atualizado


Cenário: Adicionar um novo livro
    Dado que eu estou na página de administrador de livros
    Quando eu adiciono um novo livro com os dados obrigatórios
    Então deve aparecer uma mensagem: "Livro adicionado com sucesso!"

Cenário: Editar um livro existente
    Dado que eu estou na página de administrador de livros
    E existe um livro listado no catálogo
    Quando eu edito os detalhes do livro
    Então deve aparecer uma mensagem de atualização: "Livro atualizado com sucesso!"

Cenário: Remover um livro existente
    Dado que eu estou na página de administrador de livros
    E existe um livro listado no catálogo
    Quando eu removo o livro do catálogo
    Então deve aparecer uma mensagem de exclusão: "Livro excluído com sucesso!"

Cenário: Impedir cadastro de novo livro sem título obrigatório
    Dado que eu estou na página de administrador de livros
    Quando eu tento cadastrar um livro sem preencher o título com autor "Autor Teste", categoria "Aventura" e exemplares "1"
    Então o livro não deve ser adicionado ao catálogo
    E deve aparecer uma mensagem de validação ou erro
    