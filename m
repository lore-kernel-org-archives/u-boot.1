Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29390606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 17:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nnhLaTm3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4hMr1AU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2CD9A60A4D;
	Tue, 22 Dec 2026 17:56:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n0dDbk7bOkYl; Tue, 22 Dec 2026 17:56:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5AB360821
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797962200;
	b=TmKohu5A/uIusjmSOwcRf2VyF4AHSG+mUOtkNe5FVWOdANhedvGP2oPPeMIcZE86xMfW
	 80hK9xsw1U1VIc3XjjYZGdlie6KA+5TJNqesuc/T7YEblurHxlH80jkx1XhEYCAG80pj+
	 DPHkXJGj8f016RmQiDxHgdyveWq6lEcwlGWJLZyjAQcsoes/ww4ZX//FdWOUlJ8DcalQR
	 d7mpE9dt6Vxu2T1v5Z6gYJJiZY3vhV4aMLGrWc+sgnCjcvfH6Kq7OKMKvw7ZpqRgGFdCQ
	 ULoAeGFN9QE1LS8YQZ0mpsvuo3ZrAESj64D8lxdfaoyXu0ao5Kml6WuLSeYEajP2j2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797962200;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=srHzc6V2O2JqijJ3xq+8VGVXd9dKrKwi5EOGOlvAY2k=;
	b=IVRdrxNlJccLXZSeMLmWJX2XtGY8aqOXYnY5/W8MyAXFJ9gWxUpY2FPMu9dUv2GU/Crz
	 aesyvKY6RfOCXvUS26JqOS1t2r0CdrNank39JDsymNBiKtKSM0IwXfaSLKDVCRqCcVlEX
	 gC9xOaQz4gpdzf3SRXH5gA8mmNv4CWAWnBVUMgQrci9NNoUrW7uXCvP/VfzbvfVqX5uul
	 PzTihz4SO3JgtA+BMf/nGZhFu7FfU3JOryPSPu2/rp/876cKRUOBjVw/ZgC5rX0F+wupR
	 yAhbO+gTrR9s2XTiKk36hTPod9PgOdEF9JX1lXjFXkdYMcV9DYYiHL0peHxHhlC/2PQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797962200;
	bh=srHzc6V2O2JqijJ3xq+8VGVXd9dKrKwi5EOGOlvAY2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nnhLaTm3QhBc55PROdl6W1kYAHyLnruOt8LNAnt8llWQR2gPEocXD/2XAoa6QykRi
	 hOpVrUSJ46GOYGhJakCKWIft+SfrOCwFQUP4O81eA1PoVo1hH6e//ks6h46iegauBF
	 PZkxQYShNnSY4YrsdBpcBWBIdlVJDrbn/iw0vl/VI8jzYP0q/PpdszR8HvOXNSkQWj
	 Kdz8k6EgipDLaUxtNDyS+PQVs1znb0HdFYRFTaXyNJiogdpn1X6A5dv+2H+w99vyq6
	 M3clPDxvnlnIMdet52axJJMIiSYVYXkzaIk/N2ymSrVTM2Hv5/kh5aQHctUqVUAsxl
	 aMLu5cysAQiaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5AB360821;
	Tue, 22 Dec 2026 17:56:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A06B16C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:56:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 91E32400C8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:56:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fpB2IAmoaxM9 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 17:56:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 55B6C40098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122e; helo=mail-dl1-x122e.google.com;
 envelope-from=nathbappai@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=m4hMr1AU
Received: from mail-dl1-x122e.google.com (mail-dl1-x122e.google.com
 [IPv6:2607:f8b0:4864:20::122e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 55B6C40098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 17:56:36 +0000 (UTC)
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1c00498b978so801972c88.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 09:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797962195; x=1798566995;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=srHzc6V2O2JqijJ3xq+8VGVXd9dKrKwi5EOGOlvAY2k=;
 b=m4hMr1AU3ARytQy9v5nCTKn+7ErBwLHABrcAjbwoJCbeDzibPpILW3ZM/IrXMu50BN
 fD5NuXEDMG26EyBBQ7op5qyFXxMkTfv/jHvwmglCsaCM5BMO3LJQNJC4tjuzhKywoQqz
 lMqu6tXf4IWxKHhuPXpgElNXjyc44CV1ijjy0b+DALpY5JgrCNDgBnhGjKiIZCrFzbDz
 GBWX6jNk0AScrC8GrBdwfQH/mgbHKKQFeDurfbfgI6t2hVFSbkgP8EXO3DD+GgWc4XoC
 nd1zo/TP1p1rmgQu8k1EX9eB/3yPqs6ayXSKNX7qOLo0IwZYFEmk5QEhS+Jsud2U3UXT
 SHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797962195; x=1798566995;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=srHzc6V2O2JqijJ3xq+8VGVXd9dKrKwi5EOGOlvAY2k=;
 b=ipyRg2qVAZWsAnuUhCk8qZYTFLzNID9gNr4xG2Kklw3y7DN1nShv03jaXb1wpw75Ua
 gtcDQ3zzJEWSGWSnD74kKxXadq/4huFqTASMoMCbnEVy/a/U2+1jMceGcivMpI9D+hd6
 zy3MedW8ure8PoEnlv/AnmrweS6GYDOMOEnO1STEi9+dUT0imh3amJAIvnct4NqZHI1b
 SC6In50Vqf2idl3awRcImGjNaSpGksKWP/h32ygMPuzYb4cEPz0YEwYPpRU+Sl7mbKAw
 yXYapLpsgMhzjU8VSEbKyB82bsSNmfNw26rNWwcJtZ5ejYrG37On3AxflF4yY+qYi/PK
 qb8g==
X-Forwarded-Encrypted: i=1;
 AL+hErFS2QYRlFfdg/DNC3k3s6yyJhktJUn23PTemq094bJpCjFaXBNQGgL8g48d8NsZtf6cxfLciRc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEkRZAvKlFJSPb8pcW9J8YDnFplU+TqdvbDt2ZELzmiJDP7TsN9
 a8SraXoKD+JEaN3N6iL58dxr53yp55XfBdHNsAGiFVUrszsXBOqejIhk
X-Gm-Gg: AZFdTZcxevm+VWjgIB+l93zZ+apLL9TOrU0cpyXC1ay9Um3teIlvVCVNKlnoVOBBq52
 6ApCx4SOu5RtCnYWHLNO5L09kroqv+Cc0zOKzW0cu84hlW0D+Ir4oKA0aU/O9AewS8RwfP5CIsQ
 u5RwWTX1eP2YYRtqkivcd+DSDpyIPUartf+CZ3gtQ1tk0nDxDrXQF5mfCnGkt1OngztnQ8qwH2y
 NlDzZoZ1doKkEeis7OBfmh9bxFoRdk2yEILahZyXxG+Be7+UBzLGYnkvVj1VpaJAYZeBBeZZBuu
 rvW7S/2p3+lLDTjRRgPOCxl8a4G1G1rt7+4kTsKexYYJILeA7HvsVnXwrN6w6uaVV6F+LEkGseW
 F2/YT60V785X5j1oscEsE4OO2CZd9LVPA0xz1xihJUyVGyuRm4jgO41Q2SUAYagxdfPlApPSM2j
 hwWx6VvI1KcEO9xG1kXQv0DnQv/Qi93tzbvOBEQ3TsqqHU1/XfbL8qhvsGDK0XQQmuPpb4z9mvr
 koc7/5eJO7DvebZOm1pY8dHCMY8QHso+BeXv9OI175rq9klpSCT9wlVKljZd9fc5o9ZQxFBEEMd
 GXn0b1WvVWoGQd3+LiFpBU8Nm1aejmoCzmuzDGEb+/c=
X-Received: by 2002:a05:7023:e4b:20b0:1c4:8bae:3c88 with SMTP id
 a92af1059eb24-1c8b5463ab3mr3928551c88.4.1797962194752; 
 Tue, 22 Dec 2026 09:56:34 -0800 (PST)
Received: from Arch ([223.223.140.186]) by smtp.googlemail.com with ESMTPSA id
 a92af1059eb24-1c15f8c8a84sm40972536c88.11.2026.12.22.09.56.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:56:34 -0800 (PST)
From: Biswapriyo Nath <nathbappai@gmail.com>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: Biswapriyo Nath <nathbappai@gmail.com>, Sumit Garg <sumit.garg@kernel.org>,
 casey.connolly@linaro.org, neil.armstrong@linaro.org, trini@konsulko.com,
 lukma@nabladev.com, marek.vasut+usb@mailbox.org,
 balaji.selvanathan@oss.qualcomm.com, Michael.Srba@seznam.cz,
 quentin.schulz@cherry.de, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Subject: Re: [PATCH v7 4/9] phy: qcom: add QMP USB3 PHY driver for Shikra
Date: Tue, 22 Dec 2026 17:56:09 +0000
Message-ID: <20261222175610.3003-1-nathbappai@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <9b705d80-cf44-4262-96e9-df2d7f2940dd@oss.qualcomm.com>
References: 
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 16:18:30 +0530 Aswin Murugan <aswin.murugan@oss.qualcomm.com> wrote:

> Hi Sumit,
> 
> On 12/16/2026 7:34 PM, Sumit Garg wrote:
> >> Shikra USB3 QMP PHY uses a single-PHY DT binding (#phy-cells = <0>),
> >> which is not supported by the existing QMP combo PHY driver.
> >>
> >> Add a dedicated USB3-only QMP PHY driver for Shikra, porting the PHY
> >> initialization sequence and configuration tables from Linux
> >> drivers/phy/qualcomm/phy-qcom-qmp-usbc.c[1]. The driver is a
> >> stripped-down version of the Linux QMP USB-C/DP combo PHY driver,
> >> retaining only the USB3 functionality and omitting the DP logic
> >> that is not required.
> >>
> >> The driver is selected through PHY_QCOM_QMP_USB3_LEGACY and enables
> >> USB3 PHY bring-up on Shikra platforms.
> >>
> >> [1]: https://github.com/torvalds/linux/blob/master/drivers/phy/qualcomm/phy-qcom-qmp-usbc.c
> >>
> >> Tested-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> >> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
> >>
> >> diff --git a/drivers/phy/qcom/Kconfig b/drivers/phy/qcom/Kconfig
> >> index 1fdadaccb12..b1748055448 100644
> >> --- a/drivers/phy/qcom/Kconfig
> >> +++ b/drivers/phy/qcom/Kconfig
> >> @@ -32,6 +32,13 @@ config PHY_QCOM_QMP_UFS
> >>   	help
> >>   	  Enable this to support the UFS QMP PHY on various Qualcomm chipsets.
> >>   
> >> +config PHY_QCOM_QMP_USBC
> > The commit message needs an update: it still says the driver is selected through
> > PHY_QCOM_QMP_USB3_LEGACY, and the Shikra DT rather uses #phy-cells = <1> (phys =
> > <&usb_qmpphy QMP_USB43DP_USB3_PHY>). Also please point to the Linux commit/tag this is ported
> > from rather than a GitHub master link.
> >
> >> +	bool "Qualcomm QMP USB-C PHY driver"
> >> +	depends on PHY && ARCH_SNAPDRAGON
> >> +	help
> >> +	  Enable this to support the USB3-only QMP PHY (v3) found on
> >> +	  Qualcomm chipsets such as QCM2290/QCS615 and derivatives.
> >> +
> >>   config PHY_QCOM_QUSB2
> >>   	bool "Qualcomm USB QUSB2 PHY driver"
> >>   	depends on PHY && ARCH_SNAPDRAGON
> >> diff --git a/drivers/phy/qcom/Makefile b/drivers/phy/qcom/Makefile
> >> index 714013dc572..2e9d3b35294 100644
> >> --- a/drivers/phy/qcom/Makefile
> >> +++ b/drivers/phy/qcom/Makefile
> >> @@ -3,6 +3,7 @@ obj-$(CONFIG_MSM8916_USB_PHY) += msm8916-usbh-phy.o
> >>   obj-$(CONFIG_PHY_QCOM_QMP_COMBO) += phy-qcom-qmp-combo.o
> >>   obj-$(CONFIG_PHY_QCOM_QMP_PCIE) += phy-qcom-qmp-pcie.o
> >>   obj-$(CONFIG_PHY_QCOM_QMP_UFS) += phy-qcom-qmp-ufs.o
> >> +obj-$(CONFIG_PHY_QCOM_QMP_USBC) += phy-qcom-qmp-usbc.o
> >>   obj-$(CONFIG_PHY_QCOM_QUSB2) += phy-qcom-qusb2.o
> >>   obj-$(CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2) += phy-qcom-snps-femto-v2.o
> >>   obj-$(CONFIG_PHY_QCOM_SNPS_EUSB2) += phy-qcom-snps-eusb2.o
> >> diff --git a/drivers/phy/qcom/phy-qcom-qmp-usbc.c b/drivers/phy/qcom/phy-qcom-qmp-usbc.c
> >> new file mode 100644
> >> index 00000000000..c1d79b96cbe
> >> --- /dev/null
> >> +++ b/drivers/phy/qcom/phy-qcom-qmp-usbc.c
> >> @@ -0,0 +1,534 @@
> >> +// SPDX-License-Identifier: GPL-2.0-only
> >> +/*
> >> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> >> + */
> >> +
> >> +#include <clk.h>
> >> +#include <dm.h>
> >> +#include <dm/device_compat.h>
> >> +#include <dm/devres.h>
> >> +#include <dm/uclass.h>
> >> +#include <generic-phy.h>
> >> +#include <reset.h>
> >> +#include <power/regulator.h>
> >> +#include <usb/tcpm.h>
> >> +#include <asm/io.h>
> >> +#include <linux/bitops.h>
> >> +#include <linux/compat.h>
> >> +#include <linux/delay.h>
> >> +#include <linux/iopoll.h>
> >> +#include <linux/err.h>
> >> +
> >> +#include "phy-qcom-qmp-common.h"
> >> +
> >> +#include "phy-qcom-qmp.h"
> >> +#include "phy-qcom-qmp-pcs-misc-v3.h"
> >> +
> >> +/* QPHY_V3_PCS_MISC_TYPEC_CTRL-equivalent bit, USB3-only PHY */
> >> +#define SW_PORTSELECT_MUX			BIT(1)
> >> +#define SW_PORTSELECT_VAL			BIT(0)
> >> +
> >> +#define PHY_INIT_COMPLETE_TIMEOUT		10000
> >> +
> >> +#define RESET_SETTLE_DELAY_US			10
> >> +
> >> +struct qmp_usbc_offsets {
> >> +	u16 serdes;
> >> +	u16 tx;
> >> +	u16 rx;
> >> +	u16 tx2;
> >> +	u16 rx2;
> >> +	u16 pcs;
> >> +	u16 pcs_misc;
> >> +};
> >> +
> >> +static const struct qmp_usbc_offsets qmp_usbc_offsets_v3_qcm2290 = {
> >> +	.serdes		= 0x000,
> >> +	.tx		= 0x200,
> >> +	.rx		= 0x400,
> >> +	.tx2		= 0x600,
> >> +	.rx2		= 0x800,
> >> +	.pcs_misc	= 0xa00,
> >> +	.pcs		= 0xc00,
> >> +};
> >> +
> >> +static const struct qmp_phy_init_tbl qcm2290_usb3_serdes_tbl[] = {
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SYSCLK_EN_SEL, 0x14),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_BIAS_EN_CLKBUFLR_EN, 0x08),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_CLK_SELECT, 0x30),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SYS_CLK_CTRL, 0x06),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_RESETSM_CNTRL, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_RESETSM_CNTRL2, 0x08),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_BG_TRIM, 0x0f),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SVS_MODE_CLK_SEL, 0x01),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_HSCLK_SEL, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_DEC_START_MODE0, 0x82),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START1_MODE0, 0x55),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START2_MODE0, 0x55),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START3_MODE0, 0x03),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_CP_CTRL_MODE0, 0x0b),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_RCTRL_MODE0, 0x16),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_CCTRL_MODE0, 0x28),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_GAIN0_MODE0, 0x80),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_GAIN1_MODE0, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_CORECLK_DIV, 0x0a),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP1_MODE0, 0x15),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP2_MODE0, 0x34),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP3_MODE0, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP_EN, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_CORE_CLK_EN, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP_CFG, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_VCO_TUNE_MAP, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_BG_TIMER, 0x0a),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_EN_CENTER, 0x01),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_PER1, 0x31),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_PER2, 0x01),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_ADJ_PER1, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_ADJ_PER2, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_STEP_SIZE1, 0xde),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_STEP_SIZE2, 0x07),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_IVCO, 0x0f),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_CMN_CONFIG, 0x06),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_INITVAL, 0x80),
> >> +	QMP_PHY_INIT_CFG(QSERDES_COM_BIAS_EN_CTRL_BY_PSM, 0x01),
> >> +};
> >> +
> >> +static const struct qmp_phy_init_tbl qcm2290_usb3_tx_tbl[] = {
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_HIGHZ_DRVR_EN, 0x10),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RCV_DETECT_LVL_2, 0x12),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_LANE_MODE_1, 0xc6),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RES_CODE_LANE_OFFSET_TX, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RES_CODE_LANE_OFFSET_RX, 0x00),
> >> +};
> >> +
> >> +static const struct qmp_phy_init_tbl qcm2290_usb3_rx_tbl[] = {
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_FO_GAIN, 0x0b),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_PI_CONTROLS, 0x80),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_COUNT_LOW, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_COUNT_HIGH, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FO_GAIN, 0x0a),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_SO_GAIN, 0x06),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_SO_SATURATION_AND_ENABLE, 0x75),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL2, 0x02),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL3, 0x4e),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL4, 0x18),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQ_OFFSET_ADAPTOR_CNTRL1, 0x77),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_OFFSET_ADAPTOR_CNTRL2, 0x80),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_VGA_CAL_CNTRL2, 0x0a),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_CNTRL, 0x03),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_DEGLITCH_CNTRL, 0x16),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_ENABLES, 0x00),
> >> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_MODE_00, 0x00),
> >> +};
> >> +
> >> +static const struct qmp_phy_init_tbl qcm2290_usb3_pcs_tbl[] = {
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXMGN_V0, 0x9f),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXDEEMPH_M6DB_V0, 0x17),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXDEEMPH_M3P5DB_V0, 0x0f),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNTRL2, 0x83),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNTRL1, 0x02),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNT_VAL_L, 0x09),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNT_VAL_H_TOL, 0xa2),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_MAN_CODE, 0x85),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG1, 0xd1),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG2, 0x1f),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG3, 0x47),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RXEQTRAINING_WAIT_TIME, 0x75),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RXEQTRAINING_RUN_TIME, 0x13),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LFPS_TX_ECSTART_EQTLOCK, 0x86),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_PWRUP_RESET_DLY_TIME_AUXCLK, 0x04),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TSYNC_RSYNC_TIME, 0x44),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_P1U2_L, 0xe7),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_P1U2_H, 0x03),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_U3_L, 0x40),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_U3_H, 0x00),
> >> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RX_SIGDET_LVL, 0x88),
> >> +};
> >> +
> >> +/* Per-compatible config; add a new instance here to support another SoC */
> >> +struct qmp_phy_cfg {
> >> +	const struct qmp_usbc_offsets *offsets;
> >> +
> >> +	const struct qmp_phy_init_tbl *serdes_tbl;
> >> +	int serdes_tbl_num;
> >> +	const struct qmp_phy_init_tbl *tx_tbl;
> >> +	int tx_tbl_num;
> >> +	const struct qmp_phy_init_tbl *rx_tbl;
> >> +	int rx_tbl_num;
> >> +	const struct qmp_phy_init_tbl *pcs_tbl;
> >> +	int pcs_tbl_num;
> >> +
> >> +	/* clock names fetched by clk_get_by_name(); "pipe" is fetched separately */
> >> +	const char * const *clk_list;
> >> +	int num_clks;
> >> +
> >> +	const char * const *vreg_list;
> >> +	int num_vregs;
> >> +};
> >> +
> >> +static const char * const shikra_usb3_clk_l[] = {
> >> +	"cfg_ahb", "ref", "aux",
> >> +};
> >> +
> >> +static const struct qmp_phy_cfg shikra_usb3phy_cfg = {
> >> +	.offsets	= &qmp_usbc_offsets_v3_qcm2290,
> >> +	.serdes_tbl	= qcm2290_usb3_serdes_tbl,
> >> +	.serdes_tbl_num	= ARRAY_SIZE(qcm2290_usb3_serdes_tbl),
> >> +	.tx_tbl		= qcm2290_usb3_tx_tbl,
> >> +	.tx_tbl_num	= ARRAY_SIZE(qcm2290_usb3_tx_tbl),
> >> +	.rx_tbl		= qcm2290_usb3_rx_tbl,
> >> +	.rx_tbl_num	= ARRAY_SIZE(qcm2290_usb3_rx_tbl),
> >> +	.pcs_tbl	= qcm2290_usb3_pcs_tbl,
> >> +	.pcs_tbl_num	= ARRAY_SIZE(qcm2290_usb3_pcs_tbl),
> >> +	.clk_list	= shikra_usb3_clk_l,
> >> +	.num_clks	= ARRAY_SIZE(shikra_usb3_clk_l),
> >> +	.vreg_list	= NULL,
> > Linux enables vdda-phy and vdda-pll supplies for Shikra (qmp_phy_qcs615_vreg_l) and
> > shikra-iqs-evk.dts wires them up. Why aren't they enabled here? Relying on the previous
> > boot stage to leave them on isn't robust.
> 
> Since the RPM regulator framework is not yet supported in U-Boot, 
> enabling .vreg_list would currently cause probe failures. I've kept it 
> NULL for now, and we can enable regulator support once the RPM framework 
> is implemented. Rest of the comments will be addressed in v8.
> 
> Thanks,
> Aswin
> 

I have written RPM regulator driver in this patch series[1] and tested
it with QCM2290 SoC. I'd appreciate if that driver can be tested with
this patch series also.

[1]: https://lore.kernel.org/u-boot/20261218-qcom-rpm-regulator-v2-0-8739be39660f@gmail.com/T/#t

Thanks,
Biswa

> >> +	.num_vregs	= 0,
> >> +};
> >> +
> >> +static const char * const talos_usb3_clk_l[] = {
> >> +	"aux", "ref", "cfg_ahb",
> >> +};
> >> +
> >> +static const char * const talos_usb3_vreg_l[] = {
> >> +	"vdda-phy-supply", "vdda-pll-supply",
> >> +};
> >> +
> >> +static const struct qmp_phy_cfg talos_usb3phy_cfg = {
> > This isn't used anywhere and causes a -Wunused-const-variable build warning with
> > qcom_defconfig. Drop it, and add it along with the QCS615 compatible once it's actually needed.
> >
> > -Sumit
> >
> 
