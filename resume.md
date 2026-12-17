---
pagetitle: 刘松 - Resume
author: 刘松
lang: zh-CN
---

# 简历

- **刘松** / 男 / 1989
- 工作经验：*15 年以上*
- 职业方向：*技术专家 / 架构师 / 技术驱动型研发负责人（Hands-on Technical Leader）*
- 求职范围：中国北京

---

## 联系方式

+ Email: <song940@gmail.com>
+ Mobile: [(+86)185-1010-0102](tel:+8618510100102)

---

## 简短介绍

拥有 15 年以上软件研发和技术管理经验，曾任字节跳动火山引擎 IaaS 前端研发负责人，负责跨城市、60+ 人的研发团队；此前在蚂蚁集团、美团等企业从事复杂业务系统架构、研发和团队建设。2023 年起创办松创智汇，开展软件基础平台、网络基础设施、AI Agent 及开发者工具相关研发。

技术实践覆盖前后端、云计算、网络协议、系统软件、移动应用和嵌入式软硬件。重视从技术原理出发理解系统，并将复杂能力抽象为简单、可靠、易用的产品；既有业务架构与团队协作经验，也长期保持亲手研发和开源实践。

*本简历正在按访谈内容逐步更新；完整技术过程与待核实信息见 [访谈素材记录](docs/interview-notes.md)。* <!-- roles: all -->

---

## 工作经历

### 松创智汇

*(约 2023/09 ~ 至今)* 创始人 / 技术负责人

从零建设公司的技术基础设施，围绕网络、基础平台、AI Agent 和开发者工具开展研发，并参与企业内部系统相关技术合作。当前阶段以技术建设、产品探索和既有项目完善为主。

1. 主导构建基础平台与业务支撑能力，涵盖账号与用户体系、支付与商城接入、员工系统、文件与存储服务、聊天与协作系统，为后续产品和项目提供可复用的基础设施。
2. 建设 AI 模型 / Agent 网关及配套客户端，支持通过统一入口访问模型、开展对话和相关应用探索。
3. 持续开发网络、服务器管理、文件索引和媒体增强等工具，重点实践跨领域系统设计、协议实现和产品化。
4. 研发 iOS / Android 等移动端应用，包括 MQTT 开发者工具、通用题库练习应用、NFC 读写工具及 VPN 客户端；具体项目的公开发布状态和技术细节见下文。

### Bytedance 字节跳动 <!-- roles: frontend, backend, lead, platform -->

*(2021/08 ~ 2023/09)* 火山引擎 IaaS 前端研发负责人

负责火山引擎 IaaS 云计算的前端研发团队的团队管理和架构设计工作，团队规模 60+ 人左右，分为计算、网络、存储、私有化 等小组，分布在北京、上海和成都。

1. 在团队管理方面，我需要根据业务情况梳理团队人员梯队结构，评估人员缺口针对性招聘面试，与团队成员沟通并设定绩效目标、成长规划、沟通绩效和奖金情况。 <!-- roles: lead -->
2. 与业务侧沟通对齐目标，制定团队发力方向，设定业务目标， <!-- roles: lead -->
3. 根据目标与团队核心成员沟通，设计技术架构和方案，搭建项目，在质量、性能、体验等方面针对性优化。 <!-- roles: frontend, lead -->
4. **研发效率与发布架构：** 主导将传统 Node.js BFF 改造为类 FaaS 内部函数平台 **Cloudfun Server**。平台封装为可独立安装、启动的 npm 包，提供本地函数网关和管理控制台；函数预编译后存储在数据库中，通过请求 Header 选择业务版本，支持多版本共存、快速切换和回滚。 <!-- roles: backend, platform -->
5. **渐进式迁移与治理：** 通过新旧系统并行、逐步迁移及部分接口的机械性转换，将负责业务原有 BFF 接口最终迁移完毕；整合监控、指标告警与自动回滚。原先跨地域分批发布、需人工值守数小时的过程，优化为**秒级发布生效**。平台具备跨业务复用的设计，但截至离职时主要服务于所在团队，其他团队的实际推广规模未确认。 <!-- roles: backend, lead, platform -->
6. **质量保障：** 推动前端自动化回归测试，建设基于内部用户操作录制与回放的测试平台。由研发自测和 QA 关键链路测试积累初始用例，后续持续收集内部操作，降低重复手工编写用例的成本，逐步扩充测试场景覆盖。 <!-- roles: frontend, lead, platform -->
7. **云控制台体验：** 与产品、设计协作，对标主流云平台，将控制台 UI 迁移并统一到 Arco Design，针对跨地域时间选择、实例规格、磁盘容量和网络带宽等云业务控件进行设计优化与组件封装，统一视觉和交互规范。 <!-- roles: frontend -->

### 阿里巴巴 / 蚂蚁集团 <!-- roles: frontend, backend, lead, platform, product -->

*(2019/03 ~ 2021/05)* 综合金融前端负责人 / 资深技术专家

负责网商银行综合金融产品线的前端业务对接、技术架构及研发团队建设，覆盖存款、理财、贷款、票据等方向。面对多产品需求零散、迭代节奏不一和技术架构、工具链碎片化，从加入之初便以跨业务统一、分层抽象和可复用能力建设为工作重点。

1. **产品线研发治理：** 推动跨产品统一需求收口、建设需求池并跟踪研发状态，统筹多业务需求交付；重点保障西进项目、网商开户优化、余利宝性能优化等业务专项。 <!-- roles: lead, product -->
2. **金融前端技术体系：** 梳理共性并推进分层复用，建设/沉淀 `mybank-utils`、`mybank-bankinfo`、`mybank-components`、`yulibao-components`、`mybank-hooks`、`flyover-hooks`、`mybank-toolkit` 等通用能力，支持综合金融多个产品的研发实践。 <!-- roles: frontend, platform -->
3. **[Flyover](https://github.com/lsongdev/flyover) 统一 JSBridge：** **独立提出、设计并实现**跨支付宝、网商银行、淘宝等客户端的 Bridge 适配框架，统一环境识别、不同 Native Bridge 协议及业务接口，减少业务代码直接调用底层协议的耦合；首先在余利宝业务应用。 <!-- roles: frontend, platform -->
4. **重点金融产品：** 担任余利宝技术主 Owner，负责相关研发流程设计与技术推进；参与网商有数产品需求、系统架构和营销方案设计，并涉及企业网银、小账本等多项业务。具体性能成果和项目覆盖范围留待历史文档核实。 <!-- roles: lead, product -->
5. **团队技术成长与工程效率：** 指导工程师用规则列表及权重过滤机制替代复杂限额条件判断，改善维护性。 <!-- roles: lead -->
6. **跨端测试工具：** 围绕多客户端 App 内页面验证建设模拟器管理工具，推进跨端测试效率相关实践。 <!-- roles: frontend, platform -->
7. **前瞻性技术研究：** 针对高度原子化的金融服务接口，探索通过函数化网关提供接口聚合、缓存、RPC 与隔离执行等能力的架构思路；在蚂蚁时期属于技术设想，**不等同于已上线的 FaaS 平台**。 <!-- roles: backend, platform -->
8. **设计稿转代码探索：** 独立完成过 Sketch 设计稿转代码的效率工具探索，但未在多业务推广。 <!-- roles: frontend, platform -->

*本段访谈仍在补充，项目细节、技术指标、设计稿转代码工具以及函数化网关设想的原始资料待核实；详见 [访谈记录](docs/interview-notes.md)。* <!-- roles: all -->

### 美团网 <!-- roles: frontend, backend, lead, platform, product -->

Meituan.com is a Chinese group buying website for locally found consumer products and retail services. The company is headquartered in Beijing and was founded in 2010 by Xing Wang. <!-- roles: all -->

在美团这四年间，主要有两个阶段，一个契机是正值美团电影在向猫眼电影转变，我以全栈架构工程师的优势参与了整个产品快速迭代的过程，对整个产品技术脉络比较了解。也有幸与产品共同成长，发挥了我的价值。

针对运营反馈的电影票价被自动化采集和竞争性跟价问题，我独立提出并实现了首版自定义字体编码映射反采集方案。针对固定映射被逆向的情况，我提出动态字体更新思路，并与当时的技术负责人共同完善方案；定时刷新与缓存主要由对方实现，我参与 Review 和改进。运营后续未持续反馈同类问题；专利与公开技术文章的具体信息尚待核实。 <!-- roles: all -->

第二个阶段主要是在沉淀技术方案，将之前在业务中的经验抽象、复用，填补了集团内的 Node.js 生态的很多空白，使得我们可以在更多场景中落地，产生规模效应，提高整体生产率。 <!-- roles: backend, lead, platform -->

*(2017/05 ~ 2019/03)* Team Leader / Senior Software Engineer

1. **美团主站重构：** 与业务负责人协同，负责 PC / 移动 Web 主站技术选型和服务端架构重构；结合猫眼 Canary 的实践经验演进 Kanary，围绕服务端渲染、缓存策略、高并发性能及 Node.js 稳定性建设通用能力，通过严格性能验收并上线。 <!-- roles: frontend, backend, platform -->
2. **技术平台 Turbo 2.0：** 接手美团既有的 Koa/Turbo 框架，主导架构重构与模块化扩展，提供可按需组合的服务端/全栈开发能力；以一行启动、约定式 Controller、路由 DSL、配套 CLI、文档和技术宣讲降低接入门槛，协助其他业务团队迁移与落地。 <!-- roles: backend, platform -->
3. **Node.js 运行时诊断：** 针对内存持续增长和进程崩溃，利用 Heap Snapshot 排查运行时版本问题与业务内存引用，将阈值触发的内存分析、快照上报及手动诊断能力沉淀为框架插件。 <!-- roles: backend, platform -->
4. **商场小程序批量生成平台：** 负责商场业务前端技术方案，带领约 4–5 人的小团队设计并建设面向不同商场品牌的微信小程序平台，将模板/模块组合、打包、上传、二维码预览及发布等流程工程化，支持批量生成独立品牌小程序。 <!-- roles: frontend, lead, platform, product -->
5. **小程序动态化与跨业务复用：** 探索类 JS VM、模板 VM 与 JSON 页面树驱动的动态渲染方案，在静态模块组合之外支持运营活动的配置化更新；相关动态化技术被美团主微信小程序采用，以应对多业务入口、包体积及动态运营场景。后来将相关构建与分析能力提取为开源项目 **[VXAPP](https://github.com/lsongdev/vxapp)**。 <!-- roles: frontend, platform, product -->
6. **原生 App 小程序框架探索：** 后期参与美团 iOS/Android App 内自研小程序框架的技术探索，在团队既定的 Flutter/Skia 技术方向下，负责 DOM/CSS 到 Flutter 组件树的渲染适配相关工作；不负责整体架构选型或底层渲染引擎。项目最终落地状态待确认。 <!-- roles: frontend, platform -->
7. 结合业务规划协调团队资源与任务分工，开展工程师培养和技术指导。 <!-- roles: lead -->

*(2015/05 ~ 2017)* FullStack Software Engineer

1. 从美团主站移动 Web 研发团队抽调参与美团电影早期孵化（后独立为猫眼电影），作为核心全栈工程师承担前端、业务后端和 Node.js 服务端架构设计与实现；为搜索引擎收录及性能要求设计服务端渲染方案，并持续演进内部 **Canary** 框架 <!-- roles: frontend, backend, platform, product -->
2. **票价反采集：** 独立提出并上线自定义字体编码映射方案；在静态规则被逆向后提出动态更新策略，与技术负责人共同迭代（对方主导自动刷新/缓存的实现，本人参与评审和优化），提高自动化采价的维护成本。 <!-- roles: frontend, backend -->
3. 负责猫眼电影管理后台的管理和建设工作 <!-- roles: frontend -->
4. 猫眼电影影院管理系统前端负责人，参与了核心设计和架构工作 <!-- roles: frontend, platform -->
5. 带领团队做原有项目的迁移工作，制定迁移计划，技术方案，项目排期，指导团队成员完成相关工作 <!-- roles: lead, platform -->
6. 保障猫眼电影前端组各业务方向的需求评审，排期，和开发工作的有序进行。 <!-- roles: lead -->
7. 在推动业务快速前进的同时，不断思考总结积累业务发展中的经验，完善团队的基础建设 <!-- roles: lead, platform -->

### 光合新知(北京)科技有限公司 <!-- roles: frontend, backend, lead, platform -->

*(2014/07 ~ 2015/03)* FullStack Software Engineer

K12 教育创业赛道，主要负责洋葱数学产品研发

1. 负责光合新知教师后台研发工作，交互式教学视频播放器核心研发
2. 研发洋葱数学数据可视化平台，数据分析与可视化
3. 负责团队的项目框架开发、组件抽象、促进前端工程化建设

### 北京盈润天成科技有限公司 <!-- roles: all -->

*(2012/10 ~ 2014/06)* FullStack Software Engineer

1. 负责上海市海关单证信息电子化系统的开发工作
2. 负责企业人事管理系统开发工作
3. 负责团队的工程化体系建设等相关工作

### 金山软件（北京） <!-- roles: frontend, backend, lead, platform -->

Kingsoft was founded in 1988 by the JinShan company located in Hong Kong. 
Kingsoft researched and developed word processors and other office applications, 
such as its flagship product, Word Processing System 1.0, which launched in 1989. 

*(2012/05 ~ 2012/08)* Software Engineer

1. 主要负责 Kingsoft WPS 的插件开发 (COM组件) 工作
2. 建设银行 DocView 系统搭建部署工作，实现在 Web 端显示 Office 文档
3. 国家电网集团 Office 集成
4. 使用 NTKO 组件实现 Web 端集成开发, 集成, 优化, 测试
5. [Office Document Converter](http://officeconverter.codeplex.com) 是一个基于 Kingsoft WPS 的开源文档转换工具

### 沈阳卓越科技有限公司 <!-- roles: all -->

*(2010/11 ~ 2012/04)* Software Engineer

1. 卓越EF呼叫中心系统（实习）
2. 沈阳市政府政务信息化系统
3. 鞍山市肿瘤医院挂号 / 科室导诊系统

---

## 教育经历

- *(2006/09 ~ 2010/09)* 辽宁华商经济学院 / 工商管理 / 本科
- *(2015/09 ~ 2018/09)* 华中师范大学 / 计算机应用技术

---

## 开源项目和作品

*开源社区爱好者以及坚定支持者*

### 近年研发与产品实践（持续补充）

- **[PyBlocks](https://github.com/lsongdev/pyblocks)**：陪孩子玩电子积木时，发现每换一块开发板就要重新熟悉一套工具，于是独立开发了浏览器积木编程工作台。用户可先搭积木，再连接 micro:bit、ESP32、Pico 或 LEGO SPIKE Prime，上传生成的 Python 并查看运行结果。
- **[ReaChat](https://chat.lsong.org/)**：面向个人与团队的实时聊天应用，提供 Web 和原生 iOS 客户端；实现消息同步、实时流式消息和音视频通话，iOS 通过 TestFlight 验证版本。
- **[files-go](https://github.com/lsongdev/files-go)**：面向 NAS / 文件管理场景的文件索引与媒体增强系统，围绕海量文件索引、多挂载点以及插件式媒体元数据处理展开设计，支持文件浏览与媒体资源聚合。
- **[PicoVPN iOS](https://github.com/lsongdev/picovpn-ios)**：基于 Apple NetworkExtension 与 Xray-core 的 iOS VPN 客户端。先以 Swift 验证网络流量接入，再研究 Go 交叉编译，自行实现应用与 Xray 内核之间的桥接层，构建多协议配置模型与交互界面；已在真实设备上实现可用的网络代理能力，尚未正式上架 App Store。
- **[FlakeMQ](https://github.com/lsongdev/flakemq-ios)**：面向开发者的轻量 MQTT 客户端，将服务器、Topic 与消息收发组织为类似聊天的交互流程；集成 CocoaMQTT，处理连接保活和断线重连。已上架 App Store，有一定自然下载。
- **[ExamGo](https://github.com/lsongdev/ExamGo)**：由业余无线电考试题库网页工具演进而来的通用练习应用，题库与应用逻辑分离，可按统一格式加载题库，支持练习、模拟考试和评分。已上架。
- **[Easy NFC](https://github.com/lsongdev/easynfc-ios)**：在研究 NFC 标签、通信机制及数据读写原理的过程中开发的移动工具，重在协议探索和简洁的标签读写体验；具体支持范围及发布状态待补充。

### 开源项目

- [pyblocks](https://github.com/lsongdev/pyblocks) Visual MicroPython programming for real hardware.
- [yuzukineko-linux](https://github.com/lsongdev/yuzukineko-linux) Reproducible Linux USB serial console setup for the YuzukiNeko F101S3.
- [ohmyserver](https://github.com/lsongdev/ohmyserver) A lightweight, self-hosted server control panel written in Go.
- [tinyradio](https://github.com/lsongdev/tinyradio) ESP32-based AM/FM/SSB receiver firmware for SI4732 radios.
- [uvk6-reborn](https://github.com/lsongdev/uvk6-reborn) Experimental radio firmware for the Quansheng UV-K6.
- [mytv-android](https://github.com/lsongdev/mytv-android) A simple IPTV app for Android TV.
- [vxapp](https://github.com/lsongdev/vxapp) A CLI toolkit for building, previewing, and publishing WeChat Mini Programs.
- [node-escpos](https://github.com/lsongdev/node-escpos) ESC/POS Printer driver for node ⛳️
- [konke](https://github.com/lsongdev/konke) 🔌 konke sdk for node.js 
- [node-bluetooth](https://github.com/lsongdev/node-bluetooth) Bluetooth serial port communication for Node.js
- [node-yeelight](https://github.com/lsongdev/node-yeelight) 💡 A Node.js lib for the yeelight smart bulb
- [multiline.js](https://www.npmjs.com/package/multiline.js) Multiline strings in JavaScript
- [wechat-lite](https://www.npmjs.com/package/wechat-lite) wechat js api
- [xfind](https://github.com/lsongdev/xfind) 🔍 Simple and fast glob alternative in Node.js, just ~65lines!
- [express-favicon](https://www.npmjs.com/package/express-favicon) express favicon
- [geoip-local](https://www.npmjs.com/package/geoip-local) geoip tools for nodejs .
- [minidate](https://github.com/lsongdev/minidate) 📅 Minimal Date Library for JavaScript and Node.js with no dependencies, just ~3kb!
- [mongoose-paginate](https://github.com/lsongdev/mongoose-paginate) Mongoose paginate.
- [simsimi](https://github.com/lsongdev/simsimi) 🐥 Simsimi API in Node.js 🐔
- [pinyin.js](https://github.com/lsongdev/pinyin.js) convert Chinese to PinYin
- [ifconfig](https://github.com/lsongdev/node-ntp) ⌛ simple network time protocol implementation for node.js
- [dns2](https://github.com/lsongdev/node-dns) 🌐 DNS Server and Client Implementation in Pure JavaScript.
- [kelp projects](https://github.com/kelpjs) The next full-featured javascript frameworks.

for more projects please visit [GitHub.com](https://github.com/lsongdev) .

### 技术文章 <!-- roles: frontend, backend, lead, platform -->

- [Flash Chip of a Phicomm K2 Router With a Programmer](https://blog.lsong.org/2018/09/phicomm-k2-router-repair.html)
- [Why Clubhouse is so Popular](https://blog.lsong.org/2021/02/clubhouse-app.html)
- [You Should Use Right Side USB-C Port](https://blog.lsong.org/2020/12/you-should-use-right-side-usbc-port.html)
- [Linux Low-level Input Event Reading](https://blog.lsong.org/2016/02/linux-low-level-input-event-reading.html)
- [Setup OpenWRT on WR720N](https://blog.lsong.org/2014/01/setup-openwrt-on-wr720n.html)
- [Install Ruby2.0 on Mac OS X without RVM](https://blog.lsong.org/2014/01/install-ruby-2-0-on-mac-os-x-without-rvm.html)
- [How to set up your own Git server on Linux](https://blog.lsong.org/2014/01/how-to-set-up-your-own-git-server-on-linux.html)

for more posts please visit: https://blog.lsong.org .

## 技能清单 <!-- roles: all -->

以下均为我熟练使用的技能

- 编程语言：golang/node.js/ruby/python/php/csharp/java/c/cpp
- 前端框架：react/vue/angular/backbone/ember
- 前端工具：vite/esbuild/webpack/gulp/postcss/less/jade
- 服务端框架：gin/koa/express/rails/sinatra/lavaral/thinkphp
- 数据库相关：PostgresSQL/MongoDB/MySQL/SQLite/MS-SQLSERVER
- 移动端开发：iOS/Android/ReactNative/微信小程序
- 嵌入式开发：stm32/esp32/stc89cxx/ch34x

---

## 兴趣爱好 <!-- roles: all -->

- 技术宅, Hacker
- 业余无线电
- 硬件嵌入式开发
- RC 航模 / 无人机
- 数字, 模拟电路

## 致谢

感谢您花时间查看我的简历 , 请通过下面的社交网络关注我:

[Twitter](https://twitter.com/lsongdev) / 
[Facebook](https://facebook.com/lsongdev) /
[Instagram](https://instagram.com/lsongdev) /
[Weibo](http://weibo.com/song940) /
[V2EX](https://v2ex.com/member/lsongdev) /
[RubyChina](https://ruby-china.org/lsongdev)

期待能有机会和您共事。

Lsong  
<hi@lsong.org>  
http://lsong.org  
2015-10-18 wrote by Lsong .  
