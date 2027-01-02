Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0FB606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 17:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eVAPNEjK;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NMDc6QFf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BB15F4062F;
	Sat,  2 Jan 2027 17:29:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3xHz08L8zsqm; Sat,  2 Jan 2027 17:29:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6F46840660
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798910990;
	b=ASTOLSNneAwufSsVqLjpW1dzSJVTHA82yhMmoAUfvcRhqb92cBAU8lGFM5JPyqTP7oXw
	 ybnyWrKFdZfEh2uVJGvWUXRfM4NDGXT2zEyFJA2MUH32YaLL2SbkzV5KeTjeGncU2JYH2
	 QlcYsIn7/30FjxbBaNtqGAQJicXvJojb3YsErusZXuCnMP8roaVCt94JhRVyn+oKeRe2q
	 GOZwWS/7J4oIehwqCBCNxJfAGvERth4Ey3AOEkAqnSNNOtoNxzaunUMHF3jDxzKQ35eR3
	 I6GM06qlArsP/fmbzITub2g40mtFheftpJP8iCo4g9w6GcEl/n8vYX4CxgUBSSxcBdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
	b=MOgvfjuUB0/Gh05gJ/qS14ZM9NKF1iQDxZ1iSs6hIJPyeqhWXRbxQb2d17DjbEglRXrI
	 jOHfeRhEEiVZ6eCOioXc3QCqPsrpfk/ppVMUUOn1ttvwFAVEGn7T7JFl8v0x7C4JGHsR9
	 L/i5HdoqKzJ+hSK+03+KCZRw3FTEPF1KyW40t/23ke0h0BrRcB5az1JQRnPriNE6OWy0z
	 v4UWRZES4rkTDXdu4GmfEEuWvXBd5m10nbKLxRyDwIz8QhyqM1SiShdqneDe5QPZJG4ih
	 HWn+ooA94HMv+fvzlD7kkVS/tTTpPF0TEwTdCsfXPLiZ6Af6x+Y0cXhhrd8gGURwPWA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798910990;
	bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eVAPNEjKEGpYOThFEcDsjfdE1Y57YGvsbge3PSkMU8F2HXynQXtAInOemUA6eojsg
	 jZXQILzeXIQI8QTjljiaGYWk6k6mXdwuIUgMPoJ+MDdd0yDxAn7uHv/Sr/2lH5RLWJ
	 VSob4naoVI1WgOw//iWKn1+4eVmRIN9NUWCGKAaRfYVjCq8bj6Zc/Hcb9RZpQmezgM
	 RuVOnGiAm9cguRR2/iZncvsb0Zgn/y+bUAlPFaWcVGJ7MgMnRr825w4j/gMzKK5Cd6
	 k7sSl+Nf4IU4CaPpb7J0naceebR1OfI3Rhln9eIz0yqW+A8Bs4P6HgooFhtWeVoeWZ
	 HGt6iFfLaqC0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F46840660;
	Sat,  2 Jan 2027 17:29:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 57E5F2DC
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3E34480839
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5NiGmpuv5Uv for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 17:29:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 53CF38083D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=NMDc6QFf
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 53CF38083D
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:44 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bf4602d727so20916475e9.0
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 09:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798910983; x=1799515783;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
 b=NMDc6QFfZ/1CWvaSlB51/dUV/BSGCz2sYhkEiGE8aj4UxuAoZ6jp6vpSGPxRhc3IrG
 6MY05Hsi5G/eCkb3FXomhpf1pDYMLy8pSr09QT9duXz7ZpA4SvN7SADM4J0TppoDqWw3
 eOY9Gc3NEfmMRymF7TqNEh8v4VfiuNezQza8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798910983; x=1799515783;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=a7KIlFimHU28GXZUK9I5XO4k6yoU/EBDFaCx7mleezI=;
 b=KsW4qVbJs5iZeAJ1kPvfyet90A55tyNNXLofGlY0fFZto+JSwL+Rg5ABXPySDRJKwf
 zuJ601kX1zYMfdHF1Zb0HYEbx63w6XU7CaUkD7L3qeigt4odLcKQx2oGLGe0gV+Ns8c5
 amVAeSMi2NqAVZLKnSXzYVx8lEnH2HU78wU1lxkZBB1UvWazLG1P9wzYIuOfra/k/tSZ
 pOcBvKqpri+T89oACOg2BUS53jj9UxTcntRAK7I08mga8LNnXX6BAXAJW0+Uct4IgKi+
 tMa6J7FxXyqjy2+V3422d6O66eC/3OlGEM+Jqq60kvbxK2h7aBCmW2Qc2B41qcaTjMF+
 kZnQ==
X-Gm-Message-State: AB4q+uFVY8c4K01rRdp/DTFz7nVkQmjSat4Gc16OUbvEAakVAaFH42vk
 2oT6MlktBQHkkulH2hwZuH9n3scH9f30ZTx4lyfQ7ktTcFdq8VnltETdi9QPwupJ83OlKMqtIR2
 /Lk4Nklk=
X-Gm-Gg: AZFdTZcQfyiQ6jbuQBKVEqdFCNnyPSGAovktKXeVAEHSoNV9cAiXvsJJn4uDFiDWRr9
 B6DuYCAynMPnHdzn0skR7pKld6mu1+pGUXXb7W7wbGIa3FK737Oy++fxGCW01EcSPieG4wx3SAn
 oPGIjHi5fPezAI/rXta0Iie8rnw59NSW1N4sBGjHpqZ378d7i0SIOLuD21FH9hxVww+k5qzGUWO
 n9/36fF4O3yC+y0LHYUBktUAwO4mFA4pccQSowGVaeNIi01I8GTMGB1QIgeMAD9NndZamfHY4uz
 WeLNW5gMD59pLCzn1+7yxWgDbb9fxuuUwZF5qb0u1/rzpb1MjMx0VYc5iCRP4Ei3nqL+TQ1PjlK
 ZIZ58NqtY0kqnuObibDoL9dOc5Py/kTWaTKycNLvIOFhRr4lPsu467pY0Pkg5E64PwMZ9A4OH/j
 LB0WeQR67db1ZKHOUUTiqJNJrSGCY4tt1r9jk5HYrnnZomiYHr/pMuE9OEs9cxAgDvxRTUOIBW6
 mtXnoEps1JlTn6SoH/HvZyN81dFdNy2qmrYTUX4+obPnbrS5v309wUd66I/XIAeuLEWRRj6retF
 +FSWjhRxpac9K8xTL4ACmyPHOFlvVaWX54/iShBstiIcgfqKecnyJXoscGJHAYsdZbV1J2/7cRs
 5J+y7KtM31UEPeMWk52Fkzb/nNaV+JIMQUjdSt8sweUFJOUwLVdnJosJzOgG2PRYMt9gI6ByXn/
 9tpRhEkpEFNDmcFshIaKCJyaV+9L8+E3t5qELWyKfrlTu5SJc=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id
 5b1f17b1804b1-4bdcf8ba12emr538661175e9.8.1798910982806; 
 Sat, 02 Jan 2027 09:29:42 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-95-237-97-23.retail.telecomitalia.it. [95.237.97.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f2020aadb4sm5587347f8f.16.2027.01.02.09.29.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 09:29:42 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v6 5/7] clk: imx8mn: register the main_axi,
 noc and gic clocks as critical
Date: Sat,  2 Jan 2027 18:29:17 +0100
Message-ID: <20270102172923.907086-6-dario.binacchi@amarulasolutions.com>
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

