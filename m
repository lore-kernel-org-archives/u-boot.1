Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0FC606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mok6UCnX;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=CDZfABDO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 002B4404C9;
	Tue, 29 Dec 2026 20:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SE8th7xiZHlp; Tue, 29 Dec 2026 20:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5F1F04055F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575027;
	b=nUzbICGzvVzsrRFp6KrU6h/HCx5Erk6dXfcIxeXIKHyAeJQRBCDzdCErN8QchQZoXTHi
	 yS1aJLyH7dccZe8BvVqzE7urmlFXhZqV19vW2eqbH7nyCgtjwJ4OrqUK+iUc59sz23JtX
	 eIPraSeCIqWmPs8aHdWHZbfjHCTyKMWdHuoU+HJBd0ZMs8buWjH8ewBi0Skl5gbfZ0i+J
	 Ay6T8I//F672pVRF48JrS6+tSEtgYMq5pX8Y3f8pzhjevdb3xmJfKNw6oSUHz0dQZ6oau
	 JmB15Mozc4yLjIZu98lmXhMqf1D9Qf1cj2WLHGxHtW4jVqFfGP/bj+kEmJQ7YqNm1kA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=duLIkx22cgBuIoNgQMws4SjUBtQ3lJ82vR+KImU7Vi8=;
	b=D7GK3Td5fq+a7aNeiM/PRf8typ/jyWTihoVwfPcCCv1rHyWi8KgdFFH22PCEzDrTJRS9
	 EtJ8H6qDVjmCsDlJO9qIfnUD/mnJ/2rYZAw0/tlf6dDesix0VC+VmUGI+TYjDK6zT0lYy
	 dLvYtTEPsX+6xl+crEazd1vUX+N71emM4HtUHRgkGv6ocMWSidrAtiOGHPuEW+evseVsy
	 tQQhSC6LZXoo/4p5sU33XHu8F+YqV2McN9Zi5jsqcehszMHqc7DfJCfIpG8G0KuKMOx3u
	 MzNq8dCm8t8fyekZxnKn1uH/JdjR/Ni43L0127AEZPTQZowtsMjGKvJx02j6E1kA1SA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575027;
	bh=duLIkx22cgBuIoNgQMws4SjUBtQ3lJ82vR+KImU7Vi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mok6UCnXihlegmSB3k2RoBFp7owwEUoQ7jpOOprOjtDnZ2Vkbunqj/diNxdl7xQBu
	 SVTrB3ieyOWgugRmQ6J7tOOIwXcKTIeHDtG2IhEqvTJpwLZSHUYTJcafl9W1IK+OwW
	 Qv7N8EuQK2PM0J6kP6Lf3I/3Zo76d2BqC4639y/Pi+OJ9XH96ULf6M1xGdx6FtJL0p
	 seh9yixRcs28lMyPODmNl6+IYBi+kFKn3ZX6kRu4/ujhBk+MoZ9I3G+N/C5lfu1rI/
	 NdQeXlR46VCltqQBK67is+Npijio+Yc+dl5cASHtam6m5qLMawue4kQNidnJTlUTYL
	 BbwWoWxpAdLOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F1F04055F;
	Tue, 29 Dec 2026 20:10:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F94A91C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 11365401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Rg-E0EYZ7C0 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:10:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org ED27440127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=CDZfABDO
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ED27440127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:20 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so59287405e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575019; x=1799179819;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=duLIkx22cgBuIoNgQMws4SjUBtQ3lJ82vR+KImU7Vi8=;
 b=CDZfABDOF7bbyFCIS0jdUlYWeWSOwp28UVuZym1+gKdQJUzx3grDdJpnrhVl4FuUMz
 jkr4EOxD1tJZqJDYpjOhPYRM5WPz+GCI/vNNx70IjOU/fL9aGzwWfIvBbvcgNqtzFSVf
 tNoaAbn9+PV1Y5lObpxgu/Y4/FJptwcmcNyeg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575019; x=1799179819;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=duLIkx22cgBuIoNgQMws4SjUBtQ3lJ82vR+KImU7Vi8=;
 b=XCzJo7Mo2IBtOW1S44EXcMSqJMMvgh1HHVsMS2BiEiH2bwDEzwOQiOKj45EOIdIGkb
 9oiUNYeX8ryIooaUFs3Y8W4bSFzzFGasdxHal9mJ8vwuN1Ga5YNehyHn7/mmoSsYvhpb
 dTIU7EvUW+vYbXeI5v/kYpayG8GQWwBBTi1knT74O4ZwxHar/hBCC8fAe0NCQ3JkZZCL
 sTImnQVkad+AKKg831MZQakNHRWGKg3Ls3wLyQrCwLs849CuOg6e4Jgtvz2YzjlXUsuW
 Vtn3kCpttxeRK+P/YoMKHka6vN59m+K49MH7pMD8bPlC/+RqEV+kRCGX2eHhqDaKr5FN
 /fiQ==
X-Gm-Message-State: AB4q+uFtyOu4HvpzssN7JApqNaX7/MBIf29KlqTi7BT89QLqBznVb8Hj
 p1UazqruCMyBr0V79Tgs/j6xcsjFw22LCn50Y14I3uyWrvlQOgA2BkrRHHxYImwa4xer7wZ2Jlg
 GNVWl8mA=
X-Gm-Gg: AZFdTZeyCom6SlpvHtbemREf8bF2d/ytZxybWxvbLpU0d7/N7ZowufiZBk9wLfEwPNP
 Qe1HwCKa8cOrNya16kcIPxfsgIqOpQYNDGoZ/8WMIQDlAjRDE3SdujTJYH5hKgcF9MYnp5XUjwK
 A37H1em5UUAx3vvv2ESHrCDaatnlGpDEnfUGNSZK2tSWxw8d4OOoj0raAijs5Q4q7ca+txYQ1T/
 +7xhGup5b9ogFB0GZKjDGwDyjgiur/9STQJwOx78mcxUg8t6HEOiVUtd5cUq+3Bcy8YqvnSRk52
 l5VfXaG27VcaNvB1ku1SnTL275AQUk2kv5jbCFthnyoDXE0Q3agTDM3yCf0irD/ICnjPfLqLqg8
 OsnGHaSP5Jx5wZGtSNJ+wdzR5e0WQlU4jzOTNZU57UI2rvq2Coo4x/FRiLvGiJLCUggOEkOpTF1
 Np80wPZRw7S/SYwX7KZk87VUclOn1tKvqPrp20BwJa0yO4Mb3Pg4sQz6F/9bBnFNZ4UEsRGJsEY
 S7Q8wzcn4pLfJKhqwZ9+PVReAEQNHmbVsnXIbYLHMKJg7NMYbDMPSS0/7VHNYS0EArkJxbp8GgA
 YBhrMRQVGvxYmYgYOjhm3/LUKgsK7Te8IADwAOA/SnUWIhVTiM1ZCB72lZfiyQuaPkR8XHSfUBT
 tfLdOncg+tAu2pGOYtaZrcrCD1Dfznw9BIqZnYZ1wcte1HUzDf3n95otjMu/MSheFLACTkaKLB6
 PYCdbpb9uN184jevk0sZcDBkc7rzicm4xcGobYAo9Qugn7
X-Received: by 2002:a05:600c:e554:b0:4bd:b2e4:9896 with SMTP id
 5b1f17b1804b1-4bdcf85eba8mr333023175e9.3.1798575018885; 
 Tue, 29 Dec 2026 12:10:18 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm495423445e9.10.2026.12.29.12.10.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:10:18 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 6/7] clk: imx8mn: add video clocks support
Date: Tue, 29 Dec 2026 21:09:48 +0100
Message-ID: <20261229201006.465386-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Add clocks support for the video subsystem.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v5:
- Do not register the video PLL clocks in SPL

 drivers/clk/imx/clk-imx8mn.c | 90 ++++++++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/drivers/clk/imx/clk-imx8mn.c b/drivers/clk/imx/clk-imx8mn.c
index 56d44192e35e..602ae9f4404e 100644
--- a/drivers/clk/imx/clk-imx8mn.c
+++ b/drivers/clk/imx/clk-imx8mn.c
@@ -17,6 +17,9 @@
 static u32 share_count_nand;
 
 static const char * const pll_ref_sels[] = { "osc_24m", "dummy", "dummy", "dummy", };
+#ifndef CONFIG_XPL_BUILD
+static const char * const video_pll_bypass_sels[] = {"video_pll", "video_pll_ref_sel", };
+#endif
 static const char * const dram_pll_bypass_sels[] = {"dram_pll", "dram_pll_ref_sel", };
 static const char * const arm_pll_bypass_sels[] = {"arm_pll", "arm_pll_ref_sel", };
 static const char * const sys_pll1_bypass_sels[] = {"sys_pll1", "sys_pll1_ref_sel", };
@@ -47,6 +50,39 @@ static const char * const imx8mn_enet_axi_sels[] = {"osc_24m", "sys_pll1_266m",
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
@@ -168,6 +204,10 @@ static const char * const imx8mn_usb_phy_sels[] = {"osc_24m", "sys_pll1_100m", "
 						   "sys_pll2_100m", "sys_pll2_200m", "clk_ext2",
 						   "clk_ext3", "audio_pll2_out", };
 
+#ifndef CONFIG_XPL_BUILD
+static unsigned int share_count_disp;
+#endif
+
 static int imx8mn_clk_probe(struct udevice *dev)
 {
 	struct clk osc_24m_clk;
@@ -191,6 +231,11 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_SYS_PLL3_REF_SEL,
 	       imx_clk_mux(dev, "sys_pll3_ref_sel", base + 0x114, 0, 2,
 			   pll_ref_sels, ARRAY_SIZE(pll_ref_sels)));
+#ifndef CONFIG_XPL_BUILD
+	clk_dm(IMX8MN_VIDEO_PLL_REF_SEL,
+	       imx_clk_mux(dev, "video_pll_ref_sel", base + 0x28, 0, 2,
+			   pll_ref_sels, ARRAY_SIZE(pll_ref_sels)));
+#endif
 
 	clk_dm(IMX8MN_DRAM_PLL,
 	       imx_clk_pll14xx("dram_pll", "dram_pll_ref_sel",
@@ -207,6 +252,11 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_SYS_PLL3,
 	       imx_clk_pll14xx("sys_pll3", "sys_pll3_ref_sel",
 			       base + 0x114, &imx_1416x_pll));
+#ifndef CONFIG_XPL_BUILD
+	clk_dm(IMX8MN_VIDEO_PLL1,
+	       imx_clk_pll14xx("video_pll", "video_pll_ref_sel",
+			       base + 0x28, &imx_1443x_pll));
+#endif
 
 	/* PLL bypass out */
 	clk_dm(IMX8MN_DRAM_PLL_BYPASS,
@@ -219,6 +269,13 @@ static int imx8mn_clk_probe(struct udevice *dev)
 				 arm_pll_bypass_sels,
 				 ARRAY_SIZE(arm_pll_bypass_sels),
 				 CLK_SET_RATE_PARENT));
+#ifndef CONFIG_XPL_BUILD
+	clk_dm(IMX8MN_VIDEO_PLL_BYPASS,
+	       imx_clk_mux_flags(dev, "video_pll_bypass", base + 0x28, 16, 1,
+				 video_pll_bypass_sels,
+				 ARRAY_SIZE(video_pll_bypass_sels),
+				 CLK_SET_RATE_PARENT));
+#endif
 	clk_dm(IMX8MN_SYS_PLL1_BYPASS,
 	       imx_clk_mux_flags(dev, "sys_pll1_bypass", base + 0x94, 4, 1,
 				 sys_pll1_bypass_sels,
@@ -239,6 +296,11 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_DRAM_PLL_OUT,
 	       imx_clk_gate(dev, "dram_pll_out", "dram_pll_bypass",
 			    base + 0x50, 13));
+#ifndef CONFIG_XPL_BUILD
+	clk_dm(IMX8MN_VIDEO_PLL_OUT,
+	       imx_clk_gate(dev, "video_pll_out", "video_pll_bypass",
+			    base + 0x28, 13));
+#endif
 	clk_dm(IMX8MN_ARM_PLL_OUT,
 	       imx_clk_gate(dev, "arm_pll_out", "arm_pll_bypass",
 			    base + 0x84, 11));
@@ -413,6 +475,34 @@ static int imx8mn_clk_probe(struct udevice *dev)
 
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

