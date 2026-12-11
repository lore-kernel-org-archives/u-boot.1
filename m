Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE118606A327
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VmXY8wQ9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EaOQi3/9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B643C81E47;
	Fri, 11 Dec 2026 16:54:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JkkFgMusQUMB; Fri, 11 Dec 2026 16:54:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CBD6D812FA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008042;
	b=cwysVq0REauE7GjaDZ/U8KRXTVBvt77Q/Sf89yGHfXfQnSBtbUqOvzUUQkd3II5OJGPk
	 h/NmWht7p5ZEVHUkEbiGlAKLrjPwYvgnL97RCfVPTRlyIz0+0zC4a6jRLPkz9xjOaH3X4
	 dygno4tA8WCZpsdxiM/6jYWT4wGmGh0zYYdauou6AC7cLrSsaMbXmnHmGcNBSC96peRwU
	 CxTyjn4RkX/+UasR7DGiKk7+E+SV0qOaOag0UeIv4R4Nyo7W+xtDSTeRDbKaAfakkNbMW
	 ygicSYo2wBYI9yjQqd+2BMDySnQQYXcHZtU4IX7oPQ/9plOEKjnhcyZxD4e9Jc2zu9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008042;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NRd6jgxt46heMkEtSQcz0ahyXoXh0UYUb1j2HOJu9mI=;
	b=h0I/kTGW2WhtchjMSyOdXLkcFawEiwugte3eNghJm+vypIfChtReU619e5Y9aomplQhA
	 9O2Xy0qnsCknG2emH/75u+9GCDMfPzIlYm15LeCQPOtQ4ye3581p2C+jlUAR4cYmh+/YC
	 7sGeH6sgp+YkYNsB9qVGK8F5DruesOA/HckwY0kpOgQiJnGRAJJ2C9bIyVdVfhaBLFXPp
	 2cdRFdh9zuVfcIgZE19cOMLbdPKUkv1eD6j9BuhC8g3lXdRqU5NT+QBVaALimsGtZMMaD
	 pTIvxc0Xp1ruAwjfim4ZPYFLCq06Ra8ibWL4xx/alYmuAUwxwvugUPjoUTH9PBBGNyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008041;
	bh=NRd6jgxt46heMkEtSQcz0ahyXoXh0UYUb1j2HOJu9mI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VmXY8wQ97nl/29V4KLrB69iZCmrewbFjwBQ8uE9btCg7BROgZa7Ns0M9K3RN7d3C/
	 zz3PrFUegM6LImyMUaswR/gSrpUwmDBWstiTEH+srmH0H6ADAWMKnY31qsf2DKKbu/
	 rfEcjCkf7f5GzQdOSMeRWdvcjvSE5LZlTt3HASO/TnXjTq3eS0uhFLKOSIYeFdAOxD
	 FZo02f42mHA0rDuOcQni07VtSmoWAqmD3DL2VjAV228zEsYSz4vG0DhULr3BaFtRpC
	 rAGnffPylTqRFPcoq2zwhmFwn6kYDNF7akho0vh/vy8WBRhDG9IhTDZchzgN6AjN8U
	 0If9dDSOsIiKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBD6D812FA;
	Fri, 11 Dec 2026 16:54:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9877A2FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 79FCA60B4E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ucHhv9xqY7e for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8818960B34
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=EaOQi3/9
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8818960B34
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:54 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71bb0f27587so695049eaf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008033; x=1797612833;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NRd6jgxt46heMkEtSQcz0ahyXoXh0UYUb1j2HOJu9mI=;
 b=EaOQi3/9WXeYL0Yat7HeBMrDYULoV36+JIU7u+KAARpZKUDytyUn0Da5FowILb/uHr
 gBUHPHEUUKZh8LLgIqVa1suEIkfwto1+65/nrvJtT0bBUWBzIB37zK8uV/X3fStFZUh1
 Kh51hcbEpR3VZlBQ/D4s7FCAtv3ZwB8IUjIRsB/nQ8ncE20AvjMEg9yZTXiJtwTK+4gj
 5Isg76nb29pMwdCaaij9xhg/grRgrx8fJLbZ6Y3dJH8kc066EzJVyHpIXtnJErLv7CS/
 fkUyQQkVKLD5f2b+Ij4C5nrryFH2NC2JokPtFUGrjO+TNBijuOQpJTIEi22CNBCYo82n
 JIww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008033; x=1797612833;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NRd6jgxt46heMkEtSQcz0ahyXoXh0UYUb1j2HOJu9mI=;
 b=HQeNO3+KHMEsBwzghe4TD9b25NuaRnJ/fp+4Z9eXLpDMh15pCOFsSHdyAIQr6Wt9tL
 mOTHJsHjh/VUMZOCWIwoljyWvpRHPjv0kITRC0LLKlkM2NtiDI178vhGf2pknt1cNDxN
 MNMOQuufNFLPF2t8/g08xuXHMYfDVilL/U5LTI8BP6eypC305K5UIQj+4oOOb7cczN6W
 RlqJ0E0TJY8D6o61WsYR/YQaGaNxu21xT7PrUGVTT4lHQwJyzxj70niCpUDSJg3KjWVO
 dlfq1FRpzPtV2ZAuzzxk3OsQl9xxSi0bhfY9Yc0cN4oSjLO0Vyk9ibOIxvggbRuaajQr
 eyAg==
X-Gm-Message-State: APuU4Z/OHDsep48jgvVGv2lhUSW1BqCQbUzGHt+RIAo3nGjP79DMC/3q
 DFMjKB8ek2Z6QWBfO+V5zIymVRRiag5Dz5vXgXHf1pMJHzZe5AwD8pclyNlL/zcbpws=
X-Gm-Gg: AZFdTZcu4eYrrxrscu7Pfzp2M7zwODouDHuElNPCjbB1YmcypyhS4nKcpESH7u4sLmv
 eOH4MqhAc+rot9dJ576e8F9xkN+5K2pOmZtxCnb2e1iIrMtRNOw6XPcKC+v5JLzf0xHvHtb83z9
 X8joQPRL+IDkFJ7cCxSyCixBJrYdLTt4WNltMl5NR1I64UP4Ad+xJEcNINIGMCkJAoluP3VMeQY
 U+rLCLLbuedamDXsqOPHTJSthUencxneLip23Lpx6HB+yRVXBz/o5yS0M8RyTMCGPzgT91p+ZUQ
 H/4At+aPsVnHWj060E8jhA+JZPeTyU6EbV3bZdC6ZakwA/nb8o9t4oNPAbkUFZ5Dkwyp8/J04pQ
 4H6ukA+PVfRpqkfiQAnV1UHttmIAOA3NtCj1djYrK3xs/YyNJtyCgHRZl8t/k1V+I/AtVbLK+XU
 tcK0hQ5ECslPhm94D7lxaZluGeI4bsR2QGOVpofzn9PuAt7JH/OYOBX7NXGKqgYHXR8/ZoMopg9
 1yqXN7xS62L+5TpB5G2ubGjs4c+1akQ6unkUJfu55zdeMOO/1M6gU8iSqEyCj4EtVDpEAFyKGRA
 sHlollB7n0hNjlqeQ88CfePQyki9OxbyuJfCUbmE4pJrzJ4lZd4YnJ4=
X-Received: by 2002:a05:6820:1ca3:b0:71b:df4:1b35 with SMTP id
 006d021491bc7-71c4cf54170mr2543810eaf.49.1797008033450; 
 Fri, 11 Dec 2026 08:53:53 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:52 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 11 Dec 2026 10:51:55 -0600
Subject: [PATCH 5/8] cpu: mediatek: read the chip ID register directly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mt7988-bpi-r4-v1-5-92c9dd8019d9@baylibre.com>
References: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
In-Reply-To: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2319; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=g3otOQQPphZ5f0QoG6bNQWCtu43swgHpbDsxKV90vk0=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHCqHfHg4rwZdz0Pfv+PmcllyK9pF1zSvN1Tfi
 31Nn5Vfi2CJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqhxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AG1UH/3JDsw7VxvAzb0LWY06sQ3FtOG5yTXfXMOpQCiL
 RjZ4p/tjoGj+hZzRscQtAYGNO+xkPH6DjCGTD87cpUuGU1Csw41pOPuiJD9FawrD/J9ZN5fQ321
 pU7HrEDiowyf1zbSpKBItqMcZ5t5534FFfT5HASCEGL20ohIEhw6EKg2Ua1kRZAK9tcfGCJxiXk
 uRWlv1Fnn4GCmPnnqw6l+CoZugi0JgwF6HpSGGWLl+fvJO790G8Hag7O5RKHe6pcyAgVPTaxEow
 ps4056SyB1/NaK//1ud4lepCEWbvOZ7Si0TUglpllBMUGyOiTY6MSe1kjXVrR0ljRs15s30YG3G
 HhsM=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

Read the chip ID from the register at VER_BASE, as MT7623 and MT7629
already do in print_cpuinfo(), instead of from the syscon that the
mediatek,hwver property of the CPU nodes points to.

The mediatek,hwver property only exists in U-Boot devicetrees and has
no upstream binding, so the driver failed to probe with an upstream
devicetree and print_cpuinfo() stopped the boot. All the SoCs that use
this driver (MT7981, MT7986, MT7987 and MT7988) point the property at
the same register, so the output does not change.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/cpu/mtk_cpu.c | 33 +++------------------------------
 1 file changed, 3 insertions(+), 30 deletions(-)

diff --git a/drivers/cpu/mtk_cpu.c b/drivers/cpu/mtk_cpu.c
index 4f4e5480eac..2b74d4e5b89 100644
--- a/drivers/cpu/mtk_cpu.c
+++ b/drivers/cpu/mtk_cpu.c
@@ -8,21 +8,14 @@
 #include <linux/types.h>
 #include <cpu.h>
 #include <dm.h>
-#include <regmap.h>
-#include <syscon.h>
-#include <linux/err.h>
+#include <asm/arch/misc.h>
 #include <linux/io.h>
 
-struct mtk_cpu_plat {
-	struct regmap *hwver;
-};
-
 static int mtk_cpu_get_desc(const struct udevice *dev, char *buf, int size)
 {
-	struct mtk_cpu_plat *plat = dev_get_plat(dev);
-	uint val;
+	u32 val;
 
-	regmap_read(plat->hwver, 0, &val);
+	val = readl(ioremap(VER_BASE, VER_SIZE) + APHW_CODE);
 
 	snprintf(buf, size, "MediaTek MT%04X", val);
 
@@ -41,24 +34,6 @@ static int mtk_cpu_get_vendor(const struct udevice *dev, char *buf, int size)
 	return 0;
 }
 
-static int mtk_cpu_probe(struct udevice *dev)
-{
-	struct mtk_cpu_plat *plat = dev_get_plat(dev);
-	struct ofnode_phandle_args args;
-	int ret;
-
-	ret = dev_read_phandle_with_args(dev, "mediatek,hwver", NULL, 0, 0,
-					 &args);
-	if (ret)
-		return ret;
-
-	plat->hwver = syscon_node_to_regmap(args.node);
-	if (IS_ERR(plat->hwver))
-		return PTR_ERR(plat->hwver);
-
-	return 0;
-}
-
 static const struct cpu_ops mtk_cpu_ops = {
 	.get_desc	= mtk_cpu_get_desc,
 	.get_count	= mtk_cpu_get_count,
@@ -77,7 +52,5 @@ U_BOOT_DRIVER(cpu_mtk) = {
 	.id		= UCLASS_CPU,
 	.of_match	= mtk_cpu_ids,
 	.ops		= &mtk_cpu_ops,
-	.probe		= mtk_cpu_probe,
-	.plat_auto	= sizeof(struct mtk_cpu_plat),
 	.flags		= DM_FLAG_PRE_RELOC,
 };

-- 
2.53.0

