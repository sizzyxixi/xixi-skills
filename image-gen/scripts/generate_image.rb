#!/usr/bin/env ruby
# Universal image generation via OpenRouter
# Usage: ruby generate_image.rb "prompt" [filename] [model] [aspect_ratio] [image_size]
#
# aspect_ratio: 1:1(default) 2:3 3:2 3:4 4:3 4:5 5:4 9:16 16:9 21:9
# image_size:   1K(default) 2K 4K

require 'net/http'
require 'uri'
require 'json'
require 'base64'
require 'fileutils'
require 'time'

# --- Config ---
DEFAULT_MODEL = "google/gemini-2.5-flash-image"
API_ENDPOINT  = "https://openrouter.ai/api/v1/chat/completions"
OUTPUT_DIR    = File.expand_path("~/Desktop/openclacky-workspace")

# Models that output ONLY images (no text) — use modalities: ["image"]
IMAGE_ONLY_MODELS = [
  "black-forest-labs/flux",
  "sourceful/",
].freeze

# --- Args ---
prompt       = ARGV[0]
filename     = ARGV[1]
model        = ARGV[2] || DEFAULT_MODEL
aspect_ratio = ARGV[3]  # e.g. "16:9", "9:16", "1:1"
image_size   = ARGV[4]  # e.g. "1K", "2K", "4K"

if prompt.nil? || prompt.strip.empty?
  warn "[image-gen] Error: Please provide a prompt as the first argument."
  warn "Usage: ruby generate_image.rb \"prompt\" [filename] [model] [aspect_ratio] [image_size]"
  exit 1
end

# --- API Key ---
api_key = ENV["OPENROUTER_API_KEY"]
if api_key.nil? || api_key.strip.empty?
  warn "[image-gen] Error: OPENROUTER_API_KEY environment variable is not set."
  exit 1
end

STDERR.puts "[image-gen] Model: #{model}"
STDERR.puts "[image-gen] Prompt: #{prompt}"
STDERR.puts "[image-gen] Aspect ratio: #{aspect_ratio || 'default(1:1)'}"
STDERR.puts "[image-gen] Image size: #{image_size || 'default(1K)'}"

# --- Determine modalities based on model type ---
image_only = IMAGE_ONLY_MODELS.any? { |prefix| model.start_with?(prefix) }
modalities = image_only ? ["image"] : ["image", "text"]

# --- Build Request ---
uri = URI.parse(API_ENDPOINT)
http = Net::HTTP.new(uri.host, uri.port)
http.use_ssl = true
http.read_timeout = 120
http.open_timeout = 30

request = Net::HTTP::Post.new(uri.path)
request["Authorization"] = "Bearer #{api_key}"
request["Content-Type"]  = "application/json"
request["HTTP-Referer"]  = "https://clacky.ai"
request["X-Title"]       = "Clacky Image Gen"

body = {
  model: model,
  modalities: modalities,
  messages: [
    {
      role: "user",
      content: [{ type: "text", text: prompt }]
    }
  ]
}

# Add image_config if aspect_ratio or image_size specified
image_config = {}
image_config[:aspect_ratio] = aspect_ratio if aspect_ratio && !aspect_ratio.strip.empty?
image_config[:image_size]   = image_size   if image_size   && !image_size.strip.empty?
body[:image_config] = image_config unless image_config.empty?

request.body = body.to_json

# --- Call API ---
begin
  response = http.request(request)
rescue => e
  warn "[image-gen] Network error: #{e.message}"
  exit 1
end

unless response.code == "200"
  warn "[image-gen] API Error #{response.code}: #{response.body}"
  exit 1
end

# --- Parse Response ---
begin
  data = JSON.parse(response.body)
rescue JSON::ParserError => e
  warn "[image-gen] Failed to parse response JSON: #{e.message}"
  exit 1
end

choices = data.dig("choices") || []
if choices.empty?
  warn "[image-gen] No choices in response. Full response: #{response.body[0..500]}"
  exit 1
end

image_data = nil
image_mime = "image/png"
text_content = nil

content = choices[0].dig("message", "content")

if content.is_a?(Array)
  content.each do |part|
    case part["type"]
    when "image_url"
      url = part.dig("image_url", "url") || ""
      if url =~ /^data:(image\/\w+);base64,(.+)$/m
        image_mime = $1
        image_data = Base64.decode64($2)
      else
        warn "[image-gen] Got external image URL: #{url}"
        puts url
        exit 0
      end
    when "text"
      text_content = part["text"]
    end
  end
elsif content.is_a?(String)
  text_content = content
end

# Fallback: check message.images array (OpenRouter SDK format)
if image_data.nil?
  images = choices[0].dig("message", "images") || []
  images.each do |img|
    url = img.dig("image_url", "url") || ""
    if url =~ /^data:(image\/\w+);base64,(.+)$/m
      image_mime = $1
      image_data = Base64.decode64($2)
      break
    end
  end
end

if image_data.nil?
  warn "[image-gen] No image found in response."
  warn "[image-gen] Text response: #{text_content}" if text_content
  warn "[image-gen] Raw response snippet: #{response.body[0..800]}"
  exit 1
end

# --- Save Image ---
FileUtils.mkdir_p(OUTPUT_DIR)

ext = image_mime.split("/").last || "png"
ext = "jpg" if ext == "jpeg"

ts = Time.now.strftime("%Y%m%d_%H%M%S")
base_name = filename ? filename.gsub(/[^a-zA-Z0-9_\-\u4e00-\u9fff]/, "_") : "image_#{ts}"
out_path = File.join(OUTPUT_DIR, "#{base_name}.#{ext}")

counter = 1
while File.exist?(out_path)
  out_path = File.join(OUTPUT_DIR, "#{base_name}_#{counter}.#{ext}")
  counter += 1
end

File.binwrite(out_path, image_data)

STDERR.puts "[image-gen] ✅ Image saved to: #{out_path}"
puts out_path
