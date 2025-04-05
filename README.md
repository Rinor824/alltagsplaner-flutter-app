# Learning Flutter

![Build Status](https://code.fbi.h-da.de/hci-trapp/hci-lab-stud-base/badges/main/pipeline.svg)

# Work Matrix

After each lab session, please review the following matrix and complete it by filling in the percentage values, considering both the practical components and the documentation. 'Extras' includes anything that cannot be directly assigned to a specific lab. Feel free to add comments and indicate contributions made throughout the semester, such as group organization, meeting preparation, milestones in GitLab, etc.

| Name | Lab 1 | Lab 2 | Lab 3 | Lab 4 | Lab 5 | Extras            |
| ---- | ----- | ----- | ----- | ----- | ----- | ----------------- |
| a    | ?? %  | ?? %  | ?? %  | ?? %  | ?? %  | ?? % Scrum Master |
| a    | ?? %  | ?? %  | ?? %  | ?? %  | ?? %  | ?? %              |
| a    | ?? %  | ?? %  | ?? %  | ?? %  | ?? %  | ?? %              |
| a    | ?? %  | ?? %  | ?? %  | ?? %  | ?? %  | ?? %              |
| a    | ?? %  | ?? %  | ?? %  | ?? %  | ?? %  | ?? %              |
| a    | ?? %  | ?? %  | ?? %  | ?? %  | ?? %  | ?? %              |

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
- start filling the pages in the folder docs
- use the build_runner (for freezed and e.g. riverpod)

```
dart run build_runner watch
```

- code quality: go to cid/cd --> pipelines --> click a pipeline --> code quality, see [gitlab code quality](https://docs.gitlab.com/ee/ci/testing/code_quality.html)
- check regularly for new lib versions `flutter pub outdated`

## Building/starting docker container locally

Pull the container provided with `docker pull registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/stud_project_builder`.

- navigate to your repository
- for the next commands: in windows cmd shell use `%cd%` for the current path, in linux shell use `$(pwd)` instead and within a powershell use `${pwd}`
- `docker run -it -v $(pwd):/home registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/stud_project_builder bash` runs the docker image, starts the bash and mounts the current path to the folder /home in the container
  - go to the folder /home/app and run `flutter pub get` and `flutter build web`, see a demo run below
  - got to the folder /home and run `mkdocs build --strict --verbose` to check if the docs creation works, see a demo run below

```
ubuntu@Notebook-Trapp:/mnt/c/repos/hdagit/hci/hci-lab-stud-base$ docker run -it -v $(pwd):/home registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/stud_project_builder bash
root@b0e6eb37052a:/home/mk-docs# cd ..
root@b0e6eb37052a:/home# ls
LICENSE  README.md  app  docs  learning  mk-docs  mkdocs.yml  public
root@b0e6eb37052a:/home# cd app/
root@b0e6eb37052a:/home/app# flutter pub get
Resolving dependencies... (5.2s)
  ...
root@b0e6eb37052a:/home/app# flutter build web
  ...
root@b0e6eb37052a:/home/app# cd /home
root@41b82fe3bb9d:/home# mkdocs build --strict --verbose
DEBUG   -  Loading configuration file: /home/mkdocs.yml
...
INFO    -  Documentation built in 2.25 seconds
root@41b82fe3bb9d:/home# exit
```

- `docker run -p 0.0.0.0:8080:8080 -v  $(pwd):/home -w /home -it registry.code.fbi.h-da.de/hci-trapp-public/hci-docker/stud_project_builder mkdocs serve -a 0.0.0.0:8080` will run the mkdocs server and your docs are available at http://localhost:8080/

## Naming convention

- files and folders in English and only with the following chars `[a-zAZ0-9_-]`
- commit comments -- see. https://www.conventionalcommits.org/en/v1.0.0/

## Contribute

Create an issue, write me an email any hints for improvement or feedback are welcome :smile:
