Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20360606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ahYPXTwm;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=p2u2mPZu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEA0D40A85;
	Wed,  9 Dec 2026 09:03:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7xFKjh4H3hvO; Wed,  9 Dec 2026 09:03:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 28643405A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796807001;
	b=sa3g8W07bGzydvCivjdwH/D+mO4NQ2Y5P4X4qbN1UUWFL8kq7iNy0WS6QXU/rCkG0PQb
	 +IEyQHqQL49AUg4OiVqOFLwnWFSDkULOkUjQBRfmEDIhnsavJ9pSPWyAGBtfT+5hTzPLo
	 QPUwcRx9GvuD20BroCNOYcJ2zRaf4DQrKOvYzhSo9kyKsnWE5k33KxPMagXAS+Nj0oSxI
	 UyVyprrBS5oRKXnIKeXqmbKwCfmCnFNUJctT710qABhtz2A5aAVkAfJhRIFqDMLFIEdET
	 5fs7NL0A79PJ5dvuhE2HKfryBJRUoJQaDEvjHEdQLMu5GJp6yYjblANmtUJiwuJJ9Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796807001;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=a3clPi1cl43jlpVtaDPcGsfsNuHB+7ZoWX5UgaSF/bc=;
	b=RcdffNjWvE0tBAbPEaVcMVH5YGflHOqTpbeCAlW2IUF3RTjG8xLCuScjWREZC3YqfMbc
	 ZuiBJwYPq0qHd9q32LCo88Y2APjjLUmpkWYoBoXLnNSHaMN5zMmlTdXP7IZbirvyU5mWf
	 Zo0bX1SEzgvk0uHQppX0UqMDo+I7l28Kjq9FkU8KwTLC3zFJ6u7gAQZFTgRUjmX1e/ewa
	 Tzqbb3E1VjldcagEPdq8ZJ5LO3EPiM75EhqQ2VyfKI5MIjlczguKMSDC+zcuX4B1ZtulU
	 3yZLZkplShnsxBoPQGw2a8WJ1pgcQsvCs8xCdgxAAM/MS7Qg05rA1q/rOvkVWyrt1zA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796807001;
	bh=a3clPi1cl43jlpVtaDPcGsfsNuHB+7ZoWX5UgaSF/bc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ahYPXTwmASnBiE8nCBLFXz5Al8rTYcWgUs8FvTIJzfwDTn7Jj2kNLYLNaZSrXePXi
	 uL12FQWjuEi7a3gVQk71MfHlRENQ8qck6bg1d9txojdHuK50mJALrfHePCNy36yKH6
	 LxxLI1o8DsWiOhOC+4eK/EI0qFfpRP10rcAEgwbpWH6H698H18h2d40E7FHcjSGK5f
	 3FzCx05aySWxauvr96GIGVCOieRuu0a4pjcGqW+V4cgpzyXOeHeJVcaR9NUS5w/Rux
	 e9ZLr3viYf3Ss0u4a5dgIRpMIN12bTaPDZwFsMIBWDLCBTZ6xtlknn4SuyNDE6/tvb
	 Ads+6xnOzBkqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 28643405A7;
	Wed,  9 Dec 2026 09:03:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D57332FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C38AA80C27
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jpv0oQlpc5C for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:03:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C0D5880AF9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=p2u2mPZu
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C0D5880AF9
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:12 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so4242005e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796806990; x=1797411790;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a3clPi1cl43jlpVtaDPcGsfsNuHB+7ZoWX5UgaSF/bc=;
 b=p2u2mPZudAriDeU7FXm/tQu6LWHNfkBMSgKCjMHNZ+CcBWW28d63J4jlxuXYehtCXR
 UCooHRDoEtkSYoV4MpH7HCsyJzhL/2hKmj8PdA0IUEE7JxuwRAfjK/UbHIVoHI7ZOhOQ
 vT+resR60toUaWjpqYu7ZENDa9F8bH1zusr0DrstSqzcZN2lLT9SCMf7m9wHtVt4Ew6Z
 0AL6w2V78z+4fd7ui7Y0IlFwHBnOmtnM2x6fBNyG9Bm0AybTRLjG4fuI4zINeERQdt8Y
 9MGq4pAj9LeKKp83GYrpT0FYJnNeK53V4lI4rre+aD1VKsaAJgWXQWquPLxl6qXhDTGV
 eoiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806990; x=1797411790;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a3clPi1cl43jlpVtaDPcGsfsNuHB+7ZoWX5UgaSF/bc=;
 b=tfxF3DhgrlHDG+H1vcdTVGm1Usii9SZyiHZlx6fx7Ryyk9AoBhrZQbNj0saXLk6Ukt
 eQ4ztXdq1vA3/sU3FGolMdV/mwCcoD7UQ0KMbceQZmcdbE1vP3deBHlm4dS1IjopPEt3
 UoJJVlj4TGqz8XOac9AHEWTd3ydvV8Q5L5+CSjypFEyaFHXbeI4Xft225nmrwdFQHw/t
 T7NTqUjbMC3eAYAQX+bC7iXdfX9ZCZqRk373RdMH2If1Rlfvl6UJxTlVv0fLjRHLmYc8
 oFz9HxTOIXs6nK6WhYEmxZkXEQmZYlH2VYFqVdN1mcNWd2dlI/rXPhXO2ddF9t2kH/XE
 51Uw==
X-Gm-Message-State: APuU4Z+wfBdKM6ZIkt9RJCygccechLIYnp9SMzZt2a4olUlmhdrDC6fo
 JIkU9TbBI8ogdAqaqJ8G6n7X7yes+uhkMxSTUjk8r9iGdfkGsdShtD/XovQw1kgDtTs=
X-Gm-Gg: AZFdTZfgou7uYrMz+hCHC0LamO/njxVVBHB1/VYRIUuBSFoWH+dLE/r6rnBf+cCVjAG
 rt6gw/e2nu87m5hHPSx6DFfIcIck3tKrYApm2QMVdz0T+s2T45fF8W/CPvIEmt5hpH64kPcNamV
 2mBu0rv5WdswsrJZli6K5t/rOaNW8tXZ6Berkyk5ydlPrU4XncyMK25LzHXGAUMZ8IZQoG2evZL
 jQ8PxhTQJTX3MnuZVd13+DL99geqZy0EHDoq4sjjEYw+7phKIOVarmE9vawnN0wSEEdPb77GGHd
 JoH+qDYKDUcj0/T3CfNbW7Uw21aaH4AROlOu9dJtR87DI9yrH2nts1pB1vDJxdA1ze6wNpUlvVd
 QfOzohFz4Jr2ma4W3kaAw78eUAyrh+WPp7zti2oBbcjgN/vf36C2fKfYQFzgmyhU6HNdiSBqHla
 2nGFqz85xEvptM2RywrBGTVhuKcqRAhgdWEWKetOfCeXq/Ysz6JhGNuMQJ8ZiaCHp01fs+x3PaX
 NfJl4SQ4nsIpwHF/xtpVWrSou2PUL/XjqAGPb48GBqhVsOnL+8K+phLt3RHHCghjzKcw5BGvsYD
 Fetnmjwv4SL+19WPC8I+mFKl55dmDgT/JBsKP9/RZqZPUmxl93i5VurlafzX6reuA+/BuyDwpoJ
 Tjv+Q7nyc1kISbUfe/VFhYwvCChFG3I1tZnnyA2J3cfH+U7RQd3C4cnjAtUkbvjK/li57dZDbTy
 /cH6X8gXOVhw==
X-Received: by 2002:a05:600c:83ca:b0:4ba:493b:3401 with SMTP id
 5b1f17b1804b1-4bc0ed05393mr34749745e9.9.1796806990331; 
 Wed, 09 Dec 2026 01:03:10 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net.
 [2a02:8434:7c41:c701:f269:609e:a542:3b36])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d90bb9sm16011565e9.5.2026.12.09.01.03.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:03:08 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 09 Dec 2026 10:03:36 +0100
Subject: [PATCH v2 6/6] configs: spacemit: k3: enable UFS support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-k3-pico-itx-add-ufs-support-v2-6-e56f07aec547@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>
X-Mailer: b4 0.16.0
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

Enable SCSI, the UFS core, the SpacemiT K3 UFS host controller driver
and the ufs command, so the Pico-ITX UFS storage can be used.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 configs/spacemit_k3_defconfig | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index 9bf582564d0..6b8e80325a1 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -27,6 +27,7 @@ CONFIG_CMD_TLV_EEPROM=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MTD=y
+CONFIG_CMD_UFS=y
 CONFIG_CMD_DNS=y
 CONFIG_CMD_WGET=y
 CONFIG_CMD_PMIC=y
@@ -62,6 +63,7 @@ CONFIG_PMIC_SPACEMIT_P1=y
 CONFIG_DM_REGULATOR=y
 CONFIG_DM_REGULATOR_FIXED=y
 CONFIG_DM_REGULATOR_SPACEMIT_P1=y
+CONFIG_SCSI=y
 CONFIG_DEBUG_UART_NS16550=y
 CONFIG_DEBUG_UART_SHIFT=2
 CONFIG_DEBUG_UART_ANNOUNCE=y
@@ -70,3 +72,5 @@ CONFIG_SYS_NS16550_MEM32=y
 CONFIG_SPI=y
 CONFIG_FSL_QSPI=y
 CONFIG_TIMER_EARLY=y
+CONFIG_UFS=y
+CONFIG_UFS_SPACEMIT=y

-- 
2.56.1

