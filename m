Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CEC606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WMrjkw38;
	dkim=pass (2048-bit key) header.d=praqsys-net.20260707.gappssmtp.com header.i=@praqsys-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jN2ZvS5s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05CDB40B6E;
	Thu, 10 Dec 2026 02:06:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zdrXg6Zb5bv6; Thu, 10 Dec 2026 02:06:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1124B40BB6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868368;
	b=QR7xQ48Q5xNSUKq4zcVmH81+yuzlHCO1SvUFEQN71UyQ2nDikbvDcVDZu3T91qizmHp/
	 B42mn7dyapVQJKfU2z8q2bwPplBn4PwpY4apNtokIw1XOre93zixD8ed0AaUu03D0o0mV
	 +7imxsXg7DhHMW0eYE4URaqxPGm32d1orCunV5rvL4f9umHjnk1J5xvZUHh6WzHWsd0By
	 EbddkvkS+k1a+n/mjeYIoJkXmpOG3kIVZ4xJUoyIrxiGRfdVkZ+PHgAD0iTZSK29tLBtJ
	 8hy9VRp/Uh3WPHh6+KHOB/Wb1LzZHJcPanvOJKBuYMT4g0Idj6zgQqN4Bjj8+vd6zfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868368;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MapNgZn1WIDjmBHFkkj89hIurp/blUtt6dehHg9IjYw=;
	b=apDr2aqso56JwYSLVnJ3o89afCSIt+0GXMn/mRySOGmGGtAft/tfBxqJekJd3ffuK7x0
	 5UB31XPo9+rcItIsRrRzaZJMx8ZxmkcvU5sb95HkeJypP3wZU52LS6aXhnBX+AkLKxQ1p
	 xGDNwE7ySZfbDgXbRCJhhThjJlFw+w18Yu57UzJiQjxoSkQmOlr090yffwc7DPtcQZom2
	 TSB3Q58vs408TesjuzxNHX9Ywx/QwAolEwqbJ1CUC89blqXtn0VH1AUSTdzPTmRZZjVSP
	 2j9dnvzD1hf/tkeaOneeEX5Kiuc/QoII4VPCISvULMLVwA+lIFDgqv6zYWsMj8AOm+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868368;
	bh=MapNgZn1WIDjmBHFkkj89hIurp/blUtt6dehHg9IjYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WMrjkw38xOs1riZ9N4ORFVSDWEUYJDumFQh6uMJ2l88M3iVCrXcFainDtrWDHmFVU
	 b3TVLvI4387disY6cU8/sFcNWS4MCAZeavcpRKKCOy6nHYa3qAyipk4GR4YX166lvV
	 wajlcBmTVfVkYusm0RzPVO9zt+gY8fSRnDT6uqf9xBAc3+Fe+foogZYbUDey4CN/qe
	 vilP+fvXsULKbVSKNylvcZpL9bXXcsiwyYLR3vXvfWN/aS/QBSgPB7OnBOj6wotu0f
	 I9wiuyoIITrtzG8+rB0rf6uwd9mX908a2tH+YVuOkvyPioNLBTPno3ObSvUdoNOrv6
	 GjVtg97S/17ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1124B40BB6;
	Thu, 10 Dec 2026 02:06:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 420C625E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3FEBB60A6F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k1iqjeZwLFse for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 01:41:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 235FA60858
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com;
 envelope-from=chris@praqsys.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=praqsys.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=praqsys-net.20260707.gappssmtp.com
 header.i=@praqsys-net.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=jN2ZvS5s
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com
 [IPv6:2607:f8b0:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 235FA60858
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:23 +0000 (UTC)
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8e1e3569cf9so700237b3a.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 17:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=praqsys-net.20260707.gappssmtp.com; s=20260707; t=1796866883; x=1797471683;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MapNgZn1WIDjmBHFkkj89hIurp/blUtt6dehHg9IjYw=;
 b=jN2ZvS5s4z3kF9Ku7xJxpnEPhDD2jZeIdHjZEwH112CqQdVT1h+D1tm+Ri1HVOGUWu
 fxeVf+c1jZOxCKTzGBtBny9pFt0jTTrKD/Zj1ImYKZVJqIV/KY6+BnU7pOavwnj1mRYe
 np+rbbaO1Rm2aXQyP/hED91uhShJgmXE2NOVbhMXpybFDfL06qpnRI3drVXMNK9Uo/WZ
 XV6/VxmVIoV7/PPpfj1m9qNFhFL0vrq8j3EAPjxOUEvd0kG/R9CGvKDSE3M85etE9vSL
 xtQROo/gZ7j942o6tlXUvAEmvdwUesQzWcgxzuaZoYjaBz22DeohNLS77LbRtAXF97L7
 v2xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796866883; x=1797471683;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MapNgZn1WIDjmBHFkkj89hIurp/blUtt6dehHg9IjYw=;
 b=iRes8veNQY+rQKGLsfh0zvxNOZmAYL2JNuzUdraogroNM/caC6U+E6vwdmNy66ZYN8
 rZ22MNEGH1s+iCg3osg8zG9J3IRie9kpUotuy8v/JHkVbe0+51LDJYG5lwfzvzFPLVLr
 yI96GIecDRgEdbuQsBfSupZlSFei9/8QxMcQYzOLozCYdfKAsUu7k2zmC910UCUorzhw
 mUJaWkHMg08oxiAYF2Q89nbfR9M28MehcEFdMZtCTAT7MbQwLbWvQKZwdCQCYCJLhu8o
 doD/S/YhuD1s+DWIWMdJb8nceKqIApbs6/VFBpZI5UpHbQUJwdEIyJKEdXNUSCdZOvM7
 LpXA==
X-Forwarded-Encrypted: i=1;
 AL+hErGlKUfT2t5BikWA3yQU/nj//2i49whlfCZ423ko9LSLKPWjpYLyDCVQgqU5gnbS4yO5BU8uxsM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHf/1IRC5PfjfqsR++mVFTXvIl/V6J6aLJsvD6oGPOGNOmbTW63
 JkzShLnOlyYr+pdGhjA16RmLeVK7gHlKg2RY6ExZCSd6zwbUdwTTIi5pk/Jh9ENXAiD/
X-Gm-Gg: AZFdTZe0b1o6lhLjlTMobrbO3KaP4e7gzqeJcktYzhqNB/kIQ4hT8fLMFIz45TuviTW
 D2VgsZZBt1DCUiMFVqUFix9SEoJsZ+hiEHuwjvQdq7roj0oR/szi6s+pB3nK/0e0KOkjRbEfybL
 DulbXAb/UtGx1kqc8hdd/qKsHicGkWSslBauHVqIn35IHi08mB4VbQ9JYWkxgK6Dho+7Lr1goGO
 EwtSmtDsZRLmV8IEiWESsnIrvowhD4lZrEYnfNcL/o49tkWzaKKV81BTcW1yVZrUGMA0T1zuMbv
 GADpsIP4gdYGL33en7xBkuanc9aWx+wzJ06eQW5ncUOIFpYioHcGGcxEr12Rcd8XRYjamYsIkfk
 9Egq3NJ4pD23RNkXcxlbPi3w2bZRgnkTsUyJPhz9dJBPNnzTLI7KsMHrmFfAncf61cabrgdIoZH
 lFCrQ+PLAT7tsmWQ67dUysVyQS+Wnysn42y1O0Bv+hmNRsGXVQPXa4Bbl26y4WZJZy3RedjavJF
 jBUfhGcQuYx2ST2zrEHkajxXe0F9LU3l1Pkb/XEetiqRUYtUkw6qmcPkJtXdAw4WtHo78Wo7+Vl
 Bm+DhtIH2ImVVtv5ryzbHj8MA5pFDORph3p5MK8=
X-Received: by 2002:a17:90b:3148:b0:3b3:a9a4:a60e with SMTP id
 98e67ed59e1d1-3b86f6dad96mr4827865a91.25.1796866883254; 
 Wed, 09 Dec 2026 17:41:23 -0800 (PST)
Received: from malchior.. ([79.127.233.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89f5f7155sm701643a91.0.2026.12.09.17.41.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 17:41:23 -0800 (PST)
From: Chris Slothouber <chris@praqsys.net>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Chris Slothouber <chris@praqsys.net>, Tom Rini <trini@konsulko.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 2/2] clk: rockchip: rk3328: Add the PCLK_WDT rate
Date: Wed,  9 Dec 2026 17:37:33 -0800
Message-Id: <20261210013733.576688-3-chris@praqsys.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261210013733.576688-1-chris@praqsys.net>
References: <20261210013733.576688-1-chris@praqsys.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:55 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3328 watchdog (dw_wdt, watchdog@ff1a0000) takes its clock from
PCLK_WDT, a gate of pclk_bus. rk3328_clk_get_rate() has no case for it,
so the designware watchdog driver gets no rate, its probe fails and
CONFIG_WATCHDOG_AUTOSTART never starts the watchdog: a system that hangs
before Linux's watchdog daemon runs is never reset.

Return pclk_bus's rate for PCLK_WDT, computed from CLKSEL_CON0 (the
aclk_bus_pre parent, CPLL or GPLL, and its divider) and CLKSEL_CON1 (the
pclk_bus_pre divider). The gate itself is left to its reset state (on).

On a ROC-RK3328-CC, CLKSEL_CON0 reads 0x2500 and CLKSEL_CON1 0x1111 at
the U-Boot prompt, giving GPLL 576 MHz / 6 / 2 = 48 MHz.

Together with the designware driver's -ENOSYS fix from clk_enable()
(already in master), this lets U-Boot start the watchdog on RK3328.

Tested on a ROC-RK3328-CC (2 GiB) booting from SD, with this change and
the designware fix on v2026.01 (the touched code is the same in master):
- before, U-Boot printed no WDT line, and a system whose init hung
  before any watchdog daemon ran stayed hung (25 minutes, until stopped
  by hand);
- after, U-Boot prints "WDT:   Started watchdog@ff1a0000 without
  servicing  (20s timeout)", and the same hang was reset by the watchdog
  3 times out of 3, about 140 s after each boot (Linux's
  watchdog.open_timeout=120, then the 20 s timeout); CRU_GLB_RST_ST
  showed the watchdog bit.

Signed-off-by: Chris Slothouber <chris@praqsys.net>
---
 drivers/clk/rockchip/clk_rk3328.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/clk/rockchip/clk_rk3328.c b/drivers/clk/rockchip/clk_rk3328.c
index 7701a9734ee..bccb20033d7 100644
--- a/drivers/clk/rockchip/clk_rk3328.c
+++ b/drivers/clk/rockchip/clk_rk3328.c
@@ -672,6 +672,29 @@ static ulong rk3328_hdmiphy_get_clk(struct rk3328_cru *cru)
 	return DIV_TO_RATE(GPLL_HZ, div);
 }
 
+static ulong rk3328_pclk_bus_get_clk(struct rk3328_cru *cru)
+{
+	u32 con0 = readl(&cru->clksel_con[0]);
+	u32 con1 = readl(&cru->clksel_con[1]);
+	ulong parent;
+
+	/* aclk_bus_pre: CPLL or GPLL (CLKSEL_CON0[14:13]) / (CON0[12:8] + 1) */
+	switch ((con0 >> 13) & 0x3) {
+	case 0:
+		parent = CPLL_HZ;
+		break;
+	case 1:
+		parent = GPLL_HZ;
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	/* pclk_bus_pre: aclk_bus_pre / (CLKSEL_CON1[14:12] + 1) */
+	return DIV_TO_RATE(DIV_TO_RATE(parent, (con0 >> 8) & 0x1f),
+			   (con1 >> 12) & 0x7);
+}
+
 static ulong rk3328_clk_get_rate(struct clk *clk)
 {
 	struct rk3328_clk_priv *priv = dev_get_priv(clk->dev);
@@ -680,6 +703,9 @@ static ulong rk3328_clk_get_rate(struct clk *clk)
 	switch (clk->id) {
 	case 0 ... 29:
 		return 0;
+	case PCLK_WDT:
+		rate = rk3328_pclk_bus_get_clk(priv->cru);
+		break;
 	case HCLK_SDMMC:
 	case HCLK_EMMC:
 	case SCLK_SDMMC:
-- 
2.39.5

