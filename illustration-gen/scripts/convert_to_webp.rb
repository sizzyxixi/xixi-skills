#!/usr/bin/env ruby
# convert_to_webp.rb — Convert image to WebP format using system tools
# Usage: ruby convert_to_webp.rb "/path/to/image.png"
#
# Tries (in order): cwebp → ffmpeg → sips (macOS) → ImageMagick convert
# Outputs the WebP file path to stdout on success.

require 'fileutils'

input_path = ARGV[0]

if input_path.nil? || input_path.strip.empty?
  warn "[convert_to_webp] Error: No input file specified."
  warn "Usage: ruby convert_to_webp.rb /path/to/image.png"
  exit 1
end

unless File.exist?(input_path)
  warn "[convert_to_webp] Error: File not found: #{input_path}"
  exit 1
end

# Derive output path
ext = File.extname(input_path)
output_path = input_path.sub(/#{Regexp.escape(ext)}$/, ".webp")

# If already webp, just return
if ext.downcase == ".webp"
  puts input_path
  exit 0
end

# Quality setting (0-100, higher = better quality, larger file)
QUALITY = 85

def try_convert(input, output, quality)
  # Strategy 1: cwebp (Google's official WebP encoder)
  if system("which cwebp > /dev/null 2>&1")
    STDERR.puts "[convert_to_webp] Using cwebp..."
    result = system("cwebp -q #{quality} '#{input}' -o '#{output}' 2>/dev/null")
    return true if result && File.exist?(output)
  end

  # Strategy 2: ffmpeg
  if system("which ffmpeg > /dev/null 2>&1")
    STDERR.puts "[convert_to_webp] Using ffmpeg..."
    result = system("ffmpeg -i '#{input}' -quality #{quality} '#{output}' -y 2>/dev/null")
    return true if result && File.exist?(output)
  end

  # Strategy 3: sips (macOS built-in, available on all Mac systems)
  if system("which sips > /dev/null 2>&1")
    STDERR.puts "[convert_to_webp] Using sips (macOS)..."
    result = system("sips -s format webp '#{input}' --out '#{output}' 2>/dev/null")
    return true if result && File.exist?(output)
  end

  # Strategy 4: ImageMagick convert
  if system("which convert > /dev/null 2>&1")
    STDERR.puts "[convert_to_webp] Using ImageMagick..."
    result = system("convert '#{input}' -quality #{quality} '#{output}' 2>/dev/null")
    return true if result && File.exist?(output)
  end

  false
end

STDERR.puts "[convert_to_webp] Converting: #{input_path} → #{output_path}"

if try_convert(input_path, output_path, QUALITY)
  input_size  = File.size(input_path)
  output_size = File.size(output_path)
  ratio = ((1 - output_size.to_f / input_size) * 100).round(1)

  STDERR.puts "[convert_to_webp] ✅ Done! #{(input_size / 1024.0).round(1)}KB → #{(output_size / 1024.0).round(1)}KB (#{ratio}% smaller)"
  puts output_path
else
  # Fallback: return original file if conversion fails
  STDERR.puts "[convert_to_webp] ⚠️ WebP conversion unavailable. Returning original file."
  STDERR.puts "[convert_to_webp] To enable: install cwebp (brew install webp) or ffmpeg"
  puts input_path
end
