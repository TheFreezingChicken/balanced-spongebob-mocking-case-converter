#!/usr/bin/env groovy
// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

// Load the local class directly, without requiring a configured classpath.
def file = new File(getClass().protectionDomain.codeSource.location.toURI())
def converter = this.class.classLoader.parseClass(
    new File(file.parentFile, './MockCase.groovy')
)

// Keep stdin open until EOF so a keyboard session can convert multiple lines.
def mode = args.length ? args[0] : '-'
if (mode in ['-h', '--help']) {
    println 'Usage: mock.groovy [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]'
} else if (mode in ['-', '-i', '--stdin']) {
    System.in.eachLine('UTF-8') { line -> println converter.convert(line) }
} else {
    println converter.convert(args.drop(mode == '--' ? 1 : 0).join(' '))
}
