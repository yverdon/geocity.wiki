#!/usr/bin/env ruby
File.write('Home.md', Dir['*.md'].reject { |f| f == "Home.md" }.map { |f|
  "- [#{f.gsub('.md', '').gsub(/-+/, ' ')}](#{f.gsub('.md', '')})"
}.join("\n"))