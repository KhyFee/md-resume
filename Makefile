.PHONY: help serve zip

# Default target
help:
	@echo "Available commands:"
	@echo "  make serve    - Start a local development server"
	@echo "  make zip      - Package the project into a ZIP file"
	@echo "  make help     - Show this help message"

# Start a local development server
serve:
	@echo "Starting server at http://localhost:8000..."
	python3 -m http.server 8000

# Package the project into a ZIP file
zip:
	@echo "Packaging project..."
	zip -r resume-markdown.zip . -x "*.git*" "Makefile" ".DS_Store" "resume-markdown.zip"
