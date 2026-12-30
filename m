Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAE8606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 04:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DI+PVtNW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0ei7vHx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C783606A6;
	Wed, 30 Dec 2026 04:57:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NVJ0mEQTPipf; Wed, 30 Dec 2026 04:57:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B7F1060687
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798606630;
	b=XaxxYlXE+Ulz8sAdtyM/SjMvcXkRoIdAwCRxZEgoOSCQyBGxNzoCWSIXTxplUo4KRnvv
	 is+tAYpwKfpz4oR47HoXoM+OmYCsIxv2nsZd9O7zVrlLIjB4GaDkqgU4wn/neGtwPHMdy
	 QIwxoj+M0HOn3KvBaBRiYkdBMMOts+hcTCRwPvUoJAQSJDfh8MwIICLFlUv3vk4/xlnGp
	 Gxu5Tu08AqUALLCj9WwtNh45AmL7aRKaDSzvSq4v1B41ADqNopVxTkRk8IIUltrKxHCtU
	 9U9/TnHkqoz6RuGcgM0Xx/X4WWPB3uDYNZLaiInKakz7oYjXgkOm99cSBc1FjzGeT5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798606630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=w9GAsVoum0YxX3149CDFKqRmInV74xmZxRYf5QZwYLk=;
	b=RFTCvl6KUCoqBaSI+yk22WMAhI/z4qscxQgTI+WpGtH0AbsPNTsz8NkeuJ99HwgkuDJf
	 dYTPClCTNlRwMJspP4JonGSK1KhMDtAglGTE5cUtyurl+KKOl+AuLNCsivkMdUpdkJeI7
	 7zjtRrV//fneeZiPvGLSG/OFpWMSt4Wrnqqxqp4Zj2hFmgpg9FIZAC/vnj5H+GqahLm2+
	 Rt70wkD6H8ntiggPvvYLlujXZkcD8cqJlFtSMddaI5gQkclMu7Ko82lnE3qozwUca2fl3
	 XL18igtJhdIhz80q1jzNcOuwG5T8QwA/3PJXfoThicHgGE5sZznEoJZ+NdwtIAa0R8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798606630;
	bh=w9GAsVoum0YxX3149CDFKqRmInV74xmZxRYf5QZwYLk=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=DI+PVtNWEtONGrBZqb8eLkWvxJvF6ywDofphGvrw2Fsz6rNsiQaztTQKZpHi7RtXM
	 qxd+CseUza0JDyfAcmtXmvTAtTFN0S+mzOwXDkufgrP7oU6n+IqkZlJmGQfYGLDJEe
	 SJ8vc/vtkwzb0eXs1VpKhHwOhoP2Q+gVb07fvpCCDTWIMA6eNJ31B9ByMY3OyPqbdL
	 a4M8qx7Jjj7nMtMahlK7M0B+VMSdHwsr4XvoO4UEq7glNSzcg0mbKTu+pZKpSmCHxD
	 Gj6XFfjQ1rYsayXzAUo2EV4GxQ7ZszUSLMPN45qmmFHEQ08gJDOxDnazU7sBZKdNW3
	 Cju2P+ZI5EngA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7F1060687;
	Wed, 30 Dec 2026 04:57:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D918D32
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 33396403F5
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5UbVd9t5MTKo for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 04:57:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 78A394034F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=G0ei7vHx
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 78A394034F
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 685134238C;
 Wed, 30 Dec 2026 04:57:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D5B2D1F000D9;
 Wed, 30 Dec 2026 04:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798606627;
 bh=w9GAsVoum0YxX3149CDFKqRmInV74xmZxRYf5QZwYLk=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=G0ei7vHx4dbj9weqqvqVzgr17Htn8Wf/gLf2pFRxhnwz8r1bTxCcgBHV7efoCm1KQ
 7nt+Rnh4hrCL+rj7J1qiBGi8kiSSZirN8R6BKFrUwmdlC5bOcSkI1XA2BpuEYuhXjx
 ffhs4UeouOYxLf5DOyq+OWauB9T8eX2ThxojiE0J8KC7xKZh3QqH6JwwpBn/8qxTOP
 WQ1uY6MWrvx4UhFHvcfH/IJDXWEJWImHZhuw6pFYe4SQ8n7H+v/AMysfo2twX8kWfP
 nzWI6X1bU1CpU1fFPtr94r/bhbqgrTSZc1YV5ixEBslcl4g/XA9VpQjMa3+w7joFhr
 RqJS72tpFeHXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 65C0B589C4;
 Wed, 30 Dec 2026 04:57:06 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 30 Dec 2026 04:57:04 +0000
Subject: [PATCH] net: mvneta: return the RX buffer after the packet is
 processed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-b4-mvneta-rx-free-v1-1-d4437f907b85@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avErBsojciuEi3UxppFFmNIEN09a
 fkW/z+QSJgSjNUDQpkTH7GgrSvwm40rIS/FoBrVt0o36Drcc6TLotwYhAi90844482gOyjdKRT
 4/p/T/L4fyEtBlWMAAAA=
X-Change-ID: 20261230-b4-mvneta-rx-free-cb3b9b9c9834
To: Stefan Roese <stefan.roese@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Thomas Perrot <thomas.perrot@bootlin.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3122; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=jfxLheZ0qRfvTyrUOuvAvA/3Yr2aDWWV2Hg4HSBkG8U=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkm/Yra8y+9EpJeJbdv67tttx16dEKcZM9P0Vww48r7T
 zysx3h4OkpZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBE3n9kZLjbvXL51DsvXrTK
 2E/U3XpY9OVcxX6dg99MeLb/kd1ZsK6DkeEaM+vJ05NPxh05x5ToLnPw4k8vU+eSecXzLO9XzT1
 /0ZkPAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

mvneta_recv() gives the descriptor back to the hardware before the
network stack has read the packet. When the ring is full, the next frame
is written over the packet that is still being read.

The TCP checksum turns most of these into retransmissions, but not all:
large downloads are occasionally corrupted.

Add free_pkt() and return the descriptor there. Return -EAGAIN when
there is no packet, so that free_pkt() is not called.

On Helios4 (Armada 388), downloading 600 MiB with the lwIP wget at
1 Gbit/s, a debug counter in the driver showed about 3% of the packets
overwritten while in use, now none. With a file whose TCP checksum stays
valid when parts of two segments are mixed, 3 of 3 downloads were
corrupted, now 0 of 10.

Fixes: e3b9c98a23ca ("net: mvneta: Convert to driver model")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
Tested with the lwIP and the legacy wget. Not tested with a DSA switch.
---
 drivers/net/mvneta.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/net/mvneta.c b/drivers/net/mvneta.c
index 3c0848fad7e..e0474fb2d8e 100644
--- a/drivers/net/mvneta.c
+++ b/drivers/net/mvneta.c
@@ -1512,7 +1512,7 @@ static int mvneta_recv(struct udevice *dev, int flags, uchar **packetp)
 	struct mvneta_port *pp = dev_get_priv(dev);
 	int rx_done;
 	struct mvneta_rx_queue *rxq;
-	int rx_bytes = 0;
+	int rx_bytes = -EAGAIN;
 
 	/* get rx queue */
 	rxq = mvneta_rxq_handle_get(pp, rxq_def);
@@ -1533,10 +1533,7 @@ static int mvneta_recv(struct udevice *dev, int flags, uchar **packetp)
 		if (!mvneta_rxq_desc_is_first_last(rx_status) ||
 		    (rx_status & MVNETA_RXD_ERR_SUMMARY)) {
 			mvneta_rx_error(pp, rx_desc);
-			/*
-			 * Only mark one descriptor as free since only one
-			 * was processed, same as the success path below
-			 */
+			/* free_pkt() is not called after an error */
 			mvneta_rxq_desc_num_update(pp, rxq, 1, 1);
 			return -EIO;
 		}
@@ -1551,17 +1548,21 @@ static int mvneta_recv(struct udevice *dev, int flags, uchar **packetp)
 		 * located in a uncached memory region
 		 */
 		*packetp = data + pp->dma_base;
-
-		/*
-		 * Only mark one descriptor as free
-		 * since only one was processed
-		 */
-		mvneta_rxq_desc_num_update(pp, rxq, 1, 1);
 	}
 
 	return rx_bytes;
 }
 
+static int mvneta_free_pkt(struct udevice *dev, uchar *packet, int length)
+{
+	struct mvneta_port *pp = dev_get_priv(dev);
+	struct mvneta_rx_queue *rxq = mvneta_rxq_handle_get(pp, rxq_def);
+
+	mvneta_rxq_desc_num_update(pp, rxq, 1, 1);
+
+	return 0;
+}
+
 static int mvneta_probe(struct udevice *dev)
 {
 	struct mvneta_port *pp = dev_get_priv(dev);
@@ -1652,6 +1653,7 @@ static const struct eth_ops mvneta_ops = {
 	.start		= mvneta_start,
 	.send		= mvneta_send,
 	.recv		= mvneta_recv,
+	.free_pkt	= mvneta_free_pkt,
 	.stop		= mvneta_stop,
 	.write_hwaddr	= mvneta_write_hwaddr,
 };

---
base-commit: 1f8da958b8a043e343d6e4e20cde117f9b456116
change-id: 20261230-b4-mvneta-rx-free-cb3b9b9c9834

Best regards,
-- 
Igor Velkov <iav@iav.lv>


