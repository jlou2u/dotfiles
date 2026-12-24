# iMac

Awaiting physical access and inspection. Do not apply the laptop configuration
here: the iMac's CPU architecture, installed generations, package sources,
configuration links, and local overrides have not been checked.

Once available, capture that inventory first, then add `home.nix` and
`darwin.nix` importing the appropriate shared modules. Add its own pinned
inputs if it currently runs different versions. Export an iMac build target
only after reviewing and validating it.
