# Changelog

All notable changes to this project will be documented in this file.

## Release 3.0.0 [2026-12-17]

- Support Debian 13, drop EOL distributions
- Add support for Puppet 9 and OpenVox 9: require `puppet >= 8.0 < 10.0.0` or `openvox >= 8.19.0 < 10.0.0`
- Switch test tooling from `puppetlabs_spec_helper` to `voxpupuli-test`. Unit tests run against the OpenVox 8 and 9 gems (select with `OPENVOX_GEM_VERSION`), acceptance tests against the `openvox8` and `openvox9` collections.
- Allow `puppetlabs/stdlib` 10.x
- Allow `puppet/systemd` 9.x, 10.x and 11.x
- Allow `puppet/archive` 8.x and 9.x
- Fix `creates` on the zot/zli/zb archives: it pointed at the symlink, so a version bump never downloaded the new binary and the service failed for one run

## Release 2.2.0 [2025-04-15]

- Allow `puppet/systemd` 8.x

## Release 2.1.0 [2024-06-25]

- Support `puppet/systemd` 7.x
- Drop Debian 10

## Release 2.0.0 [2024-06-25]

- Use `stdlib::to_json_pretty` (require `puppetlabs::stdlib` >= `9.0.0`)
- Fix min dependency `puppet/archive` >= `7.0.0`

## Release 1.2.0 [2024-01-15]

 Upgrade to zot registry 2.0.0 by default

## Release 1.1.0 [2023-12-12]

  Optional user management

## Release 1.0.0 [2023-12-10]

**Features**

  Inital (feature complete) release.

  Module manages `zot` registry service and serializes configuration from yaml to JSON that is supplied to the service.

