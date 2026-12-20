[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (----------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026)
[comment]: <> (            Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (----------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the)
[comment]: <> (GNU Affero General Public License as published)
[comment]: <> (by the Free Software Foundation, either version)
[comment]: <> (3 of the License.)

[comment]: <> (This program is distributed in the hope that it)
[comment]: <> (will be useful, but WITHOUT ANY WARRANTY;)
[comment]: <> (without even the implied warranty of)
[comment]: <> (MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.)
[comment]: <> (See the GNU Affero General Public License)
[comment]: <> (for more details.)

[comment]: <> (You should have received a copy of the)
[comment]: <> (GNU Affero General Public License)
[comment]: <> (with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

<div
   align="center">
  <img
     src="https://raw.githubusercontent.com/themartiancompany/ur-data/a115cf44cc5e4441a34f46a51ace090809572afd/ur.png"
     width="500"
     align="center"
  />
</div>

# Ur

Decentralized, distributed, permissionless, uncensorable, undeletable,
unstoppable, User Repository and Application Store.

### Overview

The Ur is an integral part of the OS-like software collection known
as
[Life](
  https://github.com/themartiancompany/life-ur),
and its main extension,
[DogeOS](
  https://dogeos.humaninstrumentalityproject.org),
and part of the Human
Instrumentality Project (HIP).

Formally speaking, the Ur is the set of programs and smart contracts
you find in this software repository, together with their network
deployments, whose addresses are found in the `contracts/deployments`
directory, together with the universal build recipes for the programs
published on it, which can seamlessly build on the largest array
of operating system platforms.

Many of the Ur desirable properties derive from it being a program
on permissionless cryptocurrency
[EVM-compatible](
  https://ethereum.org/en/developers/docs/evm)
blockchain networks and hosting its software build recipes on the
uncensorable, undeletable,
[Ethereum Virtual Machine File System](
 https://github.com/themartiancompany/evmfs).

As most other HIP program names, the word Ur word has many meanings,
and refer to many concepts, including:

- **U**ser **R**epository,
- **U**niversal **R**ecipe,
- the Sumerian city state,
- the adjective **your**,
- the statements **you're** and **you are**.

Many more meanings, not all of which can be easily expressed
in public in front of a young audience, are omitted for the sake
of decency. It is still opinion of Ur developers it is wise to tell
you in advance, to avoid situations like the one Linus Torvalds has
created with the Git software.

In particular the Ur deprecates the
[Aur](
  https://aur.archlinux.org),
the Arch Linux User Repository, a theoretically permissionless
user repository for the Arch Linux distribution plagued instead
by unsolvable censorship issues deriving from its inherent centralized
design which the author of the Ur has been a significant contributor
for more than a decade.

The inception of the Ur has been long and troubled and many times
the repository and the softwares at the same time it contains
and it is part of have risked to never see the light.

Before being announced to the public, the Ur has been in the works
for at least three years and conceptualized way earlier, well before
its author had learned how to handle the technologies needed to
write it.

###  How to install

The Ur can be installed in a plethora of ways.
Most of them use the Makefile provided in
the source code repository, so more or less you just have
to type:

```bash
$ make
# make \
   install
```

By default the application expects to be run from a
[FHS /usr tree](
  https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard)
but you can also run it standalone.

Ur's universal build recipe, seamlessly compatible with all
[pacman](
  https://man.archlinux.org/man/pacman.8.en)
environments on virtually all operating systems,
is available on the Ur itself; as a consequence,
the Ur is undeletable because it's entirely
stored on the
[Ethereum Virtual Machine File System](
  https://github.com/themartiancompany/evmfs).

HTTP mirrors for the reference clients source and
universal recipes are respectively made available on
[The Martian Company's Github](
  https://github.com/themartiancompany)
on
[`ur`](
  https://github.com/themartiancompany/ur)
and
[`ur-ur`](
  https://github.com/themartiancompany/ur).

The universal recipe (a cross-platform `PKGBUILD`)
can be built using
[reallymakepkg](
  https://github.com/themartiancompany/reallymakepkg)
and depending on the OS platform even using the standard
[makepkg](
  https://man.archlinux.org/man/makepkg.8.en).

Missing dependencies will be reported to user at runtime
so if you're looking for a complete list we strongly
suggest consulting the universal build recipe.

Initial builds of the Javascript reference client
are published on the
[NPM Registry](
  https://npmjs.com)
on
[`user-repository`](
  https://npmjs.com/package/user-repository).

The Martian Company's Github source code mirror
of the Javascript reference client is on
[`ur.js`](
  https://github.com/themartiancompany/ur.js).

### Usage

In this section you find a primer of the most
common operations.

#### Installing and running an application

```bash
ur \
  dogeos
```

#### Updating the list of the available packages

```bash
ur-packages \
  update
```

#### Showing the list of available packages

```bash
ur-packages \
  list
```

A manually curated published packages
list is currently kept at this
[page](
  https://github.com/orgs/themartiancompany/discussions/3)
meanwhile that a browser application
is not made available.

#### Purchasing an application

```bash
ur-purchase \
  -P \                                        # the price
    0 \                                       # 0 dollars (aaahahah)
  dogeos \                                    # the pkgbase 
  0x6E5163fC4BFc1511Dbe06bB605cc14a3e462332b  # the publisher
  0                                           # the package revision
```

#### Sign up as publisher

```bash
  ur-publishers \
    register \
    <your-ethereum-address>
```


#### Publishing an application

Content is published using the
[`pub`](
  https://github.com/themartiancompany/pub)
reference publishing program.

```bash
pub \
  -v \
  very-app-much-store-wow
```

Countless examples of how to write cross-platform,
uncensorable build recipes are available on
[The Martian Company HTTP Github Ur mirror](
  https://github.com/orgs/themartiancompany/repositories?q=-ur)


### Documentation

Ur application store documentation in HTML format
can be consulted in HTTP on
[`ur.docs.humaninstrumentalityproject.org`](
  https://ur.docs.humaninstrumentalityproject.org).

A mirror of the documentation is published on
the
[Github pages](
  https://themartiancompany.github.io/ur-docs)
of the `docs` documentation source code
submodule Github mirror from The Martian Company at
[`ur-docs`](
  https://github.com/themartiancompany/ur-docs).

The static binary repository, containing logo,
screenshot and artworks is available for browsing on
[`ur.data.humaninstrumentalityproject.org`](
  https://ur.data.humaninstrumentalityproject.org)
and it's correspondent to the
[`data`](
  https://github.com/themartiancompany/dogeos-data)
submodule in the source code repository.


#### Manuals

Manual entries for the programs making up the Ur
can be consulted using the `man` utility and are
automatically installed with the program.

```bash
man \
  ur
```

The program manuals can be browsed in HTML format on
[`ur.man.humaninstrumentalityproject.org`](
  https://ur.man.humaninstrumentalityproject.org).

A mirror is available on the
[Github Pages](
  https://themartiancompany.github.io/ur-man). 
of the `man` documentation source code
submodule Github mirror from The Martian Company at
[`ur-man`](
  https://github.com/themartiancompany/ur-man).


### License

The Ur is developed by Pellegrino Prevete and released under the
terms of the GNU Affero General Public License version 3.

- [Ur Authors](
    AUTHORS.rst)
