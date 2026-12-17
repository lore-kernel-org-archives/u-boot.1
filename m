Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FE4606A689
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gvt9Ez/U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkM169BF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D61A40EF2;
	Thu, 17 Dec 2026 08:53:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CvViL5MHnUKC; Thu, 17 Dec 2026 08:53:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D83540C62
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497596;
	b=P+ajiPGhj1/9RxiUGIxpZX5Xyg0GBgMstHxcP/2eH6thVe3vO/7n+QYiMh29TgzMsVpG
	 x5EP9VUHWebzWVdMbCCWYjL+x74Bt0WNdwavZcSGnGVcx8XQNAiIDLlBex5zNXbMjvqYx
	 E3yAuUYjqwea/gTzEdP8LjX2bz1If9C1RZaDJWxunVBf8vSS7Cwdw3EaIwgjMFAcAs3IZ
	 TXw4sWd3/+dpNY18zxqaqo3OBoNwFf5GkveO9d8Hc09WZcg4YanPWDFf6/VDnd+UsQH3/
	 KSx4AyXoqZSIYFjjTwVASXo51DvztFeBMBlz5HqXnH772iyJVqrwk8m4IvnjP9+88SA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=O3hXWGtHXcmqGw4zEPrXRA/oQdCQEiRjSsvrmHQ6bUU=;
	b=UzFhgNVtrQGUDb90NqKAMowzMN5O5sJ33NHYlHIACkcWA2qKhszyFz//ePDoOrlb9t5F
	 xHFFb5CqHepz05jEBhFG84qrm9q7YLm+3sMNaetgK51kJ1Ztuq8LsRQ2USyoHzvossoKc
	 v7+6OYFx2bxyo+2cCw+aI5lLRCjlWdlbt0vtquEsDOsjxfnddozPSpOQbvNFFfTlgUp2k
	 /YZpJnbU16k4gzu4rgnjCdlOPgzkEsD89ZNLTtw4/1ck6pV065kBExALiItGN1bgIUlsH
	 TPRFztEgcxsOiqVgyeVrzez5Oyd+23D4YF6we9cUncNWf8FTjhiMQv1RAnzRtmJyJiA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497596;
	bh=O3hXWGtHXcmqGw4zEPrXRA/oQdCQEiRjSsvrmHQ6bUU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gvt9Ez/UR/NWn4jf7Z5sRxnIa1qSo/oTVcOVqPSrhFD6fJOTtQ9O57Gomp0z2Zm8z
	 YrESs67+yRn6mT9ne/vgCxmkyrhVOAkHtOyyzwdHGyq5OG4ws9h+gvNtTRioEwE78w
	 nIOQxf0WT159D0xe+x8Zot6L18aPEUv8Kc9eASs5eCYf+x7Mu4eDKQuD7gR1Vq1PyJ
	 QroMwRGjRZ8AMtUBZ+yOJt3P/V3iQ1lRbn/VLBWI9T70PjZayIKisfTOyuwLKyiPTQ
	 XJbXckvGTrF6yS0Y+5za5CEWLJygIqRwjYuynGDw3LzgW6DxvFqNLtqrEVvhMitL6t
	 W6kHU0bH3epbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D83540C62;
	Thu, 17 Dec 2026 08:53:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B1ED1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6923560B5D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mv1ko3vhwAra for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:53:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15D1860F10
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kkM169BF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 15D1860F10
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4B28261562;
 Thu, 17 Dec 2026 08:53:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F371F00936;
 Thu, 17 Dec 2026 08:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497592;
 bh=O3hXWGtHXcmqGw4zEPrXRA/oQdCQEiRjSsvrmHQ6bUU=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=kkM169BFtHTT52yVlrd7O/iYu6+0ofn9YhTXlxCCPpzVJYZ+4uvvFcQXN1Oma2Bn7
 ZQis38iTD/QqJol7nactLVkYjRdHIfyW+oac5W8QJej6sH8VTCaY5aP5OilE2sC8fy
 LikTNhsMpipUigcrKCXj8iOuOGAthUHCTJXXXr3UfCU2Et5gpphuLLsmdttME4DfDg
 yhdKmTpysvPzVbcwlrYg2IccfSlJ1Cx3fGnSuKpwQpesJV01QfwidBnhuK6eYiTYka
 Vc8/gglYxhLuccJmdZXxeqkD8ail0dwSzLO9jyMnuGlV8SS3bqw9rUoAR6xH0pEFCZ
 dkEMtsngO+p4A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 7/9] arm: mach-snapdragon: add QCS6490 PCIe1
 power/reset sequencing
From: Sumit Garg <sumit.garg@kernel.org>
To: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 lukma@nabladev.com, sjg@chromium.org, Michael.Srba@seznam.cz, 
 senthilkumar.l@oss.qualcomm.com, manivannan.sadhasivam@oss.qualcomm.com, 
 nathbappai@gmail.com, balaji.selvanathan@oss.qualcomm.com, 
 petr.hodina@protonmail.com, marek.vasut+renesas@mailbox.org, 
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261104163408.1250410-8-sumit.dhami@oss.qualcomm.com>
References: <20261104163408.1250410-1-sumit.dhami@oss.qualcomm.com>
 <20261104163408.1250410-8-sumit.dhami@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:22:55 +0530
Message-Id: <179749757585.26825.6114722185263215083.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5074;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=+MBbl0U7HN+BkybF+Pwpy5ekgMx8wWLTXsgnh88WQ9k=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVF71R1zZ7lv2gPEDnW+rTTxYvBKNWLXu8umOPrUm8A
 y//rzzzjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZhIVSAjw9JejsJaxcLUysz7
 +/fOrA/unXc1TcrSxsYhZKEZe7R1FcP/GD2fh+pfp0prf/ziElzh8sgt4ZQW6+GQEwdsDlUxrNR
 gAQA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The QPS615 PCIe switch and downstream Renesas uPD720201 xHCI
> controller on QCS6490/RB3 Gen2 need their reset and power-enable
> lines sequenced before PCIe enumeration. A static DT gpio-hog only
> drives a fixed level once at probe, so it cannot re-assert again on a
> warm reboot while the PMIC rails stay powered.
> 
> Add a qcom_board_init() override that drives these reset/power-enable
> GPIOs directly via the DM GPIO API, issuing a real
> assert-hold-deassert pulse on every boot.
> 
> Gate the override behind the CONFIG_QCS6490_PCIE_INIT option.
> 
> Signed-off-by: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
> Signed-off-by: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
>
> diff --git a/arch/arm/mach-snapdragon/Kconfig b/arch/arm/mach-snapdragon/Kconfig
> index 2c182c7b974..a50e13efa6a 100644
> --- a/arch/arm/mach-snapdragon/Kconfig
> +++ b/arch/arm/mach-snapdragon/Kconfig
> @@ -59,6 +59,15 @@ config QCOM_GENERATE_MBN
>  	  New platforms can be added to tools/qcom/mkmbn/mkmbn.py if they aren't already
>  	  supported.
>  
> +config QCS6490_PCIE_INIT
> +       bool "QCS6490 RB3 Gen2 PCIe1 power/reset sequencing"
> +       depends on DM_GPIO
> +       help
> +         Drive the PCIe1 downstream power-enable and reset GPIOs for the
> +         QPS615 PCIe switch and Renesas uPD720201 xHCI controller on
> +         QCS6490/RB3 Gen2 during board init. This overrides the weak
> +         qcom_board_init() in QCS6490.
> +
>  choice
>  	prompt "Qualcomm boot0.h workaround"
>  	optional
> diff --git a/arch/arm/mach-snapdragon/Makefile b/arch/arm/mach-snapdragon/Makefile
> index 2360b7c658e..b3fa46548ae 100644
> --- a/arch/arm/mach-snapdragon/Makefile
> +++ b/arch/arm/mach-snapdragon/Makefile
> @@ -9,6 +9,7 @@ ifeq ($(CONFIG_SPL_BUILD),y)
>  obj-y += board_spl.o
>  else
>  obj-y += board.o
> +obj-$(CONFIG_QCS6490_PCIE_INIT) += qcs6490_pcie_init.o
>  obj-$(CONFIG_EFI_HAVE_CAPSULE_SUPPORT) += capsule_update.o
>  endif
>  
> diff --git a/arch/arm/mach-snapdragon/qcs6490_pcie_init.c b/arch/arm/mach-snapdragon/qcs6490_pcie_init.c
> new file mode 100644
> index 00000000000..e2559255eef
> --- /dev/null
> +++ b/arch/arm/mach-snapdragon/qcs6490_pcie_init.c
> @@ -0,0 +1,178 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * QCS6490 / RB3 Gen2 PCIe power/reset initialization.
> + *
> + * Drives the PCIe1 (RC1) downstream power-enable and reset lines for the
> + * QPS615 PCIe switch and the Renesas uPD720201 xHCI controller directly
> + * via the DM GPIO API, issuing a real assert -> hold -> deassert pulse
> + * on every boot (see commit message for why a DT gpio-hog is not enough).
> + *
> + * Hardware topology (pcie1, RC1, x2 lanes):
> + *   Kodiak PCIe RC1 -> QPS615 PCIe switch -> Renesas uPD720201 xHCI
> + *
> + * Power/reset lines:
> + *   QPS615 switch:
> + *     vdd_ntn_0p9/vdd_ntn_1p8 - regulator-fixed nodes, self-enabled via DT
> + *     resx                    - PM8350C GPIO 1, active-low reset
> + *
> + *   Renesas uPD720201 xHCI (downstream of the switch):
> + *     vreg_pcie0_3p3  - PM7250B GPIO 1 output-high -> 3.3V supply enable
> + *     vreg_pcie0_1p05 - PM7250B GPIO 4 output-high -> 1.05V supply enable
> + *     hub_rst         - PM8350C GPIO 4, active-low reset
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. All rights reserved.
> + */
> +
> +#include <asm/gpio.h>
> +#include <dm.h>
> +#include <dm/uclass.h>
> +#include <linux/delay.h>
> +#include <log.h>
> +
> +/*
> + * PM8350C/PM7250B PMIC GPIO numbers used here are 1-based in the DT; the
> + * DM GPIO offset within the qcom_spmi_pmic_gpio device is 0-based.
> + */
> +#define PM8350C_RESX_OFFSET		0	/* gpio1: QPS615 resx */
> +#define PM8350C_HUB_RST_OFFSET		3	/* gpio4: Renesas hub reset */
> +#define PM7250B_PCIE0_3P3_OFFSET	0	/* gpio1: 3.3V enable */
> +#define PM7250B_PCIE0_1P05_OFFSET	3	/* gpio4: 1.05V enable */
> +
> +/* Settle delays, matching the fixed regulators' own ramp delays */
> +#define PCIE0_3P3_RAMP_US		4300
> +#define PCIE0_1P05_RAMP_US		10000
> +#define RESET_HOLD_MS			15	/* reset-low hold through rail ramp */
> +#define PCIE_POWER_SETTLE_MS		15	/* margin after resets deasserted */
> +
> +/**
> + * pmic_gpio_get_desc() - Build a gpio_desc for a PMIC GPIO offset and request it
> + *
> + * @gpio_dev:	PMIC GPIO uclass device (e.g. resolved via pmic_gpio_uclass_get())
> + * @offset:	0-based GPIO offset within @gpio_dev
> + * @label:	descriptive label for the request
> + * @desc:	returned descriptor
> + *
> + * Return: 0 on success, negative on error
> + */
> +static int pmic_gpio_get_desc(struct udevice *gpio_dev, uint offset,

Agree with Casey. The upstream RB3 Gen2 DT already describes the QPS615 switch
("pci1179,0623") with its resx-gpios and reset-gpios, and Linux handles this sequencing in
the pci-pwrctrl-tc9563 driver. Please rather add a similar driver model based driver
instead of hardcoding GPIOs in board code.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
