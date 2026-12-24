Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1115D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tvhFxxHJ;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=qh2HkJYf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3F1B8102F;
	Thu, 24 Dec 2026 12:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jZm9LRtZ_n94; Thu, 24 Dec 2026 12:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3F3AA8111F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114240;
	b=OgzBZZF+LRgyXUFN7QsjvuqCq4H9HOLMnKkqS4g0Jv5TtFq1NudJBMx5NX4H+0t9u6rb
	 NU9rpIvVWbk5ki4rOJJT8GhDFvEUerUDU7I8oFn+GkwGCM1cd72Ui05zhFgun83eZOIBI
	 CfGeGBR+Wc6bFLU9A6ntsj8Q/MHHkR8jKGXVd+sI7molbuXczbnaH9cd5/WoPBBNHnbxF
	 g62oRQLLlY+Iv/BOePwOiwm6dXmDz93wlHcnlvRHTkMLWx4aL4Uko7CtW1mSHk+ZG+JY6
	 jQDZJymC61OrELOG9B0bMZ1DEkv/y0Z8ZRIwAX73Yfy37NKjzE8aBui4+GVIZYfRYrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114240;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NFfVQ8Ets14GtcqogLu0y0kEMtCM5IlvFGObjL31y6Y=;
	b=lA2UniI2A6mkhSAG25jtvEOds21zU0P33RXUJ9/mTEi5ZDbETd9T9zY4Jeobtz756Nem
	 WAcok6l6xaJKFFdlHaRpcTZnnPPOubU1TtJT2tEtCC9nhywibmInDemAaFPToUy6nEPdj
	 4eHNtJ0JnElGxCvFQtBVSlzNJyxaq1oIeeBnAbivvC7nFLjaM6t0ymMqj+xaBKjQ5gIaA
	 dyGZupg9FkPMiFPcEAZcrH51By1nYRhNqbTb/8vaAaSlwbo+O4eGM5iWuYy896hHJDPsJ
	 Qg6hvayuybZGBepDKcrJp999zirZVlvnrK4T3SifPsh/N8k3qhK3oy0beOGVZtred/A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114240;
	bh=NFfVQ8Ets14GtcqogLu0y0kEMtCM5IlvFGObjL31y6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tvhFxxHJBDJgFm4I75V2lcHFdc1/U3MgjBJg+UNXwsxbsG4wVRQpofDKNMUO37dQo
	 8j4tGUE1a59BRPUqa9HgXE3MlofLighX3CoH4EaKqXQKWmkQGUyUJ60xLMhEatIWS6
	 /A2vbZs+e7cRaxaG1tMwxpC/rVujW1u5yz/hxrIKOfatzPTKbX/c/nw7AO0IWIcH8Y
	 CjPjivZ86ARVsvWv2kXk11CewvVt98uxGwGZvg8fumEl+Wrt2iD7dFpDjp+qgaoyTm
	 RfPdEzJML+A5ulzJ1pq3cAJn2nok4DcXdh1EDzDAYp0sR+qd/LjiGVVsOc73CgoRcm
	 bFAJg2gYLx2VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F3AA8111F;
	Thu, 24 Dec 2026 12:10:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A00A3A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0FAAB40D52
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3BBGE4WnxD5L for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8A0CF40D4F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=qh2HkJYf
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8A0CF40D4F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:18 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so1739868f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114217; x=1798719017;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NFfVQ8Ets14GtcqogLu0y0kEMtCM5IlvFGObjL31y6Y=;
 b=qh2HkJYfaX0Oxu/80OEthnj9vp6yacITB2ByY+iA9+kxzEC5IMt9oj5hD+WKjCdmYd
 s1yaSUuIH18Al1zcAu5cq/AqUyRXIXUoNeuc+BBYiNW1V0gMeAEciulPuhcFZOT1mu/i
 IOYWoT5wrfqR69Li8o4fAKGEHf7CFhpogUs0NsORj8jxqjolQyghM94Z5bD6IXoT8Brf
 Fm3oBXIkUrG1hWUyYsxSmdFN3pdVMXqt1dYekCAn5sgnvU/2EAasuDwkRm4+qg82ntJD
 hL98JRXTjhGE1n68orI/nL1dso0suUAINIXEiGiKiRtaeQJgVRVDiFnDo6GwSiBtdCvk
 3olw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114217; x=1798719017;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NFfVQ8Ets14GtcqogLu0y0kEMtCM5IlvFGObjL31y6Y=;
 b=1+BSCeXKQfFZNV9a4gkTQEDTeFOB6sjAVR2RWqdDchW6cnVrUe1exFh+42NnXQ+gMN
 q9NsdYHK6HSajSsMk5+QQVtgDljN11dUWLwb+1/dRm8js62h+N46lYDHeojBsIh2bNQU
 PEwHftNez8VxEYNagkwH9rI+nvsI6Znh1QuRBvfdWLl2SeL5HrcHMzC/fKK1TAbtVC7B
 O+iSsQhZUtslCRjKuOANkEmFD9Ra8xOsgarPV3tQ9vADeusrSXG0ct+VZg3+ZOb5nsre
 M38JU4rqAn/3p/rMPy8K5VjrKgE9ftifxoMBPXZG0X2aPjRcEwSdrjaAPdmCSDBTSPI6
 59MA==
X-Forwarded-Encrypted: i=1;
 AL+hErEafoL0ie4IDPyJ+yLhZq6cIvHaCK0WUO5iB+QDySIAB/rFjHQKKUPMxEDMDYHmiZMPg8tvJ+M=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHUzsdPgNqnbVyua7Wxde+gfQwNyy9js4qTPs47jQMctFwT04ye
 C70mJjkldsTKl9YTA8SDajIwPedWXbm6u9M5y0OA9IcJRfKhD1bU4seHzUQELod86Nk=
X-Gm-Gg: AZFdTZfivG/X5De0TYRYy9AG5jc9sfMMjE0hcf77fn4EZKUqsSwiqptrnV7r1H3wVaD
 0I+G0fFNqMWCdVVE4JoL5yVk1TPBBNSU0jR4dsZ1iUh9YQ1z1d2GvYn++h8FYR3bXnvenbp2T1a
 DzobtmkGA2Uy0Jf8OcHWe3pf+nBCZIhqnDheoQ9Q5ykDqgGPh14zoOXRvDln1a843et3CCC34YM
 1FmLpAGMgU0OFcSfYrpF2xLuiVMFPOlnJ6/0Ny3Ey8Fyrt7sgC690f3YgOSrZqKFfMdc5OUHrb2
 EzR84kNaPdiTEefkpnUc7ZH67nkSlQU42LI1u7Gj5dSqYMYCKIOL25/fZlSGn2m33v+nLjjPA0Q
 bOiSTXZhzS8xSFEGnTOnY+ovR6iOVPnnUefPZi0Lr2yILfdEkoAqvfN3yPLpJbdkRQ6Ln0ER3+w
 wCRNQtOe9yPhQPNzVr4kpNvWFjAe1lRcwJbA2WMsKIQGETRlKsILg1EgIv4fdSwcRt3D+4Ksc9u
 7YExlbLR92bFFm68jpGQ5KCJb+o15Igpop2TILAvI0V4BDHNW2m1rGJV12/dmteV2PQub2+k5c0
 QHP1tCfImv3oNdK1xrgkinYwP2FSy8fxE3phhRtFgn2Vkcyj9KF/incEvaEFVXPWxLHlD03yIPD
 PF6AWAangzl1Eut1KnH94C8AXP0vZvfwpK8vW2nsCywBG2H0iv17jyzrg8KvX+dNdFYj4b4Vazo
 5b/1gT6DhRtDW1w+7OHGeT5BX9xOAUZ+vDI1yox4OjCw0poNmgGGBcgLFBMDqG
X-Received: by 2002:a05:6000:1a86:b0:4ee:1de7:eb66 with SMTP id
 ffacd0b85a97d-4effbcc8690mr16364682f8f.27.1798114216634; 
 Thu, 24 Dec 2026 04:10:16 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:16 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 06/13] mmc: atmel-sdhci: make the GCK rate override optional
Date: Thu, 24 Dec 2026 13:08:29 +0100
Message-ID: <20261224121002.254921-7-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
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

Allow the compatible match data to provide a GCK rate override.
Keep the existing 240 MHz override for AT91 controllers.

When no override is supplied, use the rate configured by the clock
framework. Read the actual rate and enable the clock in either case.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Make the GCK override optional. Preserve 240 MHz for the existing
  AT91 matches and let zero match data preserve the configured rate.

Changes in v2:
- Patch unchanged.

 drivers/mmc/atmel_sdhci.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
index 0b265196f02..08d79d4e75a 100644
--- a/drivers/mmc/atmel_sdhci.c
+++ b/drivers/mmc/atmel_sdhci.c
@@ -96,6 +96,7 @@ static int atmel_sdhci_probe(struct udevice *dev)
 	struct mmc_uclass_priv *upriv = dev_get_uclass_priv(dev);
 	struct atmel_sdhci_plat *plat = dev_get_plat(dev);
 	struct sdhci_host *host = dev_get_priv(dev);
+	u32 gck_rate = dev_get_driver_data(dev);
 	u32 max_clk;
 	struct clk clk;
 	int ret;
@@ -119,7 +120,8 @@ static int atmel_sdhci_probe(struct udevice *dev)
 	if (ret)
 		return ret;
 
-	clk_set_rate(&clk, ATMEL_SDHC_GCK_RATE);
+	if (gck_rate)
+		clk_set_rate(&clk, gck_rate);
 
 	max_clk = clk_get_rate(&clk);
 	if (!max_clk)
@@ -163,9 +165,9 @@ static int atmel_sdhci_bind(struct udevice *dev)
 }
 
 static const struct udevice_id atmel_sdhci_ids[] = {
-	{ .compatible = "atmel,sama5d2-sdhci" },
-	{ .compatible = "microchip,sam9x60-sdhci" },
-	{ .compatible = "microchip,sama7g5-sdhci" },
+	{ .compatible = "atmel,sama5d2-sdhci", .data = ATMEL_SDHC_GCK_RATE },
+	{ .compatible = "microchip,sam9x60-sdhci", .data = ATMEL_SDHC_GCK_RATE },
+	{ .compatible = "microchip,sama7g5-sdhci", .data = ATMEL_SDHC_GCK_RATE },
 	{ }
 };
 
-- 
2.56.1

