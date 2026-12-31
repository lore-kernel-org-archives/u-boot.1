Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3767A606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YXU9QjSW;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ewYKuzqK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E20A80BD3;
	Thu, 31 Dec 2026 14:01:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YSPM4bn0lvcY; Thu, 31 Dec 2026 14:01:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2628D80BAD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725665;
	b=aKiUP41lkdecY8Ymx44DdaxVV/8yF/jasKVlln6ctMZ0BOJ2LL3VvrmpU4gvzTuy9Xo7
	 ZFFbZ/qzH/vcG0z9e/GVTKkpufMIiDaoNQE10cQ22+cMkn1x39kQ0Ys+2+bX8GhbKR4IL
	 Zj0F6zX5uHIVz4AN7IWcCq4wXol13IAKk62DhKlpIktWogbdm80rys6kOkjHZ0722aev4
	 kIrPZpy5M8rzUulUEgyUqijojDO/HjRKsJbVYtWHkrNDfWWVNQWT3gLdrfVb1OMLZwV8f
	 gC/JkOod8YFUX1p2khnuC7ObI0ZQc60pqB/1uCD6jlll3hP4IScjNwkKpY1gNpMiTdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jWvUvyyQrUemx7Ta3qKD1/IQ39ovepxZgf8lMwirbyw=;
	b=iKeDVDSXF+X/Cna8joPbpQp+xcLF9VET13XXWhscSp89kcf22HEzEQ71QUkxTtzd2gfQ
	 A8/IrMQGUoZltv36XEZdvsZT9lBz9IiuVChfp+T1W8lv0tcjZto5UzRZcAQmY7oz5mLqh
	 7eCSgwJStB/A0n8uGWSleKJujK8giMYpgHTdR+1J+ArIHBpF3bVwU+2xTphmT3SAhiG9L
	 iQQikpXvS9r7cA2bNx0zsp5c03V0RTyJSoOAgSr9MGDWf3rvHBxsBHrJUZHi/MaYDipm6
	 mlVivYIKQqcujVXthtHi2lvQYOngYKJxociWx7dofxFoTp/1M8S67T+8OKtBjP7S0ow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798725665;
	bh=jWvUvyyQrUemx7Ta3qKD1/IQ39ovepxZgf8lMwirbyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YXU9QjSWl87CnQdKmkGJzh1NfxZCYglBR37cm27fl5Sfz7kF389/+cT8fCd7KZzC5
	 6H/UbSgFu1Ghxi/YSNVyVyszMfJ9SHJr3wtrtrYCnTyf1o4jcYzVvvjEF6Dh33xGCx
	 E0KXVic1+76snRHYASKYbuRfHEaZ63DAffi7eEcUX/2JOvPnY7pim4fr4Uvplhz/97
	 1hcA0Eik3+wUYeNfKPYzQIlLp199wKWyEjRuFj1CQu6qiwSSPm1bkBfS+nIzh/+47R
	 drApBdnha4pJO8WC7xt5TqZugfHZ5ZFQRR9IQ2HibNHodDHWJcc6BCgubnl13rLjDo
	 9ygLHEsDj81HQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2628D80BAD;
	Thu, 31 Dec 2026 14:01:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C3F063C4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B509840623
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YZtx2paJEnxO for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:01:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CBBB94061A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=ewYKuzqK
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CBBB94061A
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:02 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4k0TB23xcYz8v1x;
 Thu, 31 Dec 2026 15:00:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798725658;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jWvUvyyQrUemx7Ta3qKD1/IQ39ovepxZgf8lMwirbyw=;
 b=ewYKuzqKSwdvYsbFMiw0RTepnTyKIeHhbzLkTKjTLmcBmeow0ikxHQHXbwFJg9S8V2k9j/
 JPwTh0WzTOU9pBVhGZQG14BRCHxpJRW/Ti0qOXaY7q26834NDULy58+afY8jG1wEWt7i6D
 DOv1KpVWdfgfk/GNOST9HlZEmrp/DKKoQ17nloQrZURG0PjQpmTyicl88KUSmh5A734cqw
 RUCIIZOeCZCes1qkkLScwVKjgXUxVkyprKx+99+Exo8vfPZLZnfUP1E+3OvOxtM/g9ssOX
 Lh9uklX12ztBgWLcI/b8wlGK5xUvVbao6O1JVMEmrf8RkaCy4U7u7zdrAsV5Gg==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v2 2/3] net: nfs: Remove nfs_send() calls from nfs_pkt_recv()
Date: Thu, 31 Dec 2026 15:00:21 +0100
Message-ID: <20261231140054.240021-2-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231140054.240021-1-marek.vasut+renesas@mailbox.org>
References: <20261231140054.240021-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: gsejdnkejsrtz5t33zo6dy57wut95f3h
X-MBO-RS-ID: 127552f9a5a9b1b9722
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nfs_pkt_recv() should only update the NFS core state machine based
on the received packet, not send any response, which is important for
the NFS TCP implementation that cannot send response from LwIP .recv()
callback. Introduce nfs_pkt_recv_nosend() function, which does not do
nfs_send() and instead returns 1 in case a follow up packet should be
sent, and returns 0 otherwise. Add nfs_pkt_recv() wrapper for use by the
legacy network stack which invokes nfs_send() if nfs_pkt_recv_nosend()
returns 1.

The nfs_pkt_recv() STATE_LOOKUP_REQ state could invoke nfs_send() twice
in case of protocol mismatch, introduce new STATE_UMOUNT_RETRY_REQ state
and move into this state in case of protocol mismatch, then move the
state machine forward as usual. The STATE_UMOUNT_RETRY_REQ decays back
into STATE_UMOUNT_REQ unless a valid fallback protocol match is found.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>
Cc: Shahriyar Jalayeri <shahriyar@byteray.co.uk>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
V2: No change
---
 net/nfs-common.c | 86 +++++++++++++++++++++++++-----------------------
 net/nfs-common.h |  2 ++
 2 files changed, 46 insertions(+), 42 deletions(-)

diff --git a/net/nfs-common.c b/net/nfs-common.c
index d2c4a161732..39465b724cc 100644
--- a/net/nfs-common.c
+++ b/net/nfs-common.c
@@ -447,6 +447,7 @@ void nfs_send(void)
 	case STATE_MOUNT_REQ:
 		nfs_mount_req(nfs_path);
 		break;
+	case STATE_UMOUNT_RETRY_REQ:
 	case STATE_UMOUNT_REQ:
 		nfs_umountall_req();
 		break;
@@ -827,142 +828,136 @@ static int nfs_read_reply(uchar *pkt, unsigned int len)
 	return rlen;
 }
 
-void nfs_pkt_recv(uchar *pkt, unsigned int len)
+int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len)
 {
+	int local_state = nfs_state;
 	int rlen;
 	int reply;
 
+	if (nfs_state == STATE_UMOUNT_RETRY_REQ)
+		nfs_state = STATE_UMOUNT_REQ;
+
 	switch (nfs_state) {
 	case STATE_PRCLOOKUP_PROG_MOUNT_REQ:
 		reply = rpc_lookup_reply(PROG_MOUNT, pkt, len);
 		if (reply == -NFS_RPC_DROP)
-			return;
+			return 0;
 		if (reply) {
 			net_set_state(NETLOOP_FAIL);
-			return;
+			return 0;
 		}
 
 		nfs_state = STATE_PRCLOOKUP_PROG_NFS_REQ;
-		nfs_send();
-		return;
+		return 1;
 
 	case STATE_PRCLOOKUP_PROG_NFS_REQ:
 		reply = rpc_lookup_reply(PROG_NFS, pkt, len);
 		if (reply == -NFS_RPC_DROP)
-			return;
+			return 0;
 		if (reply) {
 			net_set_state(NETLOOP_FAIL);
-			return;
+			return 0;
 		}
 
 		nfs_state = STATE_MOUNT_REQ;
-		nfs_send();
-		return;
+		return 1;
 
 	case STATE_MOUNT_REQ:
 		reply = nfs_mount_reply(pkt, len);
 		if (reply == -NFS_RPC_DROP)
-			return;
+			return 0;
 
 		if (reply == -NFS_RPC_ERR) {
 			puts("*** ERROR: Cannot mount\n");
 			/* just to be sure... */
 			nfs_state = STATE_UMOUNT_REQ;
-			nfs_send();
-			return;
+			return 1;
 		}
 
 		if (reply == -NFS_RPC_PROG_MISMATCH &&
 		    choosen_nfs_version != NFS_UNKOWN) {
 			nfs_state = STATE_MOUNT_REQ;
-			nfs_send();
-			return;
+			return 1;
 		}
 
 		nfs_state = STATE_LOOKUP_REQ;
-		nfs_send();
-		return;
+		return 1;
 
 	case STATE_UMOUNT_REQ:
 		reply = nfs_umountall_reply(pkt, len);
 		if (reply == -NFS_RPC_DROP)
-			return;
+			return 0;
 
 		if (reply == -NFS_RPC_ERR) {
 			debug("*** ERROR: Cannot umount\n");
 			net_set_state(NETLOOP_FAIL);
-			return;
+			return 0;
+		}
+
+		if (local_state == STATE_UMOUNT_RETRY_REQ) {
+			nfs_state = STATE_PRCLOOKUP_PROG_MOUNT_REQ;
+			return 1;
 		}
 
 		puts("\ndone\n");
 		net_set_state(nfs_download_state);
-		return;
+		return 0;
 
 	case STATE_LOOKUP_REQ:
 		reply = nfs_lookup_reply(pkt, len);
 		if (reply == -NFS_RPC_DROP)
-			return;
+			return 0;
 
 		if (reply == -NFS_RPC_ERR) {
 			puts("*** ERROR: File lookup fail\n");
 			nfs_state = STATE_UMOUNT_REQ;
-			nfs_send();
-			return;
+			return 1;
 		}
 
 		if (reply == -NFS_RPC_PROG_MISMATCH &&
 		    choosen_nfs_version != NFS_UNKOWN) {
 			/* umount */
-			nfs_state = STATE_UMOUNT_REQ;
-			nfs_send();
-			/* And retry with another supported version */
-			nfs_state = STATE_PRCLOOKUP_PROG_MOUNT_REQ;
-			nfs_send();
-			return;
+			nfs_state = STATE_UMOUNT_RETRY_REQ;
+			return 1;
 		}
 
 		nfs_state = STATE_READ_REQ;
 		nfs_offset = 0;
 		nfs_len = NFS_READ_SIZE;
-		nfs_send();
-		return;
+		return 1;
 
 	case STATE_READLINK_REQ:
 		reply = nfs_readlink_reply(pkt, len);
 		if (reply == -NFS_RPC_DROP)
-			return;
+			return 0;
 
 		if (reply == -NFS_RPC_ERR) {
 			puts("*** ERROR: Symlink fail\n");
 			nfs_state = STATE_UMOUNT_REQ;
-			nfs_send();
-			return;
+			return 1;
 		}
 
 		debug("Symlink --> %s\n", nfs_path);
 		nfs_filename = nfs_basename(nfs_path);
 		nfs_path     = nfs_dirname(nfs_path);
 		nfs_state = STATE_MOUNT_REQ;
-		nfs_send();
-		return;
+		return 1;
 
 	case STATE_READ_REQ:
 		rlen = nfs_read_reply(pkt, len);
 		if (rlen == -NFS_RPC_DROP)
-			return;
+			return 0;
 
 		nfs_refresh_timeout();
 		if (rlen > 0) {
 			nfs_offset += rlen;
-			nfs_send();
-			return;
+			return 1;
 		}
 
 		if ((rlen == -NFSERR_ISDIR) || (rlen == -NFSERR_INVAL)) {
 			/* symbolic link */
 			nfs_state = STATE_READLINK_REQ;
-			nfs_send();
-			return;
+			return 1;
 		}
 
 		if (!rlen)
@@ -970,7 +965,14 @@ void nfs_pkt_recv(uchar *pkt, unsigned int len)
 		if (rlen < 0)
 			debug("NFS READ error (%d)\n", rlen);
 		nfs_state = STATE_UMOUNT_REQ;
-		nfs_send();
-		return;
+		return 1;
 	}
+
+	return 0;
+}
+
+void nfs_pkt_recv(uchar *pkt, unsigned int len)
+{
+	if (nfs_pkt_recv_nosend(pkt, len))
+		nfs_send();
 }
diff --git a/net/nfs-common.h b/net/nfs-common.h
index b61ba833eea..1f7473466b3 100644
--- a/net/nfs-common.h
+++ b/net/nfs-common.h
@@ -69,6 +69,7 @@ extern int nfs_state;
 #define STATE_LOOKUP_REQ		5
 #define STATE_READ_REQ			6
 #define STATE_READLINK_REQ		7
+#define STATE_UMOUNT_RETRY_REQ		8
 
 /*
  * Block size used for NFS read accesses.  A RPC reply packet (including  all
@@ -110,6 +111,7 @@ char *nfs_dirname(char *path);
 void rpc_req_common(int rpc_prog, int rpc_proc, uint32_t *data, int datalen,
 		    uchar *txbuff, int *pktlen, int *sport);
 void nfs_send(void);
+int nfs_pkt_recv_nosend(uchar *pkt, unsigned int len);
 void nfs_pkt_recv(uchar *pkt, unsigned int len);
 void nfs_reset_mount_state(void);
 
-- 
2.53.0

