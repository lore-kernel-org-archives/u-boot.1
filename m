Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E11606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 17:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ek2vbxtk;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=LeYR9JMy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 70CC240629;
	Sat,  2 Jan 2027 17:29:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aBxNDmuQmmre; Sat,  2 Jan 2027 17:29:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6F39F40693
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798910994;
	b=WMGYpTVzasXTB7cAFmm6APZji/sWdk2+JBDNdS72jXpj7mzTlNNsr69srFxIFVnAH8Ef
	 7T/Fmp1ugvMKBunISe9DwdnjF7XS7/kjR190ZLjuNypvh24st7eghokVvMFto2u2Qnood
	 tfnfS5cbkcMcW+exiSzWjxQIzvF10qD9XMJP2J5Hc01LVTuYR/pXPEQNFUx16KPkUilos
	 EcrmYzbr/A8YbnngBn/PMDhzn9LaSyJug9trlQKQO30qnqYUP+j/qBI4FsrN5fvGAtuei
	 iwMLdwROLhQDWXE9Ky/VyqYmUu8NSKkD0tbuhJVODcQT+pP+GOEjk7CQBOGEX3r/z+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=k2KmiznS+lEO6DVyGwwgLJSPwEO8JQiwcnGxqgJWiM0=;
	b=rqIIcPwYUX4p5HJgDuomX+QWcUTtPREjgrnTKqlCHwLYSfCpCxq+3pOs4cTl4g0vgN7T
	 3aD/O5U+YMKBPeHHzvGp4NyB7PSV7TotZEtTQZ+gmFjeN+AVhJN3Sj24w+xy9gK9te+lc
	 5DojO2KoWJDepjkcDni2J80KI6NmrCeTbIxLxPEadGo7cQ3KwDyRCKnTZ9SjQcMSv/SYD
	 0i4jCdQJay23UddsIlwFdJIf5DZrbg7N4QONaySiS9QlZ5NLo1jwEGNpM8M2vtyInqKCM
	 CKiUCVwD7NUChm4eYfr0JW5NmztdS3SjTYpGnxUofCO6ANGjWwF5UhifSR7HGK4CGHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798910994;
	bh=k2KmiznS+lEO6DVyGwwgLJSPwEO8JQiwcnGxqgJWiM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ek2vbxtkyFDPCexymYB4AaTIwto4B1e78hvYWZ6K/exMMVKx1+yF/tdY9Yx6hQ+gp
	 uVUDzUTVQ7aE1GGqcq1csPNlfmoBUgC78U4veYKjJQVfBd8AIWIOWoV2VgoLv5U5AR
	 eLGscFrmwerGd8aPaAFAEfYLtCXVLH36PvwJsrZZpv4FDGVVslJQEIu5IBmgs6GePy
	 FTvczpwjvF1a7HDtdi3V+De9EqFMDJP8bVDP2OFEifc/n7xzB6rKPYRMWIbeLno46Z
	 E4DQAtARyvp8gfImBcJczmOxTVEGFw+DrH9gppv/kbpnIugmA/eEjOKxussbAXt/c+
	 IYQrghD3p7U/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F39F40693;
	Sat,  2 Jan 2027 17:29:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 511812DC
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4E1AB60606
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ca1YJ7J8d7Rb for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 17:29:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A93F1605EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=LeYR9JMy
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A93F1605EB
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:46 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so3209752f8f.3
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 09:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798910984; x=1799515784;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k2KmiznS+lEO6DVyGwwgLJSPwEO8JQiwcnGxqgJWiM0=;
 b=LeYR9JMyZhhTe7pp5Oa2aeoSahMFuit70gh4Y5I5d8V5MMw1KAJnBk/cWzOHpPdNwy
 y/SBg4nTwpnyltHDS9dZzDU//S68CR+hC8BbiWwp1o1bmmSl0hyd3FCeiavVH7ML4XGT
 iLC9V9XbxeKJU1ZUKDNSRgkAdEi9oQCUwen50=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798910984; x=1799515784;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k2KmiznS+lEO6DVyGwwgLJSPwEO8JQiwcnGxqgJWiM0=;
 b=gEjTDGWhl/FcBCL9bXV+xHv91dHE7vKRy5Mi5DLsTc/EXnIf3szWV1Ldz0DkSAVuLK
 SLtCdyIZoPFfVnu/NDrWAh75oAVaZs15fsKpzx1MWuQI/o6vMboix4ydDSfH1w7kRtnz
 vMK7q4SW+NmXs3UDX002z2momwXULo+OecNRVAFAaz4ntuKBflQr5x8rFKHcISJYeNQk
 6ASiHBzTHQDebYFP3rF0roMCAGF/KMfhIry155PY/6Cnlx0mE7n82NkPBWkKhOdx0y4R
 edztBVLLjhLCwvl+F8XAEGrcw7KG/QR2rU7Qs8Nc1tT5WqGeNA97vc/W7QlQr5hHr4Bt
 nRnQ==
X-Gm-Message-State: AB4q+uGKrvoSl4Y4Zuy3dqZ83xBlOt7xFe2uBNezMuoyuAO8/HhkUsN1
 FLO1cKvVo2JkYGwmO6ipRRafJ2KWJWUhe/XOvyBdNyVAqay4XEasLZUAvm/8pgY15Piq71m4sR/
 XN3LUE/Q=
X-Gm-Gg: AZFdTZcLtQ23BgG6XvhKn7XXh9PIsK/d1IPe+5WFQVx2TGOvYIq8TD2yp0/7RDQVYu+
 TzHtZNPfT6BrP16yXQAI180U6D+jo/MU4W/l9g4Zxbz8Uu0oPpIw5c4Tjc6Rm0h14K2wA1X+W0D
 +NKtPvSotByYAxhHhSEYx53xN6C1VbCJfSDZyfZmOGG+Tb6LAeH0F407caaLT6prsAYuEEKNM5s
 +bJLaYfr3jpmjdBf8NZtAvR5WfGx0SlF1PzuFuTolFw66GOfC1DYWHs4tuxrV1oiLl0AbGdIhWO
 e6uHDBtbSpBbhk2FOcBxW4DTywLLE6URik+WPNutu5h69lUfqrDBFDWrNYtmmCnslRsffQpPNtl
 GQ+OPIFHdBT0tfQ2mJGYJe85GRUZD1Vr2+hAg8u6ulNhSFgsv5jMORc7PtBKDjFiAQJwM4idQdm
 GuAUjKwxv1fnPzi15hop2jb/NZZzj82f+EASeuEmmkrhHYnc6n6ybUyrZUR7vennLs6Giw+Zf36
 p9qnL5XS4ouWwi6WQsGk9GI50YOtrWmO9E4qup3yKE5Y5L1hJbf4h1TWsXzCLjen6H3NdsSCW1V
 EBk16foN742j2X2lPGFZAsQb4mAm4j/UbrJ46zd9p5I3Ay4iR/xD3dOhxZa/nff5ljA+HA4L0Hi
 YN07zlbhAi7ndZJx93OP/3YGugacRbNf006meZ/hjZ+fllAeXRU0yzly1uyzoTUKFH2MBUzlohm
 SsInAIsNwYnCHuw1j/sGW6UPnfBaauWXch+KAeA844ZIFs1mia
X-Received: by 2002:a05:6000:4387:b0:4ef:f93c:85e8 with SMTP id
 ffacd0b85a97d-4effbcc81abmr51647459f8f.26.1798910984330; 
 Sat, 02 Jan 2027 09:29:44 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-95-237-97-23.retail.telecomitalia.it. [95.237.97.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f2020aadb4sm5587347f8f.16.2027.01.02.09.29.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 09:29:43 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v6 6/7] clk: imx8mn: add video clocks support
Date: Sat,  2 Jan 2027 18:29:18 +0100
Message-ID: <20270102172923.907086-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102172923.907086-1-dario.binacchi@amarulasolutions.com>
References: <20270102172923.907086-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Add clocks support for the video subsystem.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Fabio Estevam <festevam@gmail.com>
---

(no changes since v5)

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

