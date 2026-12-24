# skills-sync

在换电脑时一键恢复常用 Claude Code skills。仓库只存**安装脚本 + 清单**，skill 本体从各公开上游仓库实时拉取，不存副本。

## 包含的 skill 与来源

| Skill | 上游仓库 |
|---|---|
| huashu-design | https://github.com/alchaincyf/huashu-design |
| beautiful-article | https://github.com/ConardLi/garden-skills |
| figure-studio | https://github.com/ConardLi/garden-skills |
| gpt-image-2 | https://github.com/ConardLi/garden-skills |
| kb-retriever | https://github.com/ConardLi/garden-skills |
| motion-showreel | https://github.com/ConardLi/garden-skills |
| sound-studio | https://github.com/ConardLi/garden-skills |
| web-design-engineer | https://github.com/ConardLi/garden-skills |
| web-video-presentation | https://github.com/ConardLi/garden-skills |
| frontend-design | https://github.com/anthropics/skills |

## 新电脑安装（Windows）

需要先装好 git。克隆本仓库后执行：

```powershell
git clone https://github.com/kuanaha1228-gif/skills-sync.git
cd skills-sync
powershell -ExecutionPolicy Bypass -File install.ps1
```

脚本会把上述 skill 装到 `%USERPROFILE%\.claude\skills\`，已存在的会跳过、不覆盖。装完重启 Claude Code 生效。

若 skills 目录不在默认位置，可指定：

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -SkillsDir "D:\your\.claude\skills"
```

## 说明

- 拉到的都是上游最新版，而非快照。
- 脚本会清理安装目录里嵌套的 `.git` 和 `__pycache__`。
- 手动更新某个 skill：删掉 `.claude\skills\<名字>` 后重跑脚本即可。
