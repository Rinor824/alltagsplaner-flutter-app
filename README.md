# HCI SoSe 25

![Build Status](https://code.fbi.h-da.de/hci-trapp/hci-lab-stud-base/badges/main/pipeline.svg)

# Work Matrix

Please complete the following list according to the instructions provided in the "Grading" section on Moodle before your final presentation.

- Lab 1+2 (User Research): ??? %
- Lab 3 (Design...): ??? %
- Lab 4+5 (Implementation, App): ??? %
- Lab 6 (UX Evaluation): ??? %


## Read This

This repo

- shows the publication with gitlab ci and gitlab pages of
  - [documentation](???) written in md-files using [mkdocs](https://www.mkdocs.org/)
  - the running flutter app as a [web app](???)
- contains templates for **new issues**, bugs and merge requests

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

## Check and run the docs locally
Install docker or [docker desktop](https://www.docker.com/products/docker-desktop/). Make sure, docker runs.

### Windows, Linux, Mac with Intel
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
docker run -p 0.0.0.0:8080:8080 -v  ${pwd}:/home -w /home -it registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs mkdocs serve
```

Some students needed to run

```
docker run -p 0.0.0.0:8080:8080 -v  ${pwd}:/home -w /home -it registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs mkdocs serve --dev-addr=0.0.0.0:8080
```

If you use windows cmd shell use `%cd%` for the current path, in linux/bash use `$(pwd)`. 

Open your browser with http://localhost:8080/ and check your docs.

### Mac M...
Start a terminal and navigate to your cloned repository or open a terminal in VS Code with your project.
Pull the container
```
  docker pull registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs-mac
```

Run the container 
```
docker run --name hci_mkdocs --rm -it -p 8000:8000 -v "$(pwd):/docs" registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/build-mkdocs-mac 
```

Open your browser with http://localhost:8000/ and check your docs.

## Naming convention

- files and folders in English and only with the following chars `[a-zAZ0-9_-]`
- commit comments -- see. https://www.conventionalcommits.org/en/v1.0.0/

## Contribute

Write me an email any hints for improvement or feedback are welcome :smile:
