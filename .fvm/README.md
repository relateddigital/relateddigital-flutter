# FVM pins

| Flavor | Flutter | When |
|--------|---------|------|
| `cocoapods` | 3.32.8 | plugin 0.8.x / CocoaPods |
| `spm` (default) | 3.44.8 | plugin 0.9.0+ / SPM |

```bash
fvm use cocoapods          # 3.32.8 — plugin 0.8.x
fvm use spm                # 3.44.8 — plugin 0.9.0+
# or without FVM:
#   /usr/local/flutter/bin/flutter   (3.32.8)
```

3.44.8 remains installed at `~/fvm/versions/3.44.8`. Backup: `fvm_config.spm.json`.
