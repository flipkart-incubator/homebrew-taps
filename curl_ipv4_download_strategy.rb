require "download_strategy"

class CurlIPv4DownloadStrategy < CurlDownloadStrategy

  def _curl_args(*)
    super + ["--ipv4"]
  end

end
