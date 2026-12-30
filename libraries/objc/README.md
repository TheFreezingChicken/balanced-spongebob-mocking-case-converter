# Balanced Mock Case for Objective-C

Add [`MockCase.h`](MockCase.h) to a target linked with Foundation. Import the header in an
Objective-C implementation file.

```objective-c
#import "MockCase.h"

int main(void) {
    @autoreleasepool {
        NSLog(@"%@", MockCase(@"Are you sure?"));
    }
    return 0;
}
```

The inline function accepts an NSString and processes composed character sequences.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
