#!/usr/bin/env dart
// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:convert';
import 'dart:io';
import './mock_case.dart';

/// Convert one argument string or decode incoming UTF-8 records until EOF.
Future<void> main(List<String> args) async {
  final mode = args.isEmpty ? '-' : args.first;
  if (mode == '-h' || mode == '--help') {
    print('Usage: mock.dart [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]');
  } else if (const ['-', '-i', '--stdin'].contains(mode)) {
    // Split only after decoding so a multibyte character can span read buffers.
    await for (final line in stdin.transform(utf8.decoder).transform(const LineSplitter())) {
      print(mockCase(line));
    }
  } else {
    print(mockCase(args.skip(mode == '--' ? 1 : 0).join(' ')));
  }
}
