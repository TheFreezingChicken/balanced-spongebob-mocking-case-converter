# Balanced Mock Case for Java

Keep [`MockCase.java`](MockCase.java) beside `Demo.java` in the default package. Compile both
with `javac MockCase.java Demo.java` and run `java Demo`.

```java
public class Demo {
    public static void main(String[] args) {
        System.out.println(MockCase.convert("Are you sure?"));
    }
}
```

For a named package, add the same package declaration to both files. The converter uses Unicode
code points and locale-independent case mappings.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
