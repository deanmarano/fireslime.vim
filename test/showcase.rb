# Fireslime Colorscheme Test - Ruby
# Open this file in Vim with fireslime loaded to preview Ruby syntax highlighting.
#
# Highlight groups tested:
#   Comment, Keyword, Conditional, Function, String, Number, Boolean,
#   Constant, Type, rubyAttribute, rubyInstanceVariable, rubyGlobalVariable,
#   rubyLocalVariableOrMethod, rubyKeyword, rubyClass, rubyNumber

# TODO: Check if this TODO stands out (should be inverse bold)
# FIXME: Same for FIXME
# HACK: And HACK

require "json"
require "net/http"

# ── Constants (const #c54600) ─────────────────────────────────
MAX_RETRIES = 3
DEFAULT_TIMEOUT = 30
API_VERSION = "2.1"

# ── Module and Class (rubyClass/rubyKeyword #ed6840 bold) ─────
module FireslimeTest
  # ── Class definition ──
  class ColorChecker < BaseChecker
    # ── Builtin attributes (builtin #910c08) ← Hard to read? ──
    attr_accessor :name, :palette
    attr_reader :contrast_ratio
    attr_writer :threshold

    # ── Instance variables (var #fcdb00) ──
    def initialize(name, colors = {})
      @name = name
      @palette = colors
      @contrast_ratio = 0.0
      @threshold = 4.5
    end

    # ── Function names (func #c40000) ← Readable? ──
    def calculate_contrast(fg, bg)
      # ── Local variables (var #fcdb00) ──
      luminance_fg = relative_luminance(fg)
      luminance_bg = relative_luminance(bg)

      # ── Conditionals (keyword #ed6840) ──
      if luminance_fg > luminance_bg
        ratio = (luminance_fg + 0.05) / (luminance_bg + 0.05)
      elsif luminance_fg < luminance_bg
        ratio = (luminance_bg + 0.05) / (luminance_fg + 0.05)
      else
        ratio = 1.0
      end

      # ── Numbers (const #c54600) ──
      ratio.round(2)
    end

    # ── Strings (str #bc9210) ──
    def report
      message = "Colorscheme: #{@name}"
      status = if @contrast_ratio >= 7.0
                 "AAA - Excellent"
               elsif @contrast_ratio >= 4.5
                 "AA - Good"
               elsif @contrast_ratio >= 3.0
                 "AA Large - Minimum for large text"
               else
                 "FAIL - Poor contrast"
               end

      puts "#{message} - #{status}"
    end

    # ── Boolean (const #c54600) ──
    def accessible?
      @contrast_ratio >= @threshold ? true : false
    end

    # ── Case/When ──
    def severity(ratio)
      case ratio
      when 0.0..3.0   then :critical
      when 3.0..4.5   then :warning
      when 4.5..7.0   then :acceptable
      when 7.0..21.0  then :excellent
      end
    end

    # ── Symbols, Arrays, Hashes ──
    def problematic_groups
      {
        builtin:  { fg: "#910c08", bg: "#350e01", note: "Very low contrast" },
        func:     { fg: "#c40000", bg: "#350e01", note: "Low contrast" },
        comment:  { fg: "#595859", bg: "#350e01", note: "Borderline" },
        folded:   { fg: "#4e440a", bg: "#350e01", note: "Very low contrast" },
      }
    end

    private

    def relative_luminance(hex)
      r, g, b = hex.scan(/../).map { |c| c.to_i(16) / 255.0 }
      [0.2126 * r, 0.7152 * g, 0.0722 * b].sum
    end
  end
end

# ── Global variables (var #fcdb00 italic) ──
$fireslime_version = "1.0.0"
$debug_mode = true
$LOAD_PATH << File.dirname(__FILE__)

# ── Using the class ──
checker = FireslimeTest::ColorChecker.new("fireslime", {
  bg: "#350e01",
  fg: "#ccbb59",
})

# ── Iteration & Blocks ──
["builtin", "func", "comment", "folded"].each do |group|
  puts "Checking #{group}..."
end

# ── Range and Numbers ──
(1..100).select { |n| n % 7 == 0 }.each { |n| puts n }

# ── Exception handling ──
begin
  checker.calculate_contrast("#910c08", "#350e01")
rescue StandardError => e
  warn "Error: #{e.message}"
ensure
  puts "Done."
end
