Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D581606A326
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mFhmQRJ4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+918WlN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02D3360687;
	Wed, 16 Dec 2026 13:04:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FFhX2IYqAJQ3; Wed, 16 Dec 2026 13:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4C50060AA6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797426275;
	b=PZMCxmt2zwo/PgMRiEo9j55PCGT7TtPlTrss4z4vG4kua0VAMjg2mGwSRmqIkXbL7Uz6
	 KkHztqa8F4EXvNpOFkY6zOHsUv5+hQjS5hAbxY/WQ5JrxXTntizE24MWLiwNLb+FkPKoG
	 wWyXDGa6QVIR8CPXtUKN/fiKx0WAi/69cmLhiOrEGUyfIxP7ECkuznRHGSd4vOIs/QhnH
	 Pas14e0TcrQoZUFr1Rj8JOhR5Yze92uAxu5CLmuTp8/gtTsvHrOownQ7i3BxR4gIQU+TM
	 NOXc9T4rsIeyTkSzP65T4yyO8ib9TD+p5wT8JjsrEQWDO4ozZNJgtNDe9/fVLJFM1NQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tMqisESEpo7XIzJdOGEosJau49I8hRb8O1+a3CchpEQ=;
	b=r6cB1seXl4ra6HGrQ/Q34KfRT3+mcr551KUTzSuDPoYPcAxkk81ogdKbPqjLi9NaeQpD
	 1tmZp/HT+n+qhRaR4T2hNsiTEFnW7luxW8bYl541w1sUyEJpGWJ7TfmtF5mPW8E45MvZr
	 SPGYCQcRVex6zUzlF0P5SS6pUx5T+l4uCobcx2ufitXT5OVFA96f/CLKVA4ueOJSGgVQG
	 qc3LP+8WLQIB4hDgCApMeIQG0qEt3l3Vn8gPHEIJInqF7SISqBljTaI8n4/fcQb6eSXMo
	 RJw+5NjGd5kcWyaMj8htSfDFlYMJjeigJpnf2jfrMfedeBexlcs/ZtF2OKeieG5QEOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797426275;
	bh=tMqisESEpo7XIzJdOGEosJau49I8hRb8O1+a3CchpEQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mFhmQRJ4a6R2QxH2veGxdjk4hTzjb+H5XlNJJys+G1pJMTq97Obz4S0DQos8+EFw2
	 R91IDxeGc/xSQlwlOeEpCXATZZ5aaisu8FepEPMXV3/Zh3EPqIDCtvm6UstNFlNXoE
	 Kzy/jmpNV2zK+vmi1DpfQphAb8cZny9yR4J+7NH4ui/b0ds4Z3QLoOTDIFVmwhzhvQ
	 scgwYvN5vBlHq2fp4DEfBkm8miCNy50OBcf7ieGDciayKr2w+DtSS8BHxKqNqhiczA
	 hyuyfDGnox08jDj8DdxVV6XcwsYHVK9JC71eOfAF+jG9N9UY+VQu7jjRbxukssRn0l
	 L8mD21iaICBJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C50060AA6;
	Wed, 16 Dec 2026 13:04:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CB421BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:04:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7FAF7821B6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:04:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VRHIt7KYXrfq for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:04:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2474F821B4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=G+918WlN
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2474F821B4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:04:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 47BFD4499B;
 Wed, 16 Dec 2026 13:04:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07841F00936;
 Wed, 16 Dec 2026 13:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426272;
 bh=tMqisESEpo7XIzJdOGEosJau49I8hRb8O1+a3CchpEQ=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=G+918WlNtXy/N85/NZucvicjzzSxd12r5NFBtfMUqvhHUZbv1HKx0bJ1jksYYoq5x
 8LMaclLZObpUG8o/pQziFehPe6waerBykkMYDRiWD3/vFjBEgKDjePMufm0Nn4BRJ9
 RQqehQVeaNPEhp1lp/5MURyQujsesfc+RtwvQ4Q1wA/Y2wiHPvFLXZ9auVCr8JwDeB
 SLeDVPefT2BIehKk/3dHTdNJEPg97+AvQEChBkanJvzt/Mgvo71FmTfBDgztlhr6Ds
 6y7BxCpdi7Hr1ThcbXzHKTEv26ttWix/8Xy6pdGLAXxcl+CvuJKS4BZu0OG9Jwi3Fn
 St3mgSO44Dccg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3 3/5] phy: qcom: add SA8775P DWMAC SGMII SerDes
 driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
Cc: trini@konsulko.com, lukma@nabladev.com, jerome.forissier@arm.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 varadarajan.narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com, royzah@gmail.com, 
 deepak.g10@oss.qualcomm.com, dlechner@baylibre.com, 3305708832@qq.com, 
 macpaul.lin@mediatek.com, jstephan@baylibre.com, jbx6244@gmail.com, 
 dlan@kernel.org, anshuld@ti.com, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, kelam@qti.qualcomm.com, gpotnuru@qti.qualcomm.com
In-Reply-To: <20261124090210.2560500-4-mmanikan@qti.qualcomm.com>
References: <20261124090210.2560500-1-mmanikan@qti.qualcomm.com>
 <20261124090210.2560500-4-mmanikan@qti.qualcomm.com>
Date: Wed, 16 Dec 2026 18:34:21 +0530
Message-Id: <179742626162.2855751.10126028478545617380.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=26836;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=OEdNsU8N4f0BteGWfDNWGIknn2wrm7C2pRlbwvKRDTA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVesIvmz5n+LnH7L9mkeDyPeH5T45VLT3Ta1vdpqn+Q
 vTGjOeaHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRO3cYGT7Vau34/NaIecv2
 i7NWMUosniA788PjjLWaImK1PB9DHWYy/K86kN+45qRMm5J2SkfN9rf3bj2wmXXJd0NynOWa97F
 /djECAA==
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-24 14:32 +0530, Manikanta Mylavarapu wrote:
> From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> 
> SA8775P integrates a QMP SerDes between the DWMAC controller and the
> external Ethernet PHY.
> 
> Add a generic PHY driver with calibration sequences for SGMII,
> 1000BASE-X and 2500BASE-X. Manage the vdda-0p9 supply and sgmi_ref clock
> in the PHY power lifecycle, poll the SerDes ready indications and allow
> the active interface mode to be changed through generic_phy_set_mode().
> 
> Signed-off-by: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> ---
> Changes in v3:
> - No code changes.
> 
>  configs/qcom_qcs9100_defconfig            |   1 +
>  drivers/phy/qcom/Kconfig                  |   8 +
>  drivers/phy/qcom/Makefile                 |   1 +
>  drivers/phy/qcom/phy-qcom-qmp-pcs-sgmii.h |  21 +
>  drivers/phy/qcom/phy-qcom-sgmii-eth.c     | 486 ++++++++++++++++++++++
>  5 files changed, 517 insertions(+)
>  create mode 100644 drivers/phy/qcom/phy-qcom-qmp-pcs-sgmii.h
>  create mode 100644 drivers/phy/qcom/phy-qcom-sgmii-eth.c
> 
> diff --git a/configs/qcom_qcs9100_defconfig b/configs/qcom_qcs9100_defconfig
> index 342f128726d..a47a7829c98 100644
> --- a/configs/qcom_qcs9100_defconfig
> +++ b/configs/qcom_qcs9100_defconfig
> @@ -16,4 +16,5 @@ CONFIG_ENV_SCSI_PART_UUID="71cb9cd0-acf1-b6cb-ad91-be9572fe11a9"
>  # CONFIG_ENV_IS_DEFAULT is not set
>  # CONFIG_ENV_IS_NOWHERE is not set
>  
> +CONFIG_PHY_QCOM_SGMII_ETH=y

Rather enable it in qcom_defconfig as the same PHY driver is used on
Monaco too.

>  CONFIG_WATCHDOG_AUTOSTART=y
> diff --git a/drivers/phy/qcom/Kconfig b/drivers/phy/qcom/Kconfig
> index 1fdadaccb12..05897b26ddf 100644
> --- a/drivers/phy/qcom/Kconfig
> +++ b/drivers/phy/qcom/Kconfig
> @@ -70,3 +70,11 @@ config PHY_QCOM_USB_SS
>  	help
>  	  Enable this to support the Super-Speed USB transceiver on various
>  	  Qualcomm chipsets.
> +
> +config PHY_QCOM_SGMII_ETH
> +	bool "Qualcomm DWMAC SGMII SerDes/PHY driver"
> +	depends on PHY && ARCH_SNAPDRAGON
> +	help
> +	  Enable this to support the internal SerDes/SGMII PHY used by the
> +	  Synopsys DWMAC/DWC_ETH_QOS Ethernet controller on Qualcomm
> +	  SA8775P (Lemans).

Not just Lemans but Monaco supports it too.

> diff --git a/drivers/phy/qcom/Makefile b/drivers/phy/qcom/Makefile
> index 714013dc572..664f113fd9b 100644
> --- a/drivers/phy/qcom/Makefile
> +++ b/drivers/phy/qcom/Makefile
> @@ -8,3 +8,4 @@ obj-$(CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2) += phy-qcom-snps-femto-v2.o
>  obj-$(CONFIG_PHY_QCOM_SNPS_EUSB2) += phy-qcom-snps-eusb2.o
>  obj-$(CONFIG_PHY_QCOM_USB_HS_28NM) += phy-qcom-usb-hs-28nm.o
>  obj-$(CONFIG_PHY_QCOM_USB_SS) += phy-qcom-usb-ss.o
> +obj-$(CONFIG_PHY_QCOM_SGMII_ETH) += phy-qcom-sgmii-eth.o

Maintain the alphabetical order.

> diff --git a/drivers/phy/qcom/phy-qcom-qmp-pcs-sgmii.h b/drivers/phy/qcom/phy-qcom-qmp-pcs-sgmii.h
> new file mode 100644
> index 00000000000..d033ec0d768
> --- /dev/null
> +++ b/drivers/phy/qcom/phy-qcom-qmp-pcs-sgmii.h
> @@ -0,0 +1,21 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2023, Linaro Limited
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#ifndef QCOM_PHY_QMP_PCS_SGMII_H_
> +#define QCOM_PHY_QMP_PCS_SGMII_H_
> +
> +#define QPHY_PCS_PHY_START				0x000
> +#define QPHY_PCS_POWER_DOWN_CONTROL			0x004
> +#define QPHY_PCS_SW_RESET				0x008
> +#define QPHY_PCS_LINE_RESET_TIME			0x00c
> +#define QPHY_PCS_TX_LARGE_AMP_DRV_LVL			0x020
> +#define QPHY_PCS_TX_SMALL_AMP_DRV_LVL			0x028
> +#define QPHY_PCS_PCS_READY_STATUS			0x094
> +#define QPHY_PCS_TX_MID_TERM_CTRL1			0x0d8
> +#define QPHY_PCS_TX_MID_TERM_CTRL2			0x0dc
> +#define QPHY_PCS_SGMII_MISC_CTRL8			0x118
> +
> +#endif
> diff --git a/drivers/phy/qcom/phy-qcom-sgmii-eth.c b/drivers/phy/qcom/phy-qcom-sgmii-eth.c
> new file mode 100644
> index 00000000000..92b0e8ce818
> --- /dev/null
> +++ b/drivers/phy/qcom/phy-qcom-sgmii-eth.c
> @@ -0,0 +1,486 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Qualcomm SA8775P DWMAC SGMII SerDes PHY driver
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <dm.h>
> +#include <dm/device_compat.h>
> +#include <generic-phy.h>
> +#include <phy.h>
> +#include <linux/bitops.h>
> +#include <linux/delay.h>
> +#include <clk.h>
> +#include <power/regulator.h>
> +#include <asm/io.h>
> +
> +#include "phy-qcom-qmp-pcs-sgmii.h"
> +#include "phy-qcom-qmp-qserdes-com-v5.h"
> +#include "phy-qcom-qmp-qserdes-txrx-v5.h"
> +
> +/* QSERDES sub-block offsets from the SerDes MMIO base. */
> +#define QSERDES_COM_BASE		0x000	/* PLL / COM block */
> +#define QSERDES_TX_BASE			0x400	/* TX lane */
> +#define QSERDES_RX_BASE			0x600	/* RX lane */
> +#define QSERDES_PCS_BASE		0xc00	/* PCS block */
> +
> +#define QSERDES_COM_C_READY			BIT(0)
> +#define QSERDES_PCS_READY			BIT(0)
> +#define QSERDES_PCS_SGMIIPHY_READY		BIT(7)
> +#define QSERDES_COM_C_PLL_LOCKED		BIT(1)
> +
> +#define PLL_POLL_RETRIES			500
> +#define PLL_POLL_SLEEP_US			1500
> +
> +struct qcom_sgmii_eth_priv {
> +	void __iomem	*base;
> +	struct udevice	*vdda_0p9;
> +	struct clk	 clk;
> +	phy_interface_t	 interface;
> +	bool		 powered;
> +};
> +
> +static inline void serdes_writel(struct qcom_sgmii_eth_priv *priv,
> +				 u32 val, u32 offset)
> +{
> +	writel(val, priv->base + offset);
> +}
> +
> +static inline u32 serdes_readl(struct qcom_sgmii_eth_priv *priv, u32 offset)
> +{
> +	return readl(priv->base + offset);
> +}
> +
> +/* Program the 1.25-Gbps SGMII/1000BASE-X table. */
> +static void qcom_sgmii_eth_init_1g(struct qcom_sgmii_eth_priv *priv)
> +{
> +	/* PCS: assert SW_RESET, enable POWER_DOWN_CONTROL */
> +	serdes_writel(priv, 0x01, QSERDES_PCS_BASE + QPHY_PCS_SW_RESET);
> +	serdes_writel(priv, 0x01, QSERDES_PCS_BASE + QPHY_PCS_POWER_DOWN_CONTROL);
> +
> +	/* COM (PLL) registers — mode0 = 1G */
> +	serdes_writel(priv, 0x0F, QSERDES_COM_BASE + QSERDES_V5_COM_PLL_IVCO);
> +	serdes_writel(priv, 0x06, QSERDES_COM_BASE + QSERDES_V5_COM_CP_CTRL_MODE0);
> +	serdes_writel(priv, 0x16, QSERDES_COM_BASE + QSERDES_V5_COM_PLL_RCTRL_MODE0);
> +	serdes_writel(priv, 0x36, QSERDES_COM_BASE + QSERDES_V5_COM_PLL_CCTRL_MODE0);
> +	serdes_writel(priv, 0x1A, QSERDES_COM_BASE + QSERDES_V5_COM_SYSCLK_EN_SEL);
> +	serdes_writel(priv, 0x0A, QSERDES_COM_BASE + QSERDES_V5_COM_LOCK_CMP1_MODE0);
> +	serdes_writel(priv, 0x1A, QSERDES_COM_BASE + QSERDES_V5_COM_LOCK_CMP2_MODE0);
> +	serdes_writel(priv, 0x82, QSERDES_COM_BASE + QSERDES_V5_COM_DEC_START_MODE0);
> +	serdes_writel(priv, 0x55, QSERDES_COM_BASE + QSERDES_V5_COM_DIV_FRAC_START1_MODE0);
> +	serdes_writel(priv, 0x55, QSERDES_COM_BASE + QSERDES_V5_COM_DIV_FRAC_START2_MODE0);
> +	serdes_writel(priv, 0x03, QSERDES_COM_BASE + QSERDES_V5_COM_DIV_FRAC_START3_MODE0);
> +	serdes_writel(priv, 0x24, QSERDES_COM_BASE + QSERDES_V5_COM_VCO_TUNE1_MODE0);
> +	serdes_writel(priv, 0x02, QSERDES_COM_BASE + QSERDES_V5_COM_VCO_TUNE2_MODE0);
> +	serdes_writel(priv, 0x00, QSERDES_COM_BASE + QSERDES_V5_COM_VCO_TUNE_INITVAL2);
> +	serdes_writel(priv, 0x04, QSERDES_COM_BASE + QSERDES_V5_COM_HSCLK_SEL);
> +	serdes_writel(priv, 0x00, QSERDES_COM_BASE + QSERDES_V5_COM_HSCLK_HS_SWITCH_SEL);
> +	serdes_writel(priv, 0x0A, QSERDES_COM_BASE + QSERDES_V5_COM_CORECLK_DIV_MODE0);
> +	serdes_writel(priv, 0x00, QSERDES_COM_BASE + QSERDES_V5_COM_CORE_CLK_EN);
> +	serdes_writel(priv, 0xB9, QSERDES_COM_BASE + QSERDES_V5_COM_BIN_VCOCAL_CMP_CODE1_MODE0);
> +	serdes_writel(priv, 0x1E, QSERDES_COM_BASE + QSERDES_V5_COM_BIN_VCOCAL_CMP_CODE2_MODE0);
> +	serdes_writel(priv, 0x11, QSERDES_COM_BASE + QSERDES_V5_COM_BIN_VCOCAL_HSCLK_SEL);
> +
> +	/* TX lane registers */
> +	serdes_writel(priv, 0x05, QSERDES_TX_BASE + QSERDES_V5_TX_TX_BAND);
> +	serdes_writel(priv, 0x0A, QSERDES_TX_BASE + QSERDES_V5_TX_SLEW_CNTL);
> +	serdes_writel(priv, 0x09, QSERDES_TX_BASE + QSERDES_V5_TX_RES_CODE_LANE_OFFSET_TX);
> +	serdes_writel(priv, 0x09, QSERDES_TX_BASE + QSERDES_V5_TX_RES_CODE_LANE_OFFSET_RX);
> +	serdes_writel(priv, 0x05, QSERDES_TX_BASE + QSERDES_V5_TX_LANE_MODE_1);
> +	serdes_writel(priv, 0x00, QSERDES_TX_BASE + QSERDES_V5_TX_LANE_MODE_3);
> +	serdes_writel(priv, 0x12, QSERDES_TX_BASE + QSERDES_V5_TX_RCV_DETECT_LVL_2);
> +	serdes_writel(priv, 0x0C, QSERDES_TX_BASE + QSERDES_V5_TX_TRAN_DRVR_EMP_EN);
> +
> +	/* RX lane registers */
> +	serdes_writel(priv, 0x0A, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_FO_GAIN);
> +	serdes_writel(priv, 0x06, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_SO_GAIN);
> +	serdes_writel(priv, 0x0A, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_FASTLOCK_FO_GAIN);
> +	serdes_writel(priv, 0x7F, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_SO_SATURATION_AND_ENABLE);
> +	serdes_writel(priv, 0x00, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_FASTLOCK_COUNT_LOW);
> +	serdes_writel(priv, 0x01, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_FASTLOCK_COUNT_HIGH);
> +	serdes_writel(priv, 0x81, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_PI_CONTROLS);
> +	serdes_writel(priv, 0x80, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_PI_CTRL2);
> +	serdes_writel(priv, 0x04, QSERDES_RX_BASE + QSERDES_V5_RX_RX_TERM_BW);
> +	serdes_writel(priv, 0x08, QSERDES_RX_BASE + QSERDES_V5_RX_VGA_CAL_CNTRL2);
> +	serdes_writel(priv, 0x0F, QSERDES_RX_BASE + QSERDES_V5_RX_GM_CAL);
> +	serdes_writel(priv, 0x04, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQU_ADAPTOR_CNTRL1);
> +	serdes_writel(priv, 0x00, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQU_ADAPTOR_CNTRL2);
> +	serdes_writel(priv, 0x4A, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQU_ADAPTOR_CNTRL3);
> +	serdes_writel(priv, 0x0A, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQU_ADAPTOR_CNTRL4);
> +	serdes_writel(priv, 0x80, QSERDES_RX_BASE + QSERDES_V5_RX_RX_IDAC_TSETTLE_LOW);
> +	serdes_writel(priv, 0x01, QSERDES_RX_BASE + QSERDES_V5_RX_RX_IDAC_TSETTLE_HIGH);
> +	serdes_writel(priv, 0x20, QSERDES_RX_BASE + QSERDES_V5_RX_RX_IDAC_MEASURE_TIME);
> +	serdes_writel(priv, 0x17, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQ_OFFSET_ADAPTOR_CNTRL1);
> +	serdes_writel(priv, 0x00, QSERDES_RX_BASE + QSERDES_V5_RX_RX_OFFSET_ADAPTOR_CNTRL2);
> +	serdes_writel(priv, 0x0F, QSERDES_RX_BASE + QSERDES_V5_RX_SIGDET_CNTRL);
> +	serdes_writel(priv, 0x1E, QSERDES_RX_BASE + QSERDES_V5_RX_SIGDET_DEGLITCH_CNTRL);
> +	serdes_writel(priv, 0x05, QSERDES_RX_BASE + QSERDES_V5_RX_RX_BAND);
> +	serdes_writel(priv, 0xE0, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_LOW);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_HIGH);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_HIGH2);
> +	serdes_writel(priv, 0x09, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_HIGH3);
> +	serdes_writel(priv, 0xB1, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_HIGH4);
> +	serdes_writel(priv, 0xE0, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_LOW);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_HIGH);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_HIGH2);
> +	serdes_writel(priv, 0x09, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_HIGH3);
> +	serdes_writel(priv, 0xB1, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_HIGH4);
> +	serdes_writel(priv, 0xE0, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_LOW);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_HIGH);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_HIGH2);
> +	serdes_writel(priv, 0x3B, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_HIGH3);
> +	serdes_writel(priv, 0xB7, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_HIGH4);
> +	serdes_writel(priv, 0x0C, QSERDES_RX_BASE + QSERDES_V5_RX_DCC_CTRL1);
> +
> +	/* PCS final registers — release SW_RESET, start PHY */
> +	serdes_writel(priv, 0x0C, QSERDES_PCS_BASE + QPHY_PCS_LINE_RESET_TIME);
> +	serdes_writel(priv, 0x1F, QSERDES_PCS_BASE + QPHY_PCS_TX_LARGE_AMP_DRV_LVL);
> +	serdes_writel(priv, 0x03, QSERDES_PCS_BASE + QPHY_PCS_TX_SMALL_AMP_DRV_LVL);
> +	serdes_writel(priv, 0x83, QSERDES_PCS_BASE + QPHY_PCS_TX_MID_TERM_CTRL1);
> +	serdes_writel(priv, 0x08, QSERDES_PCS_BASE + QPHY_PCS_TX_MID_TERM_CTRL2);
> +	serdes_writel(priv, 0x0C, QSERDES_PCS_BASE + QPHY_PCS_SGMII_MISC_CTRL8);  /* 1G: 0x0C */
> +	serdes_writel(priv, 0x00, QSERDES_PCS_BASE + QPHY_PCS_SW_RESET);
> +	serdes_writel(priv, 0x01, QSERDES_PCS_BASE + QPHY_PCS_PHY_START);
> +}
> +
> +/* Program the 3.125-Gbps 2500BASE-X table. */
> +static void qcom_sgmii_eth_init_2p5g(struct qcom_sgmii_eth_priv *priv)
> +{
> +	/* PCS: assert SW_RESET, enable POWER_DOWN_CONTROL */
> +	serdes_writel(priv, 0x01, QSERDES_PCS_BASE + QPHY_PCS_SW_RESET);
> +	serdes_writel(priv, 0x01, QSERDES_PCS_BASE + QPHY_PCS_POWER_DOWN_CONTROL);
> +
> +	/* COM (PLL) registers — mode0 = 2.5G */
> +	serdes_writel(priv, 0x0F, QSERDES_COM_BASE + QSERDES_V5_COM_PLL_IVCO);
> +	serdes_writel(priv, 0x06, QSERDES_COM_BASE + QSERDES_V5_COM_CP_CTRL_MODE0);
> +	serdes_writel(priv, 0x16, QSERDES_COM_BASE + QSERDES_V5_COM_PLL_RCTRL_MODE0);
> +	serdes_writel(priv, 0x36, QSERDES_COM_BASE + QSERDES_V5_COM_PLL_CCTRL_MODE0);
> +	serdes_writel(priv, 0x1A, QSERDES_COM_BASE + QSERDES_V5_COM_SYSCLK_EN_SEL);
> +	serdes_writel(priv, 0x1A, QSERDES_COM_BASE + QSERDES_V5_COM_LOCK_CMP1_MODE0); /* differs */
> +	serdes_writel(priv, 0x41, QSERDES_COM_BASE + QSERDES_V5_COM_LOCK_CMP2_MODE0); /* differs */
> +	serdes_writel(priv, 0x7A, QSERDES_COM_BASE + QSERDES_V5_COM_DEC_START_MODE0); /* differs */
> +	serdes_writel(priv, 0x00,
> +		      QSERDES_COM_BASE + QSERDES_V5_COM_DIV_FRAC_START1_MODE0); /* differs */
> +	serdes_writel(priv, 0x20,
> +		      QSERDES_COM_BASE + QSERDES_V5_COM_DIV_FRAC_START2_MODE0); /* differs */
> +	serdes_writel(priv, 0x01,
> +		      QSERDES_COM_BASE + QSERDES_V5_COM_DIV_FRAC_START3_MODE0); /* differs */
> +	serdes_writel(priv, 0xA1, QSERDES_COM_BASE + QSERDES_V5_COM_VCO_TUNE1_MODE0); /* differs */
> +	serdes_writel(priv, 0x02, QSERDES_COM_BASE + QSERDES_V5_COM_VCO_TUNE2_MODE0);
> +	serdes_writel(priv, 0x00, QSERDES_COM_BASE + QSERDES_V5_COM_VCO_TUNE_INITVAL2);
> +	serdes_writel(priv, 0x03, QSERDES_COM_BASE + QSERDES_V5_COM_HSCLK_SEL);       /* differs */
> +	serdes_writel(priv, 0x00, QSERDES_COM_BASE + QSERDES_V5_COM_HSCLK_HS_SWITCH_SEL);
> +	serdes_writel(priv, 0x05,
> +		      QSERDES_COM_BASE + QSERDES_V5_COM_CORECLK_DIV_MODE0); /* differs */
> +	serdes_writel(priv, 0x00, QSERDES_COM_BASE + QSERDES_V5_COM_CORE_CLK_EN);
> +	serdes_writel(priv, 0xCD,
> +		      QSERDES_COM_BASE + QSERDES_V5_COM_BIN_VCOCAL_CMP_CODE1_MODE0); /* differs */
> +	serdes_writel(priv, 0x1C,
> +		      QSERDES_COM_BASE + QSERDES_V5_COM_BIN_VCOCAL_CMP_CODE2_MODE0); /* differs */
> +	serdes_writel(priv, 0x11, QSERDES_COM_BASE + QSERDES_V5_COM_BIN_VCOCAL_HSCLK_SEL);
> +
> +	/* TX lane registers */
> +	serdes_writel(priv, 0x04, QSERDES_TX_BASE + QSERDES_V5_TX_TX_BAND);           /* differs */
> +	serdes_writel(priv, 0x0A, QSERDES_TX_BASE + QSERDES_V5_TX_SLEW_CNTL);
> +	serdes_writel(priv, 0x09, QSERDES_TX_BASE + QSERDES_V5_TX_RES_CODE_LANE_OFFSET_TX);
> +	serdes_writel(priv, 0x02,
> +		      QSERDES_TX_BASE + QSERDES_V5_TX_RES_CODE_LANE_OFFSET_RX); /* differs */
> +	serdes_writel(priv, 0x05, QSERDES_TX_BASE + QSERDES_V5_TX_LANE_MODE_1);
> +	serdes_writel(priv, 0x00, QSERDES_TX_BASE + QSERDES_V5_TX_LANE_MODE_3);
> +	serdes_writel(priv, 0x12, QSERDES_TX_BASE + QSERDES_V5_TX_RCV_DETECT_LVL_2);
> +	serdes_writel(priv, 0x0C, QSERDES_TX_BASE + QSERDES_V5_TX_TRAN_DRVR_EMP_EN);
> +
> +	/* RX lane registers */
> +	serdes_writel(priv, 0x0A, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_FO_GAIN);
> +	serdes_writel(priv, 0x06, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_SO_GAIN);
> +	serdes_writel(priv, 0x0A, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_FASTLOCK_FO_GAIN);
> +	serdes_writel(priv, 0x7F, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_SO_SATURATION_AND_ENABLE);
> +	serdes_writel(priv, 0x00, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_FASTLOCK_COUNT_LOW);
> +	serdes_writel(priv, 0x01, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_FASTLOCK_COUNT_HIGH);
> +	serdes_writel(priv, 0x81, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_PI_CONTROLS);
> +	serdes_writel(priv, 0x80, QSERDES_RX_BASE + QSERDES_V5_RX_UCDR_PI_CTRL2);
> +	serdes_writel(priv, 0x00, QSERDES_RX_BASE + QSERDES_V5_RX_RX_TERM_BW);        /* differs */
> +	serdes_writel(priv, 0x08, QSERDES_RX_BASE + QSERDES_V5_RX_VGA_CAL_CNTRL2);
> +	serdes_writel(priv, 0x0F, QSERDES_RX_BASE + QSERDES_V5_RX_GM_CAL);
> +	serdes_writel(priv, 0x04, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQU_ADAPTOR_CNTRL1);
> +	serdes_writel(priv, 0x00, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQU_ADAPTOR_CNTRL2);
> +	serdes_writel(priv, 0x4A, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQU_ADAPTOR_CNTRL3);
> +	serdes_writel(priv, 0x0A, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQU_ADAPTOR_CNTRL4);
> +	serdes_writel(priv, 0x80, QSERDES_RX_BASE + QSERDES_V5_RX_RX_IDAC_TSETTLE_LOW);
> +	serdes_writel(priv, 0x01, QSERDES_RX_BASE + QSERDES_V5_RX_RX_IDAC_TSETTLE_HIGH);
> +	serdes_writel(priv, 0x20, QSERDES_RX_BASE + QSERDES_V5_RX_RX_IDAC_MEASURE_TIME);
> +	serdes_writel(priv, 0x17, QSERDES_RX_BASE + QSERDES_V5_RX_RX_EQ_OFFSET_ADAPTOR_CNTRL1);
> +	serdes_writel(priv, 0x00, QSERDES_RX_BASE + QSERDES_V5_RX_RX_OFFSET_ADAPTOR_CNTRL2);
> +	serdes_writel(priv, 0x0F, QSERDES_RX_BASE + QSERDES_V5_RX_SIGDET_CNTRL);
> +	serdes_writel(priv, 0x1E, QSERDES_RX_BASE + QSERDES_V5_RX_SIGDET_DEGLITCH_CNTRL);
> +	serdes_writel(priv, 0x18, QSERDES_RX_BASE + QSERDES_V5_RX_RX_BAND);           /* differs */
> +	serdes_writel(priv, 0x18, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_LOW);    /* differs */
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_HIGH);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_HIGH2);
> +	serdes_writel(priv, 0x0C, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_HIGH3);  /* differs */
> +	serdes_writel(priv, 0xB8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_00_HIGH4);  /* differs */
> +	serdes_writel(priv, 0xE0, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_LOW);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_HIGH);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_HIGH2);
> +	serdes_writel(priv, 0x09, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_HIGH3);
> +	serdes_writel(priv, 0xB1, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_01_HIGH4);
> +	serdes_writel(priv, 0xE0, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_LOW);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_HIGH);
> +	serdes_writel(priv, 0xC8, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_HIGH2);
> +	serdes_writel(priv, 0x3B, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_HIGH3);
> +	serdes_writel(priv, 0xB7, QSERDES_RX_BASE + QSERDES_V5_RX_RX_MODE_10_HIGH4);
> +	serdes_writel(priv, 0x0C, QSERDES_RX_BASE + QSERDES_V5_RX_DCC_CTRL1);
> +
> +	/* PCS final registers — release SW_RESET, start PHY */
> +	serdes_writel(priv, 0x0C, QSERDES_PCS_BASE + QPHY_PCS_LINE_RESET_TIME);
> +	serdes_writel(priv, 0x1F, QSERDES_PCS_BASE + QPHY_PCS_TX_LARGE_AMP_DRV_LVL);
> +	serdes_writel(priv, 0x03, QSERDES_PCS_BASE + QPHY_PCS_TX_SMALL_AMP_DRV_LVL);
> +	serdes_writel(priv, 0x83, QSERDES_PCS_BASE + QPHY_PCS_TX_MID_TERM_CTRL1);
> +	serdes_writel(priv, 0x08, QSERDES_PCS_BASE + QPHY_PCS_TX_MID_TERM_CTRL2);
> +	serdes_writel(priv, 0x8C, QSERDES_PCS_BASE + QPHY_PCS_SGMII_MISC_CTRL8);  /* 2.5G: 0x8C */
> +	serdes_writel(priv, 0x00, QSERDES_PCS_BASE + QPHY_PCS_SW_RESET);
> +	serdes_writel(priv, 0x01, QSERDES_PCS_BASE + QPHY_PCS_PHY_START);
> +}
> +
> +static int qcom_sgmii_eth_pll_poll(struct udevice *dev,
> +				   struct qcom_sgmii_eth_priv *priv,
> +				   u32 offset, u32 bit,
> +				   const char *name)
> +{
> +	int i;
> +
> +	for (i = 0; i < PLL_POLL_RETRIES; i++) {
> +		if (serdes_readl(priv, offset) & bit)
> +			return 0;
> +		udelay(PLL_POLL_SLEEP_US);
> +	}
> +	dev_err(dev, "SerDes PLL poll timed out waiting for %s\n", name);
> +	return -ETIMEDOUT;

Simplify it rather with readl_poll_sleep_timeout().

-Sumit

> +}
> +
> +static int qcom_sgmii_eth_pll_wait(struct udevice *dev,
> +				   struct qcom_sgmii_eth_priv *priv)
> +{
> +	int ret;
> +
> +	/* Poll 1: COM C_READY — PLL output clock is ready */
> +	ret = qcom_sgmii_eth_pll_poll(dev, priv,
> +				      QSERDES_COM_BASE + QSERDES_V5_COM_C_READY_STATUS,
> +				      QSERDES_COM_C_READY,
> +				      "COM_C_READY");
> +	if (ret)
> +		return ret;
> +
> +	/* Poll 2: PCS_READY — PCS block has completed reset */
> +	ret = qcom_sgmii_eth_pll_poll(dev, priv,
> +				      QSERDES_PCS_BASE + QPHY_PCS_PCS_READY_STATUS,
> +				      QSERDES_PCS_READY,
> +				      "PCS_READY");
> +	if (ret)
> +		return ret;
> +
> +	/* Poll 3: SGMIIPHY_READY — SGMII PHY is operational */
> +	ret = qcom_sgmii_eth_pll_poll(dev, priv,
> +				      QSERDES_PCS_BASE + QPHY_PCS_PCS_READY_STATUS,
> +				      QSERDES_PCS_SGMIIPHY_READY,
> +				      "SGMIIPHY_READY");
> +	if (ret)
> +		return ret;
> +
> +	/* Poll 4: PLL locked — VCO has locked to target frequency */
> +	ret = qcom_sgmii_eth_pll_poll(dev, priv,
> +				      QSERDES_COM_BASE + QSERDES_V5_COM_CMN_STATUS,
> +				      QSERDES_COM_C_PLL_LOCKED,
> +				      "PLL_LOCKED");
> +	return ret;
> +}
> +
> +static int qcom_sgmii_eth_probe(struct udevice *dev)
> +{
> +	struct qcom_sgmii_eth_priv *priv = dev_get_priv(dev);
> +	fdt_addr_t base;
> +	int ret;
> +
> +	/* Map SerDes register base from DT "reg" property */
> +	base = dev_read_addr(dev);
> +	if (base == FDT_ADDR_T_NONE) {
> +		dev_err(dev, "Missing 'reg' property for SerDes node\n");
> +		return -EINVAL;
> +	}
> +	priv->base = (void __iomem *)(uintptr_t)base;
> +
> +	ret = clk_get_by_name(dev, "sgmi_ref", &priv->clk);
> +	if (ret) {
> +		dev_err(dev, "clk_get_by_name(sgmi_ref) failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = device_get_supply_regulator(dev, "vdda-0p9-supply", &priv->vdda_0p9);
> +	if (ret) {
> +		dev_err(dev, "device_get_supply_regulator(vdda-0p9) failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	priv->interface = PHY_INTERFACE_MODE_SGMII;
> +	priv->powered = false;
> +
> +	return 0;
> +}
> +
> +static int qcom_sgmii_eth_calibrate(struct udevice *dev,
> +				    struct qcom_sgmii_eth_priv *priv,
> +				    phy_interface_t interface)
> +{
> +	switch (interface) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +		qcom_sgmii_eth_init_1g(priv);
> +		break;
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		qcom_sgmii_eth_init_2p5g(priv);
> +		break;
> +	default:
> +		dev_err(dev, "unsupported Ethernet interface: %d\n", interface);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return qcom_sgmii_eth_pll_wait(dev, priv);
> +}
> +
> +/* Enable local supplies and calibrate after generic phy-supply is enabled. */
> +static int qcom_sgmii_eth_power_on(struct phy *phy)
> +{
> +	struct udevice *dev = phy->dev;
> +	struct qcom_sgmii_eth_priv *priv = dev_get_priv(dev);
> +	int cleanup_ret;
> +	int ret;
> +
> +	ret = regulator_set_enable(priv->vdda_0p9, true);
> +	if (ret) {
> +		dev_err(dev, "regulator_set_enable(vdda-0p9) failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = clk_enable(&priv->clk);
> +	if (ret) {
> +		dev_err(dev, "clk_enable(sgmi_ref) failed: %d\n", ret);
> +		cleanup_ret = regulator_set_enable(priv->vdda_0p9, false);
> +		if (cleanup_ret)
> +			dev_err(dev, "failed to disable vdda-0p9: %d\n",
> +				cleanup_ret);
> +		return ret;
> +	}
> +
> +	ret = qcom_sgmii_eth_calibrate(dev, priv, priv->interface);
> +	if (ret) {
> +		cleanup_ret = clk_disable(&priv->clk);
> +		if (cleanup_ret)
> +			dev_err(dev, "failed to disable sgmi_ref: %d\n",
> +				cleanup_ret);
> +
> +		cleanup_ret = regulator_set_enable(priv->vdda_0p9, false);
> +		if (cleanup_ret)
> +			dev_err(dev, "failed to disable vdda-0p9: %d\n",
> +				cleanup_ret);
> +		return ret;
> +	}
> +
> +	priv->powered = true;
> +
> +	return 0;
> +}
> +
> +/*
> + * SGMII and 1000BASE-X use the 1.25-Gbps SerDes table. 2500BASE-X uses
> + * the 3.125-Gbps table. If the PHY is already powered, changing mode also
> + * recalibrates the hardware and verifies PLL lock before caching the mode.
> + */
> +static int qcom_sgmii_eth_set_mode(struct phy *phy, enum phy_mode mode,
> +				   int submode)
> +{
> +	struct udevice *dev = phy->dev;
> +	struct qcom_sgmii_eth_priv *priv = dev_get_priv(dev);
> +	phy_interface_t interface = submode;
> +	int ret;
> +
> +	if (mode != PHY_MODE_ETHERNET)
> +		return -EOPNOTSUPP;
> +
> +	switch (interface) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (interface == priv->interface)
> +		return 0;
> +
> +	if (!priv->powered) {
> +		priv->interface = interface;
> +		return 0;
> +	}
> +
> +	ret = qcom_sgmii_eth_calibrate(dev, priv, interface);
> +	if (ret)
> +		return ret;
> +
> +	priv->interface = interface;
> +
> +	return 0;
> +}
> +
> +static int qcom_sgmii_eth_power_off(struct phy *phy)
> +{
> +	struct udevice *dev = phy->dev;
> +	struct qcom_sgmii_eth_priv *priv = dev_get_priv(dev);
> +	int first_err = 0;
> +	int ret;
> +
> +	serdes_writel(priv, 0x08, QSERDES_PCS_BASE + QPHY_PCS_TX_MID_TERM_CTRL2);
> +	serdes_writel(priv, 0x01, QSERDES_PCS_BASE + QPHY_PCS_SW_RESET);
> +	udelay(100);
> +	serdes_writel(priv, 0x00, QSERDES_PCS_BASE + QPHY_PCS_SW_RESET);
> +	serdes_writel(priv, 0x01, QSERDES_PCS_BASE + QPHY_PCS_PHY_START);
> +
> +	ret = clk_disable(&priv->clk);
> +	if (ret) {
> +		dev_err(dev, "failed to disable sgmi_ref: %d\n", ret);
> +		first_err = ret;
> +	}
> +
> +	ret = regulator_set_enable(priv->vdda_0p9, false);
> +	if (ret) {
> +		dev_err(dev, "failed to disable vdda-0p9: %d\n", ret);
> +		if (!first_err)
> +			first_err = ret;
> +	}
> +
> +	if (!first_err)
> +		priv->powered = false;
> +
> +	return first_err;
> +}
> +
> +static const struct phy_ops qcom_sgmii_eth_ops = {
> +	.power_on	= qcom_sgmii_eth_power_on,
> +	.power_off	= qcom_sgmii_eth_power_off,
> +	.set_mode	= qcom_sgmii_eth_set_mode,
> +};
> +
> +static const struct udevice_id qcom_sgmii_eth_ids[] = {
> +	{ .compatible = "qcom,sa8775p-dwmac-sgmii-phy" },
> +	{ }
> +};
> +
> +U_BOOT_DRIVER(qcom_sgmii_eth) = {
> +	.name		= "qcom_sgmii_eth",
> +	.id		= UCLASS_PHY,
> +	.of_match	= qcom_sgmii_eth_ids,
> +	.probe		= qcom_sgmii_eth_probe,
> +	.ops		= &qcom_sgmii_eth_ops,
> +	.priv_auto	= sizeof(struct qcom_sgmii_eth_priv),
> +};
> -- 
> 2.34.1
> 


