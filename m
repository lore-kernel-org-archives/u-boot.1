Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2795A606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yCIG077e;
	dkim=pass (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=JCTxCrid
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1C5D60716;
	Mon,  7 Dec 2026 13:15:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ov0ljIq-2RsW; Mon,  7 Dec 2026 13:15:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 10F526072E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649342;
	b=CQMOqOxOkoQb6ojiAcaTc2EEuAYF5D5ApYPJXpoPkV8KY0ynQfkP8fVTX+3Mcql16LzZ
	 9CyxW4G+oYbOsfxcXxGfuRClwYFJRQtu+KA/Uoh75Hl7IrtrZgVEg2iOMKHL3QVOrYE6L
	 FTJw4ilKj3OU6FOIxGaO/UzD2Sj5yOKrF0E0ivhtoGnWlAp26EJmIbldmTyftdq9oEyiC
	 RmzP7ByullEC96tO0daMskywMexCA/lCxnME2tOoaMzFfUrLb169AbsaempeF1e9amJj/
	 HTvu3j+JRNRLJJwy21To/FM7n3EJklv9vjpLDFTABldV52+UAJnMe980WmGH5JBRJYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649342;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FEpRtQNYPGVqGBdHG1GSY65hOJFgvZSGS7VrsEaVcv0=;
	b=ChOYicePkctUy0xtdMmuCEg2WQH0FUJVnb35K7r8sS+vQRlHCzuRBDl0iyzYSRDtlztt
	 6npmO3GdkJQ66/xj7ZTlPzTXpxsx0kiDQ3DqwdmAZzihlvq3sOMuu68+V4UaLnUoL7QCn
	 0r8e55gSiLsSNeOcjA/F1dJS7IkzScxRuECQHKJzmbSZhZ70KBYyOFQw6MR7yavCRq91t
	 x0k830zbMiu7aOr6MwMj5vG/M0oedMVG/t8hu4Qw8ssQqo25rspsoBzXoOATvrNj+yV8h
	 Q+JFUsyCYSpzqD8M5LtBtYeTwF66wetp6KZ5YD0jc8T9syFj4ytEBfPQyQcsnvQ0wEQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649342;
	bh=FEpRtQNYPGVqGBdHG1GSY65hOJFgvZSGS7VrsEaVcv0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yCIG077eQzBqk76ah9maWZAoGRuQoy+plb1Eyh5cg+i6kmYokZDqHFmMP26SgBZlO
	 FXkBdhbDiHwGOA2rOMkwDGSicMfodR3NBITcJMfNB6mVKy/9bPAMS6loRiZnRm5BTq
	 LFrSCw0u6x4fm5HROljQyuCCF04VQ3+yWQtIT/ybBH1bZl5Ti2ToT+3IRHpYQTpZBC
	 RMEXdo6QTEJfZOhSjuCgX5dPZbO0KtscQBTYMcwf6P2Coetf+efrMthw1A8nKqV3yu
	 qehFS8B3sSosgB1AH+Fpjdxdvy90PW2IcAex8ZbbA44DbuBeMzIXvWGlbsCPFwGwX0
	 BeaoAJeKNHoCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 10F526072E;
	Mon,  7 Dec 2026 13:15:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6329895F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:52:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 60F51400C2
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:52:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ntslaW7sEEJ for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:52:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AB80540070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=minimumlaw@rambler.ru; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=rambler.ru
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256
 header.s=mail header.b=JCTxCrid
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AB80540070
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:52:00 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 3F2E883108; Mon,  7 Dec 2026 10:51:58 +0100 (CET)
Received: from carlos101.mail.rambler.ru (carlos101.mail.rambler.ru
 [81.19.78.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 44A8E83108
 for <u-boot@lists.denx.de>; Mon,  7 Dec 2026 10:51:51 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=minimumlaw@rambler.ru
Received: from localhost (localhost [127.0.0.1])
 (Authenticated sender: minimumlaw@rambler.ru)
 by carlos101.mail.rambler.ru (Postfix) with ESMTPA id 684531206DC4;
 Mon,  7 Dec 2026 12:51:50 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
 t=1796637110; bh=FEpRtQNYPGVqGBdHG1GSY65hOJFgvZSGS7VrsEaVcv0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=JCTxCrid+a21tImVywy0GTmgx/yZeqVwXGXsjn5d65/HCRO/j5rwApQqeZ58OuIxJ
 20nDYRoa+T8KcKlNx8N6INm+QUofiD29qkeN9KXckxuDYYonzZzrR0XRvKvztEchdu
 S2xuKbqksbReiebdhwkpgA5XB4NXhxquKOIJxQmo=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: u-boot@lists.denx.de
Cc: kever.yang@rock-chips.com,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 2/4] video: allocate framebuffer in pre_probe if drv->bind
 sets plat->size
Date: Mon,  7 Dec 2026 12:51:15 +0300
Message-ID: <20261207095117.236795-3-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207095117.236795-1-minimumlaw@rambler.ru>
References: <20261207095117.236795-1-minimumlaw@rambler.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam: yes
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In Driver Model, uclass_post_bind() is invoked before the driver's own
bind() callback. When a video driver is bound after relocation and
calculates its required framebuffer size inside drv->bind() (such as
rk_vop2_bind()), video_post_bind() sees plat->size == 0 and skips
allocating plat->base from the reserved [gd->video_bottom, gd->video_top]
window.

Add a video_pre_probe() hook that claims the framebuffer from
uc_priv->video_ptr once drv->bind() has populated plat->size and before
drv->probe() programs the hardware DMA base address.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 drivers/video/video-uclass.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/video/video-uclass.c b/drivers/video/video-uclass.c
index 228d6bacc5..b64ec7f2c1 100644
--- a/drivers/video/video-uclass.c
+++ b/drivers/video/video-uclass.c
@@ -741,6 +741,34 @@ static int video_post_probe(struct udevice *dev)
 	return 0;
 };
 
+/* Before probe, allocate buffer if drv->bind set plat->size after post_bind */
+static int video_pre_probe(struct udevice *dev)
+{
+	struct video_uc_plat *plat = dev_get_uclass_plat(dev);
+	struct video_uc_priv *uc_priv = uclass_get_priv(dev->uclass);
+	ulong addr;
+	ulong size;
+
+	if (!(gd->flags & GD_FLG_RELOC) || plat->base || !plat->size)
+		return 0;
+
+	if (!uc_priv->video_ptr)
+		uc_priv->video_ptr = gd->video_top;
+
+	addr = uc_priv->video_ptr;
+	size = alloc_fb(dev, &addr);
+	if (addr < gd->video_bottom) {
+		printf("Video device '%s' cannot allocate frame buffer memory - ensure the device is set up before relocation\n",
+		       dev->name);
+		return -ENOSPC;
+	}
+	debug("%s: Claiming %lx bytes at %lx for video device '%s'\n",
+	      __func__, size, addr, dev->name);
+	uc_priv->video_ptr = addr;
+
+	return 0;
+}
+
 /* Post-relocation, allocate memory for the frame buffer */
 static int video_post_bind(struct udevice *dev)
 {
@@ -794,6 +822,7 @@ UCLASS_DRIVER(video) = {
 	.name		= "video",
 	.flags		= DM_UC_FLAG_SEQ_ALIAS,
 	.post_bind	= video_post_bind,
+	.pre_probe	= video_pre_probe,
 	.post_probe	= video_post_probe,
 	.priv_auto	= sizeof(struct video_uc_priv),
 	.per_device_auto	= sizeof(struct video_priv),
-- 
2.53.0

