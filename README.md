# Rust WLED API types library

This is a library that contains WLED API types for Rust.

## State

Please help test this crate. I am running WLED 0.15, so this is what this is compatible with.

## Plan

The plan is to make this crate as easy usable as possible, but not implementing any networking code.
Users should bring their own [reqwest](https://docs.rs/reqwest) or whatever they want to work with.

TODOS:

- [ ] `insta` based JSON payload format snapshot tests
- [ ] Making things `pub` that are not `pub` yet
- [ ] Exposing convenience functionality
- [ ] What would you like to have?

## Contributing

Yes please!

In [patches](https://git-send-email.io) or via PRs on
[codeberg](https://codeberg.org/matthiasbeyer/wled-api-types) or
[github](https://github.com/matthiasbeyer/wled-api-types).

You agree to the
[Developer Certificate of Origin](https://developercertificate.org/) and thus
the license of the project.

## License

This library is based on code from
https://github.com/paul-fornage/wled-json-api-library which is MIT licensed. I
assume (IANAL of course) that I can redistribute my code based on that as
MPL-2.0. Thus, this library is MPL-2.0 licensed.

MPL-2.0

(c) 2025 Matthias Beyer
