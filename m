Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F5D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hZ2Jfk4R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNbontIi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97F18812A1;
	Thu, 10 Dec 2026 11:14:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G2y5oIOT869w; Thu, 10 Dec 2026 11:14:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFB9F81F0A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901248;
	b=ep+QXTQJ2t6mpY7zNdr9tL9ZkqY8Ruy8+KN1k4vMi0gBtEFfP+WPGvYOKtoXl2/daZpM
	 Tw+t0LAxo3To8tkTB7C0ivvjHs1KE8P/CY6v25rBmKxIe1WJDOavDJ/jDPsMRaxZmM2Fl
	 YDljLGe71UNbAizN2DzM5G1qhUNq59b/JSs8AUjjLtWdgqfzuhzXRK+UvwjP33uAID/Om
	 gG2Jgr07E0mZpr0n2yUX9Yr61oKGPHOGjAV4yU2EZ1joasNg2ailhh38U63KPbbO9Zrqm
	 A7QsgObrT5A+792D0teMZAV1UW/qZh8Bj60GQoVegFgnuVmO2kRjhK/5b0g0OWPLAFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=04DUnQazZKkCtZuVQ+fjh/D9usol1pyAzlcEb1k87Rs=;
	b=X1Y9UVvFxEU7kCEdDG1COABibD38bwAcnjyvZb0+NnT2Vf8mv/LZm8pMguu2Fp7pAWLX
	 HPdLSDJoyPwW1f/jT24q/y+XfYCq/albmCTQLU5fttFsVDgOMu2wA5o0s8p3vTXMXTCcY
	 Vizl3A9noLRJmU0ghub1p/9D14Q5rjO/VzM7Em0xIHHoDnm8zBcWrgDCpsQn9zWp0LlRu
	 YSOJkSkkD2Pvbn95SIULwBocgVRJqNPRVGCuSWNTRfDqDqfD5L7KdXKVgx6d8odhUVMvx
	 f9O3hCAsFKGdF45P/4VPRXf/A1WyYzEslDLTbyU7zrJljmqulht4t0MpLjXwCVwlnSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796901248;
	bh=04DUnQazZKkCtZuVQ+fjh/D9usol1pyAzlcEb1k87Rs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hZ2Jfk4R5/p7oxwNKXoMuiu+u+lbeI1G9M2Yiy/hey78BkTXRugqcmtgnGjIHSf2c
	 flOGllbqPDNEXENj6UEIP1R1axLs1OxlIUKFDCbi6bOk5K3bY3PaK/lw2d2viugK5Y
	 orc5a/q/WmHgg/FXC/tAkwrm5goOItg87gNJvC9EzRcnc8aJWV5frqo/31XQDi7Kni
	 L/Bgfc7/SIUWMNc/MCwUMZbHfrQKNI8JGYqZ425mbb6mCaElZkKv/Y/N+XJuIsFwqt
	 xmFPMko4ooUba0wvnUn13KVVoQ3fw6QKcBgL4oaEFqi5UnKhVg9xbrc/S178Z6QsY6
	 wU98ybHXGqquA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFB9F81F0A;
	Thu, 10 Dec 2026 11:14:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EDB7347A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D3D146086C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 39Ah6SBe-QVU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:14:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E427D605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jNbontIi
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E427D605F3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:03 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1382762f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901241; x=1797506041;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=04DUnQazZKkCtZuVQ+fjh/D9usol1pyAzlcEb1k87Rs=;
 b=jNbontIi0LYHn9ed/Jf/wvoYvNQtdQjJn8GzYq3o2XA+SVoLmRMc+pGKKtniDX9XdD
 wrFdqFMt6gDvwOj6HzFky1rmz3eWHpJLzNeY7mn0zp7VK9pEQHvW9kYqUNfEroRTib4W
 XgnSOG2M/uDgtUaZaM3sXjS7PvOlnbFyhvOdqoFzZEeOIoP3frZaQc3LHpk9kgYY1CzQ
 ArfSFNrJep6LMgQRbYGqMHizwPaU1xql1NjwSeU1r3IumcsMdoB8DZM3Gbj9AxnkRtNG
 GRYwZMC9Y7sHonf5XCyEUt/WWLXpy0I3ZderZADZ0xvXmXBMSznUVxFpEpfTaKWzlGe+
 gfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901241; x=1797506041;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=04DUnQazZKkCtZuVQ+fjh/D9usol1pyAzlcEb1k87Rs=;
 b=lJJkkXbrJmiZt5REkPNXsfWcDmkmz8SxmCuR4DGL1JXqo7e+P3EyjRylvYXtUiccWG
 taTYEcr61bTHe/+icM/A/RQms0HUFoEvrh4vchVDNLi3e6fvMgMVIJmdU6PWfwi3bYNY
 1LmE4FclahWnKUhcO8VjNDQLq6V45iB9sQbN6qIUH6Br0ZucKPQFKqPRpTDLtal+BmwW
 ASdUZrgT0+HC06paOt1QkN8Gr9dgS/yEnXfrwdUFNtMqQcmNDojzQq8VWRS/cjnJG1rn
 5EVTpazRi+iJM00o89BFBiFhuoWR7quViWwu6dsrAE071038xZKcFaomiqQumSFQRhGT
 Jbjg==
X-Gm-Message-State: APuU4Z86Blh+EcHL4zCXEbEC05HLaSzkD1wlNZyZSZwqzZgAX/9qlCvH
 soHERKEttVTSI6vpxps/A94dQbTU7peYbwwp852lF5NC7dHBd2yCYUZ4jjtzOHemEHM=
X-Gm-Gg: AZFdTZdBIXD6EpAGo2sSDrNdJFIrBYQ5qzsFSJX5h5AqjfqWAY4my3jxL1XukccPm5J
 PadA8lqT1CpDQpkiXRay3H3F6dd2WK0QhSsmlX/VOjFUHwEqyYreMDFHzUdsHewOH2+KNiRBXSB
 9SZbVNzKN1aizVJFjqCy61zqBpHLzAB6JjoSBSUL6k6B2UFAwM+Bh6z19pjfDupTUMmOYnohG8u
 5f5wbn6XdXr4MKRookbcgHXAONaziioIAPSuyueUbL0eG+fc6tezTcRymOeNpPkR8TS2MOUBB3w
 WSg6YetDP3c3kcOx5Z3l4qHg7ce0mfVez6HeKnr4rN2gIDCQAI+w1P/IYWx+U4Zqfi7X6EUBw8g
 KWUyyro/k6G0xBCreNfxTsYtgmMgSliKuxtuvCUWTuUe5GEknPPUEzgHoP8b9tO71zdEJwWJcyW
 Nh4IXcN4qBrvGwooQFLzgOrWtjbjxcpxQQ7lDbxbJMdZ2Bs/afx3d23wfprAt2lqlR5RHB073nf
 +19j5GNiuiTjgHGozbt+HI9aVrEkKNokoloDeQclSizCHznJWq2SX1+BV6IqKxEOy7ExzEnSuhK
 x6IL9+Hpc97q29r4QRN4cvPi1hWu/zvqnKC7Q9ecFkGYrUwrNdw=
X-Received: by 2002:a05:600c:1e22:b0:4a1:88de:9e8b with SMTP id
 5b1f17b1804b1-4bc0ed3ba5cmr108875305e9.5.1796901241466; 
 Thu, 10 Dec 2026 03:14:01 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm12676324f8f.52.2026.12.10.03.13.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:14:01 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [RFC PATCH v4 01/11] rockchip: spl-boot-order: Add SPI NAND support
Date: Thu, 10 Dec 2026 12:13:47 +0100
Message-ID: <3c41ffaa94569b85bdb263cdf152fb4064e3f6d7.1796900951.git.angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796900951.git.angelo.compagnucci@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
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

From: Fabio Estevam <festevam@nabladev.com>

Make spl-boot-order accept booting from SPI NAND as well.

With this change, it is possible to specify spi_nand as the boot medium
like this:

u-boot,spl-boot-order = &spi_nand;

Signed-off-by: Fabio Estevam <festevam@nabladev.com>
Signed-off-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
(no changes since v1)

 arch/arm/mach-rockchip/spl-boot-order.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/spl-boot-order.c b/arch/arm/mach-rockchip/spl-boot-order.c
index d2dd5e10935..3942dfe6f5c 100644
--- a/arch/arm/mach-rockchip/spl-boot-order.c
+++ b/arch/arm/mach-rockchip/spl-boot-order.c
@@ -4,6 +4,7 @@
  */
 
 #include <dm.h>
+#include <dm/device_compat.h>
 #include <fdt_support.h>
 #include <log.h>
 #include <mmc.h>
@@ -75,6 +76,9 @@ static int spl_node_to_boot_device(int node)
 	 */
 	if (!uclass_find_device_by_of_offset(UCLASS_SPI_FLASH, node, &parent))
 		return BOOT_DEVICE_SPI;
+	if (CONFIG_IS_ENABLED(SPI_NAND_LOAD) &&
+	    !fdt_node_check_compatible(gd->fdt_blob, node, "spi-nand"))
+		return BOOT_DEVICE_SPI;
 
 	if (!uclass_find_device_by_of_offset(UCLASS_UFS, node, &parent))
 		return BOOT_DEVICE_UFS;
@@ -223,8 +227,14 @@ int spl_decode_boot_device(u32 boot_device, char *buf, size_t buflen)
 			}
 
 			ret = uclass_find_device_by_of_offset(UCLASS_SPI_FLASH, node, &dev);
+			if (ret && CONFIG_IS_ENABLED(SPI_NAND_LOAD)) {
+				ret = uclass_find_device_by_of_offset(UCLASS_MTD, node, &dev);
+				if (!ret && !device_is_compatible(dev, "spi-nand"))
+					ret = -ENODEV;
+			}
 			if (ret) {
-				debug("%s: could not find udevice for %s\n", __func__, conf);
+				debug("%s: could not find udevice for %s\n",
+				      __func__, conf);
 				continue;
 			}
 
-- 
2.53.0

