Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD007606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VEsGtDQP;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=k82BdaMP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FA9780C0D;
	Thu, 31 Dec 2026 14:01:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jQ_q3nT1WB29; Thu, 31 Dec 2026 14:01:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8F75880BA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798725668;
	b=n4UTn9km2rggABB+Yw/cjo/ayw3C+bA+RN2YKwLWLL9S5OgS/saK7Ih1CzMpwkQynRvA
	 ATfcAgDvYIS78wEQmUgKgIMAdhUhoRUEoPnNc+MyeBkKMMVbl6P9Qb6mAIUIhTHtutF2H
	 EBaYmxm19bYLswqqqtYVklLeiyp5e73UC+gw3mlXtd3dWPhTxgnaM6A8o0CGygeGAT6dO
	 g1P7fCWat6p8BQ9OYVkgMbqPzaGQhilkTGzdL3fZYdqUX9iR/biFtBY+haBMBq0DS4QNO
	 2t/Ofo5ESStGv/kf2KUl3SlISKDxT45+7IUBJ8eaL4b2e8WlSkEc2mgArUQN3Aby9mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798725668;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Lp4JK7VbaOjm3dcS5tteJl4y1FTjZEmovz0/B1Y2r2Q=;
	b=rJ8+BM7ywdgzLhydvWHTl3TIJ25fxbxwxsWSVqc1pIUcbI/IRQMwA8F3jVP0PUUgrQW5
	 QYa0zrMNcuT6r8Rq7lOrD2Y4+2YhGs4LXmXdDdrEvkiU3FE/Z8yKq92A3jP758CFC5G3B
	 n4UI9rvX61Td0Gw17QOJSl9OwTuVSJXzVOyGnbqdD8g4Te0I42bv+LP3cmUfW/gF1yOq5
	 qWKB5tUb8BsMboJ839wSOYX3jMXZ3t4KTkQCK2n99WnJgDc3fwrHlQlHoQK06A8A0HtgB
	 5JKsG6kuvWBaaigKT5FYIiqzQe6sJFMA9REz2B1X7onZ8IoAzLc59ibQK3qrJF5nNnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798725668;
	bh=Lp4JK7VbaOjm3dcS5tteJl4y1FTjZEmovz0/B1Y2r2Q=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VEsGtDQPdQSdCkz1kRZUfKBcLGPyqcEMIYDp4ejesAp/GOC8j29vEIMyqVSMQF72t
	 uRDixlFxKiP4QyLMRUQBlGZwoNK/jXZpPSWCElE8ym6n8gAk1qy7MS2DVXYFQk/nFU
	 nyv4XkNsydzOw2Y1N97dqEYXDDvmJzzWt/4q2Da8M/a+nHVHm4C4HpkvavcxJ/Xr+3
	 /Q+0n9KP2WLCuFSUM/lrGY6Mox7MikpD9wKWQXSdvDBlf7OeuFyFQJO62+8NPt5rYp
	 xgEDL3glctzKAbONAxCcypT2jhoieEMtuWu5BPB8kJp9KGTn+I+vZvaikeEno29flt
	 wBOHK5/C/vQEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F75880BA8;
	Thu, 31 Dec 2026 14:01:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E2DC8E2E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E079E40623
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6tIQPEdko_3D for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:01:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9CA314061B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::103"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::103; helo=mout-p-103.mailbox.org;
 envelope-from=marek.vasut+renesas@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=k82BdaMP
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org
 [IPv6:2001:67c:2050:0:465::103])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9CA314061B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:01:02 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4k0TB16HcTzKnWD;
 Thu, 31 Dec 2026 15:00:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798725657;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=Lp4JK7VbaOjm3dcS5tteJl4y1FTjZEmovz0/B1Y2r2Q=;
 b=k82BdaMPh4J2o2THfFmYzRjFagdsEss9LaokY7Kdh6MwipGt3vqHDSbEHK/pnrngsmL/bG
 BGGSZrORcY7xv2iGkLOalOZZWw45kXGfp5p/IySzdbwComHJcYoKbncT1uYGugiLD56CrF
 AHSBdbyZX3Xh1uG94gwk6VlSe69232VCcWay4F/FiDU7yZZFfBFoxMog1cB8kh5qvLDV6R
 DT7uqC6NITW78/Ho5JYAe3Slx0oesB3KJGhPuKm9fkp/9CU8yRiKJCqW0fOmm6HYgKRsmJ
 xOXMXbEzklJDDexYlzhTziGtpevsw9dBASq2uIe9aBylpNF2nUCxAReePLoUwQ==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v2 1/3] net: nfs: Reorder nfs_pkt_recv()
Date: Thu, 31 Dec 2026 15:00:20 +0100
Message-ID: <20261231140054.240021-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: zhz8r78xew3ojxt156r9kfxk7a4chcbd
X-MBO-RS-ID: f7789d5d17049d5308a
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

Slightly change the formatting of nfs_pkt_recv() in preparation
for removal of nfs_send() call from this function. No functional
change.

Reviewed-by: Jerome Forissier <jerome.forissier@arm.com>
Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>
Cc: Shahriyar Jalayeri <shahriyar@byteray.co.uk>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
V2: Add RB from Jerome
---
 net/nfs-common.c | 129 +++++++++++++++++++++++++++--------------------
 1 file changed, 74 insertions(+), 55 deletions(-)

diff --git a/net/nfs-common.c b/net/nfs-common.c
index 06216cc3bcc..d2c4a161732 100644
--- a/net/nfs-common.c
+++ b/net/nfs-common.c
@@ -836,122 +836,141 @@ void nfs_pkt_recv(uchar *pkt, unsigned int len)
 	case STATE_PRCLOOKUP_PROG_MOUNT_REQ:
 		reply = rpc_lookup_reply(PROG_MOUNT, pkt, len);
 		if (reply == -NFS_RPC_DROP)
-			break;
+			return;
 		if (reply) {
 			net_set_state(NETLOOP_FAIL);
-			break;
+			return;
 		}
+
 		nfs_state = STATE_PRCLOOKUP_PROG_NFS_REQ;
 		nfs_send();
-		break;
+		return;
 
 	case STATE_PRCLOOKUP_PROG_NFS_REQ:
 		reply = rpc_lookup_reply(PROG_NFS, pkt, len);
 		if (reply == -NFS_RPC_DROP)
-			break;
+			return;
 		if (reply) {
 			net_set_state(NETLOOP_FAIL);
-			break;
+			return;
 		}
+
 		nfs_state = STATE_MOUNT_REQ;
 		nfs_send();
-		break;
+		return;
 
 	case STATE_MOUNT_REQ:
 		reply = nfs_mount_reply(pkt, len);
-		if (reply == -NFS_RPC_DROP) {
-			break;
-		} else if (reply == -NFS_RPC_ERR) {
+		if (reply == -NFS_RPC_DROP)
+			return;
+
+		if (reply == -NFS_RPC_ERR) {
 			puts("*** ERROR: Cannot mount\n");
 			/* just to be sure... */
 			nfs_state = STATE_UMOUNT_REQ;
 			nfs_send();
-		} else if (reply == -NFS_RPC_PROG_MISMATCH &&
-			   choosen_nfs_version != NFS_UNKOWN) {
+			return;
+		}
+
+		if (reply == -NFS_RPC_PROG_MISMATCH &&
+		    choosen_nfs_version != NFS_UNKOWN) {
 			nfs_state = STATE_MOUNT_REQ;
 			nfs_send();
-		} else {
-			nfs_state = STATE_LOOKUP_REQ;
-			nfs_send();
+			return;
 		}
-		break;
+
+		nfs_state = STATE_LOOKUP_REQ;
+		nfs_send();
+		return;
 
 	case STATE_UMOUNT_REQ:
 		reply = nfs_umountall_reply(pkt, len);
-		if (reply == -NFS_RPC_DROP) {
-			break;
-		} else if (reply == -NFS_RPC_ERR) {
+		if (reply == -NFS_RPC_DROP)
+			return;
+
+		if (reply == -NFS_RPC_ERR) {
 			debug("*** ERROR: Cannot umount\n");
 			net_set_state(NETLOOP_FAIL);
-		} else {
-			puts("\ndone\n");
-			net_set_state(nfs_download_state);
+			return;
 		}
-		break;
+
+		puts("\ndone\n");
+		net_set_state(nfs_download_state);
+		return;
 
 	case STATE_LOOKUP_REQ:
 		reply = nfs_lookup_reply(pkt, len);
-		if (reply == -NFS_RPC_DROP) {
-			break;
-		} else if (reply == -NFS_RPC_ERR) {
+		if (reply == -NFS_RPC_DROP)
+			return;
+
+		if (reply == -NFS_RPC_ERR) {
 			puts("*** ERROR: File lookup fail\n");
 			nfs_state = STATE_UMOUNT_REQ;
 			nfs_send();
-		} else if (reply == -NFS_RPC_PROG_MISMATCH &&
-			   choosen_nfs_version != NFS_UNKOWN) {
+			return;
+		}
+
+		if (reply == -NFS_RPC_PROG_MISMATCH &&
+		    choosen_nfs_version != NFS_UNKOWN) {
 			/* umount */
 			nfs_state = STATE_UMOUNT_REQ;
 			nfs_send();
 			/* And retry with another supported version */
 			nfs_state = STATE_PRCLOOKUP_PROG_MOUNT_REQ;
 			nfs_send();
-		} else {
-			nfs_state = STATE_READ_REQ;
-			nfs_offset = 0;
-			nfs_len = NFS_READ_SIZE;
-			nfs_send();
+			return;
 		}
-		break;
+
+		nfs_state = STATE_READ_REQ;
+		nfs_offset = 0;
+		nfs_len = NFS_READ_SIZE;
+		nfs_send();
+		return;
 
 	case STATE_READLINK_REQ:
 		reply = nfs_readlink_reply(pkt, len);
-		if (reply == -NFS_RPC_DROP) {
-			break;
-		} else if (reply == -NFS_RPC_ERR) {
+		if (reply == -NFS_RPC_DROP)
+			return;
+
+		if (reply == -NFS_RPC_ERR) {
 			puts("*** ERROR: Symlink fail\n");
 			nfs_state = STATE_UMOUNT_REQ;
 			nfs_send();
-		} else {
-			debug("Symlink --> %s\n", nfs_path);
-			nfs_filename = nfs_basename(nfs_path);
-			nfs_path     = nfs_dirname(nfs_path);
-
-			nfs_state = STATE_MOUNT_REQ;
-			nfs_send();
+			return;
 		}
-		break;
+
+		debug("Symlink --> %s\n", nfs_path);
+		nfs_filename = nfs_basename(nfs_path);
+		nfs_path     = nfs_dirname(nfs_path);
+		nfs_state = STATE_MOUNT_REQ;
+		nfs_send();
+		return;
 
 	case STATE_READ_REQ:
 		rlen = nfs_read_reply(pkt, len);
 		if (rlen == -NFS_RPC_DROP)
-			break;
+			return;
+
 		nfs_refresh_timeout();
 		if (rlen > 0) {
 			nfs_offset += rlen;
 			nfs_send();
-		} else if ((rlen == -NFSERR_ISDIR) || (rlen == -NFSERR_INVAL)) {
+			return;
+		}
+
+		if ((rlen == -NFSERR_ISDIR) || (rlen == -NFSERR_INVAL)) {
 			/* symbolic link */
 			nfs_state = STATE_READLINK_REQ;
 			nfs_send();
-		} else {
-			if (!rlen)
-				nfs_download_state = NETLOOP_SUCCESS;
-			if (rlen < 0)
-				debug("NFS READ error (%d)\n", rlen);
-			nfs_state = STATE_UMOUNT_REQ;
-			nfs_send();
+			return;
 		}
-		break;
+
+		if (!rlen)
+			nfs_download_state = NETLOOP_SUCCESS;
+		if (rlen < 0)
+			debug("NFS READ error (%d)\n", rlen);
+		nfs_state = STATE_UMOUNT_REQ;
+		nfs_send();
+		return;
 	}
 }
-
-- 
2.53.0

