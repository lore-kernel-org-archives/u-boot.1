Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38CB606A68D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qt+UbAhF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q8eNobCy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 825BD409F1;
	Wed,  9 Dec 2026 02:17:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z-4ApGhE17a5; Wed,  9 Dec 2026 02:17:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C5930406F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782666;
	b=Af4bZ1Q0t83EfRWoMqAu3KI5JF922AZqvgQWF+puPwatIDLuqeA0aB/qBfAQkUax8ycB
	 wNJGhwD3IJOl0DRLh2jcWTa8nLAQNFiu29isignaLGs+sjb9vm1K2oS3eKg5of4P06D/W
	 sadZ5WAGzKzEXgqM2tVHqrrmKXj4Be2BwmBkHkK3InTsWaAOXwdwHIERDqCogXWW6W06K
	 S/DUnWIfzmCpSR7FtHE6tKdsiF1t4BnXRJlCpkhmlaYLu1CNwYGSpKWZ09b90WDSBz8vZ
	 kxufRkl9+2HoyKGDGH6H52aXujS49iWgF4XYqBRGFg+wHtpZ9dwbVmGmx+1lhIakgMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782666;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eEjMRvsozWhsQd7SxU/zcJmPOu3vY8gTuoJykAJn7mY=;
	b=dgmFpqaPcwiSrLe9LXY/J7Ek64/6re8SFflLUONWHbhJ5SQl2Te5OaF/oS3nnL5uYTXe
	 wThSvX+sSl1D5l+STNpXrK0vC1B7zr+LTdXkHF0c1ktDOnW+2gAMe3rs9vx6DdUCTcxTc
	 nXXkOEgVLTmZ6C0Q8Ipb5WfP4YQMQDXDacV/Jo2j/RGVjNHi1uIMTdUV7kwCufZmeFgS6
	 EGr5SOtqewXsMMpTT05CK/YdJBkT0RaMBwIWZ/fK0nRMR7iyRCDHFBag1uFGcEX7Wnw6c
	 UdZNqqFqzK10HYn96gnGtB2hpmN0bXC2OIdLlSj9qnk18PTLEjwqAiMmmmMoglXuAEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782665;
	bh=eEjMRvsozWhsQd7SxU/zcJmPOu3vY8gTuoJykAJn7mY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qt+UbAhF2lXhw1+yk+nslWBL4/MCqMW18u3sW0wOqmgEbNA0es1cfxCY6MnemvtBY
	 9mMdZvmjqw/G8Zl92UOoOIHlkIIrmwIR7ySZkrQmUaml1+cBquWu8pLIofqv724mwJ
	 VeOHlJV4IDkrhokoCbgaNdnYqAgGrDagwRZAkvmprd7aYuzdQLQeaWeGN0LsKOYSRd
	 tN39+xJ6ozEBEjjaBFLOOrS8Jb5/sN1XHu6gKN6otqttfs2d+r8cOmAKTI3PA9CArR
	 ZgX1rEmkuvYCAl79U/aoH9SVtdkJHtJXHLYkFMduwO471aZ7X6uEdUiBQaKkdCyKki
	 ZcqmbVo+sIWsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5930406F2;
	Wed,  9 Dec 2026 02:17:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 91EF01C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7FD5F606CF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mowyB_JCk0EE for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:03:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C1BE606CA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::7f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::7f; helo=mta1.migadu.com;
 envelope-from=peng.fan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=Q8eNobCy
Received: from mta1.migadu.com (out-127.mta1.migadu.com
 [IPv6:2001:41d0:203:375::7f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7C1BE606CA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:28 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=TSMlLyoXOnecdgasHzQ6/J8WtS1+Uol7TQ+eCWdcAvs=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796742207; v=1; x=1797347007;
 b=Q8eNobCyD+u8G6H3XWP/0L7YqH1D+oPPWJT6luX/dCAWsLoCC+5axOrurYK69XtOuyfC4/P0
 g3GItwhEld6tEaFoQXlP+ghJ0KCUsTeAXKojARpWQv6OjcBFx6j3ZQTHdCqZmlzf3WckdKb52/Y
 iX266iAv/KGi8WCDwIiZzMCM=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 744cf6972bb8838a;
 Tue, 08 Dec 2026 15:02:24 +0000
X-Mizu-Trace-ID: 744cf6972bb8838a
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Tue, 08 Dec 2026 23:01:53 +0800
Subject: [PATCH 4/5] nvme: simplify nvme_alloc_queue() error paths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-cleanup-api-v1-4-564d6afd34d8@nxp.com>
References: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
In-Reply-To: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Bin Meng <bmeng.cn@gmail.com>, 
 Torsten Duwe <duwe@suse.de>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Fan <peng.fan@nxp.com>

Use cleanup helpers for the queue structure and its completion and
submission buffers instead of the free_nvmeq and free_queue labels. The
buffers are transferred to the queue with no_free_ptr() once they are
allocated and initialized, and the queue itself is returned without
triggering its cleanup.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/nvme/nvme.c | 38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
index bd359aab509..18a417649f6 100644
--- a/drivers/nvme/nvme.c
+++ b/drivers/nvme/nvme.c
@@ -253,26 +253,33 @@ static int nvme_submit_admin_cmd(struct nvme_dev *dev, struct nvme_command *cmd,
 static struct nvme_queue *nvme_alloc_queue(struct nvme_dev *dev,
 					   int qid, int depth)
 {
+	struct nvme_queue *nvmeq __free(free) = malloc(sizeof(*nvmeq));
 	struct nvme_ops *ops;
-	struct nvme_queue *nvmeq = malloc(sizeof(*nvmeq));
+
 	if (!nvmeq)
 		return NULL;
 	memset(nvmeq, 0, sizeof(*nvmeq));
 
-	nvmeq->cqes = (void *)memalign(4096, NVME_CQ_ALLOCATION);
-	if (!nvmeq->cqes)
-		goto free_nvmeq;
+	struct nvme_completion *cqes __free(free) =
+		memalign(4096, NVME_CQ_ALLOCATION);
+
+	if (!cqes)
+		return NULL;
+	memset(cqes, 0, NVME_CQ_SIZE(depth));
+
+	struct nvme_command *sq_cmds __free(free) =
+		memalign(4096, NVME_SQ_SIZE(depth));
+
+	if (!sq_cmds)
+		return NULL;
+	memset(sq_cmds, 0, NVME_SQ_SIZE(depth));
+
+	nvmeq->cqes = no_free_ptr(cqes);
+	nvmeq->sq_cmds = no_free_ptr(sq_cmds);
 	nvmeq->cq_dma_addr = dev_phys_to_bus(dev->udev,
 					     (uintptr_t)nvmeq->cqes);
-	memset((void *)nvmeq->cqes, 0, NVME_CQ_SIZE(depth));
-
-	nvmeq->sq_cmds = (void *)memalign(4096, NVME_SQ_SIZE(depth));
-	if (!nvmeq->sq_cmds)
-		goto free_queue;
 	nvmeq->sq_dma_addr = dev_phys_to_bus(dev->udev,
 					     (uintptr_t)nvmeq->sq_cmds);
-	memset((void *)nvmeq->sq_cmds, 0, NVME_SQ_SIZE(depth));
-
 	nvmeq->dev = dev;
 
 	nvmeq->cq_head = 0;
@@ -287,14 +294,7 @@ static struct nvme_queue *nvme_alloc_queue(struct nvme_dev *dev,
 	if (ops && ops->setup_queue)
 		ops->setup_queue(nvmeq);
 
-	return nvmeq;
-
- free_queue:
-	free((void *)nvmeq->cqes);
- free_nvmeq:
-	free(nvmeq);
-
-	return NULL;
+	return no_free_ptr(nvmeq);
 }
 
 static int nvme_delete_queue(struct nvme_dev *dev, u8 opcode, u16 id)

-- 
2.56.0

