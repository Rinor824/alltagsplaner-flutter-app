# HCI SoSe 26

![Build Status](https://code.fbi.h-da.de/hci-trapp/hci-lab-stud-base/badges/main/pipeline.svg)

- [documentation](???) 
- [web app](???)

This repository is used to **organize**, **implement**, and **document** your HCI project.

Your final submission is a **GitLab Pages website generated from this repository**.

Please review [CONTRIBUTING.md](CONTRIBUTING.md) and [teamwork](https://hci-trapp.h-da.io/hci-material/theory/team/) to learn how to collaborate effectively on this project using GitLab.

## Work Matrix

Please complete the following list according to the instructions provided in the "Grading" section on [Moodle](https://lernen.h-da.de/course/view.php?id=25765) before Fachgespräch 2.

- User Research & Requirement Engineering: (18%), [10-30%]: ??? %
- Prototype, Design, UX: (25%), [15-35%] : ??? %
- Implementation (45%), [35-55%] : ??? %
- UX-Evaluation: (12%), [5-20%]: ??? %


Your final submission is a **GitLab Pages website generated from this repository**.

## What this repository is for

- **GitLab issues** organize the work
- **commits** document progress and contributions
- **[MkDocs](https://www.mkdocs.org/) pages** explain and justify the work

## Important rule

Do **not** write your project documentation in external files such as PDF, Word, or LaTeX.

Write your documentation directly in the Markdown files inside the `docs/` folder.

Use the [theory](https://hci-trapp.h-da.io/hci-material/theory/) actively while working on the project.

## Getting started

1. find the url of the gitlab pages of your repository: go to deploy --> pages --> access pages. Make sure the checkbox with _Use unique domain_ is checked and saved.

- adapt ??? of this readme using the gitlab pages of your repository
- start coding in the folder app
  - an application with bottom navigation exists!
  - adapt the namespace, i.e. replace every occurrence of `com.example.flutter_hci_demo` with `de.hda.fbi.hci.YOUR_PROJECTNAME` -- do not use `-` in the namespace
  - adapt the project name, i.e. replace every occurrence of `flutter_hci_demo` with `YOUR_PROJECTNAME`
    - maybe the package https://pub.dev/packages/rename helps
- start filling the pages in the folder docs
- use the build_runner (for freezed and e.g. riverpod)

```
dart run build_runner watch
```

- code quality: go to cid/cd --> pipelines --> click a pipeline --> code quality, see [gitlab code quality](https://docs.gitlab.com/ee/ci/testing/code_quality.html)
- check regularly for new lib versions `flutter pub outdated`

### Check and run the docs locally
Install docker or [docker desktop](https://www.docker.com/products/docker-desktop/). Make sure, docker runs.

#### Windows, Linux, Mac with Intel
Open your cloned project with VS Code and start a terminal. 

Set Powershell as your default terminal in VS Code:
- Click the dropdown icon at the top-right of the terminal panel.
- Select default profile
- choose PowerShell from the list

Pull the container
```
  docker pull registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs
```

Run the container
```
docker run -p 0.0.0.0:8080:8080 -v  ${pwd}:/home -w /home -it registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs mkdocs serve --livereload
```

Some students needed to run

```
docker run -p 0.0.0.0:8080:8080 -v  ${pwd}:/home -w /home -it registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs mkdocs serve --dev-addr=0.0.0.0:8080 --livereload
```

If you use windows cmd shell use `%cd%` for the current path, in linux/bash use `$(pwd)`. 

Open your browser with http://localhost:8080/ and check your docs.

#### Mac M...
Start a terminal and navigate to your cloned repository or open a terminal in VS Code with your project.
Pull the container
```
  docker pull registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs-mac
```

Run the container 
```
docker run --name hci_mkdocs --rm -p 127.0.0.1:8000:8000 -v "$(pwd):$(pwd)" -w "$(pwd)" registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs mkdocs serve -f mkdocs.yml --dev-addr 0.0.0.0:8000 --livereload
```

Open your browser with http://localhost:8000/ and check your docs.

## Naming convention

- files and folders in English and only with the following chars `[a-zAZ0-9_-]`
- commit comments -- see. https://www.conventionalcommits.org/en/v1.0.0/

## Contribute

Write me an email any hints for improvement or feedback are welcome :smile:
