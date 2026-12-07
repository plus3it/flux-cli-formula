# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}

include:
{%- if grains.kernel == "Linux" %}
  - flux-cli.package.lin_install
{%- elif grains.kernel == "Windows" %}
  - flux-cli.package.win_install
{%- endif %}

Avoid being a null-router (package/install) - Flux CLI:
  test.nop: []
