Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAA4606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uuLmYTGI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gJnblF+7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5149B60ADD;
	Tue,  8 Dec 2026 15:35:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9mxsz8KSSvW6; Tue,  8 Dec 2026 15:34:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CAE3860AD6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744099;
	b=kshZWELMwFcRlJSQOh5R2lv74MIkIhT97JkJG/cHc2vyL1+AqN+Xb2yCOAmArAv6dECb
	 ajxdMUFo0qy7RFBZ8YbuzoyNr0Xa8mxHBioRhVFbp6uC6vaZvQYZRKkBZ/wKKk6esEUV6
	 78vAdZdD6tsPzzBPCEKp1uUBXsRAzjmaeJn+4PvEA4gu3HlZeM5lIPdMkKybL4dzA8ft0
	 LMQDQtpOiYkfyujoWdKzGSorwZCxXWLXETZ0nqx0g7OcxrtusBGm3fVMXIAjogdDb/mgZ
	 ZVyVdTtV7kRz3ZBcmNBJOCpHvja7/9+DC3cY2LlU9wT2r8bpT8HZ9mMZweNe5zguMqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GBLMeyioTAXsFuJtyLbh8bVK9ogmepujMmqtDsuFxmA=;
	b=WPfQfZWEKMWiKtNabE2TQ7JQbFTg61W2WD+AYmtP1d8I7uvsojN65SlZTOlQBH0cDSTs
	 0U6Rs0ZmhzkbDyeE/ROvQDZacqNjGyZxW87z2s0nROMyS0e8fgt7aXMpQc0RsRdZ5tO/Q
	 88VJXQvjwwmI4YYGmc/nSZVBc9iyg4MK/GHffhXTI8q3mPlKJYbVh2aQcd2ntRMV2Mnnx
	 kIrVG+idSLRQk7hvEkB3oPH1MeR6Xu45kUHfSq/B+h4WyOKdf9mxLE3aSaaLbWrgkFJR9
	 AfqIASQkqMzrZR9Vx7eLOWvtqyy59GaxNinCn1v2IUg/0qSufmEQ7WCU5GPZhYZgLMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gJnblF+7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796744099;
	bh=GBLMeyioTAXsFuJtyLbh8bVK9ogmepujMmqtDsuFxmA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uuLmYTGICAmuJmUW8ufSHM9KQKmnettFru3bXoT84mHNGmYyupS8ZKbc8NgEJjS5e
	 5BX/ziIMuh5cFaaw/aitakHPmGqw2VE9vMvqrgkgvzQ47d2fiza3PdRsQ+sh6khPv6
	 68mNo5l2VfJwa/ucXv75auXq2BI4IKcDV+6Bi+so03ci02Ob0+Gr+VbVplrrZeJxP8
	 hSjSy9BzCpj7nUOsJzIva7Oe4PvV8OsKyKWIj9/4f3/2eVwt9cJ7qghAQ7w935MLca
	 EusVsR+bmxUSGpn/wEa4C+jDNjkUPt9KWam5h3n8zNi6+a8CanAQvh9lhPJY577BJx
	 Urw5tMX/OBI4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CAE3860AD6;
	Tue,  8 Dec 2026 15:34:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DC45325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F2BE3606D9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QGLvlnrAvUDG for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:34:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4E11A606E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=gJnblF+7
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4E11A606E8
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:49 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so8910315e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796744088; x=1797348888;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GBLMeyioTAXsFuJtyLbh8bVK9ogmepujMmqtDsuFxmA=;
 b=gJnblF+72GoV/ps1gNPpoLMvNSEZg+Is207UDpaIvM6+l4koTLTnGUxFdFqfvGW1ja
 Xs7n+lcjY97qQ7yl1MMrIHX99AGcYLuHbrkU9JeZhlEccS+wXTwdhLBE7hFg/LWb+O0S
 UTBFp4EZClv+p6pr4vr5iFIxgKXpvtEKUmtSCOL26914CnIgH28rkRpF8TKFXWSmlTyh
 GohmYRdVsIcypValczm1SDGJdctLBNHRoEe7aaJ9zJWcI2+3uIJ+Xdx2QKIZuEIV7Yhx
 F+hxf3pRe1keSbbx0TWtbr53Qrg10KyFTzrj9WmjtSgymmg9FyyPH+TrIU393fJyUMZJ
 M4Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744088; x=1797348888;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GBLMeyioTAXsFuJtyLbh8bVK9ogmepujMmqtDsuFxmA=;
 b=sBRiNCxTSNOFEaP2xtYiV5YXJNtE9CqCLeD3L8NhZJyxUdPIEfVf0wUJpxoIffXffW
 Dh0P7fjVsoYyKYuFtRCZp3apxYIqa/c7666/LodwgvZyg2VLL4ZfxBB+6f0A0mBOXCEW
 fGWOElH47fnX/NWcRd8k6cMujR7FN4qkabWBzxf1NMGEIauxq/JMA3l81gwxzZF/2mzv
 cdE0hux9e/Xwe4OvnLJtWLE4+SvfIy6j//Dksv6EfU2cEZkvXH9e7IflcpAO5H0iXPdl
 UfjrVL9lUVY5KxDAd3G72sHcoD5h8ttFOOM+QmZwl6jyPImSdJu88TwIdhQ8rUhHUkds
 Irsw==
X-Gm-Message-State: APuU4Z90aud53MHfUStQpAO9jhvAVf0iaJBrg6wC7N+4pC0hcs8jgp7w
 zW8zYC9/kVuRjs2VxUau+5krW5biAiMnaDtr5IFU5/0JvULltDbwtVhHIMEKg9fgEiw=
X-Gm-Gg: AZFdTZfbkwQzj/E0kdybmG0GSCI5TiCIU/WLBuArMo5JAuJmh8bruTEza4beAJVi2Qk
 OY4b79J3QFqKaylfbpPgmJqqNaDye+fyFChKMzVsdljCYxFhrXe+oxEjwbapbxSKs3R6qoM8Kdf
 aPdOx7ge8zDoVcrQD2u1S8Lx2fORdrt4g3Vgts6rtkayTxz2YDk92H2syszG3jDS2wbHIWsueG0
 IaE3eli+zIAadV+QehcootGmQgQD4t/LTnSfb/DsK+Kip1RhU5IvVzBwj8hV2d/Znen7j3ooIwx
 +Ze+kMrt+U8xkxdfOiMcISMA0j3i8T+z656Bxl7uXisGoKlbAyw6OBsHKGTSBD5Gt67z2CL1jia
 ccFVzJ1K41LUaLevfByJ5/nqphCmtRAVq01eOsBhesHslrbWJoAN9QWabdgHWYbDtvx/dMnVVn0
 5Q6UBovvc72AqrrWtdQOIHvSrqe1sZ+X/GVjjS8+bOnimpakehNC4uHmbC0s9jwJLet21VDI5Rn
 Q/nBRrjcdepiSFJsbmlfDwub4X5U2dKh8os0npWZCSfHtA0jLY9G/MCTRbGLDi/UyoveHI/8KEI
 8c3Thhe8DrTDz+tGRssdh+JnUoGeEONc8s75gKzXkwhQ6t+eVLB7
X-Received: by 2002:a05:600c:8719:b0:4a1:88de:9e8b with SMTP id
 5b1f17b1804b1-4bbeb877160mr295322285e9.5.1796744088033; 
 Tue, 08 Dec 2026 07:34:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5ba8bsm102110425e9.14.2026.12.08.07.34.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:34:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/6] ufs: add SpacemiT K3 UFS host controller driver
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-4-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-4-d806b6d2db00@baylibre.com>
Date: Tue, 08 Dec 2026 16:34:39 +0100
Message-Id: <179674407998.208986.12188141659512543652.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744083; l=6752;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=h4Oc9pxC7bqSZSuwFTfiA3FeLIp00zQwZzbQqghOZgM=;
 b=elw0B6lonaOzcLZgbKa6bbZ/XG7R2uShumXtbMGX/21cNvCsfbzHzj/BquMRHlLN/IRYZ4usI
 XF5U1r+ic4DCQV7ITN9C5MLvWfGwtSED8ue5LCTFxZKcW6KRztFHLBi
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

Hi,

> Add support for the UFS host controller found on the SpacemiT K3
> SoC. The controller needs vendor specific M-PHY bring-up, UniPro
> attribute tuning before link startup and analog tuning around the
> power mode change. The M-PHY supports up to HS-G3 on two lanes.
> 
> Ported from the Linux driver posted by Yixun Lan [1], keeping its naming
> and structure to ease comparison; the hibernate, event and PM hooks are
> left out as U-Boot does not use them.
> 
> [1]: https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org
> 
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
>  drivers/ufs/Kconfig        |  11 ++
>  drivers/ufs/Makefile       |   1 +
>  drivers/ufs/ufs-spacemit.c | 438 +++++++++++++++++++++++++++++++++++++++++++++
>  drivers/ufs/ufs-spacemit.h |  64 +++++++
>  4 files changed, 514 insertions(+)
>
> diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
> index f174ca0841d1..910b9ec61107 100644
> --- a/drivers/ufs/Kconfig
> +++ b/drivers/ufs/Kconfig
> @@ -86,6 +86,17 @@ config UFS_ROCKCHIP
>  	  Select this if you have UFS controller on Rockchip chipset.
>  	  If unsure, say N.
>  
> +config UFS_SPACEMIT
> +	bool "SpacemiT K3 UFS Host Controller Driver"
> +	depends on UFS && TARGET_SPACEMIT_K3
> +	depends on CLK && DM_RESET
> +	help
> +	  This selects the SpacemiT specific additions to the UFSHCD platform
> +	  driver. The UFS host on the SpacemiT K3 SoC needs vendor specific
> +	  M-PHY and UniPro configuration before the link can be brought up.
> +
> +	  Select this if you have a UFS controller on a SpacemiT K3 SoC.
> +
>  config UFS_TI_J721E
>  	bool "Glue Layer driver for UFS on TI J721E devices"
>  	help
> diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
> index d60440ca119f..f747184c9e98 100644
> --- a/drivers/ufs/Makefile
> +++ b/drivers/ufs/Makefile
> @@ -12,5 +12,6 @@ obj-$(CONFIG_UFS_QCOM) += ufs-qcom.o
>  obj-$(CONFIG_UFS_RENESAS) += ufs-renesas.o
>  obj-$(CONFIG_UFS_RENESAS_GEN5) += ufs-renesas-rcar-gen5.o
>  obj-$(CONFIG_UFS_ROCKCHIP) += ufs-rockchip.o
> +obj-$(CONFIG_UFS_SPACEMIT) += ufs-spacemit.o
>  obj-$(CONFIG_UFS_TI_J721E) += ti-j721e-ufs.o
>  obj-$(CONFIG_SUPPORT_UFS_RPMB) += ufs-rpmb.o
> diff --git a/drivers/ufs/ufs-spacemit.c b/drivers/ufs/ufs-spacemit.c
> new file mode 100644
> index 000000000000..95ab1dfc1d07
> --- /dev/null
> +++ b/drivers/ufs/ufs-spacemit.c
> @@ -0,0 +1,438 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
> + *
> + * Ported from the Linux driver (drivers/ufs/host/ufs-spacemit.c). The
> + * hibernate, event and PM hooks are left out as U-Boot does not use them.
> + */
> +
> +#include <asm/io.h>
> +#include <dm.h>
> +#include <dm/device_compat.h>
> +#include <linux/delay.h>
> +#include <linux/err.h>
> +#include <linux/iopoll.h>
> +
> +#include "ufs-spacemit.h"
> +#include "ufs.h"
> +
> +static int ufs_spacemit_dme_set(struct ufs_hba *hba,
> +				const struct ufshcd_dme_attr_val *v, int n)
> +{
> +	int ret = 0;
> +	int attr_node = 0;
> +
> +	for (attr_node = 0; attr_node < n; attr_node++) {
> +		ret = ufshcd_dme_set(hba, v[attr_node].attr_sel,
> +				     v[attr_node].mib_val);
> +
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static u32 ufs_spacemit_get_sys1clk_1us(struct ufs_hba *hba)
> +{
> +	struct ufs_spacemit_host *host = dev_get_priv(hba->dev);
> +	unsigned long rate_hz;
> +
> +	rate_hz = clk_get_rate(host->axi_clk);
> +	if (IS_ERR_VALUE(rate_hz) || !rate_hz)
> +		return 0;
> +
> +	return DIV_ROUND_CLOSEST(rate_hz, 1000000);
> +}
> +
> +static int ufs_spacemit_wait_mphy_pll_lock(struct ufs_hba *hba)
> +{
> +	u32 val;
> +	int err;
> +
> +	err = read_poll_timeout(ufshcd_readl, val, val & MPHY_PLL_LOCK_BIT,
> +				10, MPHY_PLL_LOCK_TIMEOUT_US, hba,
> +				UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +
> +	if (err)
> +		dev_err(hba->dev, "M-PHY PLL lock timeout\n");
> +
> +	return err;
> +}
> +
> +static int ufs_spacemit_mphy_init(struct ufs_hba *hba)
> +{
> +	int ret;
> +
> +	/* reset all mphy logical */
> +	ufshcd_writel(hba, 0x003, UFS_PHY_MNG_BASE + UFS_MPHY_RST_CTRL);
> +
> +	/* power up all */
> +	ufshcd_writel(hba, MPHY_PU_ALL, UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +
> +	/* asserted ana_rx_hb8_reset */
> +	ufshcd_writel(hba, MPHY_PU_WITH_HB8_RESET,
> +		      UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +	udelay(500);
> +
> +	/* deasserted ana_rx_hb8_reset */
> +	ufshcd_writel(hba, MPHY_PU_ALL, UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
> +
> +	/* Enable reference clock & deassert ufs device reset */
> +	ufshcd_writel(hba, MPHY_DEVICE_REFCLK_OE | MPHY_DEVICE_HW_RESET,
> +		      UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
> +
> +	udelay(1000);
> +
> +	ret = ufs_spacemit_wait_mphy_pll_lock(hba);
> +	if (ret < 0)
> +		return ret;
> +
> +	dev_dbg(hba->dev, "M-PHY PLL locked successfully\n");
> +
> +	ufshcd_writel(hba, 0x1, UFS_PHY_MNG_BASE + UFS_MPHY_BKDR_CTRL);
> +
> +	ufshcd_writel(hba, 0x40, UFS_ATOP_BASE + (0xC2 << 2));
> +
> +	ufshcd_writel(hba, 0x0, UFS_PHY_MNG_BASE + UFS_MPHY_BKDR_CTRL);
> +
> +	udelay(2000);
> +
> +	dev_dbg(hba->dev, "M-PHY init completed\n");
> +
> +	return 0;
> +}
> +
> +static int ufs_spacemit_uniprov1p6_init(struct ufs_hba *hba)
> +{
> +	static const struct ufshcd_dme_attr_val setup_attrs[] = {
> +		{ UIC_ARG_MIB(PA_TXHSG1SYNCLENGTH), 0x4f },
> +		{ UIC_ARG_MIB(0x1553), 0xf }, /* PA_TXHSG1PREPARELENGTH */
> +		{ UIC_ARG_MIB(PA_TXHSG2SYNCLENGTH), 0x4f },
> +		{ UIC_ARG_MIB(0x1555), 0xf }, /* PA_TXHSG2PREPARELENGTH */
> +		{ UIC_ARG_MIB(PA_TXHSG3SYNCLENGTH), 0x4f },
> +		{ UIC_ARG_MIB(0x1557), 0xf }, /* PA_TXHSG3PREPARELENGTH */
> +		{ UIC_ARG_MIB(0x155A), 0x0 }, /* PA_TXMK2EXTENSION */
> +		{ UIC_ARG_MIB(0x155B), 0x1}, /* PA_PEERSCRAMBLING */
> +		{ UIC_ARG_MIB(0x155C), 0x1 }, /* PA_TXSKIP */
> +		{ UIC_ARG_MIB(0x155D), 250 }, /* PA_TXSKIPPERIOD */
> +		{ UIC_ARG_MIB(PA_LOCAL_TX_LCC_ENABLE), 0x0 },
> +		{ UIC_ARG_MIB(0x155F), 0x0 }, /* PA_PEER_TX_LCC_ENABLE */
> +		{ UIC_ARG_MIB(0x1585), 0x1 }, /* PA_SCRAMBLING */
> +		{ UIC_ARG_MIB(PA_GRANULARITY), 0x1 },
> +		{ UIC_ARG_MIB(0x15AB), 0x0 }, /* PA_MK2EXTENSIONGUARDBAND */
> +		{ UIC_ARG_MIB(PA_STALLNOCONFIGTIME), 15 },
> +		{ UIC_ARG_MIB(0x15A8), 0x64 }, /* PA_TACTIVATE */

PA_TACTIVATE, PA_TXTRAILINGCLOCKS, PA_SCRAMBLING,TX_HIBERN8TIME_CAPABILITY and 
RX_HIBERN8TIME_CAPABILITY already exist in unipro.h, and selectors 4/5 on 
0x008D are UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0/1). Could you use them, like
patch 3 does for the sync lengths?

-- 
Guillaume La Roque <glaroque@baylibre.com>
