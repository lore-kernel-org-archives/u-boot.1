Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0264606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pWexTzpO;
	dkim=pass (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=dwAdFB2L
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 95139408AF;
	Mon,  7 Dec 2026 13:15:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i9aZgeeXNvUd; Mon,  7 Dec 2026 13:15:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 963A9407CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649343;
	b=eVa8cpmrqNcr1l+DGUzQTW1ao38LyjU+6SgsvjoUWEo9FAMVeeS21olpTkTP8XaYYSKn
	 KJwakdZDR1yWYQH2HMJ8oOCAuVjQKhNw9gDivA7O2S7cDgwF/tszD2XN7cLbJZiyZzbi9
	 TDNKAVmzkcPeY0fG4dSw4/RefcTWe3X8W6f1C17pQTDo48LTcz5zqkJD7Iai9+GP4fISF
	 fEt+ZbMCpCidB8ac0nTK1tbIfBZQ4lVW9SWDU8qlWGp6A0moM8ECeXN20UGKIT8A3L8L0
	 eEC8VeYBIkV02UPZB2n6gUArhfSH8ZTpPcIS63Tw8o13Kls9rdIy7/DuGD9ZZJzG0IA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TgiXPVq0usz/JlCLDZYw7ZWU1HuFNpEbELtCDfD/jE0=;
	b=Ez9NBNzzkQm3YheHfM2h/FZOPnhBmjOLLfjh1l5mHHIIpxtlOFR/5l7YHyNXduKZJiSS
	 oRjL9dqiiOE5pGFB1RVSz3Z2EK6kgbJJWsvkdpMcx0pYKlldHy+oTOClFqEaLE+hO385v
	 uqmtrz+AaBejhvrIxmY6SzDubP2HTo8CyV6U9iQcuD998w9arTbRZWjyU/eJbMQRz8Aie
	 IOLU3CusVD2JcCYo1cwZ7ADtvMg+x9KSzQ2gIR+6RFLJ6sV+LnlkUcs7LNvG4YEZAjESw
	 PF/EbIZ94aFqfyDJVWnM1SfQpiDtq5kkd/zlMwCMS2Ao/56S3iZw8CT0CxLFy05UDRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=rambler.ru;
	spf=fail smtp.mailfrom=rambler.ru;
	dkim=pass header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=dwAdFB2L;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649343;
	bh=TgiXPVq0usz/JlCLDZYw7ZWU1HuFNpEbELtCDfD/jE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pWexTzpOPmhuEGwK7NT2oppaSm0jaGCMXi1I5KTO4k1kiAPCfya7lgKaKV1e9u19C
	 fTaitqMGdHBOgPfh7twdZdl8zh+/uANV1qsXHPe2esWBAJrYMRu5rV3iHLXIpj8HFJ
	 ZxXhMqyZc3Yz3cwpPljBJsKJEXStvcDjfrKsRoK3Irw4jmYa+d7PQ7nsl+0wiWl4AN
	 MvKShMsrK/jDCTLZbYhSXuzzljC96NKScdj2/h/9kVj/Y4jQ1ypD3AnX7OLuPIQQlg
	 Jc2zp9yIRkEbIL8rh+0M/GIt3FsI02KD3h2Y1OOHWa4cPiXVZ7nj8cigzfrxqwRSTF
	 AUs6mROzxaOaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 963A9407CD;
	Mon,  7 Dec 2026 13:15:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0310025C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:11:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E92FA4068C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:11:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PvY5Q_MVhlIg for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:11:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73F794068E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=minimumlaw@rambler.ru; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=rambler.ru
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=rambler.ru header.i=@rambler.ru
 header.a=rsa-sha256 header.s=mail header.b=dwAdFB2L
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 73F794068E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:11:19 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 07DE6844F6; Mon,  7 Dec 2026 11:11:18 +0100 (CET)
Received: from carlos101.mail.rambler.ru (carlos101.mail.rambler.ru
 [81.19.78.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 0C78083108
 for <u-boot@lists.denx.de>; Mon,  7 Dec 2026 11:11:11 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=minimumlaw@rambler.ru
Received: from localhost (localhost [127.0.0.1])
 (Authenticated sender: minimumlaw@rambler.ru)
 by carlos101.mail.rambler.ru (Postfix) with ESMTPA id 7A7381206DFF;
 Mon,  7 Dec 2026 13:11:08 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
 t=1796638268; bh=TgiXPVq0usz/JlCLDZYw7ZWU1HuFNpEbELtCDfD/jE0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dwAdFB2L6mhlJAn2Xp/Zt7nbSpgqh7EoXZIQqPMMlBhNoK+2rVP9nMW+al/ATJc5t
 sWGdp4W3TlK1yTCM58QSCuI7B+Snj2AWCi8qJQF7F/EanoW9GL7n/YghXa57oMx624
 s4G+AR6JX9pu1ynYEfrBWupoV4UFuA7HCxoYGnPk=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: u-boot@lists.denx.de
Cc: kever.yang@rock-chips.com,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 3/4] video: rockchip: vop2: wire up rk_vop2_bind and clamp
 timings to MAX_XRES/MAX_YRES
Date: Mon,  7 Dec 2026 13:10:58 +0300
Message-ID: <20261207101059.238603-1-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207095117.236795-1-minimumlaw@rambler.ru>
References: <20261207095117.236795-1-minimumlaw@rambler.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Connect the common rk_vop2_bind() handler to the RK3568 VOP2 driver so
that the video uclass knows the maximum framebuffer size
(CONFIG_VIDEO_ROCKCHIP_MAX_XRES x CONFIG_VIDEO_ROCKCHIP_MAX_YRES) during
binding.

Additionally, clamp display timings read via EDID in rk_display_init()
to CONFIG_VIDEO_ROCKCHIP_MAX_XRES and CONFIG_VIDEO_ROCKCHIP_MAX_YRES,
falling back to standard 1080p or 720p timings when a connected display
reports a higher native resolution (e.g. 4K when the framebuffer budget
is restricted to 1080p).

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 drivers/video/rockchip/rk3568_vop.c |  1 +
 drivers/video/rockchip/rk_vop2.c    | 32 +++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/video/rockchip/rk3568_vop.c b/drivers/video/rockchip/rk3568_vop.c
index 6027e0ce45..47c7c4ef5f 100644
--- a/drivers/video/rockchip/rk3568_vop.c
+++ b/drivers/video/rockchip/rk3568_vop.c
@@ -235,6 +235,7 @@ static const struct video_ops rk3568_vop_ops = {
 };
 
 U_BOOT_DRIVER(rk3568_vop) = {
+	.bind		= rk_vop2_bind,
 	.name	= "rk3568_vop",
 	.id	= UCLASS_VIDEO,
 	.of_match = rk3568_vop_ids,
diff --git a/drivers/video/rockchip/rk_vop2.c b/drivers/video/rockchip/rk_vop2.c
index ffb6144be5..2be7fb6b94 100644
--- a/drivers/video/rockchip/rk_vop2.c
+++ b/drivers/video/rockchip/rk_vop2.c
@@ -409,6 +409,38 @@ static int rk_display_init(struct udevice *dev, ulong fbbase, ofnode vp_node)
 			debug("%s: Failed to read timings\n", __func__);
 			return ret;
 		}
+
+		if (timing.hactive.typ > CONFIG_VIDEO_ROCKCHIP_MAX_XRES ||
+		    timing.vactive.typ > CONFIG_VIDEO_ROCKCHIP_MAX_YRES) {
+			debug("%s: Mode %dx%d exceeds max %dx%d, using fallback\n",
+			      __func__, timing.hactive.typ, timing.vactive.typ,
+			      CONFIG_VIDEO_ROCKCHIP_MAX_XRES,
+			      CONFIG_VIDEO_ROCKCHIP_MAX_YRES);
+			if (CONFIG_VIDEO_ROCKCHIP_MAX_XRES >= 1920 &&
+			    CONFIG_VIDEO_ROCKCHIP_MAX_YRES >= 1080) {
+				timing.pixelclock.typ = 148500000;
+				timing.hactive.typ = 1920;
+				timing.hfront_porch.typ = 88;
+				timing.hsync_len.typ = 44;
+				timing.hback_porch.typ = 148;
+				timing.vactive.typ = 1080;
+				timing.vfront_porch.typ = 4;
+				timing.vsync_len.typ = 5;
+				timing.vback_porch.typ = 36;
+			} else {
+				timing.pixelclock.typ = 74250000;
+				timing.hactive.typ = 1280;
+				timing.hfront_porch.typ = 110;
+				timing.hsync_len.typ = 40;
+				timing.hback_porch.typ = 220;
+				timing.vactive.typ = 720;
+				timing.vfront_porch.typ = 5;
+				timing.vsync_len.typ = 5;
+				timing.vback_porch.typ = 20;
+			}
+			timing.flags = DISPLAY_FLAGS_HSYNC_HIGH |
+				       DISPLAY_FLAGS_VSYNC_HIGH;
+		}
 	}
 
 	/* Set clock rate on video port to display timings */
-- 
2.53.0

