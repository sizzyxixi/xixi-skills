#!/usr/bin/env ruby
# Midjourney API 调用模板（Fallback 用）
# 填写你的 API Key 后直接运行
# 使用 Midjourney 非官方 API（useapi.net 或 similar services）
#
# Usage: ruby midjourney_api_template.rb "your prompt" "16:9"

require 'net/http'
require 'json'
require 'uri'

# ============================================================
# 填写你的 API Key（从 useapi.net 获取）
MIDJOURNEY_API_KEY = "YOUR_API_KEY_HERE"
MIDJOURNEY_API_URL = "https://api.useapi.net/v1/jobs/imagine"

# Discord 信息（useapi.net 需要）
DISCORD_TOKEN = "YOUR_DISCORD_TOKEN_HERE"
DISCORD_CHANNEL_ID = "YOUR_CHANNEL_ID_HERE"
# ============================================================

prompt_text = ARGV[0]
aspect_ratio = ARGV[1] || "1:1"

if prompt_text.nil? || prompt_text.strip.empty?
  puts "Usage: ruby midjourney_api_template.rb \"your prompt\" \"16:9\""
  exit 1
end

if MIDJOURNEY_API_KEY == "YOUR_API_KEY_HERE"
  puts "⚠️  请先填写 MIDJOURNEY_API_KEY"
  puts "获取方式：https://useapi.net → 注册账号 → 获取 API Key"
  puts ""
  puts "📋 直接在 Midjourney Discord 使用以下命令："
  puts ""
  puts "/imagine prompt: #{prompt_text} --ar #{aspect_ratio} --style raw --q 2"
  exit 0
end

uri = URI.parse(MIDJOURNEY_API_URL)
http = Net::HTTP.new(uri.host, uri.port)
http.use_ssl = true

request = Net::HTTP::Post.new(uri.path)
request["Authorization"] = "Bearer #{MIDJOURNEY_API_KEY}"
request["Content-Type"] = "application/json"

full_prompt = "#{prompt_text} --ar #{aspect_ratio} --style raw --q 2"

body = {
  prompt: full_prompt,
  discord: DISCORD_TOKEN,
  channel: DISCORD_CHANNEL_ID
}

request.body = body.to_json

puts "🎨 正在提交 Midjourney 任务..."
puts "Prompt: #{full_prompt}"

begin
  response = http.request(request)
  data = JSON.parse(response.body)
  
  if response.code == "200"
    puts "✅ 任务已提交！Job ID: #{data['jobid']}"
    puts "图片生成需要约 1-2 分钟，请查看 Discord 频道"
  else
    puts "❌ 错误 #{response.code}: #{data}"
  end
rescue => e
  puts "❌ 网络错误: #{e.message}"
end
