# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- set sls_package_install = tplroot ~ '.package.install' %}

include:
  - {{ sls_package_install }}
{%- if grains.kernel == "Linux" %}
  - flux-cli.config.lin_file
{%- elif grains.kernel == "Windows" %}
  - flux-cli.config.win_file
{%- endif %}

Avoid being a null-router (config/file) - Flux CLI:
  test.nop: []
