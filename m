Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A077606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UfTEWwbc;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=DPHlFxEE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33C9F60606;
	Sat, 26 Dec 2026 10:37:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id POJ3jEwgDkpe; Sat, 26 Dec 2026 10:37:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 72E1760608
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798281469;
	b=BuVxW/Rw5Zza2wmfkelKYqj5NOTzg+W86WFpLpEeU9DF+3G2GbKsYOkwAaGLzDvUhTcz
	 GXNm0GjdyMz3/RmMNGyIOU0H+gRgTDXVdvkgAsKsl9eCmA0fMeteyEIjcEwq5hy4j3dR9
	 6tnuLFkF6NpP8plobo2cJ9pm6dPjwUaD9mzM7UeQqsMaxpcZcSv7Il4zw9+m3y7w10TZN
	 sP8c1dSqGI6XcgH0bOIwvVHVQ5Ga6QcVvchwI6/EBj2H2c1eSpuaPZJg2BLxweXHF3U+9
	 FtAzMzJ220cTeNrWc9loMFW6yqeL0821FRNM7xrAPtUse+E6wG9e9m9p+Fi4FVfyFvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281469;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Cj0lDaShX//VCLetFChHjIhqJEg6Xrx1t/OEZDabHIk=;
	b=iYWyohVZQ7jQIRBVvACdlcJxS8n2p/TmZWPOqf6ymiX0aiEe+7z0I30dyZDMWI55408H
	 +xrwCZbi6pthJ/D0kLtF5ls+rvukaNhyNC617xkVSvANBFk+QyQFpZn5CGd2NdXNWK2uL
	 CQt6BBm5rhNMdYJCeD+ryB9G8VOtHh39h2pfkIGsGnHqHNTkMO2mvuubb3CK/JLQ6pNJY
	 QeANRpPx25WckK5FyAwW+wy0+ff9GkdVOPxmqf2qB/yhP6HzUKpeVUixcKQY1h9tpmKtA
	 tB5OX0TiuHfR2e7mdn3G11QJaZl+mYhWRGbqd3cNgHoN+io2Zvlsp5QrYcMtfHUgWWQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798281469;
	bh=Cj0lDaShX//VCLetFChHjIhqJEg6Xrx1t/OEZDabHIk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UfTEWwbcaMyosZAKdiBn0XKCVrQTYOeQGLJFIFJtxD+0WkjmJMYT6W3e1yajtfPc6
	 gK65tJI8Dpi0C2vohHH9PmFVyPnwOYSvNu2U0r96ITHDsximRVOK2+GHXpO+E8cHJo
	 xg2bIia95WmXKrranDP2VjDEYhbtFiTy1+t9J+W6vYz0CiHokhfOqekKF79Zt9f6Zm
	 GslndnAtk0ypnqcEI9XcOINS93iXmVCYpoCcLowaIsst2l0omOlcMGGWr3O1QcxToI
	 cygsIOAdz6QmcmeYSqYDK7OmN5+bcW8MJSUg0azvKlKhJAFJwM1c6oW3/yvpao+Wbm
	 LtBug98f+Nq+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72E1760608;
	Sat, 26 Dec 2026 10:37:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE867D3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:37:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A01B640672
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:37:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ruFY4HRyXCfS for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:37:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E72EE40654
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=DPHlFxEE
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E72EE40654
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:37:47 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=DPHlFxEE6uUueMl5OzhIcr7RNI1bDmXrs8mnkIdEQP43112US/OGh076k7wKsMbAB4HCldrIbuFDJFXHiJ7do+AcMZTHCeTCErCCecI72mMnYCWlwARsmwfIWQ+3V9A84vX6OemJawqIDT2HEMn0GzLc3OtrtgsrDHpWCJOjylw=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=Cj0lDaShX//VCLetFChHjIhqJEg6Xrx1t/OEZDabHIk=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798281319499983.1241008758858;
 Sat, 26 Dec 2026 02:35:19 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Sat, 26 Dec 2026 18:33:20 +0800
Subject: [PATCH v2 7/7] configs: spacemit: k3: Enable USB fastboot in SPL
 and U-Boot proper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-k3-fastboot-v2-7-9e0ea0249e6a@pigmoral.tech>
References: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
In-Reply-To: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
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
index 04c2a20215f..f722d641819 100644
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
@@ -77,6 +77,10 @@ CONFIG_SPL_CLK=y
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
@@ -91,6 +95,8 @@ CONFIG_DWC_ETH_QOS=y
 CONFIG_DWC_ETH_QOS_SPACEMIT=y
 CONFIG_PHY_REALTEK=y
 CONFIG_PHY=y
+CONFIG_SPL_PHY=y
+CONFIG_PHY_SPACEMIT_K1_USB2=y
 CONFIG_PINCTRL=y
 CONFIG_SPL_PINCTRL=y
 CONFIG_SPL_PINCTRL_SPACEMIT_K1=y
@@ -110,4 +116,16 @@ CONFIG_SYS_NS16550_MEM32=y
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

