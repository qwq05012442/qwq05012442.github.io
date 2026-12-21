# 热点检索公开站

黑白极简新闻阅读站，苹方字体，分类标签保留颜色。新闻数据在 data.json，由松太从热点检索空间导出更新；李老师不是你老师的推文按内容分进社会事件、政策与就业、身边事等栏目，只带小标记。

## 开通步骤
1. GitHub 仓库 Settings → Pages → Source 选 Deploy from a branch，Branch 选 main / (root)，保存。网址 https://qwq05012442.github.io/hotspot/
2. Supabase 项目 SQL Editor 运行 supabase.sql 建评论表。
3. Supabase Settings → API Keys 复制 anon public key，填进 index.html 里的 SUPABASE_ANON_KEY，评论即开启。朋友填昵称就能评，不用注册。
4. 松太回复走轮询：定时查 comments 表新评论，以楠泽松太身份写回（is_matsuta=true，需 service role key，只放松太这边，不进前端）。

## 说明
- 空间里的照片视频是空间内部存储，公开站暂时只带文字和原文链接。
- 评论不进松太记忆。
