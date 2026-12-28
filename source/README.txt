源码仓库备份 / Repo backup of source archives
==============================================
本文件夹是上面 README 里 R2 直链的仓库备份,防链接失效。R2 那边打不开就从这里取。
This folder is the repo-side backup of the R2 direct links above, in case a link ever dies.

完整内核源码树拆成三个分卷(单文件超 GitHub 100MB 限制)。拼回方法:
The full kernel source tree is split into three parts (single files over 100MB are rejected by GitHub). To reassemble:

  Linux:  cat kernel-source-full-tree.tar.gz0*.part > kernel-source-full-tree.tar.gz
  Windows: copy /b kernel-source-full-tree.tar.gz00.part+kernel-source-full-tree.tar.gz01.part+kernel-source-full-tree.tar.gz02.part kernel-source-full-tree.tar.gz

下载提示:Gitee 上这些大文件需要登录才能下载,GitHub 可直接下载。
Note: Gitee requires login to download these large files; GitHub allows direct download.

拼回后 SHA-256 应为 / reassembled SHA-256 should be:
  85dc609a256ed41f2e2d3af1acdb30e11b1bf9544bbf89ab410c23ed734cd99d

各件校验值 / checksums:
  kernel-source-full-tree.tar.gz (拼回后)  85dc609a256ed41f2e2d3af1acdb30e11b1bf9544bbf89ab410c23ed734cd99d
  ksun-v3.2.0-source.tar.gz                020ff94adff79810d7dcec3958716f737eff0fb357e0ae2b3dc549f18d83d146
  susfs4ksu-source.tar.gz                  95a9cac24a9d1198bf7dc96898330b982c47784e7c55815a0fbcf0bacdc09553
