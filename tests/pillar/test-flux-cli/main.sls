flux-cli:
  lookup:
    {%- if grains.os_family == "RedHat" %}
    pkg:
      name: flux-cli
      download_uri: ''
      download_sig: ''
    {%- endif %}
