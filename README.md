# OPUS

### Introdução

 O avanço das tecnologias digitais alterou a forma como as pessoas contratam e oferecem serviços. A popularização da internet e dos dispositivos móveis, plataformas digitais passaram a desempenhar um papel importante na intermediação do usuário com o profissional, permitindo que serviços sejam encontrados e contratados de maneira mais rápida e simplificada. Este modelo de intermediação digital se tornou presente em diferentes ambientes, como manutenção residencial, serviços técnicos, assistência profissional e atividades autônomas.

  Junto a esse crescimento, observou-se que houve um aumento significativo no número de trabalhadores autônomos no Brasil. Segundo dados do Instituto Brasileiro de Geografia e Estatística (IBGE, 2024), milhões de brasileiros trabalham de forma independente, utilizando meios digitais para divulgar seus serviços e abranger a forma de encontrar novos clientes. Nesse contexto, as plataformas digitais contribuíram significativamente para o crescimento desse cenário ao ampliar a visibilidade desses profissionais e facilitar sua inserção no mercado.

  Apesar dos benefícios gerados pela tecnologia das plataformas digitais, ainda existem defeitos e desafios relacionados à contratação de serviços pelo meio digital. Usuários enfrentam com frequência a dificuldade de encontrar profissionais qualificados, verificar a confiabilidade das informações apresentadas e identificar avaliações que condizem com o serviço. Além de que, situações envolvendo golpes, falta de informações e falhas na comunicação podem comprometer a experiência dos envolvidos durante o processo de contratação.
Nesse contexto, surge a dúvida: como desenvolver uma plataforma digital que ajude na busca por profissionais autônomos, aumente a segurança das informações apresentadas e contribua para uma experiência mais segura durante a contratação de serviços?

  Diante dessa dúvida, o presente trabalho tem como objetivo geral desenvolver um sistema web para intermediação de serviços entre usuários e profissionais autônomos. Como objetivos específicos, busca-se implementar funcionalidades para cadastro de usuários e profissionais, disponibilizar mecanismos de busca por serviços, permitir a comunicação inicial entre as partes por meio de plataformas amplamente utilizadas no mercado, oferecer um sistema de avaliações baseado em códigos de validação e disponibilizar ferramentas de denúncia para auxiliar na moderação da plataforma.

  A realização desse projeto se justifica pela crescente demanda por soluções digitais capazes de aproximar o ambos lados de forma segura, organizada e simplificada, centralizando informações, avaliações e serviços em um único ambiente. Com isso, a aplicação proposta pode contribuir para reduzir dificuldades encontradas durante o processo de contratação, beneficiando tanto o usuário, quanto profissionais autônomos. Ademais, o projeto possibilita a aplicação prática dos conhecimentos adquiridos ao longo do curso, envolvendo conceitos de desenvolvimento web, banco de dados, modelagem de sistemas, experiência do usuário e metodologias ágeis.

  Para a realização do trabalho, utiliza-se a metodologia ágil Scrum, além de testes de qualidade visual e desempenho, com o intuito de garantir o funcionamento adequado do sistema desenvolvido.
O presente trabalho está estruturado em quatro capítulos. O primeiro capítulo apresenta a introdução, o segundo a fundamentação teórica do trabalho, o terceiro sobre o desenvolvimento do sistema, e o quarto sobre os resultados obtidos e as considerações finais.

### COMO USAR?

#### Passos iniciais

Para inicializar o projeto, você precisa ter instalado no seu computador o XAMPP, pois ele contem o SGBD MariaDB instalado por padrão, após isso, coloque o arquivo SQL, dentro da pasta `Data`, no MariaDB. Para acessar é bem simples, siga os seguintes passos:

1. Acesse a pasta do MariaDB, localizado (no sistema operacional Windows) em `xampp/mysql/bin`;
2. Execute pelo CMD o comando `mysql -u root -p`;
3. Digite a senha solicitada, ou crie uma nova;
4. Crie o banco de dados do sistema pelo comando `CREATE DATABASE OpusDB; EXIT;` (sair faz parte do procedimento);
5. Execute o comando `mariadb -u seu_usuario -p OpusDB < /caminho/para/arquivo.sql`.

Após isso, baixe o arquivo do OPUS para a sua máquina, ou clone ele pelo GitHub para o Visual Studio na sua versão de preferência. Depois, crie o arquivo `Conexao.cs` dentro da pasta Data e coloque o seguinte treço de código:

``` C#
﻿using MySqlConnector;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Opus.Data
{
    public class Conexao
    {
        private static string connectionString =
            "server=localhost;" +
            "database=OpusDB;" +
            "user=root;" + //Coloque o usuário que você está usando aqui 
            "password=;" + //Coloque a senha do seu usuário
            "SslMode=None;";

        public static MySqlConnection ObterConexao()
        {
            return new MySqlConnection(connectionString);
        }
    }
}
```

Esse arquivo faz a conexão do sistema OPUS com o SGBD MariaDB. Após seguir esses passos, o sistema deve operar corretamente.
