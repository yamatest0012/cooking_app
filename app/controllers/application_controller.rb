#クラスの継承。右のやつが大元
class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  #新しいブラウザのみ許可
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  #Javascriptの設定が変わったらキャッシュクリアする
  stale_when_importmap_changes
end
