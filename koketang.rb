# typed: false
# frozen_string_literal: true

class Koketang < Formula
  desc "TUI for running and tracking Claude Code sessions in tmux"
  homepage "https://github.com/cowboy-bebug/koketang"
  # Private repo, so clone over the SSH alias that carries the personal key.
  url "git@personal.github.com:cowboy-bebug/koketang.git",
      using:    :git,
      revision: "f0c1fd8f0092bd4bdc9edffae01e31729bae662c"
  version "0.1.0"
  head "git@personal.github.com:cowboy-bebug/koketang.git",
       using:  :git,
       branch: "main"

  depends_on "rust" => :build
  depends_on "tmux"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_predicate bin/"koketang", :executable?
  end
end
