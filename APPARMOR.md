AppArmor (notes)

This repo includes notes on applying AppArmor profiles for the container runtime. For example, on Ubuntu you can load a profile and then run the container with `--security-opt apparmor=your-profile`.

Create a restrictive profile for the app binary and deny access to sensitive host paths. Test thoroughly in staging before production.
