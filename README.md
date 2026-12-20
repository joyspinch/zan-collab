# Zan.Collab

业务无关的通用实时协同底座包（headless，零 `Zan.Gui`、零文档格式依赖），供 `ZanMind`、`ZanCAD`、`ZanPS`、`ZanOffice` 等全套桌面与 Web 产品共用。

## 分层定位

- **`Zan.Mvc`**：纯基础 Web/MVC 框架。
- **`Zan.Account`**：统一账户、多产品商业权益与 HS256 / RS256 JWT 签发/验签。
- **`Zan.Collab`（本包）**：实时协同房间权威定序、断线追赶、光标/在线成员广播、WAL + Snapshot 持久化、WebSocket 服务端与客户端。

## 核心模块

- `CollabEnvelope` / `CollabOp` / `CollabPresence` / `CollabPrincipal`：通用 JSON 协议帧（`join` / `leave` / `op` / `ack` / `sync` / `snapshot` / `presence` / `error`），业务载荷通过 `opType` + `payloadJson` 透传。
- `CollabAuthGate`：默认 fail-closed，直接调用 `Zan.Account.AccountJwtBridge` 校验 HS256 / RS256 令牌与 `productId`（`aud`），支持付费写权限降级控制。
- `CollabWalStore`：按 `<dataDir>/<productId>/<roomId>/` 落盘 `ops.wal` 与原子 `state.snap.json`，内置路径穿越清洗。
- `CollabRoom` / `CollabRoomHub`：单调递增权威 `revision`、按 `clientSeq` 幂等去重、断线按 `sinceRevision` 追赶同步。
- `CollabServer` / `CollabClient`：基于 `Zan.Net.WebSocket` 的可复用服务端与客户端封装。
