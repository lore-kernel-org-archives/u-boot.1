Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269B6606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z/k0O6LZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilTT8hDU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0163260745;
	Mon,  7 Dec 2026 17:10:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mQup3EPB36vk; Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F3C06073F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663442;
	b=ea5nOVonflDMYzbo1mVB/maPfJHBPRSjxGitzRxlEXsax6qxr2KwZvkkcbqY1+l3s0jh
	 DbrWdFICB91jKlMn6w5SOCgQg2ah6f01/5RZZH5Wy6W7V57fH70IKVG/3F28IqmhieRIk
	 zv4GrqlEUv0yzACeMhbanSk8QKCu58JoRXdtkbR5nps6xB3N2V56bemaZVBM7zON6vnr1
	 cEWQeoTLXiEyF4GL640R63TlkU0gd459o5I2aZ+X2QnjTIKKCz++LgGlyIBrRfAjM0udr
	 DUeq7jWFy5q11sHdF0wPjTT93znnO8i8Z6M8djiQfHh+VSmzEAIli4vd6zOZkKW4i6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CJLz5dZe0EeTFTdDT4aBjp3fO/Iqdex1fmx2IMDwu6A=;
	b=iOQ0BhlXEbrOtY+w4M3gH2SDdmE19QV6hMwf54kcV72TnLA9ZEixlai67hVlRxDEp9RU
	 hadoyoC/3vo7GjBwfSWOZW9LRjwXbUzAdO8CLmeKgPdLhfEaPRtJv560zTDF3DeKylFc4
	 sYpNDdMlhZhYFzvMUTU0pDVx4VCr65910SGCsi0Tq07yG5o//almUMAf0b2qaa3qXo2Xs
	 qqCJhX79JGgZxz+WvMmKiKR+mZQNve3sCUidsPf8wBbmdTuGHfiR1FaNzplvtglf8ldhI
	 lWZ/n8VanyRzf0dgiaMCE3F4Fad6Kg68qwlC6z4jvkNcBqAjMDHt1YnSLskYS99FTVw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663442;
	bh=CJLz5dZe0EeTFTdDT4aBjp3fO/Iqdex1fmx2IMDwu6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z/k0O6LZ6hnhGacYajOv3yyM8JV5dCFQhHhURmdKTkDOf5U1swJ/MmGaMUbCaQW9W
	 wcDFRw4LdB5TvzO/zvozrOvhWTn7PZqufQL/WCgMimYFKYIDjJsYr5nPCHrJq1yXj1
	 1rpgzzqMMiA8+Tn72DH1pGHMvIrKx6m6LCYOjrhPnBujRouJMs/i8D25MN3aEN8Roi
	 OhamTLZUKO6OcLntAPvkWTqTkpW/QW97qCtZ+ZGwmxXjGg0B3gV7lWrAllYVzNScRi
	 oy/YHO870qzwH5NMn2uOHb8+IK4QTpW6W++4eeIEE2j8g1vNIDTwms4mOVmCMy+BPq
	 N1vmOlCTEiLwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F3C06073F;
	Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E3DD9D36
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D196380E76
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lo7KyK3iIorY for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 21F5F80DC7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ilTT8hDU
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 21F5F80DC7
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:35 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so36099035e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663433; x=1797268233;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CJLz5dZe0EeTFTdDT4aBjp3fO/Iqdex1fmx2IMDwu6A=;
 b=ilTT8hDU9eiznWIUiNffQ1V+YlBcullcq+EwCsoSUQoTkqlp5ntSAXvyZ0Tra20xXy
 XDB6p5+mtFC7k1x2L1Yz7+dn6tP2DKRIDwcNQKKesYX8rFzO0OWuxVwi7ZpGBY2Jqnd1
 IXZ0ud3LjqMZ8bF1iav+RscRRtfgmEfAZdjK04rjbGUW9Fjhh5uePgR+36Tw2j8RHaf3
 mszgPvZ/0vFmHS8WVz+wMV05+2V2g+Ue/ZiRgwftnxsXXyjGMsiIDhQv+7i+E7Y4wz3Z
 cf9WNrmcLY29vv/YSVcIBracNlhT7oRYplhZJA5bnkndk8hRmsU14EIcTLXEUSJ9P8G2
 m5CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663433; x=1797268233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CJLz5dZe0EeTFTdDT4aBjp3fO/Iqdex1fmx2IMDwu6A=;
 b=FLMHs80sOE/rx9Me96TDsVPez7cpXUNvS67XIP/8qKqZAAVTFfRgCf1WF1+t0uBbfW
 +NGw0s4v/C8JdpJtyi6SZBuSK6ieD5Snk92RdkhFBdu8h0PUcCfKTETcOfVs3LuGRnW8
 RrZxu5YvI+h/4LQAY9ICqw+XKJmaL62FJGjtlVhnbczbkDWBvHj24O7JBDK2rJgjk6pS
 v3atmOM8+XGVhIqVfwuylvXY7F257x/ENm2W/Hw4T1Jlwq/bh902sQXl47IWTmudpz6K
 ZykBxZBp+Rcvsj3Wqd0kpVxpxoUhMB0++9N/tqqW2KpC4asuTMAaEUPVAA/7FaA2qJrv
 nK8w==
X-Forwarded-Encrypted: i=1;
 AL+hErG+fz3IX993UU8Yd49U5VeyMENzrXaW1SHMJ6MsXOykjzvJrXlbgR8qMkNx2GwCmdO5jcU7bPU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8fCeByNxf4jy9n2irwADLDY/JZo5xdM97dQOCnLgsUw3NJNtJb
 85XzdJkI0lULVbT/DfYlmg1d3JLObm0qoWY4XDqTKVDxGGPUmCjawQx1
X-Gm-Gg: AZFdTZfjY73rtr8v5pl/JybXVy9UzrfrR9N/31mpEzZ+D2n+1S8V1fZLolhvSbM+xIu
 bf3YtcvOjKXoM0rG0UGB1+qQkpMgdzrz8gmzSTZONFyVO0ZRGH7AGVhTBbQ6xYdIP4zE4/DYpXp
 343Vja75Abwda9J84vmPNpHiFDfqwioRmacXK2BH8xNevdXe3sUxU0g8MITtP0wz1RsIeNIMJRZ
 pkX7oC4lKjmaWTBy694dJNrEu58YrPjDC7WEvAqMjB9BYnRAUE+mrN5bBX3s2pVtu826ru7zQTv
 62xRFZZ28l8SvrzLgbuQgQlreWkwhiKZrzxAPrQZg/kWbsbFieygWzut0xHcocivWgje9ksz1qf
 8NJoLqayS8wzTMWf5Hoy9C5MA1vWNHK38W9H4Ae6RLG6EVLXU1A45G3THbwhlLnJr2I0PtAD1Jd
 YsQu9JRS3y1mwFqbAWEptVfnyQl7b4i2yUc+ooZTYoBhfxInDS3tU06fzDeFEkQoE+HEMvTvzrE
 njHiqiM3Q3IFawNaBrY8feGyYL7loTOsB3eM+gudhxVGLWz6q6qek5KBXxB2Onk6hM16dj8s46r
 6QkShnoTeOtJOu8b0kSZwsD3O01RfsCE6Ts=
X-Received: by 2002:a05:600d:6510:20b0:4bc:5e8:80ea with SMTP id
 5b1f17b1804b1-4bc05e883bbmr10786815e9.18.1796663433243; 
 Mon, 07 Dec 2026 09:10:33 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:32 -0800 (PST)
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
Subject: [PATCH v3 2/9] clk: imx: pllv3: wait for the USB PLL to lock
Date: Mon,  7 Dec 2026 18:10:22 +0100
Message-ID: <20261207171029.3605814-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207171029.3605814-1-mehmet.fide@gmail.com>
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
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

The USB PLL enable powers the PLL up and returns immediately, so the PHY
can be used before the PLL has locked. With ehci-vf on the clock driver,
one usb start in about 40 after a usb stop hangs on a VF50. Linux waits
for the lock in clk_pllv3_prepare(), and the ENET PLL does here, so poll
the LOCK bit with a 10 ms timeout.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/clk/imx/clk-pllv3.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/imx/clk-pllv3.c b/drivers/clk/imx/clk-pllv3.c
index 517f4797aea..b2964e77905 100644
--- a/drivers/clk/imx/clk-pllv3.c
+++ b/drivers/clk/imx/clk-pllv3.c
@@ -146,6 +146,20 @@ static int clk_pllv3_generic_disable(struct clk *clk)
 	return 0;
 }
 
+static int clk_pllv3_usb_enable(struct clk *clk)
+{
+	struct clk_pllv3 *pll = to_clk_pllv3(clk);
+	u32 val;
+	int ret;
+
+	ret = clk_pllv3_generic_enable(clk);
+	if (ret)
+		return ret;
+
+	return readl_poll_timeout(pll->base, val, val & pll->lock_bit,
+				  PLL_LOCK_TIMEOUT_US);
+}
+
 static const struct clk_ops clk_pllv3_generic_ops = {
 	.get_rate	= clk_pllv3_generic_get_rate,
 	.enable		= clk_pllv3_generic_enable,
@@ -153,6 +167,13 @@ static const struct clk_ops clk_pllv3_generic_ops = {
 	.set_rate	= clk_pllv3_generic_set_rate,
 };
 
+static const struct clk_ops clk_pllv3_usb_ops = {
+	.get_rate	= clk_pllv3_generic_get_rate,
+	.enable		= clk_pllv3_usb_enable,
+	.disable	= clk_pllv3_generic_disable,
+	.set_rate	= clk_pllv3_generic_set_rate,
+};
+
 static const struct clk_ops clk_pllv3_genericv2_ops = {
 	.get_rate	= clk_pllv3_genericv2_get_rate,
 	.enable		= clk_pllv3_generic_enable,
@@ -429,7 +450,7 @@ U_BOOT_DRIVER(clk_pllv3_sys_vf610) = {
 U_BOOT_DRIVER(clk_pllv3_usb) = {
 	.name	= UBOOT_DM_CLK_IMX_PLLV3_USB,
 	.id	= UCLASS_CLK,
-	.ops	= &clk_pllv3_generic_ops,
+	.ops	= &clk_pllv3_usb_ops,
 	.flags = DM_FLAG_PRE_RELOC,
 };
 
-- 
2.56.0

