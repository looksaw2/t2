SHELL_PATH=/bin/bash
SHELL=$(if $(wildcard $(SHELL_PATH)),/bin/bash)

run:
	@echo "start to run the application"
	@go run ./apis/services/sales/main.go 
	@ech "stop the application ........"