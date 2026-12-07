# Contributing to BAthena


Table of Contents
-----------------

  * [Reporting Bugs](#reporting-bugs)
  * [Suggesting Enhancements](#suggesting-enhancements)
  * [Issue Labels](#issue-labels)
  * [Local Development Environment](#local-development-environment)
  * [Become a Team Member](#become-a-team-member)

Reporting Bugs
--------------

This bit of information is here to guide you through the process of creating a bug report for BAthena! Issues cannot only be used for developers to track bugs, but they can also track enhancements and tasks. The more detailed your report is, the easier it is for developers to reproduce and resolve the bug!

### Did you find a bug? :bug:

* **Ensure the bug is not coming from a customization** within your files!
* **Ensure the bug was not already reported** by searching on GitHub under [Issues](https://github.com/cvasques93/BAthena/issues). If the same issue exists, feel free to leave a comment and tell us you are experiencing the issue as well and if possible add some additional or missing information!
* If you are unable to find an open issue addressing the problem, [open a new one](#submit-a-bug-report)!

#### Submit A Bug Report :inbox_tray:

There are several things that go into making a bug report a good bug report!

This is a breakdown of a generic Issue:
* **Title** should give some general insight as to what the bug is about.
* **Description** should give greater detail of the bug that cannot be explained in the **Title**.
* **Labels** are colored to represent a category they fall into.
* **Milestones** are what developers use to group tasks together and quickly evaluate how close the project deliverable is near completion.
* **Assignees** are developers who are directly linked to resolve the issue.
* **Comments** allow other members to give feedback on the issue.

#### What are some good details to provide in a bug report? :pencil2:

When describing your Issue through the **Description** area, it is recommended that you provide as much information as possible to resolve the Issue as fast as possible. Keep in mind that you can tag people within the **Description** area through the `@mention` feature. You can also tag other Issues or Pull Requests by typing `#` which will pull up a list of issues. You can find a markdown guide at [Mastering Markdown](https://guides.github.com/features/mastering-markdown/).
Some information to keep in mind while creating an Issue:
* **GitHub Hash**: The hash is a 40 alpha-numeric string (which can be broken down to the first 7 characters) which states the version you are at. (**If you are using SVN instead of Git:** Please also put the change date and first line of the commit message beside the revision number, or we will not be able to look up the corresponding Git hash).
* **Client Date**: The client date provides specific details depending on the issue. The main detail is that it helps narrow down issues that are related to a packet problem.
* **Model**: Which BAthena model are you using? (OldTimes, Pre-RE, RE, Evolutivo)
* **Modifications that may affect results**: It is always best to try to reproduce your issue on a clean BAthena if you have lots of modifications.
* **Description of Issue**: Describe your issue in detail! Screenshots and videos help a lot! Please also provide crash dumps if one of the servers is crashing.
* **How to Reproduce Issue**: Describe how to reproduce your issue in detail! The more the merrier!
* **Official Info**: Provide creditable sources to state why it is a bug! Please do not provide an iRO Wiki link as there is a high chance it does not match kRO behavior.

#### Be wary of the `@mention` feature! :warning:

Since BAthena uses custom `@commands`, when describing an issue that deals with these commands please keep in mind that this does clash with the `@mention` system for GitHub! Always quote the text when mentioning an ``` `@command` ```(like this) so that you do not tag uninvolved GitHub users!

Suggesting Enhancements
-----------------------

### Did you write a patch that fixes a bug? :bookmark_tabs:

* Open a new GitHub Pull Request with the patch.
* Ensure the PR description clearly describes the problem and solution. Include the relevant issue number if applicable.

### Do you intend to add a new feature or change an existing one? :bulb:

* Open a new GitHub Pull Request with the feature addition or changes.
* Ensure the PR description clearly describes what the addition or changes are for. Include the relevant issue number if applicable.

#### How to create Pull Requests :pencil:

1. Make sure you have a [GitHub account](https://github.com/signup/free).
2. Next, you will need to [fork BAthena](https://help.github.com/articles/fork-a-repo/#fork-an-example-repository) to your account.
3. Before making changes, make sure you [create a new branch](https://help.github.com/articles/creating-and-deleting-branches-within-your-repository/) for your working tree. Never use your **main** branch! :bangbang:
4. After completing your changes, commit and push it to your branch.
5. Now you are ready to [create a Pull Request](https://help.github.com/articles/creating-a-pull-request/) for BAthena!
   * Upon creating the Pull Request, make sure you follow our [template](https://github.com/cvasques93/BAthena/blob/main/.github/PULL_REQUEST_TEMPLATE.md) and provide the required information.
   * **OPTIONAL**: We would greatly appreciate those that check the box to [allow edits by maintainers](https://help.github.com/articles/allowing-changes-to-a-pull-request-branch-created-from-a-fork/), so we can apply small cleanups or additions to your changes before merging them!

Issue Labels
------------

For the most part you as a user will have no reason to worry about the **Milestone** or **Assignee** parts of an Issue. The different **Labels** of an Issue allow developers to quickly understand the issue and also allows for fast searching or sorting.

:bangbang: Users should be aware of the 'Model' and 'Status' Type **Labels** as these sometimes require feedback! :bangbang:

#### Component

| Label Name | Search Link | Description |
| --- | --- | --- |
| `component:core` | [search][search-bathena-label-componentcore] | A fault that lies within the main framework of BAthena. |
| `component:database` | [search][search-bathena-label-componentdatabase] | A fault that lies within the database of BAthena. |
| `component:documentation` | [search][search-bathena-label-componentdocumentation] | A fault that lies within the documentation of BAthena. |
| `component:script` | [search][search-bathena-label-componentscript] | A fault that lies within the scripts of BAthena. |
| `component:skill` | [search][search-bathena-label-componentskill] | A fault that deals specifically with a skill. |
| `component:tool` | [search][search-bathena-label-componenttool] | A fault that lies within a tool of BAthena. |
| `component:seasonal` | [search][search-bathena-label-componentseasonal] | A fault related to the seasonal/evolutivo system. |

#### Missing

| Label Name | Search Link | Description |
| --- | --- | --- |
| `missing:clientdate` | [search][search-bathena-label-missingclientdate] | Issue **Title** or **Description** does not state the client date used to create the bug. |
| `missing:model` | [search][search-bathena-label-missingmodel] | Issue **Title** or **Description** does not state the BAthena model (OldTimes, Pre-RE, RE, Evolutivo). |
| `missing:revision` | [search][search-bathena-label-missingrevision] | Issue **Description** does not state the revision of BAthena used when the bug occurred. |

#### Model

| Label Name | Search Link | Description |
| --- | --- | --- |
| `model:oldtimes` | [search][search-bathena-label-modeloldtimes] | A fault that exists within the OldTimes model. |
| `model:pre-re` | [search][search-bathena-label-modelpre-re] | A fault that exists within the Pre-RE model. |
| `model:re` | [search][search-bathena-label-modelre] | A fault that exists within the RE model. |
| `model:evolutivo` | [search][search-bathena-label-modelevolutivo] | A fault that exists within the Evolutivo model. |

#### Priority

| Label Name | Search Link | Description |
| --- | --- | --- |
| `priority:high` | [search][search-bathena-label-priorityhigh] | A fault that makes BAthena unstable or unusable. |
| `priority:medium` | [search][search-bathena-label-prioritymedium] | A fault that makes BAthena have significant repercussions but does not render BAthena unusable. |
| `priority:low` | [search][search-bathena-label-prioritylow] | A fault that affects BAthena in one piece of functionality and is self-contained. |

#### Status

| Label Name | Search Link | Description |
| --- | --- | --- |
| `status:code-review` | [search][search-bathena-label-statuscodereview] | Pull Request that requires reviewing from other developers before being pushed to main. |
| `status:confirmed` | [search][search-bathena-label-statusconfirmed] | Issue that has been validated by a developer to affect BAthena. |
| `status:duplicate` | [search][search-bathena-label-statusduplicate] |  Issue that has been reported before. |
| `status:inprogress` | [search][search-bathena-label-statusinprogress] | Issue that has begun resolution by a developer. |
| `status:invalid` | [search][search-bathena-label-statusinvalid] | Issue that is either not official or is not related to BAthena. |
| `status:need more info` | [search][search-bathena-label-statusneedmoreinfo] | Issue that needs more information from a creditable source. |
| `status:need user input` | [search][search-bathena-label-statusneeduserinput] | Issue that needs more information from the issue creator. |
| `status:outdated emulator` | [search][search-bathena-label-statusoutdatedemulator] | Issue that requires the creator's local files to be updated to be resolved. |
| `status:unable to reproduce` | [search][search-bathena-label-statusunabletoreproduce] | Issue that was unable to be reproduced on BAthena. |
| `status:wontfix` | [search][search-bathena-label-statuswontfix] |  Issue that cannot be fixed through some limitation or is intended behavior. |

#### Type

| Label Name | Search Link | Description |
| --- | --- | --- |
| `type:bug` | [search][search-bathena-label-typebug] | Issue that is a bug within BAthena. |
| `type:enhancement` | [search][search-bathena-label-typeenhancement] | Issue that is an enhancement to BAthena. |
| `type:maintenance` | [search][search-bathena-label-typemaintenance] | Issue for refactoring BAthena. |
| `type:question` | [search][search-bathena-label-typequestion] | Issue that is a question for BAthena. |

[search-bathena-label-componentcore]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Acomponent%3Acore
[search-bathena-label-componentdatabase]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Acomponent%3Adatabase
[search-bathena-label-componentdocumentation]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Acomponent%3Adocumentation
[search-bathena-label-componentscript]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Acomponent%3Ascript
[search-bathena-label-componentskill]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Acomponent%3Askill
[search-bathena-label-componenttool]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Acomponent%3Atool
[search-bathena-label-componentseasonal]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Acomponent%3Aseasonal
[search-bathena-label-missingclientdate]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Amissing%3Aclientdate
[search-bathena-label-missingmodel]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Amissing%3Amodel
[search-bathena-label-missingrevision]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Amissing%3Arevision
[search-bathena-label-modeloldtimes]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Amodel%3Aoldtimes
[search-bathena-label-modelpre-re]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Amodel%3Apre-re
[search-bathena-label-modelre]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Amodel%3Are
[search-bathena-label-modelevolutivo]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Amodel%3Aevolutivo
[search-bathena-label-priorityhigh]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Apriority%3Ahigh
[search-bathena-label-prioritymedium]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Apriority%3Amedium
[search-bathena-label-prioritylow]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Apriority%3Alow
[search-bathena-label-statuscodereview]: https://github.com/cvasques93/BAthena/pulls?q=is%3Apr+is%3Aopen+label%3Astatus%3Acode-review
[search-bathena-label-statusconfirmed]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Aconfirmed
[search-bathena-label-statusduplicate]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Aduplicate
[search-bathena-label-statusinprogress]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Ainprogress
[search-bathena-label-statusinvalid]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Ainvalid
[search-bathena-label-statusneedmoreinfo]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Aneed+more+info
[search-bathena-label-statusneeduserinput]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Aneed+user+input
[search-bathena-label-statusoutdatedemulator]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Aoutdated+emulator
[search-bathena-label-statusunabletoreproduce]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Aunable+to+reproduce
[search-bathena-label-statuswontfix]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Astatus%3Awontfix
[search-bathena-label-typebug]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Atype%3Abug
[search-bathena-label-typeenhancement]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Atype%3Aenhancement
[search-bathena-label-typemaintenance]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Atype%3Amaintenance
[search-bathena-label-typequestion]: https://github.com/cvasques93/BAthena/issues?q=is%3Aissue+is%3Aopen+label%3Atype%3Aquestion

Local Development Environment
-----------------------------

Developers can get up and running quickly with a Dockerized development environment that installs all dependencies needed to run and develop on BAthena.
See [Docker documentation](tools/docker/README.md) for details

Become a Team Member
--------------------

1. Before you send in a staff application, make sure you have a GitHub account.
    * If you are new to the community, go ahead and [introduce yourself](https://github.com/cvasques93/BAthena/discussions)!
2. Please fill out the [Staff Application](https://github.com/cvasques93/BAthena/issues/new?template=staff-application.md) and you will be notified shortly.

The BAthena team is comprised of all volunteers. We encourage you to pitch in and submit bug reports or Pull Requests!

Thanks!

BAthena Team