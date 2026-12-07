Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF647606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M7I8BiFk;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EQjwyoHt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E35640706;
	Mon,  7 Dec 2026 16:54:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bFszcavQJnDq; Mon,  7 Dec 2026 16:54:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 357CC406F9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662446;
	b=Zj8luz06kj/pIGLfDn+DMkpE3GOzUl+73cM3V8b1l7PcQOlWZxS4sGC5jBdC3yARsQEQ
	 qD8sEdT3qssx0TmSFOHLv3EuAOC9rQPneyWmWOcAW5FSXzzoPa7gjFSuCsD8BtV5PgjGn
	 qYhOvXJvOX3Aks4At1+6ltUijJSdvwYy7nz6nY6XuBWY5B/ouc9WfZh3mARL833AIOH0r
	 krZBZIriLNw/LPtE7KytjUkHPZCxWDd+VQlv3yfUt8kGsvlnpDDmk2n/cLJQZ+RJI+71/
	 gLak8Gmy91Q5evMoc8WzVITP0OeEJYht7VVtD76D/eebXpap90YlsYU/NSy2Kkte3rQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
	b=FvCxAvjhTLojU0aYBqrKx6zJjXPJzu7xOH4q8AHFkCqea/9zc9Vq9t8y5sCbQ5Thshno
	 qamYm8E1MgtjOIfKpM0TZr8RrdBmBROVwvWF5dLjcjzFbm3ZDdWoRpGry0MpAhYOOH43m
	 aDv+LIsjVib53Vr6vnmrpi0bi7PWF19WnMPy2IwOLg7Jv/RrZW/02qtqlaZk9f0PBNXQk
	 Uo3R3pQfJ2FcwmtYJYJSFC1yrh6FuLZCsuyPq9W6Q2qMKW+JlhZ/GATIDx6C5GncogBTc
	 VOWKBdxAjZqy9zgnW0k9hh1xXfsi8CvaqX/PKaVct+yrt1OeWYVAhhuMKg7UNE2o55g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EQjwyoHt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662446;
	bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M7I8BiFkd5zX5DX83kO0d+xoLzorAVrJbaIS03iBNShKidb7OvUfnQ4EtPX5wUHBh
	 ZNEK78Znm5nQ4GHfN2GI3BF96sZrbYwfhsveeVWNQ3Je/DIxHtt6y6CPiYTJUjXMK4
	 2Wlsd3o7NWrYWXyNsMKt6hKzTR1c9S0oZNbwhhxld9Rdp4au05FHt2z/7/GQFNo6j8
	 kZ/muVH7z3cscEAeNlV114+LHjDjC4DHWuzyjot7EzO2ffzc+JiHbtg1wH5MfN7oMx
	 I+sCZOx43sedf1qrmScAJljOL+ckydkbvfdCiGzgojxG+/fN3FSCSTq75JGoNm6ni4
	 nw6tVNWyvC5Pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 357CC406F9;
	Mon,  7 Dec 2026 16:54:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 676A7372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4DD34406D8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P_k6-S-V-tKa for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:54:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3E06040665
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=EQjwyoHt
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3E06040665
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:00 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-491846221ffso3134659f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662439; x=1797267239;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
 b=EQjwyoHtyDK5By2AUDYZrwNrq4f3G8qj/AYAw1cf2H5X6sBJlwRuW0EFWfPENeRu2R
 OoFv85rnn47AbGFYqQTluDAyV/MgTGPtcBq0tHWoXa4R1oYAYECNASR2cuktIsRtjikJ
 ZSN+WGWlwKuxWIo8SCgfjmIJshAY2URdEUwgU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662439; x=1797267239;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
 b=pIOwAi0s7xxli0woIG0EmdlZA1Z6Uw1xVwQ1NBbEww9lRVPzGT1kbJTQRzimr4ka4V
 pYqYV7qHhoy7ehQZYOqZIJ+P9tMpgZ4JALX/wklpvIzuaU5BrEAdbyKrTci/oREKtQ6W
 TytBpb3t+86wT5qehqALKP+fJ1chK9Ro3eBIwhNEjoSlMOFEscSuJT95ZbZ9C+NdVzqJ
 dv7Grf7OiWGZQo8tmPiVMVx+h0lUb+CO109N23UrGOFogJxf3QkE8KOpgVbqVZ/o6qFA
 gscLucWS/jgiY6AUxNdnVMKuSDXuUEFk9AsRL9GPDV8zzY299QmvN2IbpdTrjz2UBmAO
 1RnA==
X-Gm-Message-State: AB4q+uGC183WH5IYM/csu5FQZJilZuQJrBpUSqgwHXNes3DvIeXYmNGZ
 cwOhJsvs9MQvrX5bpQuNiukgzofkE5JLZhz8hL12LoaFVOGqvDQDX2KoW04Of1+r+VzrGKGkpqq
 DEewX
X-Gm-Gg: AZFdTZef0rltNj/ub6hTsn1E8P2f+esoeipvQ0TL7qyAERbIJfk0scSY5T3UqqjOgLw
 RraMitaP1pjzRYfb8uGlQU3/YFbOfnOuzODEOpOtQ0c7janG+/2R+XI/GiiZXu63Loukh72PI5m
 Tqj3e8EmmS/DG1p8x0cl0vu83VQU994nI4Lh4+KUIjmVOfyxSO9SoyafpEK1l8McqS80JR8exWE
 A2aJwrX/YzBDBnUle6RrPhHXgOAuIYfe5xNb3rEhCI5VOLOxechgA12LKI8yxCfXA7OuC4ZJ6X+
 aKfWPj81YGzoBPRmMNo7H9Imytv9vhKuJPwUdP6KD/cuyEq4hPwGu4RlbiPKwA8CP9Pg1MMAecn
 CguWpuSHl9IM/j3zsSc4sPOgl9/BS1drLR9Ju51ts97XKGuj8WGllF/er+jMUCOelhTsCAuv/dS
 QyoZ0KdAwGbbOT1bhkSXYMH3YEmh3C7wFcJCnBDkMj7QjypUIAUDgHDT9k2JBKoOVj2yqPNQ3dB
 NHlDpSk5uqX6pZ6OgySrMW4HQoe0e2hqDsOxga5IhcmxxLm/zGNq0x0+ZY1lv/edFd76kyKBqox
 IcyW1RmIFkBjS1z7SMW3KyuToYAaiia8/OwTALIwJWy212b5A3liMnmisF48h2QNbmcn3ipoONB
 xPfX9O957uN5Y0d1zK/3xlnI+gWFDjNbmA8bNWdnfk0SgafcAs2omJjpT+mJXbnrPLe13ZtB68A
 kFmCI5twiaWpuiQ/nYDRRajuK6Tw==
X-Received: by 2002:a05:6000:240e:b0:490:9fe2:6a39 with SMTP id
 ffacd0b85a97d-4d1e89e58b3mr23284530f8f.20.1796662439014; 
 Mon, 07 Dec 2026 08:53:59 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm27042232f8f.39.2026.12.07.08.53.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:53:58 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 michael@amarulasolutions.com, simon.holesch@bshg.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 4/6] clk: imx8mn: register the main_axi,
 noc and gic clocks as critical
Date: Mon,  7 Dec 2026 17:53:40 +0100
Message-ID: <20261207165350.1402014-5-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

The main_axi, noc and gic clocks feed the system interconnect and the
interrupt controller, and must never be gated. Register them as
critical, as Linux does, so that their parent PLLs are kept running.
Their parents are not changed.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v3)

Changes in v3:
- Say in the commit message that the parents are not changed

Changes in v2:
- Reword subject and commit message to describe the change
- Fix the coding style of the new clocks

 drivers/clk/imx/clk-imx8mn.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/clk/imx/clk-imx8mn.c b/drivers/clk/imx/clk-imx8mn.c
index 2dfa860bf375..56d44192e35e 100644
--- a/drivers/clk/imx/clk-imx8mn.c
+++ b/drivers/clk/imx/clk-imx8mn.c
@@ -29,10 +29,19 @@ static const char * const imx8mn_a53_sels[] = {"osc_24m", "arm_pll_out", "sys_pl
 					       "sys_pll2_1000m", "sys_pll1_800m", "sys_pll1_400m",
 					       "audio_pll1_out", "sys_pll3_out", };
 
+static const char * const imx8mn_noc_sels[] = {"osc_24m", "sys_pll1_800m", "sys_pll3_out",
+					       "sys_pll2_1000m", "sys_pll2_500m", "audio_pll1_out",
+					       "video_pll_out", "audio_pll2_out", };
+
 static const char * const imx8mn_ahb_sels[] = {"osc_24m", "sys_pll1_133m", "sys_pll1_800m",
 					       "sys_pll1_400m", "sys_pll2_125m", "sys_pll3_out",
 					       "audio_pll1_out", "video_pll_out", };
 
+static const char * const imx8mn_main_axi_sels[] = {"osc_24m", "sys_pll2_333m", "sys_pll1_800m",
+						    "sys_pll2_250m", "sys_pll2_1000m",
+						    "audio_pll1_out", "video_pll_out",
+						    "sys_pll1_100m", };
+
 static const char * const imx8mn_enet_axi_sels[] = {"osc_24m", "sys_pll1_266m", "sys_pll1_800m",
 						    "sys_pll2_250m", "sys_pll2_200m", "audio_pll1_out",
 						    "video_pll_out", "sys_pll3_out", };
@@ -67,6 +76,10 @@ static const char * const imx8mn_usdhc2_sels[] = {"osc_24m", "sys_pll1_400m", "s
 						  "sys_pll2_500m", "sys_pll3_out", "sys_pll1_266m",
 						  "audio_pll2_out", "sys_pll1_100m", };
 
+static const char * const imx8mn_gic_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
+					       "sys_pll2_100m", "sys_pll1_800m", "clk_ext2",
+					       "clk_ext4", "audio_pll2_out", };
+
 #if CONFIG_IS_ENABLED(DM_SPI)
 static const char * const imx8mn_ecspi1_sels[] = {"osc_24m", "sys_pll2_200m", "sys_pll1_40m",
 						  "sys_pll1_160m", "sys_pll1_800m", "sys_pll3_out",
@@ -302,6 +315,11 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	clk_dm(IMX8MN_CLK_IPG_ROOT,
 	       imx_clk_divider2(dev, "ipg_root", "ahb", base + 0x9080, 0, 1));
 
+	/* BUS */
+	clk_dm(IMX8MN_CLK_MAIN_AXI,
+	       imx8m_clk_composite_critical(dev, "main_axi",
+					    imx8mn_main_axi_sels,
+					    base + 0x8800));
 	clk_dm(IMX8MN_CLK_ENET_AXI,
 	       imx8m_clk_composite(dev, "enet_axi", imx8mn_enet_axi_sels,
 				   base + 0x8880));
@@ -311,6 +329,9 @@ static int imx8mn_clk_probe(struct udevice *dev)
 					    base + 0x8900));
 	clk_dm(IMX8MN_CLK_USB_BUS,
 		imx8m_clk_composite(dev, "usb_bus", imx8mn_usb_bus_sels, base + 0x8b80));
+	clk_dm(IMX8MN_CLK_NOC,
+	       imx8m_clk_composite_critical(dev, "noc", imx8mn_noc_sels,
+					    base + 0x8d00));
 
 	/* IP */
 	clk_dm(IMX8MN_CLK_USDHC1,
@@ -422,6 +443,10 @@ static int imx8mn_clk_probe(struct udevice *dev)
 	       imx_clk_gate4(dev, "pwm4_root_clk", "pwm4", base + 0x42b0, 0));
 #endif
 
+	clk_dm(IMX8MN_CLK_GIC,
+	       imx8m_clk_composite_critical(dev, "gic", imx8mn_gic_sels,
+					    base + 0xb200));
+
 #if CONFIG_IS_ENABLED(DM_SPI)
 	clk_dm(IMX8MN_CLK_ECSPI1,
 	       imx8m_clk_composite(dev, "ecspi1", imx8mn_ecspi1_sels, base + 0xb280));
-- 
2.43.0

