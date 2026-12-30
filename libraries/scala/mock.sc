//> using file ./MockCase.scala
// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

// Route only the first option. All remaining arguments form one input string.
args.toList match {
  case ("-h" | "--help") :: _ => println("Usage: mock.sc [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]")
  case Nil | ("-" | "-i" | "--stdin") :: _ =>
    // Process long pipes incrementally and preserve blank input lines.
    scala.io.Source.stdin.getLines().foreach(line => println(MockCase.convert(line)))
  case "--" :: words => println(MockCase.convert(words.mkString(" ")))
  case words => println(MockCase.convert(words.mkString(" ")))
}
