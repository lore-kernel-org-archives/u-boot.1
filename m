Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAE5606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VIMLk6MM;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=OniA2Rlv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E4516076B;
	Thu, 31 Dec 2026 14:01:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IDGz5HqorwNe; Thu, 31 Dec 2026 14:01:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A490D60661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725670;
	b=SP5qvOSpYIypvpb3MNKfJqo0Y2sdJDvz7S+ZCPAKmkw+cBPIzvNd+7ZC+Pu6gw75jkoD
	 WKOKHtvQ5ARma/uSrgX/gUArlST5TPVDam2BFWb8W5fcKHaHIW0tumkjypVSvqs+o9Rlx
	 Wv6B+tKBCfpPN4xmwkcA13WCNrvs2i2Lu7FhQ4WJFMSKXR4V3JMgQ1R8z637Hk+GNuoRJ
	 kW4vHXEKHGydPQXEOmXjJ0cKqATd9zi+jte3dNGJFT9vFfE115oFz/z7W+7Hd+XwHCPjl
	 7/hXDAJrU4SIjJcGgUJj2WdtqNGcvj+I+Cf5X+91Z3L+jbX7raGroQZ1Izujs8nZQ3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=i+/tW4x4Ya7Gxax4UZStV/lQ5F0ytD+M5LNA5MxU1wI=;
	b=dr5rlD4M79AYA1gUaJK9PMZvMFqCT59vChe8sGl2hdpnW4eYDHv0FLRX7/gxm/kokYT6
	 tqKmepcFbatW3n3ePGaapQztOfy/RhXxDFRheFYtE7Vhyb6V2Cnf2VoaquzIu9xZ9sUDP
	 7GPiVgCPqnw7KoAJDWQ+P+RcoCayucf08/28hyxS+2/ENacCtzq4oTsRv3oyDgYLosF2c
	 TqL/BGL3AMZMnR5uVex3it1o43icPfYr8U4bZubcmIpjhITyKySbvDfdXgJ5RyvS0rvqO
	 G/YwIGqjd82/tflbLcndQNsDbTw8DrxfIjjBJD+vOZv89IO/MyqxZ2JlILZaFczOhaA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798725670;
	bh=i+/tW4x4Ya7Gxax4UZStV/lQ5F0ytD+M5LNA5MxU1wI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VIMLk6MMpMOJOflJj3YCofSCk3X6O7bcz6oFf4wSEt+lQB2Ks7A3WQiCACiPfxTv/
	 l1biHjNSNuHCTzCJdCSUVcfznc3kzk/47dHS343/iog080bzLJMpibK4XLhNTn1y8Q
	 x3ooJItuY07O10luFe4SA/NG4SxUNtVtg36y737fJxHzz5D/E8PtwzuQondo52Nbni
	 N4tt82dgSZ1ERVLU9BS+SmWj3YodVIpRkBjZWVCdYVJGX2E9EJrV41IE7FTXEh0+b6
	 45+igLuY1664pbJxbFwebdZYVeSHpnvCnX2l+GxCElyHlqQ7M4M5PfOdG2H5gIXaOh
	 W9SqNek3RwpkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A490D60661;
	Thu, 31 Dec 2026 14:01:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F301F448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E4D294061B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id peIdnc55Ha1I for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:01:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 86EC44061A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=OniA2Rlv
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 86EC44061A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:04 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k0TB432flzMlxb;
 Thu, 31 Dec 2026 15:01:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798725660;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=i+/tW4x4Ya7Gxax4UZStV/lQ5F0ytD+M5LNA5MxU1wI=;
 b=OniA2RlvRSuVczLM3L+b5DLC2n496nKnSOmpWeTPmDjBfIBEywXaOb1n2OWZVf2caW/imH
 jREe6XiWngKQ3CPVcAw2hVpbUCc+E8KYjaJubICFK5HvcT4BhUqf1Q8Dr6oIx+DdVbeYSe
 7GSDDAFSw2LwlrUDw/gnjUdyd/6mx9gsRnHk+8VRwsje9abMZnSUd6giGhdNb6VUhCd+PI
 OhGRG9NAfT00MJE/7ZXmfmgzGqODktLT6tzFVymdT+hMC1l6SfoJg38ersmz0i8sLyIQDd
 A7oP7awIP6k5trsnEliEJ7zXAejVFKRyJrLlkxcqOoJJ8HXgCgqlBDm1MkRenA==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v2 3/3] net: nfs: Introduce NFSv3 over TCP with LwIP
Date: Thu, 31 Dec 2026 15:00:22 +0100
Message-ID: <20261231140054.240021-3-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231140054.240021-1-marek.vasut+renesas@mailbox.org>
References: <20261231140054.240021-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: b10822046264d1754bf
X-MBO-RS-META: pdknid6x7wn8ekdqw7koi3734qtt54tr
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for NFS over TCP in addition to NFS over UDP which is
long being disabled on most distributions. Introduce "nfsservertcp"
environment variable which must be set to 1 to select NFS over TCP
instead of NFS over UDP to avoid breaking existing users.

The implementation adds parallel set of functions for handling the
TCP streams that are established with the server -- portmap at port
111, NFS and data connection as determined from the portmap. Unlike
the UDP, each TCP stream has its own struct nfs_conn_ctx associated
with it to track its state.

The UDP functions are retained with minimum changes. Due to the
nature of the two protocols, it is not easily possible to merge the
two sets of functions into a common one, although where viable, the
common code is factored out. The TCP variant of the send and receive
handlers adds and removes a fragment header respectively.

The network handling loop in nfs_loop() is slightly adjusted to
cater for the TCP, which has to perform nfs_send() in this loop
once a response was received, else the NFS state machine falls
apart. The UDP does nfs_send() in its .recv callback instead and
only invokes nfs_send() in nfs_loop() once to get the state machine
going the first time.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>
Cc: Shahriyar Jalayeri <shahriyar@byteray.co.uk>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
V2: - Use altcp_pcb in tcp_output() , drop tcp_ack_now()
    - Make nfs_tcp_deinit() test and release cctx->pb and cctx->pcb
      independently of cctx->connected and clear each pointer after
      release
    - In rpc_req_tcp(), free the local pb when altcp_connect()
      returns an error
    - In nfs_tcp_recv(), handle p == NULL by closing the pcb and
      clearing cctx->pcb and cctx->connected
    - In nfs_tcp_init(), register an altcp_err() callback for each
      connection. Since lwIP has already freed the PCB when this
      callback is invoked, it should only clear cctx->pcb and
      cctx->connected and release cctx->pb; it must not close or
      abort the PCB.
    - If an altcp_new() call in nfs_tcp_init() fails, call nfs_tcp_deinit()
      on any connections allocated by the preceding calls.
    - Introduce nfs_get_protocol()
---
 net/lwip/nfs.c   | 251 +++++++++++++++++++++++++++++++++++++++++++----
 net/nfs-common.c |   2 +-
 net/nfs.c        |   5 +
 net/nfs.h        |   2 +
 4 files changed, 240 insertions(+), 20 deletions(-)

diff --git a/net/lwip/nfs.c b/net/lwip/nfs.c
index 1f6f84fd24f..46c6cdf2607 100644
--- a/net/lwip/nfs.c
+++ b/net/lwip/nfs.c
@@ -10,22 +10,102 @@
 #include <time.h>
 #include <dm/device.h>
 #include <linux/kconfig.h>
+#include <lwip/altcp.h>
+#include <lwip/priv/tcp_priv.h>
 #include <lwip/timeouts.h>
 #include <lwip/udp.h>
 #include "../nfs-common.h"
 
 static ulong timer_start;
 
+struct rpc_frag_t {
+	u32		frag;
+	struct rpc_t	pkt;
+};
+
+struct nfs_conn_ctx {
+	struct altcp_pcb	*pcb;
+	struct pbuf		*pb;
+	bool			connected;
+};
+
 static struct nfs_ctx {
-	ip_addr_t nfs_server;
-	struct udp_pcb *pcb;
+	struct nfs_conn_ctx	conn_rpc;
+	struct nfs_conn_ctx	conn_nfs;
+	struct nfs_conn_ctx	conn_dat;
+	struct udp_pcb		*udp_pcb;
+	ip_addr_t		nfs_server;
+	bool			send_ok;
+	bool			transport_tcp;
 } sess_ctx;
 
 /**************************************************************************
  * RPC_LOOKUP - Lookup RPC Port numbers
  **************************************************************************
  */
-void rpc_req(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
+static err_t nfs_tcp_connected(void *arg, struct altcp_pcb *pcb, err_t err)
+{
+	struct nfs_conn_ctx *cctx = arg;
+	int ret;
+
+	cctx->connected = true;
+	ret = altcp_write(cctx->pcb, cctx->pb->payload, cctx->pb->len, TCP_WRITE_FLAG_COPY);
+	altcp_output(cctx->pcb);
+	pbuf_free(cctx->pb);
+	cctx->pb = NULL;
+
+	return ret;
+}
+
+void rpc_req_tcp(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
+{
+	struct nfs_conn_ctx *cctx;
+	struct rpc_frag_t *fb;
+	struct pbuf *pb;
+	int pktlen;
+	int sport;
+	err_t err;
+
+	pb = pbuf_alloc(PBUF_TRANSPORT, sizeof(struct rpc_frag_t), PBUF_RAM);
+	if (!pb) {
+		debug("Failed to allocate pbuf to build RPC packet\n");
+		return;
+	}
+
+	fb = (struct rpc_frag_t *)(pb->payload);
+
+	rpc_req_common(rpc_prog, rpc_proc, data, datalen,
+		       (uchar *)&fb->pkt, &pktlen, &sport);
+
+	/* Add fragment header */
+	fb->frag = htonl(0x80000000 | pktlen);
+	pktlen += 4;
+
+	pbuf_realloc(pb, (u16_t)pktlen);
+
+	if (rpc_prog == PROG_PORTMAP)
+		cctx = &sess_ctx.conn_rpc;
+	else if (rpc_prog == PROG_MOUNT)
+		cctx = &sess_ctx.conn_nfs;
+	else
+		cctx = &sess_ctx.conn_dat;
+
+	if (cctx->connected) {
+		err = altcp_write(cctx->pcb, pb->payload, pb->len, TCP_WRITE_FLAG_COPY);
+		altcp_output(cctx->pcb);
+		pbuf_free(pb);
+	} else {
+		err = altcp_connect(cctx->pcb, &sess_ctx.nfs_server, sport, nfs_tcp_connected);
+		if (err == ERR_OK)
+			cctx->pb = pb;
+		else
+			pbuf_free(pb);
+	}
+
+	debug_cond((err != ERR_OK), "Failed to send TCP packet err = %d\n", err);
+}
+
+void rpc_req_udp(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
 {
 	struct pbuf *pb;
 	int pktlen;
@@ -43,18 +123,65 @@ void rpc_req(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
 
 	pbuf_realloc(pb, (u16_t)pktlen);
 
-	err = udp_sendto(sess_ctx.pcb, pb, &sess_ctx.nfs_server, sport);
+	err = udp_sendto(sess_ctx.udp_pcb, pb, &sess_ctx.nfs_server, sport);
 	debug_cond((err != ERR_OK), "Failed to send UDP packet err = %d\n", err);
 	pbuf_free(pb);
 }
 
+void rpc_req(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
+{
+	if (sess_ctx.transport_tcp)
+		rpc_req_tcp(rpc_prog, rpc_proc, data, datalen);
+	else
+		rpc_req_udp(rpc_prog, rpc_proc, data, datalen);
+}
+
 void nfs_refresh_timeout(void)
 {
 	timer_start = get_timer(0);
 }
 
-static void nfs_recv(void *arg, struct udp_pcb *pcb, struct pbuf *p,
-		     const ip_addr_t *addr, u16_t port)
+static err_t nfs_tcp_recv(void *arg, struct altcp_pcb *pcb, struct pbuf *p, err_t err)
+{
+	struct nfs_conn_ctx *cctx = arg;
+	struct rpc_frag_t rpc_pkt_frag;
+	int plen, ret;
+
+	if (!p)
+		goto err;
+
+	if (p->tot_len > sizeof(rpc_pkt_frag))
+		goto exit;
+
+	plen = pbuf_copy_partial(p, &rpc_pkt_frag, sizeof(rpc_pkt_frag), 0);
+
+	ret = nfs_pkt_recv_nosend((unsigned char *)&rpc_pkt_frag.pkt, plen);
+	altcp_recved(pcb, plen);
+	if (ret)
+		sess_ctx.send_ok = true;
+
+	altcp_output(pcb);
+
+exit:
+	pbuf_free(p);
+	return ERR_OK;
+err:
+	cctx->connected = false;
+	cctx->pcb = false;
+	return ERR_OK;
+}
+
+static void nfs_tcp_err(void *arg, err_t err)
+{
+	struct nfs_conn_ctx *cctx = arg;
+
+	cctx->connected = false;
+	pbuf_free(cctx->pb);
+	cctx->pcb = false;
+}
+
+static void nfs_udp_recv(void *arg, struct udp_pcb *pcb, struct pbuf *p,
+			 const ip_addr_t *addr, u16_t port)
 {
 	struct nfs_ctx *ctx = arg;
 	int plen;
@@ -73,31 +200,113 @@ exitfree:
 	pbuf_free(p);
 }
 
+static void nfs_tcp_deinit(struct nfs_conn_ctx *cctx)
+{
+	err_t ret;
+
+	cctx->connected = false;
+	ret = altcp_close(cctx->pcb);
+	if (ret != ERR_OK)
+		altcp_abort(cctx->pcb);
+	if (cctx->pb)
+		pbuf_free(cctx->pb);
+	cctx->pb = NULL;
+	cctx->pcb = false;
+}
+
+static void nfs_deinit(struct nfs_ctx *ctx)
+{
+	if (sess_ctx.transport_tcp) {
+		nfs_tcp_deinit(&ctx->conn_dat);
+		nfs_tcp_deinit(&ctx->conn_nfs);
+		nfs_tcp_deinit(&ctx->conn_rpc);
+	} else {
+		udp_remove(ctx->udp_pcb);
+		ctx->udp_pcb = NULL;
+	}
+}
+
+static int nfs_tcp_init(struct nfs_ctx *ctx)
+{
+	/* RPC / portmap connection */
+	ctx->conn_rpc.connected = false;
+	ctx->conn_rpc.pcb = altcp_new();
+	if (!ctx->conn_rpc.pcb)
+		return ERR_MEM;
+
+	altcp_arg(ctx->conn_rpc.pcb, &ctx->conn_rpc);
+	altcp_recv(ctx->conn_rpc.pcb, nfs_tcp_recv);
+	altcp_err(ctx->conn_rpc.pcb, nfs_tcp_err);
+
+	/* NFS connection */
+	ctx->conn_nfs.connected = false;
+	ctx->conn_nfs.pcb = altcp_new();
+	if (!ctx->conn_nfs.pcb)
+		goto err_rpc;
+
+	altcp_arg(ctx->conn_nfs.pcb, &ctx->conn_nfs);
+	altcp_recv(ctx->conn_nfs.pcb, nfs_tcp_recv);
+	altcp_err(ctx->conn_rpc.pcb, nfs_tcp_err);
+
+	/* Data connection */
+	ctx->conn_dat.connected = false;
+	ctx->conn_dat.pcb = altcp_new();
+	if (!ctx->conn_dat.pcb)
+		goto err_dat;
+
+	altcp_arg(ctx->conn_dat.pcb, &ctx->conn_dat);
+	altcp_recv(ctx->conn_dat.pcb, nfs_tcp_recv);
+	altcp_err(ctx->conn_rpc.pcb, nfs_tcp_err);
+
+	return 0;
+
+err_dat:
+	nfs_tcp_deinit(&ctx->conn_nfs);
+err_rpc:
+	nfs_tcp_deinit(&ctx->conn_rpc);
+	return ERR_MEM;
+}
+
 static int nfs_udp_init(struct nfs_ctx *ctx)
 {
 	u8 type = IP_GET_TYPE(&ctx->nfs_server);
 	err_t err;
 
-	ctx->pcb = udp_new_ip_type(type);
-	if (!ctx->pcb)
+	ctx->udp_pcb = udp_new_ip_type(type);
+	if (!ctx->udp_pcb)
 		return -ENOMEM;
 
 	/* NFS servers normally require AUTH_SYS requests from a reserved port. */
 	for (int port = 1023; port >= 512; port--) {
-		err = udp_bind(ctx->pcb, IP46_ADDR_ANY(type), port);
+		err = udp_bind(ctx->udp_pcb, IP46_ADDR_ANY(type), port);
 		if (err != ERR_USE)
 			break;
 	}
 	if (err) {
-		udp_remove(ctx->pcb);
-		ctx->pcb = NULL;
+		udp_remove(ctx->udp_pcb);
+		ctx->udp_pcb = NULL;
 		return -EADDRINUSE;
 	}
-	udp_recv(ctx->pcb, nfs_recv, ctx);
+	udp_recv(ctx->udp_pcb, nfs_udp_recv, ctx);
 
 	return 0;
 }
 
+static int nfs_init(struct nfs_ctx *ctx)
+{
+	sess_ctx.transport_tcp = (env_get_yesno("nfsservertcp") == 1);
+
+	if (sess_ctx.transport_tcp)
+		return nfs_tcp_init(ctx);
+	else
+		return nfs_udp_init(ctx);
+}
+
+int nfs_get_protocol(void)
+{
+	return (env_get_yesno("nfsservertcp") == 1) ? IPPROTO_TCP : IPPROTO_UDP;
+}
+
 static int nfs_timeout_check(void)
 {
 	if (get_timer(timer_start) < nfs_timeout)
@@ -105,7 +314,8 @@ static int nfs_timeout_check(void)
 	if (++nfs_timeout_count < NFS_RETRY_COUNT) {
 		puts("T ");
 		timer_start = get_timer(0);
-		nfs_send();
+		if (!sess_ctx.transport_tcp)
+			nfs_send();
 		return 0;
 	}
 
@@ -151,7 +361,7 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong addr, char *fname,
 	nfs_reset_mount_state();
 	nfs_state = STATE_PRCLOOKUP_PROG_MOUNT_REQ;
 
-	ret = nfs_udp_init(&sess_ctx);
+	ret = nfs_init(&sess_ctx);
 	if (ret < 0) {
 		debug("Failed to init network interface, aborting for error = %d\n", ret);
 		return ret;
@@ -159,12 +369,16 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong addr, char *fname,
 
 	net_set_state(NETLOOP_CONTINUE);
 
-	nfs_send();
+	sess_ctx.send_ok = true;
 
 	timer_start = get_timer(0);
 	do {
-		if (net_lwip_poll() < 0)
-			break;
+		if (sess_ctx.send_ok) {
+			sess_ctx.send_ok = false;
+			nfs_send();
+		}
+		net_lwip_poll();
+
 		if (net_state != NETLOOP_CONTINUE)
 			break;
 		if (ctrlc()) {
@@ -179,8 +393,7 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong addr, char *fname,
 	} while (true);
 	debug("%s: Loop exit at %lu\n", __func__, get_timer(0));
 
-	udp_remove(sess_ctx.pcb);
-	sess_ctx.pcb = NULL;
+	nfs_deinit(&sess_ctx);
 
 	if (net_state == NETLOOP_SUCCESS) {
 		ret = 0;
diff --git a/net/nfs-common.c b/net/nfs-common.c
index 39465b724cc..ddad58bf341 100644
--- a/net/nfs-common.c
+++ b/net/nfs-common.c
@@ -260,7 +260,7 @@ static void rpc_lookup_req(int prog, int ver)
 		rpc_req(PROG_PORTMAP, RPCB_GETADDR, data, ARRAY_SIZE(data));
 		return;
 	}
-	data[6] = htonl(17);	/* IP_UDP */
+	data[6] = htonl(nfs_get_protocol());
 	data[7] = 0;
 	rpc_req(PROG_PORTMAP, PORTMAP_GETPORT, data, 8);
 }
diff --git a/net/nfs.c b/net/nfs.c
index f5edc9b043a..783a6035811 100644
--- a/net/nfs.c
+++ b/net/nfs.c
@@ -92,6 +92,11 @@ static void nfs_handler(uchar *pkt, unsigned dest, struct in_addr sip,
 	nfs_pkt_recv(pkt, len);
 }
 
+int nfs_get_protocol(void)
+{
+	return IPPROTO_UDP;
+}
+
 void nfs_start(void)
 {
 	debug("%s\n", __func__);
diff --git a/net/nfs.h b/net/nfs.h
index 0dd180ce222..3703dbbeb85 100644
--- a/net/nfs.h
+++ b/net/nfs.h
@@ -20,6 +20,8 @@
 #define NFS_FHSIZE      32
 #define NFS3_FHSIZE     64
 
+int nfs_get_protocol(void);
+
 void nfs_start(void);	/* Begin NFS */
 
 /**********************************************************************/
-- 
2.53.0

