# gonokie/tap

Homebrew formulae for [budwood](https://github.com/gonokie/budwood), which
runs Android's userspace on Apple silicon Macs without a Linux kernel.

```
brew install gonokie/tap/budwood
```

The formula builds budwood from source and signs it on your Mac with the
`com.apple.security.hypervisor` entitlement, which Hypervisor.framework
requires. It needs an Apple silicon Mac.

To build the latest `main` instead of the latest release:

```
brew install --HEAD gonokie/tap/budwood
```

Report problems with budwood itself in its
[issues](https://github.com/gonokie/budwood/issues).
