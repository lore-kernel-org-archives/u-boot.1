Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D90606A33A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LTnWnHKG;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QzRvfato
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F1414095C;
	Wed,  2 Dec 2026 10:28:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FKT_Mc7uGkDz; Wed,  2 Dec 2026 10:28:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 96A8640A34
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207297;
	b=Rbsh1ENuqAWg7VxsHD2SYXrdolct3pakHRtowPlsuKWmPzfrxDT2d1TVxDto/RwueIoc
	 8aJXV5NaVUrWwMIcXQWypr+3GFXnezx2AIINgWibj78IpYvq7rPdz1US3GQLtsY04jBJg
	 G9SxBLLfk8rqBdrzOE8Ff4rlsEN+m/D0BPkhVW+E7b5IDXvoOcTTP2vyLHq0gzo1sdqQq
	 DY6Uk/z8OxTPfSBjUBR30zUuPXVzZ7Vf6NNkE8Mfj1i3yosSecf4AM4HgCWBJGKbieIaW
	 2Hud2/qiODq5m+P4KT1CdaHgD609hyhEzz/a/hBPM5YgS2nD9bcyu6zbq5a/tvQt7kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207297;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Wy1b0nzzTOWsh7MsLaT5gGMF93Qdezq+nfeupulINLE=;
	b=ZCrfGLAkxT1Z2Qe2h1xEJYLk3R6YNrmaebNvD7/CE3BOv57SyW2lXOjxf414aIQmdBHV
	 N/NbrVohao2CjfsCeB3zfZAtX2YApJfk6CiuZE4z9yhoQJs2kPhGidekg6fOi9Oy6G6ra
	 EVngtvmHntnqPJSEcVM41wCv1/HdSOoTPZcOc5A1uwUW9K/D8bYkHtZ6pHBnnwd1wbnJS
	 lRptWrvUlCtO9hQb8D8K1he0ijcNQpPyxcKHF5xWnUTdVnGRKQhkfSuKLPse4CsOfF1Nq
	 e5tZugvzrg1+UimbzeQuJiUK/75yX5r7BoONf25H7ahey40yLcLDsdSib99Edg2TPlQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207297;
	bh=Wy1b0nzzTOWsh7MsLaT5gGMF93Qdezq+nfeupulINLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LTnWnHKGacau/PtDaFOYGB53w1dfqbHtFiV4KVGqAFGgFLhYwRx7KuirFAR4JworC
	 OOqQIoz6hWqnP7ctPAu/p8ow+0wZXnb3ABUNGQwwZdVR8GZNzW+34+u0UalWSD24uy
	 fzYmFWG9IhKAe5j1LzMDuTxPs+Sd9uMu34s6b+PgqZpxeDmY4gWXHO4TsHBbkyahH5
	 SpgyMy/KlagOvTui+cf6AvTRZHNUtqGOZlkS0cHdac+I/EMJ/LYQoIisToqLWYcoUt
	 mSAcH/AIRjYxew1xT6JvxMGwYU+umIxCloECx9ee6bYXsl6RBkBxeXsy/Ak+54y+ZV
	 UIfcL0ObZIuhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96A8640A34;
	Wed,  2 Dec 2026 10:28:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5AC6331A9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 410D840466
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AtNPi5Xl1m2R for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:28:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4766D40179
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=QzRvfato
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4766D40179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:02 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so132369695e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207281; x=1796812081;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wy1b0nzzTOWsh7MsLaT5gGMF93Qdezq+nfeupulINLE=;
 b=QzRvfatoW1sbwveigUI8NZA6Af3cm+QVIPytzArWUfr6/7fHy8k1Nxr46gcFAkRywK
 YRLaFLneHx7hCCro0B3gN06veVtpAwOxWci3jLZqJOT4WMPU8u5MfQKkI3jW1jENF2Tq
 /xF5FIHOYFIb75jQFDSu3JZxfgLNiFYhMp2P4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207281; x=1796812081;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wy1b0nzzTOWsh7MsLaT5gGMF93Qdezq+nfeupulINLE=;
 b=lkkU2wreuQgmkkyI/Dn/nsZ+QpdGLG6H8fHqsLYBAccjyoDUOQhekx35EQPk/yZRLC
 Fxw5P+vmhILZtCh76OV1rQ9rBQ2ulUCt+FIu3vzXKokPwbCJaOoXgaGfBI9ljk/XKjw4
 0xVFpPGcwfAau68pRX/3KO5vJ+gn/lWT10KvU0bkHkbOAlpXL//qyPZyVLHiwK6X6Vfw
 AJtpF/mc3fjqzU3xGRm7vFzSEkSrPkz0sKIlbsVqDhaX7dyi4XKXMAU6FqO9eP3c1Nut
 8PVnMZNN5dKy20F+kqtYlWyHRa3FRzAnTRPgRROXo2/lpsqHCjR4iAGMwo7FxmV06nYI
 lEIg==
X-Gm-Message-State: APuU4Z8+p5pSd5sxf4tfJPeX72Vv1IKXX4/MNJLs9X8a3s0QJuwYzxez
 gBxK7FISw6Tl3w1CthwUWyzqJgOAmEtG9ureNZjmEi+tGyOjTpC5ur2PNwXZJU4LUWw3Ib2btf4
 KJaGm
X-Gm-Gg: AZFdTZeeNEfst+l9cphO/3/N0kDMl2yxYLyA5s/atHinVFQ8tJ9Ekcx/wYZns0StOMb
 C/zXQNDfLe6szNcfVV29LPV7wATyMFDiLr31Rbd0h3ro0ePSmuZX8JPLp+ZT1fwGYasT1zN6sjG
 NNor91mtkJDjuP0ZOuhA0YorgCDKEBR6FiNcoIVyRV7HbJREsr30DD1yYMFOZmgIcVm5Jbobfux
 kYcd6z6BQhl91+CG5DXOd9YCAMQJrAiI5+UXundKC+lKtqHZois44n7kExS1mRm/jG0zeyKzEJY
 LXnZ/ni0GEREds0inSoGP3YsBBbhjNjDgw/GbL88+6Hx4GyRv3QWGy+1YMaWsCjq9cQNkOtjKhh
 Rsw5jgPoWQH186+QrxweESrJxtypKTXcFus3ZSPneJA1Xgzld+k7iYR8v3N500SiOYCnmZB6amN
 tNppnaMexleZvf6nBeezRie2fGp5zwQFiI3kXE66+ofD4wq+sTerQa8Nk2xt/towlUGksfxUSEW
 UeNlRhNpncYQiHNuoTe+CY9xBwBA+FusUXJQKw51UwUKS74MAQZhBnZ4R4PqiA9S90xrTagUAra
 FOADziGqcKypxSdhODy+wHt75kWLMKpqn8Z0vvWkHEZelBjzWrP90vTyEhtbs/qz9yAsCLy83pC
 WXwtvZkj+T0F56kDy897I
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bb8881fbd2mr793462525e9.28.1796207281199; 
 Wed, 02 Dec 2026 02:28:01 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.28.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:28:00 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Minkyu Kang <mk7.kang@samsung.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 23/26] video: bridge: samsung: support simple frame-buffer
Date: Wed,  2 Dec 2026 11:26:34 +0100
Message-ID: <20261202102716.572884-24-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If you want to pass the frame-buffer to the kernel, the video output is
initialized by U-Boot, and kept by the kernel. The patch does not turn
off the power domains or disable the peripheral if you want to support
such feature.

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/video/bridge/samsung-dsi-host.c | 9 +++++++++
 drivers/video/bridge/samsung-dsim.c     | 3 +++
 2 files changed, 12 insertions(+)

diff --git a/drivers/video/bridge/samsung-dsi-host.c b/drivers/video/bridge/samsung-dsi-host.c
index 7b1a60935534..b511d833c03b 100644
--- a/drivers/video/bridge/samsung-dsi-host.c
+++ b/drivers/video/bridge/samsung-dsi-host.c
@@ -1278,6 +1278,7 @@ static void samsung_dsi_set_standby(struct samsung_dsi *dsim, bool standby)
 	samsung_dsim_write(dsim, DSIM_MDRESOL_REG, mdresol);
 }
 
+#if (!IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB))
 static void samsung_dsi_disable_clock(struct samsung_dsi *dsim)
 {
 	u32 reg;
@@ -1291,6 +1292,7 @@ static void samsung_dsi_disable_clock(struct samsung_dsi *dsim)
 	reg &= ~DSIM_PLL_EN;
 	samsung_dsim_write(dsim, DSIM_PLLCTRL_REG, reg);
 }
+#endif
 
 static inline struct samsung_dsi *host_to_dsi(struct mipi_dsi_host *host)
 {
@@ -1515,6 +1517,12 @@ static int samsung_dsi_enable(struct udevice *dev)
 	return 0;
 }
 
+#if IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB)
+static int samsung_dsi_disable(struct udevice *dev)
+{
+	return 0;
+}
+#else
 static int samsung_dsi_disable(struct udevice *dev)
 {
 	u32 intsrc;
@@ -1532,6 +1540,7 @@ static int samsung_dsi_disable(struct udevice *dev)
 
 	return 0;
 }
+#endif
 
 struct dsi_host_ops samsung_dsi_ops = {
 	.init = samsung_dsi_init,
diff --git a/drivers/video/bridge/samsung-dsim.c b/drivers/video/bridge/samsung-dsim.c
index 5a366fa976c5..531303617989 100644
--- a/drivers/video/bridge/samsung-dsim.c
+++ b/drivers/video/bridge/samsung-dsim.c
@@ -158,5 +158,8 @@ U_BOOT_DRIVER(samsung_dsim) = {
 	.remove				= samsung_dsim_remove,
 	.probe				= samsung_dsim_probe,
 	.ops				= &samsung_dsim_ops,
+#if IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB)
+	.flags				= DM_FLAG_LEAVE_PD_ON,
+#endif
 	.priv_auto		= sizeof(struct samsung_dsim_priv),
 };
-- 
2.43.0

