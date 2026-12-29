Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEE3606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AaJ2gmMo;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=od6SkLsu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6373140520;
	Tue, 29 Dec 2026 20:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vZZTpKbDKPLb; Tue, 29 Dec 2026 20:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6444F40536
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575025;
	b=qG+duA/pRXHmDjAyqA/IoHKmSYBS3V7T//DmD47bKM282kg7k2X0ul9UOKnCW/nXTM8F
	 FuXm22RedoujNPc8LBJ/9z1uv7lXU4QwiW0Z5X8Jw2tXoS9FNxE3jKSpVxipPW4BFszwc
	 odH4bRAfrkpDzIshpcc1eh9zIvbKCLQUN8IZSl3tl2Q5mE1Bz452oOwgFukCW7Gu/dEyW
	 JTRccjJZyT6M8d5RJoWycgW4/r3uLA9rZtLZ46y1+0sbVTMV+oTnvqtx49yB8Y86Cz017
	 LTgahkdM1MvxBGe2QV5r2SopSGYk01TVzgiyGgmZ/evRhc7qeOrim13dBnWVdygnpLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575025;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
	b=qjPvl/Te6sKtj8T1f0mIED9kNYiLDs7BWdAHXIbAYHJlJuwGh2MLXhMGHLA20BLa0bcg
	 Isye+npf5s2Hjv08n6Fu0IDH9GBNb7X+4WVE2Co5XfrOh0D0+feP8bfqM6P9pnSiKQB5m
	 pIgtc95YbjDFbP9Yb8695/lfov41S3eXF0XFXObmg2+tCw4DDh9/0fvrZunqra3cfiNUn
	 Wx5a48G3vusbF17cKY7iMSXSb2+Jb/SGCCqIxjVtRQhaMFKrVxBpga7OxLOHaEpKgD5HM
	 2EKexLtdGtuA0OPdQHoQu/rslqrezJ3iXlAL5V7QNnF3qlqPbhOIP3pG6RQ+F/QZX4g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575025;
	bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AaJ2gmMorMA3shoM6dhZ5tvQJboXqrhhSi4pmki4W0VccpjDC+ctDWri35DBjnZ5q
	 2pv+GO98G5EUDsVLDwM8WLA/Riz0H9kVJPOK0X1p+GwX8t3ED5T32f/YZlkKWSPuk/
	 vZwPsLrwaeFu6UyfcWcXnFj8Ig/gEvQhFokHI5OOIhcPmcHDUkDMj2V37juhMpbryK
	 VfgO3xIAqYOSsPnth+x81ms1ImIcxmJl9QusIbp1HHuVaEQD79b3/wKn2OofOlMTFA
	 C0Gg4pH5anonWZ2x8EiB9zNRUX52tLALT+4QAGTx0BSOUsIXxIRasbJzG6MMLmklAS
	 19WgAbPl9n+EQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6444F40536;
	Tue, 29 Dec 2026 20:10:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 99F9B43
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7F9A680ADA
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9R0vJ1r7FOsR for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8532380A87
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=od6SkLsu
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8532380A87
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:19 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso46464995e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575017; x=1799179817;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
 b=od6SkLsunG28Cx8eeFjIf9ILLt88yUxIoEv0GHHTcOQkJO19/LBW2MSsqSEh4ib3EB
 IT4KYddCTn44gjvati6zObh4Sjdvg3jHUKcynxTP1Z9KgV/PUD8dgsrhoUNi/b+FRrmh
 D1/+lcjG4bkpyjDpC8un71tGIIJIxLb3Uf7Ag=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575017; x=1799179817;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
 b=gY5f3S9V1vwFU3mHe8d7hkLxDJaJGz4BeELipt5P1Np/7B4GKzO85psYEfkUB7fyuh
 BaV+zALpFvXzZt542yNeerAQ7nRU9/dBgOn7gt8Toe7BToqydSXxnnvIuXpWSjndrRf+
 n4gh12yB72Cj/JTk3qS+d9NTsrawoqtVLAy7hSeh85Zpa+N4j9FGfMkeogjYD5lpxYNh
 Dc/AoEa0efXcbCGOrjqi7jp0fJkk4iQVAO98U93pbWbZSXrVMf5hYqtn16hzZk2EmqrZ
 GRsoqz6Pn7htFMOhYsuk9JkdIuyWm6qYOrLTyhiCo/VFquT1E05+d0jJ+pWEnJjQTspO
 R8BQ==
X-Gm-Message-State: AB4q+uGkKuZCHYJlVm4vLm+LSWW1j8x7n8fTzPduEMk3LF4HU8flsD99
 Rl9lDJNqq526oxbrYeHiodObF5zhGyUFFo3rtpj8w+vM/IRcahsjqF2vLW4k9bYYyUtfEysYnwJ
 3xytdFJM=
X-Gm-Gg: AZFdTZfSNESebntuXmQtCM9SvMi7QAuiOES9UX4SXMfB842AqVolTOp7MBQY8zQwuJA
 Mtgj5ZBGJSK3bCGZv+hyATK3V0Qz3jczFzEycbTEaIFLABUZ9FIh8liGyNmUsn2hv4Zt6ylwz9y
 kjgz0Us2yxRktu9RBgg3FhKQBLV4LIJHDMvW1AtAEFFbRNSl2wvRawKFExq3pe2J+okCqthL1TO
 aY/fuymKiA2ti6oifEbRVRt66TPhYyTAa7wX9Z+Wo9Owa0+Zchku0aGH2zKDqlDM37tebAumr7N
 JjcZzis6CyB5odb3xBvZAYop7y6MAaO+Tch+xoXAnYSXQ1OEbVQ1Rj2QRy1la+f/0OX8+HRCMko
 jK235yJIf2FT4ATwp+XemVtpTssB5QKy8AWyheNZPW5qRuvysdtzB1UO2rEqF15u/ZMa2o3PkEH
 W++bYlyEoDSUi2ZWGKfwqns6LdOkoRRujNO0k9LJ0gk8gpNAqGCC2tYYCfOyckxkvv+30Tub6GR
 36dRVVgw+41M36orSfQCtnZeqcI3hCwvylttreBaWfjbjhZv22AQLX2ORglvJUwkKl/0UHis4D0
 quyA7m+tbdrz9V5UWLN/PN3kBmHrZZQNQ8++NrujJRbmt4zFyWpVfSRUQYQ0Ag00A3auIUkyECL
 dj9CwA4DteCGqgIP/vdiLPqZmFoGc+hd+froY0Cxa505ecpAC5/RlFiYdo0Vy0fckbFiorbuALv
 rDOrZHQZBECD1kBMIXgXkMY1jZ3v4S7pzeuTPBnouRkBHv
X-Received: by 2002:a05:600c:c8f:b0:4bd:c862:b810 with SMTP id
 5b1f17b1804b1-4bdcf8a0abbmr377781135e9.13.1798575017484; 
 Tue, 29 Dec 2026 12:10:17 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm495423445e9.10.2026.12.29.12.10.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:10:17 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 5/7] clk: imx8mn: register the main_axi,
 noc and gic clocks as critical
Date: Tue, 29 Dec 2026 21:09:47 +0100
Message-ID: <20261229201006.465386-6-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

