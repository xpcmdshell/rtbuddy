# RTBuddy Local Denial of Service

A garbage local DoS bug in Apple's RTBuddy IOKit driver. Leaving this up as a reference.

## Vulnerability

**Type:** Null Pointer Dereference
**Component:** RTBuddyV2 IOKit Driver (`com.apple.AGXFirmwareKextRTBuddy64`)
**Impact:** Kernel panic (local DoS)
**Access:** Unprivileged userland process

The driver's `this` object pointer is null when a scalar method is called via IOKit, causing a null pointer dereference at offset 0x268 when the method attempts to access object state.

## Tested On

- macOS Monterey 21.2.0
- Apple M1 Pro (T6000)
- Driver version: v187.59

## Build

```bash
make
```

## Usage

```bash
./rtprobe
```

## Files

| File | Description |
|------|-------------|
| `rtp.c` | PoC source targeting RTBuddyV2 |
| `crashlog` | Captured kernel panic log |
| `Makefile` | Build configuration |

## License

MIT License - See [LICENSE](LICENSE)
