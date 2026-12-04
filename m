Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFCC606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 09:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Vr8MBlGe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PW/Jw3th
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 946AE85E1A;
	Fri,  4 Dec 2026 09:05:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bHgUa-Aeq7Ii; Fri,  4 Dec 2026 09:05:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6630F85E6B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796375135;
	b=ZdxC96IWrCDIOj6M62RPZAv4loLIHlOOU97+jJlaIPX3dhm347h/ZLvHV9NdIK0Mjh6t
	 isWQIJDfoIuHvYhtaaL27kH7L0LHI6gW+x5dIPdZ7IoGblK2QPh5hyviL0Cp5x/9iqg9b
	 eC0HFJFpb38ktux1qfAvH8iWI2e3n7nAAyqwc70hbLVSmyoIGf3xTsgYcl/vURlPq6g3G
	 NSXh6uVfjWXPoPhp68FGRePiyLwEurF60ndAi2Z4DbA8xgOjVgNyKTb0cxqQg7TuMChta
	 LL2zk4J6Enf52FjVSYYBoCKSijXS+crh8UgA6e8ZM0FRNZJJFJ4H9VpB7oaOvr6t3Lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796375135;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SGBa2FBgU2tijl6mvHAjEF5AJIqE+/e/fCP61q4AHec=;
	b=T8mQy9HgpXLGUpdzQBEXF2fesJAqQfZ4LvLQa0toQlrE30CUt0soOX7afbLFxWOFGRjN
	 pbpVa4cY/ah+ZYFG6WPaR2lC+nc70IkWGT23N5Szzfp5UDlGU+I0Kjl1s0FhJdaayEQXB
	 A7UkOguy1Hi+8OAVOORIXs5MzNo/9La2SmrE6CwrJ5O6PHCOYaa8x5fvP9QiBXvQan6Jk
	 qoHDAOpRP26coEwm28OPSpzPROYpHWwrCZvRTkw8/szGAXrQHoopn9yKzI/xTlMVg8pLR
	 wKEKVDI6CJLPtYYs7VocXu3HgNeRVsWaWHn0jPknih+a7NW8wWITAciihwwqDKDA18Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796375135;
	bh=SGBa2FBgU2tijl6mvHAjEF5AJIqE+/e/fCP61q4AHec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vr8MBlGe3kzQrvcZhLOix2Znh+KcCKsWisC4szTRs64Tj5hY2pJ08eBiKKj9Tt9ez
	 vaST2CEdnkq1DHMp9QQWEpj0uUctVfAYD36ogURmTyDf0DdjP/7zvZF9PDqhA3ILpw
	 G3Y6iO0hXQh3K1MG+68BqcJKGeX1qYHsSaH7RNGnXIWSioUKuMUTfOyn8DKSWg9jjf
	 v9mLNJ2rATpDfWjUOwuto2QaCIYlWrn2nk1KJZJEOHjU0vkyTNp3wMlVD5ih38nzLy
	 1WcXSI38titukxxMPHcglJphvqWXxHBL65kQOJCftA9WeWiSYASHzngk20nbstKCvE
	 WDCZWq0c1Ql3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6630F85E6B;
	Fri,  4 Dec 2026 09:05:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9635D2A8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D05540D9B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l2sYm_5JGmAd for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 09:05:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 892C840D78
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PW/Jw3th
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 892C840D78
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:25 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so5613765e9.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 01:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796375123; x=1796979923;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SGBa2FBgU2tijl6mvHAjEF5AJIqE+/e/fCP61q4AHec=;
 b=PW/Jw3thErHlfPKNDZuEDaqdm7jOVl2Xtx1LLx3K7gHQ1Iu1j3mjHjx9I9oGCZWI6d
 z65Ueib7p2cAStktqnp0b7BAuP/4L0uuObU7n3ZRmxHhFxgSarKrWVrrhXfyDY9tJbL6
 CjzaU00MSauCLRmVjgHAp8T4IIoyLPjQz+XKiMM0HID8N+l58dfGt68t5ZbFzfLHcKRo
 2af/u4rZnyRRt2f4SfaqS8hU3q7WkfqLku5W/hPU95uH0ivbyiUr/cNmzUTT9kTRxnKm
 x9r76eEoe2QCM9AsRgZYveSQ3ga3c2BE8ZaUkQweOuDurLgIFl0QIS2Zw4ItWN339FHp
 scYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796375123; x=1796979923;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SGBa2FBgU2tijl6mvHAjEF5AJIqE+/e/fCP61q4AHec=;
 b=IoJ34AjH7C1Xl9kOqFSE1G2YVJFyGkKAYC+mFFGIpRCNqKuA8xS+iT4RWn+u8mO7jc
 pR2UN88obycYtt0DJ5DLqZPwy9E+KUi8YRhr81LgkkPz47cjN6NT/VkRUSJOw7ZMcrfD
 dhnQYApZnkbJGeE6GRXLdgSy9QhvWC9jI79tEZco/RktFgjyeb4qtBubKx0lBQU3m/j7
 4rVDeS/wqa55Mifkd6b9fqEUK8qGfxCfHYje8S2ZMwom9XGAnZbqio5ba4tdcjEXe5tu
 FKyLxkXyNAxamuV0pWcq3jAEV2bk/nKIfWxqHMi+lKxv0mWhNulG9VQCZFNN691j2UVv
 KhWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgnH1HI3TqeOHHHVbavCEkE68wecA0Tz2seLqV/A4zVGrZQiP4H1efyHMZIM/cs/JLQsnisOY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/r8j0thdbZChUbSfYCRAZbaJlGVPoFFiT/GxfoiEQ469KbAeLK
 XRLq1nNRK6gECijerWle2cmkF3H05QNwk2oalPE9cEaA4pJo56tXC+rz
X-Gm-Gg: AZFdTZc5Q22A3dpd44DdFw0a5e1ndIn9H0ZEUre0Tw+7DOyrDmAh23yEvMTQpLizMo5
 dKYQLmjPud4w/c4yoa6ouT8RaaGm8pzjFiM9zqf1YKKpg/spzb96E1diNhmhDLXs/Z5ZNcgFEu6
 99pYtYpSPuqhGX1mc/AlGISj5HKhUfA5q81Bs7Y9FNK8WnILG2dWGyHkt4UWliAiRyGtOXtsAOA
 CZqUWUrosnCfsrdamM5EyvvoqupZePMOICqjVeqFiCh+uo1W8d2f30SsxYxsyScYtqLNm2I6JV/
 zEnmZJY7MyN7JNj5U0z30kDiXEPNh8M3y2SZJQiaHvAeRGPykMu8/glPbicE1D+O/mS10umLcG8
 N401h8nBoVKczZZjRkCT9gQC3fFDob8cZpO8f3hdR4dBbgJM5y5CPmxX+AII0CMeaP+g4PYtyEL
 j4S51RKabj/DYumhCcVyfWRx7iTra/Q+Ng8Njgf5TVRiFn0bjt16Td11ST87QkHN6gZqFC8jVke
 K61CotyEE3hTAPRoRfBGKrAP7Y+8SK5kqfQU0yZzbK8NdyKVAeIdDYoJmdpFQdFM6idihUqjOZE
 CrXC8EbI8HrBr0+V1RxbJc2YFU1WWPj+b/Y=
X-Received: by 2002:a05:600c:1384:b0:4bb:e25c:e9f6 with SMTP id
 5b1f17b1804b1-4bbeb8eed24mr25441115e9.30.1796375123011; 
 Fri, 04 Dec 2026 01:05:23 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm4087946f8f.7.2026.12.04.01.05.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 01:05:22 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v2 6/8] usb: ehci-vf: drop the port number
Date: Fri,  4 Dec 2026 10:05:13 +0100
Message-ID: <20261204090515.2230210-7-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204090515.2230210-1-mehmet.fide@gmail.com>
References: <20261204090515.2230210-1-mehmet.fide@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The port number is left only to pass to board_ehci_hcd_init(), which no
Vybrid board implements. Drop both.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
---
 drivers/usb/host/ehci-vf.c | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/drivers/usb/host/ehci-vf.c b/drivers/usb/host/ehci-vf.c
index ba1e8011067..018c16a509e 100644
--- a/drivers/usb/host/ehci-vf.c
+++ b/drivers/usb/host/ehci-vf.c
@@ -18,7 +18,6 @@
 #include <asm/mach-imx/iomux-v3.h>
 #include <asm/mach-imx/regs-usbphy.h>
 #include <dm/device_compat.h>
-#include <dt-bindings/clock/vf610-clock.h>
 #include <linux/compiler.h>
 #include <linux/delay.h>
 #include <linux/usb/otg.h>
@@ -45,7 +44,6 @@ struct ehci_vf_priv_data {
 	struct udevice *dev;
 	struct udevice *vbus_supply;
 	struct clk phy_clk;
-	u32 portnr;
 };
 
 static void usb_internal_phy_clock_gate(struct ehci_vf_priv_data *priv)
@@ -93,20 +91,10 @@ static void usb_oc_config(struct ehci_vf_priv_data *priv)
 	setbits_le32(priv->misc_addr, UCTRL_OVER_CUR_DIS);
 }
 
-int __weak board_ehci_hcd_init(int port)
-{
-	return 0;
-}
-
 static int ehci_vf_common_init(struct ehci_vf_priv_data *priv)
 {
 	int ret;
 
-	/* Do board specific initialisation */
-	ret = board_ehci_hcd_init(priv->portnr);
-	if (ret)
-		return ret;
-
 	ret = clk_enable(&priv->phy_clk);
 	if (ret)
 		return ret;
@@ -139,17 +127,6 @@ static int vf_parse_dt_addrs(struct udevice *dev)
 	if (ret)
 		return ret;
 
-	switch (priv->phy_clk.id) {
-	case VF610_CLK_USBPHY0:
-		priv->portnr = 0;
-		break;
-	case VF610_CLK_USBPHY1:
-		priv->portnr = 1;
-		break;
-	default:
-		return -EINVAL;
-	}
-
 	addr = ofnode_get_addr(phy.node);
 	if (addr == FDT_ADDR_T_NONE)
 		return -EINVAL;
-- 
2.56.0

