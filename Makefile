# Makefile para Automação Web com Selenium - .NET
# Autor: Assistente IA
# Descrição: Automatiza a execução do projeto de automação web

# Variáveis
PROJECT_NAME = WebAutomation
DOTNET_VERSION = 9.0
CHROME_DRIVER_VERSION = 119.0.6045.10500

# Cores para output
RED = \033[0;31m
GREEN = \033[0;32m
YELLOW = \033[1;33m
BLUE = \033[0;34m
NC = \033[0m # No Color

.PHONY: help install restore build run clean test check-deps check-chrome

# Target padrão
help:
	@echo "$(BLUE)=== Automação Web com Selenium - .NET ===$(NC)"
	@echo ""
	@echo "$(YELLOW)Comandos disponíveis:$(NC)"
	@echo "  $(GREEN)make install$(NC)     - Instala dependências e configura o projeto"
	@echo "  $(GREEN)make restore$(NC)     - Restaura pacotes NuGet"
	@echo "  $(GREEN)make build$(NC)       - Compila o projeto"
	@echo "  $(GREEN)make run$(NC)         - Executa a automação"
	@echo "  $(GREEN)make clean$(NC)       - Limpa arquivos de build"
	@echo "  $(GREEN)make test$(NC)        - Executa testes (se houver)"
	@echo "  $(GREEN)make check-deps$(NC)  - Verifica dependências do sistema"
	@echo "  $(GREEN)make check-chrome$(NC)- Verifica se o Chrome está instalado"
	@echo "  $(GREEN)make help$(NC)        - Mostra esta ajuda"
	@echo ""
	@echo "$(YELLOW)Exemplo de uso:$(NC)"
	@echo "  make install && make run"

# Verifica dependências do sistema
check-deps:
	@echo "$(BLUE)Verificando dependências do sistema...$(NC)"
	@if ! command -v dotnet >/dev/null 2>&1; then \
		echo "$(RED)ERRO: .NET não está instalado!$(NC)"; \
		echo "Instale o .NET 8.0 ou superior: https://dotnet.microsoft.com/download"; \
		exit 1; \
	fi
	@echo "$(GREEN)✓ .NET encontrado:$(NC) $$(dotnet --version)"
	@if ! command -v make >/dev/null 2>&1; then \
		echo "$(YELLOW)AVISO: Make não está instalado.$(NC)"; \
		echo "No macOS: xcode-select --install"; \
		echo "No Ubuntu: sudo apt-get install build-essential"; \
	fi

# Verifica se o Chrome está instalado
check-chrome:
	@echo "$(BLUE)Verificando Google Chrome...$(NC)"
	@if [ -d "/Applications/Google Chrome.app" ] || command -v google-chrome >/dev/null 2>&1 || command -v chromium-browser >/dev/null 2>&1; then \
		echo "$(GREEN)✓ Google Chrome encontrado$(NC)"; \
	else \
		echo "$(RED)ERRO: Google Chrome não encontrado!$(NC)"; \
		echo "Instale o Google Chrome: https://www.google.com/chrome/"; \
		exit 1; \
	fi

# Instala dependências e configura o projeto
install: check-deps check-chrome
	@echo "$(BLUE)Instalando dependências...$(NC)"
	@dotnet restore
	@echo "$(GREEN)✓ Dependências instaladas com sucesso!$(NC)"

# Restaura pacotes NuGet
restore:
	@echo "$(BLUE)Restaurando pacotes NuGet...$(NC)"
	@dotnet restore
	@echo "$(GREEN)✓ Pacotes restaurados!$(NC)"

# Compila o projeto
build: restore
	@echo "$(BLUE)Compilando projeto...$(NC)"
	@dotnet build --configuration Release --verbosity quiet
	@echo "$(GREEN)✓ Projeto compilado com sucesso!$(NC)"

# Executa a automação
run: build
	@echo "$(BLUE)Iniciando automação web...$(NC)"
	@echo "$(YELLOW)Certifique-se de que a aplicação web está rodando em http://localhost:3000$(NC)"
	@echo ""
	@dotnet run --configuration Release
	@echo ""
	@echo "$(GREEN)✓ Automação concluída!$(NC)"

# Executa a automação em modo debug
run-debug: restore
	@echo "$(BLUE)Iniciando automação web (modo debug)...$(NC)"
	@echo "$(YELLOW)Certifique-se de que a aplicação web está rodando em http://localhost:3000$(NC)"
	@echo ""
	@dotnet run --configuration Debug
	@echo ""
	@echo "$(GREEN)✓ Automação concluída!$(NC)"

# Limpa arquivos de build
clean:
	@echo "$(BLUE)Limpando arquivos de build...$(NC)"
	@dotnet clean
	@rm -rf bin/ obj/
	@echo "$(GREEN)✓ Arquivos de build removidos!$(NC)"

# Executa testes (placeholder para futuros testes)
test:
	@echo "$(BLUE)Executando testes...$(NC)"
	@if [ -d "Tests" ]; then \
		dotnet test; \
	else \
		echo "$(YELLOW)Nenhum teste encontrado.$(NC)"; \
	fi

# Mostra informações do projeto
info:
	@echo "$(BLUE)=== Informações do Projeto ===$(NC)"
	@echo "Nome: $(PROJECT_NAME)"
	@echo "Framework: .NET $(DOTNET_VERSION)"
	@echo "ChromeDriver: $(CHROME_DRIVER_VERSION)"
	@echo "URL alvo: http://localhost:3000/simulacao/resultado/714"
	@echo ""
	@echo "$(BLUE)=== Dependências ===$(NC)"
	@echo "• Selenium.WebDriver (4.15.0)"
	@echo "• Selenium.WebDriver.ChromeDriver ($(CHROME_DRIVER_VERSION))"
	@echo ""
	@echo "$(BLUE)=== Funcionalidades ===$(NC)"
	@echo "• Acessa a aplicação web"
	@echo "• Clica em 'Emergência'"
	@echo "• Aguarda 5 segundos"
	@echo "• Fecha o risco"

# Executa com logs detalhados
run-verbose: restore
	@echo "$(BLUE)Iniciando automação web (modo verboso)...$(NC)"
	@echo "$(YELLOW)Certifique-se de que a aplicação web está rodando em http://localhost:3000$(NC)"
	@echo ""
	@dotnet run --configuration Debug --verbosity normal
	@echo ""
	@echo "$(GREEN)✓ Automação concluída!$(NC)"

# Verifica se a aplicação web está rodando
check-app:
	@echo "$(BLUE)Verificando se a aplicação web está rodando...$(NC)"
	@if curl -s http://localhost:3000/simulacao/resultado/714 >/dev/null 2>&1; then \
		echo "$(GREEN)✓ Aplicação web está rodando!$(NC)"; \
	else \
		echo "$(RED)ERRO: Aplicação web não está rodando em http://localhost:3000$(NC)"; \
		echo "Inicie a aplicação web antes de executar a automação."; \
		exit 1; \
	fi

# Executa com verificação prévia da aplicação
run-safe: check-app run

# Instalação completa do zero
setup: check-deps check-chrome install build
	@echo "$(GREEN)✓ Setup completo! Execute 'make run' para iniciar a automação.$(NC)"
