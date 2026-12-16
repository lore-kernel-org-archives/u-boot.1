Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BF9606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 05:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RdbUYx6A;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=exhTWTFH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4CC1040ED7;
	Wed, 16 Dec 2026 05:11:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fpJcw26P8CV9; Wed, 16 Dec 2026 05:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D1FE40ECB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797397877;
	b=TBMeItV2W2p9AYhkJRHfVNygQD7uAOuD5mfSX0RtcFa573oddpzDUB7/MlMgd875fkX2
	 1QAxvKOjjFeyVh2+TvHTnb79/5xtHR4MPIFFnh5hEo8Gcp1pDfZ3UihMla0ZuFs4hzqo0
	 TA8tLfchi6UogAXzBwv1cumB2gvwZC3VaaqrGcs8MfZFK3wmX447CKLjqL+r18XM9h30V
	 uGcQ39qPldsSOfsyxqFdhGMJMTuVUYWjKPPM+Rj53fUH1RntFdbeLo2y3Ls+G04BRt/7u
	 jBQyXL2930iQgh3/9HyegwQMwUvPTO9nkFQZaLta4VtCkgmpv6ISsjqorKpT+NDvfuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797397877;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pjLSua3ezAHcbWwhEhzy3jmfg3Kk2a2rlQJ5ZAHvJ2I=;
	b=nTqLIBCmOhbVHjFP/kuT/Ri1veq88LeHfywhkCa50/RJoh4fpvCt4MEHsO//TkriUZXv
	 811ZTIkN6Nqxrk9hWASHAk9MejZ1s9+wb8CUVH5x5E+uKCW2/Yo1tpIvHvcI+i9k7D9RI
	 Khu/DYBQJSH4pnIY8PVGo2rcIuReLFT37inBWGOv15ScMuATsarRMV7Mh21awjXr9KwwC
	 UzchKrL4zpWTEyRQBOaXE9BqyVL+rNi+JrL9HuGDU+kCTFDwS0AQqoPzh6wpWJNQDgzwH
	 GI3AqaCOZU60mec5vXezr9lg2zfBVa1necKK48DBWtE9Km6c1UwR21EI+gZNMHIkIzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=exhTWTFH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797397877;
	bh=pjLSua3ezAHcbWwhEhzy3jmfg3Kk2a2rlQJ5ZAHvJ2I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RdbUYx6AM0iI//Em2uvUy1W0r0ucEJQxPCTjMCcqAK1LaUseuY2oKsgsIipMaYPXg
	 +15R8DNA8M9WCYclE61IGChdBrWoqdJYKyR8GJ9oUXmiYfvE1dfcG7FMI57HS38R1W
	 F0ni8nxbnmzwmUFyz5EPXtB9TPWRONHyOgJr+N03nPJdHRyj+z5E39iXSXszdYC8UI
	 u9HjzcCAkz7ZVydfmCdZD0N4MVqgKBQHEqpaIXHOeb2zFIPPGQ6CfU67U0sAQ4k3P9
	 RrrzVD1w8h+yM3WJaRjHsCjEqQ7ICcllNiucIJT8QxFXoq8bmwNHIlk4EgaU9PB1lL
	 3E29xeUNblzxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D1FE40ECB;
	Wed, 16 Dec 2026 05:11:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 034E3364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 00ED340ECB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f3BAnUZiZA8b for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 05:11:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13FFC40EC5
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=exhTWTFH
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 13FFC40EC5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:16 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=exhTWTFHKR3SFZUyA/8Eo1E4P6DL6Pip/sHdXGaO5POeOjE8Tlwg9SaNK4gq7vu+hHGmAAz0IZexn7tOwymo9qlaEH1qpFHPA7ISEmV+RTMIQLeN+MxghzdEUxrIE2dujMigUfvs+/hsFDQtRDbpYmGgsI2vYQ4yPy+1MelMTqA=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=pjLSua3ezAHcbWwhEhzy3jmfg3Kk2a2rlQJ5ZAHvJ2I=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797397854727544.2364081775112;
 Tue, 15 Dec 2026 21:10:54 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 13:09:39 +0800
Subject: [PATCH 6/6] configs: spacemit: k3: Enable USB fastboot in SPL and
 U-Boot proper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-k3-fastboot-v1-6-52556f105a5f@pigmoral.tech>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
In-Reply-To: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1992;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=Y/OTuTgjc/UIwuLAtk2U2yqFk+gGQXkRQmHFZAx67Ps=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVZJVunZrnZ8Q/LfPGo8kurEskFzqH6sb/LbjhIqp7e
 968Kz9vd5SyMIhxMciKKbJw+Yv/s9bh+XZEoPU+zBxWJpAhDFycAjCRW/MZGb5z/Z1zvOWG6xb2
 ro9CVXlnnu4v6wpnsuuJaNHIid0Zcp+RoW25qN3Kq6evsyTfsg5UPuFiyGe2W/BcukVKq/WGheu
 rmQA=
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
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
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable USB fastboot support so SPL can load the next boot stage over
USB and U-Boot proper provides the fastboot command.

Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 configs/spacemit_k3_defconfig | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index f84f209660d..9451250c5be 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -7,11 +7,11 @@ CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x102300000
 CONFIG_ENV_SIZE=0x10000
 CONFIG_ENV_OFFSET=0xa0000
 CONFIG_DM_GPIO=y
+CONFIG_SPL_TEXT_BASE=0xc0801000
 CONFIG_SPL_DM_SPI=y
 CONFIG_DEFAULT_DEVICE_TREE="spacemit/k3-pico-itx"
 CONFIG_SPL_SYS_MALLOC_F_LEN=0x20000
 CONFIG_SPL_STACK=0xc0880000
-CONFIG_SPL_TEXT_BASE=0xc0801000
 CONFIG_SPL_BSS_START_ADDR=0xc0851000
 CONFIG_SPL_BSS_MAX_SIZE=0x1000
 CONFIG_SYS_BOOTM_LEN=0xa000000
@@ -73,6 +73,10 @@ CONFIG_SPL_CLK=y
 CONFIG_SPL_CLK_CCF=y
 CONFIG_CLK_SPACEMIT=y
 CONFIG_CLK_SPACEMIT_K3=y
+CONFIG_USB_FUNCTION_FASTBOOT=y
+CONFIG_SPL_FASTBOOT=y
+CONFIG_SPL_FASTBOOT_BOOT=y
+CONFIG_FASTBOOT_BUF_ADDR=0x110000000
 CONFIG_SPACEMIT_GPIO=y
 CONFIG_DM_I2C=y
 CONFIG_SYS_I2C_SPACEMIT_K1=y
@@ -87,6 +91,8 @@ CONFIG_DWC_ETH_QOS=y
 CONFIG_DWC_ETH_QOS_SPACEMIT=y
 CONFIG_PHY_REALTEK=y
 CONFIG_PHY=y
+CONFIG_SPL_PHY=y
+CONFIG_PHY_SPACEMIT_K1_USB2=y
 CONFIG_PINCTRL=y
 CONFIG_SPL_PINCTRL=y
 CONFIG_SPL_PINCTRL_SPACEMIT_K1=y
@@ -106,4 +112,16 @@ CONFIG_SYS_NS16550_MEM32=y
 CONFIG_SPI=y
 CONFIG_FSL_QSPI=y
 CONFIG_TIMER_EARLY=y
+CONFIG_USB=y
+CONFIG_DM_USB_GADGET=y
+CONFIG_SPL_DM_USB_GADGET=y
+CONFIG_USB_DWC3=y
+CONFIG_USB_DWC3_GENERIC=y
+CONFIG_SPL_USB_DWC3_GENERIC=y
+CONFIG_USB_GADGET=y
+CONFIG_SPL_USB_GADGET=y
+CONFIG_USB_GADGET_MANUFACTURER="SpacemiT"
+CONFIG_USB_GADGET_VENDOR_NUM=0x361c
+CONFIG_USB_GADGET_PRODUCT_NUM=0x1001
+# CONFIG_SPL_USE_TINY_PRINTF is not set
 CONFIG_SPL_LIB_RATIONAL=y

-- 
2.56.1

