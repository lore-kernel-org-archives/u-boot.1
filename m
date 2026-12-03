Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B10606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TzmC/ggm;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TrzVVpEz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B711867F1;
	Thu,  3 Dec 2026 17:20:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GN3QkUb0U76H; Thu,  3 Dec 2026 17:20:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD1BC867AC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318406;
	b=juhmtVjSteuCWLWmZbx+t1fzvCRuPJqUnx3BFuBAt3f1aXFf/8xtrEGw4LxURbKZ/V5q
	 0Gf8DfvwoT5K45a0EUga/mStW5xW8TrYYz4ZXMQzq/aLgCn22CSXQTOseQ8Nb429CB2h/
	 pXq3d8+sCym2vAq/JC8pKP/y5hEkZbDwePd57+SxCHO1Lt9PKf/9B+RUqnHTRXLWSXDKM
	 l5naJ/XGn3N5mCHng3J6bRvXC3zLWUJ8tGZLh+FiAZD/eFullaQwI3PPNKJPwUSrWmx7l
	 5fTCSU54h78FDtSXHiubaUHx3mN1aMwAx8N6XTYBP5X9/REt0XQDNMlvAtzIAAkhU9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pUUgMRA1HlPbUyIGU0KnoteMfe7JB8CspziXcoVjGA0=;
	b=EZirZwqFmMYuj4tYoFnaPGMZlzOr7hJqZO+Tk1/vippvXnkAzotB3urhtlG9O+U+Z33r
	 N0gE6HhX0IkSLwGvPSnexSFvExNnwfmIiRrQpAElT6SRZal4dLsD6DS3Qq0WuPDaBoq77
	 0vdIyj1c6B81iCTsYtJMXbSssI1bYdRH6qNQ+sXQ9eA7NEyqmBT96LeUUfnvOcLxfSlWq
	 Z97u6hJafDyAJAejyjo1U7ZJltF9LgBKtWnGD3m4R96KlTbehX0VzTz4pE0oR8pPF92TC
	 Q67eDQ4RwobHpZcz8B8yiuxxFmGV3sFzCePZn8+eVP1slhlGDtyhMOngC/AREDYNmrQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318405;
	bh=pUUgMRA1HlPbUyIGU0KnoteMfe7JB8CspziXcoVjGA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TzmC/ggmUNB7BfGb0Khkheil7MDkTMLEmkMm4mJX9B+JeTgDBszLR+ziNQMhXrobH
	 0G8wkMWKdgRqo/ui3HOzmNCKtJfv5q9C3NxGK4pd6qQe5p/NCGJkAeaYuho5Ntk216
	 avYwV0el/SsAjHGru/cavevzj4qQMfYKVWNFWRwHfVoof75DIjCG9PuOaHLJkpilBN
	 5Uy5gj4mhx4PAbIodSYP0tK+a6KW7aDVKoDJObMWWGLffEQUmI4CDehJWqXd5+04+b
	 bFaQYwrJNtMP+rzhpCOpQXS/5a0InzzF//nE9da7jTPtb9Y3iRCyvof1cS3o7ya/b8
	 zy24V5MM4LM+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD1BC867AC;
	Thu,  3 Dec 2026 17:20:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C6E412C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AD20F40486
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tpi0Nj7WBywA for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B3E240567
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=TrzVVpEz
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8B3E240567
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:38 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so68181f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318376; x=1796923176;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pUUgMRA1HlPbUyIGU0KnoteMfe7JB8CspziXcoVjGA0=;
 b=TrzVVpEzVnEe1UL6bNHnBiYl9Wf5MINcC/nN12MHFqF2Z3wv0pWXCIRhdU6eI90JY9
 NdfVEs6tvjMw2053AZp+j8ZsKX5UXvkJSiBYAsYaxYDpalsNCi9xhxc8PGl9hu9pIT0S
 E5pc+zRzO2SbESDgqf2rHhm9Gl1h3L2sKm8GM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318376; x=1796923176;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pUUgMRA1HlPbUyIGU0KnoteMfe7JB8CspziXcoVjGA0=;
 b=OfeEIQj8BiW/mKi97tz3dIMTT5j4ltWwiIDPqksukeRz5K8VhYqTM+2tC9hcXShtaH
 VtgXZUGb4ZO2anDf6sMTb+JrcFwzeaW0xF/WGyS5Va7HVPN7uO96ceh5nCJYdTO3lOgl
 UnOLWvoHKd3pCinIxYifGhnIIOkBQMYNuavQmBLLc3Pl5sWEJ1QVN/qT5R0t6XyKQanT
 2HXU3QOQUT5PjLDspU4kQg8PMvGoJooYYW68eGXoCPpP9fA4dKbCvAjakLkSoUxmfRQ/
 A8QpJcS5KywyZSgxQ67WRoqFqnNzXwTg+yI2x8v9jTZixJoiJLj2CNMerPKyShuqw4Uk
 qNMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG3vPK3CZ2sM1xsGMMktXWA8eQjnGZO6/J+cQA9gpcFWjBl5Ki9F2tH9dvoFbW+0FOud7XmUxo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/UZqcsvE7EqTIduNvtCihggA4ZfvD42NrbLtpraF22cJkChq1u
 woOWrZ7xHVS55lX1YdOGM5YHEC0EHeTlkOHsOvabu1DllQmrzt6O9+4pkZu/hiF4hVWxMgz0XD0
 pMoEg
X-Gm-Gg: AZFdTZddvaA0qAG2NbrKBMjUWnCAtPxzUgEoWzL7+cXy12CsHw/P04ED6O/uKnhi8W7
 WchGMFsZGeoHFTRuBzMr/+0ReHmg1+PPLr4uFd7MiJueHls+ZQ/xD5uX1yKyFjx9mZMV+xxXoz+
 vO3aaCI7NGbbzrs5bay+MYUjESBs+cdEz+Ges3IDFpfyJpurT+plR46ccGskz2ZZ5kzdAUAdFAg
 CnqVAop67cTIkwOxM3yN9ObZQBd+OofAHsJG3acTO+4tne4q655/H8O4LrGBmvyXHtHvcPliEN/
 f50+kIOH3e3cXKYorPFmhFUN5DQZrm57MI7j9NU8o+EN878PjdIFxHVZUX3/M11NeVTjKDMha5+
 crQAn7Cucwl0PizSoYApoSsH9/etjMUzHAssXn++4qSHBYG7gCmUWoAFNWMcn4NVCp/STen6Es8
 RN7V6EOE1RDLZgkh+ZyXqr/flSGcKdS0y1JrahqRTi/DbDWfzfJ2BEfOQtNfipT3iKH9Z9Y/vPo
 5DpCReKGvbDfDic4alxOmtx5PKuyj5KTyTKichR9QLUQbSWiraK3lYQkanltW9pOSnj4htyO1+g
 Anar3JDIXvdcbJDz9Xyp77ut1Ik+3Pno14wudLSYrhV3xN2CiAX8wvQTbrb+tW9AEIrd6Od+wnB
 qHLqMMYjmUiEUhnyovzu2/AzAM6uuEgaVI3qKzgUXnkUZ8bgGR/u+f8bhGdm5wb1q31esmNlXh0
 ID2C1cf08EL07usPOUYda+sBYA7A==
X-Received: by 2002:a05:6000:4812:b0:491:a219:8506 with SMTP id
 ffacd0b85a97d-4abb55183dbmr83349391f8f.48.1796318376504; 
 Thu, 03 Dec 2026 09:19:36 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 22/29] video: simple_panel: add Ampire
 AM-1280800W8TZQW-T00H panel
Date: Thu,  3 Dec 2026 18:18:07 +0100
Message-ID: <20261203171852.62649-23-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add timing data for the Ampire AM-1280800W8TZQW-T00H 10.1" LVDS panel
from Linux to the simple-panel driver.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

---

(no changes since v3)

Changes in v3:
- Add Reviewed-by tag

 drivers/video/simple_panel.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/video/simple_panel.c b/drivers/video/simple_panel.c
index 1cf587f973be..e674419fd912 100644
--- a/drivers/video/simple_panel.c
+++ b/drivers/video/simple_panel.c
@@ -208,6 +208,23 @@ static const struct panel_ops simple_panel_ops = {
 	.get_modes		= simple_panel_get_modes,
 };
 
+static const struct drm_display_mode ampire_am_1280800w8tzqw_t00h_mode = {
+	.clock = 72400,
+	.hdisplay = 1280,
+	.hsync_start = 1280 + 40,
+	.hsync_end = 1280 + 40 + 80,
+	.htotal = 1280 + 40 + 80 + 40,
+	.vdisplay = 800,
+	.vsync_start = 800 + 10,
+	.vsync_end = 800 + 10 + 18,
+	.vtotal = 800 + 10 + 18 + 10,
+};
+
+static const struct simple_panel_drv_data ampire_am_1280800w8tzqw_t00h_data = {
+	.modes = &ampire_am_1280800w8tzqw_t00h_mode,
+	.num_modes = 1,
+};
+
 static const struct mipi_dsi_panel_plat panasonic_vvx10f004b00 = {
 	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULSE |
 		      MIPI_DSI_CLOCK_NON_CONTINUOUS,
@@ -240,6 +257,8 @@ static const struct simple_panel_drv_data tfc_s9700rtwv43tr_01b_data = {
 static const struct udevice_id simple_panel_ids[] = {
 	{ .compatible = "simple-panel" },
 	{ .compatible = "panel-lvds" },
+	{ .compatible = "ampire,am-1280800w8tzqw-t00h",
+	  .data = (ulong)&ampire_am_1280800w8tzqw_t00h_data },
 	{ .compatible = "auo,b133xtn01" },
 	{ .compatible = "auo,b116xw03" },
 	{ .compatible = "auo,b133htn01" },
-- 
2.43.0

