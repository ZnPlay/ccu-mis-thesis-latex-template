# 浮水印來源

使用 CCU.jpg 作為論文浮水印。
原檔為 255 × 233 像素的 JPEG，保留原始淡藍色與白色背景，沒有透明通道；
直接複製使用，未重新編碼、去背、生成或重繪校徽。

`thesis-config.tex` 的 `ThesisWatermarkFile` 指向 `assets/CCU.jpg`。
模板把校徽等比例置中，`ThesisWatermarkWidth` 預設為 155 mm，接近範例的 154.94 mm。
排版時 TikZ 只將校徽的不透明度設為 `ThesisWatermarkOpacity`，預設值 0.41。
調低此值可使校徽更淡，正文與圖表不受影響，原始 JPEG 也保持不變。

`format.pdf` 第 3 頁要求刷淡圖片，未指定尺寸或不透明度。
論文從誌謝、提案從目錄起至附錄使用校徽。封面、審定書及封底均不加浮水印。

這個來源說明不授予校徽其他用途或再散布的額外權利。保留 format.pdf 供核對。
