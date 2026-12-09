#!/usr/bin/env ruby
require "json"
require "net/http"
require "uri"
uri = URI.parse("https://aivideochat.im/zh-tw/ai-video-call-free")
t0 = Process.clock_gettime(Process::CLOCK_MONOTONIC)
res = Net::HTTP.get_response(uri)
ms = ((Process.clock_gettime(Process::CLOCK_MONOTONIC) - t0) * 1000).round(1)
puts JSON.generate({ url: uri.to_s, status: res.code.to_i, latency_ms: ms })
