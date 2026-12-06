**Desafio: Implementação de Estrutura com Docker Compose**

**Objetivo:** Utilizando o jogo demo disponível em [https://github.com/fams/guess_game](https://github.com/fams/guess_game), você deverá implementar uma estrutura com Docker Compose que englobe os seguintes serviços:

* Um container para o backend em Python (Flask).
* Um container para o banco de dados Postgres.
* Um container NGINX atuando como proxy reverso e servindo as páginas do frontend React.

**Requisitos**

1. **Containers Backend e Frontend:**
   * O container do backend Python executará aplicação Flask do jogo de adivinhação.
   * O container NGINX servirá como proxy reverso, balanceando a carga entre instâncias do backend, e também servirá o frontend React.
2. **Banco de Dados Postgres:**
   * O container do Postgres deverá armazenar os dados do jogo.
   * O banco de dados deverá ser mantido em um volume separado para garantir a persistência dos dados.
3. **Resiliência e Manutenção:**
   * **Reinício de Containers:** Se algum container falhar, ele deve ser reiniciado automaticamente.
   * **Balanceamento de Carga no Proxy Reverso:** O NGINX deve ser configurado para fazer o balanceamento de carga entre múltiplos containers do backend.
   * **Volumes Separados para o Banco de Dados:** O banco de dados Postgres deve ser armazenado em um volume persistente.
   * **Facilidade de Atualização:** A estrutura deve permitir a atualização de qualquer componente (backend, frontend, banco de dados) apenas trocando a versão do container correspondente.

**Entrega**

O projeto deverá ser entregue como um repositório no GitHub com as seguintes características:

1. **Estrutura do Repositório:**
   * **Docker Compose File (docker-compose.yml):** Para definir e orquestrar os serviços.
   * **Dockerfile do Backend Python:** Para configurar o container que executa a aplicação Flask.
   * **Dockerfile do Frontend React:** Para configurar o container que serve a aplicação frontend via NGINX.
   * **Configuração do NGINX:** Para definir o proxy reverso e o balanceamento de carga entre múltiplas instâncias do backend.
2. **Documentação (README.md):**
   * Explicação das **opções de design** adotadas, como a escolha de serviços, volumes, redes, e estratégia de balanceamento de carga.
   * Instruções detalhadas sobre **como instalar, rodar e atualizar** os serviços.
   * Detalhes sobre como cada componente pode ser atualizado facilmente trocando a versão da imagem Docker.

**Avaliação**

Os seguintes critérios serão considerados na avaliação do projeto:

1. **Funcionamento Correto:** Todos os containers devem se comunicar corretamente e o sistema deve funcionar como esperado, com resiliência em caso de falhas. Favor informar qual a URL deve ser utilizada após o docker-compose up.  Trabalhos que não funcionam recebem automaticamente 0
2. **Facilidade de Atualização:** O projeto deve permitir a fácil atualização dos componentes (backend, frontend, banco de dados) sem necessidade de mudanças complexas no código.
3. **Documentação Completa e Clara:** O README.md deve conter instruções claras de instalação, uso, e explicações sobre as decisões de design adotadas.
4. **Ater-se ao objetivo: **As aplicações não são alvo desse trabalho, Mudanças no fonte dos programas, além de desnecessárias comprometem a correção e serão penalizadas e não premiadas

**Observaçoes:**

O sistema foi desenvolvido em node 18 e Python 3.12, alterações de versão são desencorajadas e desnecessárias para a entrega.

Atente-se ao .gitignore ao enviar para o repositório. no meu original ele não envia Dockerfile e docker-compose.yaml
