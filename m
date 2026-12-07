Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510D7606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hlEbIaVe;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TaSREeOs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 28069605DB;
	Mon,  7 Dec 2026 16:54:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eUq662fvBaEv; Mon,  7 Dec 2026 16:54:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33D986073F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662448;
	b=QEkJWOvBxaGY/cSS+vHzpdzOt4nmtIzwUkluUzZbyoKvII9837uHot2NxFmDNGhB30Ty
	 r+4Xq6GcbrwYk/C6GRXNikw3bAfZybs411fy84i29iccQYN75V2r0yLMGmo07KmIFpu5T
	 GfUCylimapussN2sxNghDUDIDmZ4DOWjIt1Nefjgpy12DmIe6tk+HFmYpCsSG8gg29Kqw
	 rQnlSOQiL+5ecWnHeByJV/8KOx+yW5CusVyANGB7CSJlH724X6wEd21si5/WxHS8/JdMS
	 kXSddiHfDTAUItxZknh6hxMFaKfxbDtBJsLTKOTHJs8l+hoSF+QH0z0heZ/N6mhsZrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=77kIEgiI6d7RrULza7Llng8bW0oKJKR8KP0yjr0/kEA=;
	b=d1L6DKy3rh+TWI7ZDR254kJYYhi7OQcAu7P9Ow2z5WNA1ISioiBCAdLRPAkbhrVsIhYi
	 ONDj4HA4z5TIARB6li+nDlXeChAScPiHYKckUavNRLzt/3Uz8BK1dPsctdyt/MSjnxipB
	 7POiX49OZUk3Lz1nDCld8o22MDaACjXHsPuWeznjIgDcIdrKQ7xyzwwcHtG50f94OyJ7b
	 Hf5XIS77eA6vufdtMifJlqwA/HvxCpKdNlTrEr+nNsd3yXsBlDN30fUDtMKJabKqRK0BE
	 Uv4t3gUdLFpcxYhJs6vMwFJs56OV2sG+zayO/n4vsJTWbLvLR8EPvaEFCPhik9d46zg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662448;
	bh=77kIEgiI6d7RrULza7Llng8bW0oKJKR8KP0yjr0/kEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hlEbIaVeiR6Zuir5wVmk88+Dz3UEDdcgd7n6KPCvLo1U2PY6DK/+XNR6DS5Ad/iUm
	 s1snSzW5zbFuO3eeOc2SUxE/uMEFKKf9f9ZmLIh+MyR/FeyEblQQ+d2yKffLByfY4T
	 ELM8iw1YINq+YYTov/rY4PecLclmuyyY1dhjl7PyUO/4iPK9FgvxiB9aY2iTc7K0Cp
	 rzTOluyA2zpGuMfSYr4L6cJ5/zGei0RvSepNXo+wcO5dy4YkEZxZRI0GamkOhY86lb
	 Od9F5aoghno6t8ojOO1y/4e5B81jklXJlCVa0XSvgxo8Qi9JN/zuRWxW7XFDBwvphR
	 z6h5lpcgFZbjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33D986073F;
	Mon,  7 Dec 2026 16:54:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D276D36
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7F43C400C1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5wGPjzX3ZUjO for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:54:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7AB6C40085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=TaSREeOs
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7AB6C40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:02 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so32429665e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662440; x=1797267240;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=77kIEgiI6d7RrULza7Llng8bW0oKJKR8KP0yjr0/kEA=;
 b=TaSREeOszuTo0M/GYtK5AMsA4N0eMnuTbxfaqTQ4ILT4Exq84rmmUyoBzvg3j3Mb3j
 Q+ELq2s0PKOMxi9XDx3JeRwNO+h0UIaqh/zvRVgy9/g+vISHj20XHVsz07Qk6lT9wJjc
 KXhIYJNksSO1EhO5D35kiECpsvA+XKbvo0yY4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662440; x=1797267240;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=77kIEgiI6d7RrULza7Llng8bW0oKJKR8KP0yjr0/kEA=;
 b=mbqbvZYLIQATuxCLtk+KmCiSNksnZ7OnHjYmB1UHMSeBRc8MtEJ0PgIG6O4bTnRHEB
 ox29A8XVDUP5uCFEHPcFkmXBfqUdHw2kevnNws1LoPm4+GeGSkISux+Zmi3GRpyQOokt
 acy7R/20TvsfwIvWKhJpK4alihYqQMd0S6m1tpiI11rnCtXBCIiHgKFJaahdCUEhlpq0
 4ZxsaQzD6ZkDbVcm/ORHRbWwA3szRr75ZnS1LblbnwSpKvcfHev0ENqFQwFxnAev0et3
 BzCezjY87W6HrVml3XNoECtF21SRCP2snt7GxA83/5dJ5vWhgVhoNEWLBDq47IgJnVnd
 OpiA==
X-Gm-Message-State: APuU4Z8wtz0QjdL4F5HKmWLFyB3SQeGOydfiuml3zSQM/3qqj8BX/828
 VsoQrhrgpeUPVXU2+x4kfoCfeHcu1o8ejcymADo616UpNzbSmU9q2qlq1SoPKzX3oV70T2Robf/
 4phBR
X-Gm-Gg: AZFdTZcFBOZok3GtJKRRJp5HPcVB37iCRt0ZTdPTmcjwZYUN1zx5Gg3fW+Crvw185ul
 WH9/9y+2xM4Gumd3rjcSv/kg49IG2NdQh4HnqOKhbWciKfo3d+WtuXYyg2eUDo9ZpC+3akSUNBV
 ariEUGYf4YIBRk7dS3Zjw4fTIL3t7d7u5OCLpNzdVBDraUYxyj1NMHCcMHq7IvMA2SxEFBk9A/O
 rYnjR7qBSnuGMkcJ+9SrxzEORjALfJYxcmV3/GKMhdIFU8HiGFzgXtAHGeVDq9GHNprNBCgT366
 Bx0TVpPfvpm+60/oukcnwsMwOU8Ty94OXSXcN5IKTeeKNdPZ2pFA2f5SiwKzRRb8M+0ufTboCH6
 2k9bel7c+zpe3rVtl++2wMFVyPe6QyrhmHMxciZ0D/rP2KhmJcfj9z8eqBh743SgSGRuwHqVJSl
 8VQ81DjlJmXUB8wDws/B3DvzLku8LN2kLy/ipT7+HJPq2033TrExGGPw2JsMjL1xA4BaeSNHU56
 lRhqB9HgN2NJSAYp80tGszHAdHbLbEGoxF7OjkH7d0pUqWfQEKrzUqV9H/GFkxMTjLcA6mahf0d
 ZhcwSS0jIfKIwXwE/2bmHmx/BfdLNTsTLgpSnfdG2lUWrOaz5s9p1GuOOK1/RxZ+wloXgT2jWJH
 P5rNZd8krwSvq4nZrnSsyMrO8FQE823rNB7k16b5YC1RbGPhpMvsDUP0B8dMY2P3kg3PuJYg7pu
 d0O+A3Ww4M37lXmTE2vxd/CTHoSg==
X-Received: by 2002:a05:600c:3e17:b0:4bb:679a:86ee with SMTP id
 5b1f17b1804b1-4bbeb8ecbf2mr215090475e9.29.1796662440408; 
 Mon, 07 Dec 2026 08:54:00 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm27042232f8f.39.2026.12.07.08.53.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:54:00 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 michael@amarulasolutions.com, simon.holesch@bshg.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 5/6] clk: imx8mn: add video clocks support
Date: Mon,  7 Dec 2026 17:53:41 +0100
Message-ID: <20261207165350.1402014-6-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Add clocks support for the video subsystem.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/clk/imx/clk-imx8mn.c | 80 ++++++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/drivers/clk/imx/clk-imx8mn.c b/drivers/clk/imx/clk-imx8mn.c
index 56d44192e35e..229760ce931e 100644
--- a/drivers/clk/imx/clk-imx8mn.c
+++ b/drivers/clk/imx/clk-imx8mn.c
@@ -17,6 +17,7 @@
 static u32 share_count_nand;
 
 static const char * const pll_ref_sels[] = { "osc_24m", "dummy", "dummy", "dummy", };
+static const char * const video_pll_bypass_sels[] = {"video_pll", "video_pll_ref_sel", };
 static const char * const dram_pll_bypass_sels[] = {"dram_pll", "dram_pll_ref_sel", };
 static const char * const arm_pll_bypass_sels[] = {"arm_pll", "arm_pll_ref_sel", };
 static const char * const sys_pll1_bypass_sels[] = {"sys_pll1", "sys_pll1_ref_sel", };
@@ -47,6 +48,39 @@ static const char * const imx8mn_enet_axi_sels[] = {"osc_24m", "sys_pll1_266m",
 						    "video_pll_out", "sys_pll3_out", };
 
 #ifndef CONFIG_XPL_BUILD
+static const char * const imx8mn_disp_axi_sels[] = {"osc_24m", "sys_pll2_1000m",
+						    "sys_pll1_800m", "sys_pll3_out", "sys_pll1_40m",
+						    "audio_pll2_out", "clk_ext1", "clk_ext4", };
+
+static const char * const imx8mn_disp_apb_sels[] = {"osc_24m", "sys_pll2_125m",
+						    "sys_pll1_800m", "sys_pll3_out", "sys_pll1_40m",
+						    "audio_pll2_out", "clk_ext1", "clk_ext3", };
+
+static const char * const imx8mn_disp_pixel_sels[] = {"osc_24m", "video_pll_out",
+						      "audio_pll2_out", "audio_pll1_out",
+						      "sys_pll1_800m", "sys_pll2_1000m",
+						      "sys_pll3_out", "clk_ext4", };
+
+static const char * const imx8mn_dsi_core_sels[] = {"osc_24m", "sys_pll1_266m",
+						    "sys_pll2_250m", "sys_pll1_800m",
+						    "sys_pll2_1000m", "sys_pll3_out",
+						    "audio_pll2_out", "video_pll_out", };
+
+static const char * const imx8mn_dsi_phy_sels[] = {"osc_24m", "sys_pll2_125m",
+						   "sys_pll2_100m", "sys_pll1_800m",
+						   "sys_pll2_1000m", "clk_ext2",
+						   "audio_pll2_out", "video_pll_out", };
+
+static const char * const imx8mn_dsi_dbi_sels[] = {"osc_24m", "sys_pll1_266m",
+						   "sys_pll2_100m", "sys_pll1_800m",
+						   "sys_pll2_1000m", "sys_pll3_out",
+						   "audio_pll2_out", "video_pll_out", };
+
+static const char * const imx8mn_camera_pixel_sels[] = {"osc_24m", "sys_pll1_266m",
+							"sys_pll2_250m", "sys_pll1_800m",
+							"sys_pll2_1000m", "sys_pll3_out",
+							"audio_pll2_out", "video_pll_out", };
+
 static const char * const imx8mn_enet_ref_sels[] = {"osc_24m", "sys_pll2_125m", "sys_pll2_50m",
 						    "sys_pll2_100m", "sys_pll1_160m", "audio_pll1_out",
 						    "video_pll_out", "clk_ext4", };
@@ -168,6 +202,10 @@ static const char * const imx8mn_usb_phy_sels[] = {"osc_24m", "sys_pll1_100m", "
 						   "sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
 						   "clk_ext3", "audio_pll2_out", };
 
+#ifndef CONFIG_XPL_BUILD
+static unsigned int share_count_disp;
+#endif
+
 static int imx8mn_clk_probe(struct udevice *dev)
 {
 	struct clk osc_24m_clk;
@@ -191,6 +229,9 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_SYS_PLL3_REF_SEL,
 	       imx_clk_mux(dev, "sys_pll3_ref_sel", base + 0x114, 0, 2,
 			   pll_ref_sels, ARRAY_SIZE(pll_ref_sels)));
+	clk_dm(IMX8MN_VIDEO_PLL_REF_SEL,
+	       imx_clk_mux(dev, "video_pll_ref_sel", base + 0x28, 0, 2,
+			   pll_ref_sels, ARRAY_SIZE(pll_ref_sels)));
 
 	clk_dm(IMX8MN_DRAM_PLL,
 	       imx_clk_pll14xx("dram_pll", "dram_pll_ref_sel",
@@ -207,6 +248,9 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_SYS_PLL3,
 	       imx_clk_pll14xx("sys_pll3", "sys_pll3_ref_sel",
 			       base + 0x114, &imx_1416x_pll));
+	clk_dm(IMX8MN_VIDEO_PLL1,
+	       imx_clk_pll14xx("video_pll", "video_pll_ref_sel",
+			       base + 0x28, &imx_1443x_pll));
 
 	/* PLL bypass out */
 	clk_dm(IMX8MN_DRAM_PLL_BYPASS,
@@ -219,6 +263,11 @@ static int imx8mn_clk_probe(struct udevice *dev)
 				 arm_pll_bypass_sels,
 				 ARRAY_SIZE(arm_pll_bypass_sels),
 				 CLK_SET_RATE_PARENT));
+	clk_dm(IMX8MN_VIDEO_PLL_BYPASS,
+	       imx_clk_mux_flags(dev, "video_pll_bypass", base + 0x28, 16, 1,
+				 video_pll_bypass_sels,
+				 ARRAY_SIZE(video_pll_bypass_sels),
+				 CLK_SET_RATE_PARENT));
 	clk_dm(IMX8MN_SYS_PLL1_BYPASS,
 	       imx_clk_mux_flags(dev, "sys_pll1_bypass", base + 0x94, 4, 1,
 				 sys_pll1_bypass_sels,
@@ -239,6 +288,9 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_DRAM_PLL_OUT,
 	       imx_clk_gate(dev, "dram_pll_out", "dram_pll_bypass",
 			    base + 0x50, 13));
+	clk_dm(IMX8MN_VIDEO_PLL_OUT,
+	       imx_clk_gate(dev, "video_pll_out", "video_pll_bypass",
+			    base + 0x28, 13));
 	clk_dm(IMX8MN_ARM_PLL_OUT,
 	       imx_clk_gate(dev, "arm_pll_out", "arm_pll_bypass",
 			    base + 0x84, 11));
@@ -413,6 +465,34 @@ static int imx8mn_clk_probe(struct udevice *dev)
 
 	/* clks not needed in SPL stage */
 #ifndef CONFIG_XPL_BUILD
+	clk_dm(IMX8MN_CLK_DISP_AXI,
+	       imx8m_clk_composite(dev, "disp_axi", imx8mn_disp_axi_sels, base + 0x8a00));
+	clk_dm(IMX8MN_CLK_DISP_APB,
+	       imx8m_clk_composite(dev, "disp_apb", imx8mn_disp_apb_sels, base + 0x8a80));
+	clk_dm(IMX8MN_CLK_DISP_PIXEL,
+	       __imx8m_clk_composite(dev, "disp_pixel", imx8mn_disp_pixel_sels, base + 0xa500,
+				     CLK_SET_RATE_PARENT));
+	clk_dm(IMX8MN_CLK_DSI_CORE,
+	       imx8m_clk_composite(dev, "dsi_core", imx8mn_dsi_core_sels, base + 0xbb00));
+	clk_dm(IMX8MN_CLK_DSI_PHY_REF,
+	       imx8m_clk_composite(dev, "dsi_phy_ref", imx8mn_dsi_phy_sels, base + 0xbb80));
+	clk_dm(IMX8MN_CLK_DSI_DBI,
+	       imx8m_clk_composite(dev, "dsi_dbi", imx8mn_dsi_dbi_sels, base + 0xbc00));
+	clk_dm(IMX8MN_CLK_CAMERA_PIXEL,
+	       imx8m_clk_composite(dev, "camera_pixel", imx8mn_camera_pixel_sels, base + 0xbd00));
+
+	clk_dm(IMX8MN_CLK_DISP_AXI_ROOT,
+	       imx_clk_gate2_shared2(dev, "disp_axi_root_clk", "disp_axi", base + 0x45d0, 0,
+				     &share_count_disp));
+	clk_dm(IMX8MN_CLK_DISP_APB_ROOT,
+	       imx_clk_gate2_shared2(dev, "disp_apb_root_clk", "disp_apb", base + 0x45d0, 0,
+				     &share_count_disp));
+	clk_dm(IMX8MN_CLK_CAMERA_PIXEL_ROOT,
+	       imx_clk_gate2_shared2(dev, "camera_pixel_clk", "camera_pixel", base + 0x45d0, 0,
+				     &share_count_disp));
+	clk_dm(IMX8MN_CLK_DISP_PIXEL_ROOT,
+	       imx_clk_gate2_shared2(dev, "disp_pixel_clk", "disp_pixel", base + 0x45d0, 0,
+				     &share_count_disp));
 	clk_dm(IMX8MN_CLK_ENET_REF,
 	       imx8m_clk_composite(dev, "enet_ref", imx8mn_enet_ref_sels,
 	       base + 0xa980));
-- 
2.43.0

