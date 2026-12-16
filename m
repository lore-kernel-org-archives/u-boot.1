Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A802C606A326
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M8TtUM8m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y81cn+x5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84B4482191;
	Wed, 16 Dec 2026 14:05:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NXw4HfWUnwfD; Wed, 16 Dec 2026 14:05:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5FC8F821B4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429915;
	b=GGogLNpPB479gbQuN6+H5We2Ve2ASjMhv4+vVTJCkWrhpp+vkcUXuZoND+hk2chavjLc
	 zSzbAi0XgsPP3McQA5aIm8J/cPeNmZJd8Ouskz46aQcvwV8K/b7h/I7nQ4NP0QlEaSnKo
	 1Oki5AKhsAeQhleOnuB27B7cYaOY5jqZu/iXazPt3K/RJ53MsPxlR8jYEGEF+nuKE+1xW
	 Oxp4B+bajT0yB23jNYrLYXO0ELeR/HWyZ9b9d1qvKl/5nf72zlHHERhJdIzV3Jiardwnp
	 ZlBbUaG1ihIcDFUw1Z90o3JnbqIinFc2EWmYYVHbJyMCZdw5vCRJUCqNe9euhtKOIZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429915;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eW4tZrvHTvZBv8VUeIiJzxKhqrSQi8DnWJoMhZ/CK+I=;
	b=KGqMYXCY2wU+bF1WGl22k3Cg2mfrVo8sgO4OEykBj4Psrp15EDJkuEbGXUWWg4GK1+zU
	 bZaXuDcKt0p586jU1dNpPPF4fN5ek6z/bJ28NVIio0rYsX8uLJkgEyHkPCw+vVb+XVhpq
	 0Aa80SXrQz4udyyhEJLxpFtfqKDDn4MGZA65262ApTTU7j7qUQu1qnORnBkZ7prLGKOvz
	 j6e5JJgF0GIV+bTOnSieXhJK0+wzZW5mMgUrRkN4726nziSHQ99O9IiJ2ViMseJMfEBKZ
	 XvsxoTLx9YRYtA3nhz8xr5jlOZlyNXJsSG0iNBl2MzuI6q13YMfv5GHAiH6q+w39UEw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429915;
	bh=eW4tZrvHTvZBv8VUeIiJzxKhqrSQi8DnWJoMhZ/CK+I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M8TtUM8mz/gBviNTeKp8JzhbwUao7XtXmXBbnti/0pZN+mEiL/g/ZbXlMHRyxRn0k
	 YeLF8lj84HAbD1rC6rXi/kyFanHFTnyExERMfDKsFATUBip1azjTqsObbVdm5diVow
	 CAprewyCemmdhbCwNxPGw2lGoPikYsWDzJvu3ouTMdEThZbRBEZky/rwKqOHLXxjR+
	 Q0gmgAyalDVnplTRPDT0+j9xNNf5XWP7Kb5qRNXY/tG8Ee4kXckOfCWjiRvUzt5X83
	 z9t2hb6akEz2VNKqqpnUpr5WskMmU8VP8Sl88xg8dUr3TmO+M+kJrZn8AzippxDRs5
	 ceAY6X/PY3hZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FC8F821B4;
	Wed, 16 Dec 2026 14:05:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F96B1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4F81040150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LFfK0kyVd6pr for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:05:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 214E54008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Y81cn+x5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 214E54008E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0B9CE4094C;
 Wed, 16 Dec 2026 14:05:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB6B1F01565;
 Wed, 16 Dec 2026 14:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429910;
 bh=eW4tZrvHTvZBv8VUeIiJzxKhqrSQi8DnWJoMhZ/CK+I=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Y81cn+x5EOZp92qdN+iGIj/s4EqZGAdk14+9DQeW2BBuJpgei8Ihtjnig98WAfS7G
 Ww81/2mgMbp33vFbR8aj8KxtwF28ICa5ILZ4Lzo2V1fMq2WDu8Y7vQGWnYd9P6QAKl
 Xytt7YDTbFfCxt54LNXPDB8WeXGBbydtggU3ur3+3TuGAYJwgbSvB/puDRECkW+QEk
 jpUcljD7nMBtiYgXvV9/RnsiDHz1rWXNr8OO+QzNX9Qk49rEQ3+8rePSg54xRSLRVc
 gZM8hsyyAmhe+skUbRG9bik+DGJPjFfpQ3BbMzym7x+VeH/60JRmj1AzkLB03hLMcL
 HBcyRCmAOTAtQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 4/9] phy: qcom: add QMP USB3 PHY driver for Shikra
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
In-Reply-To: <20261207120226.3658324-5-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-5-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987545.2855751.5424298608542592855.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11246;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=JRC4wiS7SN9rBN+Zytqct+ri9rQnD0Ex0cej+WEx5q0=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZjV89dihzclec+bqOr59EkYCC/ULlNZel1i52bs96
 IVXySX5jlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZiIGA8jQ++3qd0s0rvWzLm9
 K+F2c+/LNWk6vtppplGvOounR1U7HGb4H6U2peeJ8CMBwS/32667pnT93LeAyXLZ7Yw0ph11Pxb
 rsQEA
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
X-Spam-Status: No, score=-25.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Shikra USB3 QMP PHY uses a single-PHY DT binding (#phy-cells = <0>),
> which is not supported by the existing QMP combo PHY driver.
> 
> Add a dedicated USB3-only QMP PHY driver for Shikra, porting the PHY
> initialization sequence and configuration tables from Linux
> drivers/phy/qualcomm/phy-qcom-qmp-usbc.c[1]. The driver is a
> stripped-down version of the Linux QMP USB-C/DP combo PHY driver,
> retaining only the USB3 functionality and omitting the DP logic
> that is not required.
> 
> The driver is selected through PHY_QCOM_QMP_USB3_LEGACY and enables
> USB3 PHY bring-up on Shikra platforms.
> 
> [1]: https://github.com/torvalds/linux/blob/master/drivers/phy/qualcomm/phy-qcom-qmp-usbc.c
> 
> Tested-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/drivers/phy/qcom/Kconfig b/drivers/phy/qcom/Kconfig
> index 1fdadaccb12..b1748055448 100644
> --- a/drivers/phy/qcom/Kconfig
> +++ b/drivers/phy/qcom/Kconfig
> @@ -32,6 +32,13 @@ config PHY_QCOM_QMP_UFS
>  	help
>  	  Enable this to support the UFS QMP PHY on various Qualcomm chipsets.
>  
> +config PHY_QCOM_QMP_USBC

The commit message needs an update: it still says the driver is selected through
PHY_QCOM_QMP_USB3_LEGACY, and the Shikra DT rather uses #phy-cells = <1> (phys =
<&usb_qmpphy QMP_USB43DP_USB3_PHY>). Also please point to the Linux commit/tag this is ported
from rather than a GitHub master link.

> +	bool "Qualcomm QMP USB-C PHY driver"
> +	depends on PHY && ARCH_SNAPDRAGON
> +	help
> +	  Enable this to support the USB3-only QMP PHY (v3) found on
> +	  Qualcomm chipsets such as QCM2290/QCS615 and derivatives.
> +
>  config PHY_QCOM_QUSB2
>  	bool "Qualcomm USB QUSB2 PHY driver"
>  	depends on PHY && ARCH_SNAPDRAGON
> diff --git a/drivers/phy/qcom/Makefile b/drivers/phy/qcom/Makefile
> index 714013dc572..2e9d3b35294 100644
> --- a/drivers/phy/qcom/Makefile
> +++ b/drivers/phy/qcom/Makefile
> @@ -3,6 +3,7 @@ obj-$(CONFIG_MSM8916_USB_PHY) += msm8916-usbh-phy.o
>  obj-$(CONFIG_PHY_QCOM_QMP_COMBO) += phy-qcom-qmp-combo.o
>  obj-$(CONFIG_PHY_QCOM_QMP_PCIE) += phy-qcom-qmp-pcie.o
>  obj-$(CONFIG_PHY_QCOM_QMP_UFS) += phy-qcom-qmp-ufs.o
> +obj-$(CONFIG_PHY_QCOM_QMP_USBC) += phy-qcom-qmp-usbc.o
>  obj-$(CONFIG_PHY_QCOM_QUSB2) += phy-qcom-qusb2.o
>  obj-$(CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2) += phy-qcom-snps-femto-v2.o
>  obj-$(CONFIG_PHY_QCOM_SNPS_EUSB2) += phy-qcom-snps-eusb2.o
> diff --git a/drivers/phy/qcom/phy-qcom-qmp-usbc.c b/drivers/phy/qcom/phy-qcom-qmp-usbc.c
> new file mode 100644
> index 00000000000..c1d79b96cbe
> --- /dev/null
> +++ b/drivers/phy/qcom/phy-qcom-qmp-usbc.c
> @@ -0,0 +1,534 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <clk.h>
> +#include <dm.h>
> +#include <dm/device_compat.h>
> +#include <dm/devres.h>
> +#include <dm/uclass.h>
> +#include <generic-phy.h>
> +#include <reset.h>
> +#include <power/regulator.h>
> +#include <usb/tcpm.h>
> +#include <asm/io.h>
> +#include <linux/bitops.h>
> +#include <linux/compat.h>
> +#include <linux/delay.h>
> +#include <linux/iopoll.h>
> +#include <linux/err.h>
> +
> +#include "phy-qcom-qmp-common.h"
> +
> +#include "phy-qcom-qmp.h"
> +#include "phy-qcom-qmp-pcs-misc-v3.h"
> +
> +/* QPHY_V3_PCS_MISC_TYPEC_CTRL-equivalent bit, USB3-only PHY */
> +#define SW_PORTSELECT_MUX			BIT(1)
> +#define SW_PORTSELECT_VAL			BIT(0)
> +
> +#define PHY_INIT_COMPLETE_TIMEOUT		10000
> +
> +#define RESET_SETTLE_DELAY_US			10
> +
> +struct qmp_usbc_offsets {
> +	u16 serdes;
> +	u16 tx;
> +	u16 rx;
> +	u16 tx2;
> +	u16 rx2;
> +	u16 pcs;
> +	u16 pcs_misc;
> +};
> +
> +static const struct qmp_usbc_offsets qmp_usbc_offsets_v3_qcm2290 = {
> +	.serdes		= 0x000,
> +	.tx		= 0x200,
> +	.rx		= 0x400,
> +	.tx2		= 0x600,
> +	.rx2		= 0x800,
> +	.pcs_misc	= 0xa00,
> +	.pcs		= 0xc00,
> +};
> +
> +static const struct qmp_phy_init_tbl qcm2290_usb3_serdes_tbl[] = {
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SYSCLK_EN_SEL, 0x14),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_BIAS_EN_CLKBUFLR_EN, 0x08),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_CLK_SELECT, 0x30),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SYS_CLK_CTRL, 0x06),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_RESETSM_CNTRL, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_RESETSM_CNTRL2, 0x08),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_BG_TRIM, 0x0f),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SVS_MODE_CLK_SEL, 0x01),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_HSCLK_SEL, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_DEC_START_MODE0, 0x82),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START1_MODE0, 0x55),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START2_MODE0, 0x55),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START3_MODE0, 0x03),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_CP_CTRL_MODE0, 0x0b),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_RCTRL_MODE0, 0x16),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_CCTRL_MODE0, 0x28),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_GAIN0_MODE0, 0x80),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_GAIN1_MODE0, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_CORECLK_DIV, 0x0a),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP1_MODE0, 0x15),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP2_MODE0, 0x34),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP3_MODE0, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP_EN, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_CORE_CLK_EN, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP_CFG, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_VCO_TUNE_MAP, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_BG_TIMER, 0x0a),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_EN_CENTER, 0x01),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_PER1, 0x31),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_PER2, 0x01),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_ADJ_PER1, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_ADJ_PER2, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_STEP_SIZE1, 0xde),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_STEP_SIZE2, 0x07),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_IVCO, 0x0f),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_CMN_CONFIG, 0x06),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_INITVAL, 0x80),
> +	QMP_PHY_INIT_CFG(QSERDES_COM_BIAS_EN_CTRL_BY_PSM, 0x01),
> +};
> +
> +static const struct qmp_phy_init_tbl qcm2290_usb3_tx_tbl[] = {
> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_HIGHZ_DRVR_EN, 0x10),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RCV_DETECT_LVL_2, 0x12),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_LANE_MODE_1, 0xc6),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RES_CODE_LANE_OFFSET_TX, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RES_CODE_LANE_OFFSET_RX, 0x00),
> +};
> +
> +static const struct qmp_phy_init_tbl qcm2290_usb3_rx_tbl[] = {
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_FO_GAIN, 0x0b),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_PI_CONTROLS, 0x80),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_COUNT_LOW, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_COUNT_HIGH, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FO_GAIN, 0x0a),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_SO_GAIN, 0x06),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_SO_SATURATION_AND_ENABLE, 0x75),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL2, 0x02),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL3, 0x4e),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL4, 0x18),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQ_OFFSET_ADAPTOR_CNTRL1, 0x77),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_OFFSET_ADAPTOR_CNTRL2, 0x80),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_VGA_CAL_CNTRL2, 0x0a),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_CNTRL, 0x03),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_DEGLITCH_CNTRL, 0x16),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_ENABLES, 0x00),
> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_MODE_00, 0x00),
> +};
> +
> +static const struct qmp_phy_init_tbl qcm2290_usb3_pcs_tbl[] = {
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXMGN_V0, 0x9f),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXDEEMPH_M6DB_V0, 0x17),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXDEEMPH_M3P5DB_V0, 0x0f),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNTRL2, 0x83),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNTRL1, 0x02),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNT_VAL_L, 0x09),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNT_VAL_H_TOL, 0xa2),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_MAN_CODE, 0x85),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG1, 0xd1),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG2, 0x1f),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG3, 0x47),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RXEQTRAINING_WAIT_TIME, 0x75),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RXEQTRAINING_RUN_TIME, 0x13),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LFPS_TX_ECSTART_EQTLOCK, 0x86),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_PWRUP_RESET_DLY_TIME_AUXCLK, 0x04),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TSYNC_RSYNC_TIME, 0x44),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_P1U2_L, 0xe7),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_P1U2_H, 0x03),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_U3_L, 0x40),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_U3_H, 0x00),
> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RX_SIGDET_LVL, 0x88),
> +};
> +
> +/* Per-compatible config; add a new instance here to support another SoC */
> +struct qmp_phy_cfg {
> +	const struct qmp_usbc_offsets *offsets;
> +
> +	const struct qmp_phy_init_tbl *serdes_tbl;
> +	int serdes_tbl_num;
> +	const struct qmp_phy_init_tbl *tx_tbl;
> +	int tx_tbl_num;
> +	const struct qmp_phy_init_tbl *rx_tbl;
> +	int rx_tbl_num;
> +	const struct qmp_phy_init_tbl *pcs_tbl;
> +	int pcs_tbl_num;
> +
> +	/* clock names fetched by clk_get_by_name(); "pipe" is fetched separately */
> +	const char * const *clk_list;
> +	int num_clks;
> +
> +	const char * const *vreg_list;
> +	int num_vregs;
> +};
> +
> +static const char * const shikra_usb3_clk_l[] = {
> +	"cfg_ahb", "ref", "aux",
> +};
> +
> +static const struct qmp_phy_cfg shikra_usb3phy_cfg = {
> +	.offsets	= &qmp_usbc_offsets_v3_qcm2290,
> +	.serdes_tbl	= qcm2290_usb3_serdes_tbl,
> +	.serdes_tbl_num	= ARRAY_SIZE(qcm2290_usb3_serdes_tbl),
> +	.tx_tbl		= qcm2290_usb3_tx_tbl,
> +	.tx_tbl_num	= ARRAY_SIZE(qcm2290_usb3_tx_tbl),
> +	.rx_tbl		= qcm2290_usb3_rx_tbl,
> +	.rx_tbl_num	= ARRAY_SIZE(qcm2290_usb3_rx_tbl),
> +	.pcs_tbl	= qcm2290_usb3_pcs_tbl,
> +	.pcs_tbl_num	= ARRAY_SIZE(qcm2290_usb3_pcs_tbl),
> +	.clk_list	= shikra_usb3_clk_l,
> +	.num_clks	= ARRAY_SIZE(shikra_usb3_clk_l),
> +	.vreg_list	= NULL,

Linux enables vdda-phy and vdda-pll supplies for Shikra (qmp_phy_qcs615_vreg_l) and
shikra-iqs-evk.dts wires them up. Why aren't they enabled here? Relying on the previous
boot stage to leave them on isn't robust.

> +	.num_vregs	= 0,
> +};
> +
> +static const char * const talos_usb3_clk_l[] = {
> +	"aux", "ref", "cfg_ahb",
> +};
> +
> +static const char * const talos_usb3_vreg_l[] = {
> +	"vdda-phy-supply", "vdda-pll-supply",
> +};
> +
> +static const struct qmp_phy_cfg talos_usb3phy_cfg = {

This isn't used anywhere and causes a -Wunused-const-variable build warning with
qcom_defconfig. Drop it, and add it along with the QCS615 compatible once it's actually needed.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
