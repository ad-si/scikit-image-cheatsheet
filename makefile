.PHONY: help
help: makefile
	@tail -n +4 makefile | grep ".PHONY"


.PHONY: build
build: images/generated _data/categories.yaml
	uv run generate-images.py


images/generated:
	mkdir -p images/generated


.PHONY: clean
clean:
	rm -rf images/generated
