# ZanCollabServer（纯 Zan 独立实时协同服务端）

面向 `ZanOffice`、`ZanMind`、`ZanCAD`、`ZanPS` 全套桌面软件的可私有化部署 WebSocket 实时协同中心：

- 默认 fail-closed 鉴权：支持与 `ZanAccountServer` 共享 `ZAN_COLLAB_JWT_SECRET`（HS256）、`ZAN_COLLAB_RSA_PUB_FILE`（RS256 公钥）或静态令牌 `ZAN_COLLAB_TOKEN`，校验产品受众 `productId`。
- 全双工房间能力：权威单调 `revision` 定序、按 `clientSeq` 幂等去重、断线按 `sinceRevision` 追赶、15 秒 `ping`/`pong` 心跳保活、在线协作者 8 色标识与选区广播。
- 持久化：按 `<dataDir>/<productId>/<roomId>/` 原子写入 `ops.wal` 与 `state.snap.json`。

## 编译与启动

```bash
chmod +x build.sh
./build.sh
ZAN_COLLAB_JWT_SECRET="your-32-char-collab-secret" \
ZAN_COLLAB_PORT=9641 \
./build/ZanCollabServer
```
