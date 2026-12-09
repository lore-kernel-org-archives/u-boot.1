Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67762606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TX6WgS9V;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dttkkRzG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 42D3E60A3F;
	Wed,  9 Dec 2026 09:03:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NXYQWHsaII49; Wed,  9 Dec 2026 09:03:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 98E65608F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796806999;
	b=YihUcZcGBcgXvyp267qQxWHilo6pFMMmPjFvCPhk50s+jdd65neEfmnieOR8GDde8jgU
	 yV6fASajZFwIn/CPCvXffHVNyDqpMCRdBfqiPRg8c4BBSflI6qAW6JPpg6UgzKQxLKQNb
	 UdjybGvJqc3uTSHa1Vhzs/3a9O+hR6A40RANq2iqrZEdpNSysZRPc9V7Fq0+iBVzfaBFJ
	 zXshbBPbqF0/fgQr3tLsUdKFtFlywKwWbaNTRqkk1/sNPcWaqBvVGPrIdDPVXGCZxScV1
	 xks7u/MYulEiNpqRA9RNWIbdmvHMUsdUZqxNNbbD5nPEgIUndFBu+Q8FQ3vGDooZ26Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=H1vxLB/e5y11oWCzLn74FfXP77bcV2pavBBEjC3INwI=;
	b=eVoDQyO4rHxwzKSNeQqPgNBQL9RRhgOr8FDVK/NP1BkIjhZnv9F6aKjHkR5t3ky9+A4z
	 6LGD4YgltBB7Bts2aLvMu7lMRKR5QyGcb12yzzWrObdjs30W25LFfmtpI+P3n8ektlzUu
	 gP/6UaD8TiV/3ePaFzSx5excu6W6t4xhq+R9AXAgZfjdE0GKPYMuIROy58ta3IRU4Y4b/
	 uGGDWpXsV/AMOGzFLoZiVFD1jvQa9p73wnO9368qDmxAi+j1ZOeF+rxpQ4STIM5MG02WJ
	 aH5gTLJjnbjwXtT/BoFJOfVmzD27ByYtmvSuy/aEp445he53+BxP30fSpcV3za7xEWw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796806999;
	bh=H1vxLB/e5y11oWCzLn74FfXP77bcV2pavBBEjC3INwI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TX6WgS9VnDYU0j4Pmw1W24NyoXdBldtrBwROHC00LcmJahsHUsLpOKH+KC0jueS2u
	 KVNid6j6VzarFSgHLPQQBc5N+Ad/cm/xwa2Cq6JGw3TbSpq8cG5UdBAJkQ7ZC/DAHG
	 I8zCSDvWuq/6o8W29JrhXVIk7/ZCoyGTqftgb/7pdYJo139X2LgxsC2CflOCX5Cn8W
	 YlGz7WAMxHKY1y3jTS3fWBmUR1tDO+EPU/Ufo7VZr+7EjIPt0DN6su22J3ED9OIBUz
	 sZ9Q/hkNmOSuEC9viPn8lPRIyQu4c4f2uN6niGtkX010MzgpZpLmOTIO2sTK7oSEKw
	 ZXDU4faXxzaqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98E65608F5;
	Wed,  9 Dec 2026 09:03:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BCF11C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0E74540426
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NXjRqZ-rtbzr for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:03:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D393F40437
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=dttkkRzG
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D393F40437
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:09 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso15665175e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796806987; x=1797411787;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H1vxLB/e5y11oWCzLn74FfXP77bcV2pavBBEjC3INwI=;
 b=dttkkRzGxb8SA6DeHp8oItxhWEvDYUuJ0bwvy/7k1DYQMssq0tDn7UcjiZnMz6o21d
 4OU9i5lIM9GjeiQPTGI6/tWuxF+8KACEH5mJmobFnECM+lFJhGT1A+g1LldivXIjLAv6
 Ain/zNZf6PqUWE6whCLGLoxvwRiSc+WHVhP4fz8luDi6we3rskLZZZTKTmrbPto/PLmw
 WbU/RmSSApcdlCv26rOaJdagXJ+c7IQe4qZ4coo/sq09+KAk6rRB7HBn36B/pCSMrYOn
 DOx3x9O0XZXVAdQvwI5ikt/IJaDJoAVj3/2J25D0aJrwNChQPgHQS/0wplnVILdtsfmc
 iFFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806987; x=1797411787;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H1vxLB/e5y11oWCzLn74FfXP77bcV2pavBBEjC3INwI=;
 b=OGeU/NBAI8Flb3MMaTBC0tGjk5w9lGr0NLXY4YYGgZ8EBjtUYg9y9GOset+ETcK08k
 xGsCoNSCgnv89uxZK7OF1zHnE493N5aAAN/beQg1qErRHOFFuDHOikAqlTsfd4UjsSTF
 2a/WaoUDjHPoTGt6hnlaXZZFIHAg4o7FBKDVIzge/CtHXv7qbtrYQdrosTMJjUL8hguC
 wVTxHO2yzsqcvYmD4mLixJ1B+pQLFzVn19CbdC7MyrzgHAOn1pOzLkWm6XRac7FzViPw
 MIutDM/mCsAWmtg/7m9PZPCYyA80dww0Nh5+rd8zracgfAnb2l95OUT+gI3ziuSXTk6/
 r9Lg==
X-Gm-Message-State: APuU4Z/cbLAjaTy2eFOpLRPrSERpH4BninERKqIqCbR+FVQLw7fL7NxR
 eJS7Q+AujijsaD1fCxfADGVag8iIUAkh1gRzUYakUue+B6U1ck8E/UL0YDc+Vbr4C/w=
X-Gm-Gg: AZFdTZce/EKrFzoJcfbkPFZzM++6/4Kh/qYQG1ysU9/i3TZjZVEMHJ6DlpXJewP9n3F
 XGzGVq/Qqldn4baPdUtCDqUpYh0DVpqi/KWABrSY6HFtqT4A+LrKuVjikOuUqQwG15TxVN8zGk3
 X8nFH9846riIGPW0Gw1SCzmDzpDP9WqX4Bhj2KzogwMjBid43Cim39sFdDf1evJ2THimKhnyhMG
 7zYPC53lxQQpE242MHivbkOzdSvCT+k5D1ueQ0pC3f4cAGwNz7DY+1sqmqe8iaSL3Mh2DLkeXfE
 TRD6BKrrlKdlvwTkQhpOKGYFQRUcR7IfG80vkZUmkOeLDz+O+NzJCS5clkajpY9Ptp70nRB/5Xt
 TKhFHUeuiDW8C33+bVytiUpKvWHemfEn3ZRvsg9QCSaVLJGxwDk2nXHeHICIec/jMG2Kr8HU/hf
 DfOGitQaNr7fxwHw1rDw+kHfkM9Gyehsl5Vr+rt2epaMGbpURHp13KVxZFJMjxT/pDoFn2OCgog
 ZT+BQlL9+DNlKIxulDO8Xl5is9GXrCPYpEQa75fTBJ1onGGUqg9mgI9gMNOZni/YEkfDlO7ZUoO
 IdqPudY1QyCoT75pEBuKJLHSVurnFIf8uo+7BaUZwX3n7A49gKin0P4FaAazfIVXRbUuG0+UvwL
 cShWpKlPol+F8Y0l22aKBdl/ALc8qNFdVVu/nSbSK/C0SKqZ2BL/J5I1VaJVvZOgXOWyJl2MvUm
 wzLtD/3NDZHA==
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5e8c:13bc with SMTP id
 5b1f17b1804b1-4bc0ed1c8f2mr38420095e9.7.1796806987252; 
 Wed, 09 Dec 2026 01:03:07 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net.
 [2a02:8434:7c41:c701:f269:609e:a542:3b36])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d90bb9sm16011565e9.5.2026.12.09.01.03.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:03:06 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 09 Dec 2026 10:03:34 +0100
Subject: [PATCH v2 4/6] ufs: add SpacemiT K3 UFS host controller driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-k3-pico-itx-add-ufs-support-v2-4-e56f07aec547@baylibre.com>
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
 Guillaume La Roque <glaroque@baylibre.com>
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

Add support for the UFS host controller found on the SpacemiT K3
SoC. The controller needs vendor specific M-PHY bring-up, UniPro
attribute tuning before link startup and analog tuning around the
power mode change. The M-PHY supports up to HS-G3 on two lanes.

Ported from the Linux driver posted by Yixun Lan [1], keeping its naming
and structure to ease comparison; the hibernate, event and PM hooks are
left out as U-Boot does not use them.

Link: https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be330@kernel.org [1]
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 drivers/ufs/Kconfig        |  11 ++
 drivers/ufs/Makefile       |   1 +
 drivers/ufs/ufs-spacemit.c | 443 +++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs-spacemit.h |  64 +++++++
 4 files changed, 519 insertions(+)

diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index f174ca0841d..910b9ec6110 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -86,6 +86,17 @@ config UFS_ROCKCHIP
 	  Select this if you have UFS controller on Rockchip chipset.
 	  If unsure, say N.
 
+config UFS_SPACEMIT
+	bool "SpacemiT K3 UFS Host Controller Driver"
+	depends on UFS && TARGET_SPACEMIT_K3
+	depends on CLK && DM_RESET
+	help
+	  This selects the SpacemiT specific additions to the UFSHCD platform
+	  driver. The UFS host on the SpacemiT K3 SoC needs vendor specific
+	  M-PHY and UniPro configuration before the link can be brought up.
+
+	  Select this if you have a UFS controller on a SpacemiT K3 SoC.
+
 config UFS_TI_J721E
 	bool "Glue Layer driver for UFS on TI J721E devices"
 	help
diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
index d60440ca119..f747184c9e9 100644
--- a/drivers/ufs/Makefile
+++ b/drivers/ufs/Makefile
@@ -12,5 +12,6 @@ obj-$(CONFIG_UFS_QCOM) += ufs-qcom.o
 obj-$(CONFIG_UFS_RENESAS) += ufs-renesas.o
 obj-$(CONFIG_UFS_RENESAS_GEN5) += ufs-renesas-rcar-gen5.o
 obj-$(CONFIG_UFS_ROCKCHIP) += ufs-rockchip.o
+obj-$(CONFIG_UFS_SPACEMIT) += ufs-spacemit.o
 obj-$(CONFIG_UFS_TI_J721E) += ti-j721e-ufs.o
 obj-$(CONFIG_SUPPORT_UFS_RPMB) += ufs-rpmb.o
diff --git a/drivers/ufs/ufs-spacemit.c b/drivers/ufs/ufs-spacemit.c
new file mode 100644
index 00000000000..e596a093783
--- /dev/null
+++ b/drivers/ufs/ufs-spacemit.c
@@ -0,0 +1,443 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
+ *
+ * Ported from the Linux driver (drivers/ufs/host/ufs-spacemit.c). The
+ * hibernate, event and PM hooks are left out as U-Boot does not use them.
+ */
+
+#include <asm/io.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+
+#include "ufs-spacemit.h"
+#include "ufs.h"
+
+static int ufs_spacemit_dme_set(struct ufs_hba *hba,
+				const struct ufshcd_dme_attr_val *v, int n)
+{
+	int ret = 0;
+	int attr_node = 0;
+
+	for (attr_node = 0; attr_node < n; attr_node++) {
+		ret = ufshcd_dme_set(hba, v[attr_node].attr_sel,
+				     v[attr_node].mib_val);
+
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static u32 ufs_spacemit_get_sys1clk_1us(struct ufs_hba *hba)
+{
+	struct ufs_spacemit_host *host = dev_get_priv(hba->dev);
+	unsigned long rate_hz;
+
+	rate_hz = clk_get_rate(host->axi_clk);
+	if (IS_ERR_VALUE(rate_hz) || !rate_hz)
+		return 0;
+
+	return DIV_ROUND_CLOSEST(rate_hz, 1000000);
+}
+
+static int ufs_spacemit_wait_mphy_pll_lock(struct ufs_hba *hba)
+{
+	u32 val;
+	int err;
+
+	err = read_poll_timeout(ufshcd_readl, val, val & MPHY_PLL_LOCK_BIT,
+				10, MPHY_PLL_LOCK_TIMEOUT_US, hba,
+				UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
+
+	if (err)
+		dev_err(hba->dev, "M-PHY PLL lock timeout\n");
+
+	return err;
+}
+
+static int ufs_spacemit_mphy_init(struct ufs_hba *hba)
+{
+	int ret;
+
+	/* reset all mphy logical */
+	ufshcd_writel(hba, 0x003, UFS_PHY_MNG_BASE + UFS_MPHY_RST_CTRL);
+
+	/* power up all */
+	ufshcd_writel(hba, MPHY_PU_ALL, UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
+
+	/* asserted ana_rx_hb8_reset */
+	ufshcd_writel(hba, MPHY_PU_WITH_HB8_RESET,
+		      UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
+	udelay(500);
+
+	/* deasserted ana_rx_hb8_reset */
+	ufshcd_writel(hba, MPHY_PU_ALL, UFS_PHY_MNG_BASE + UFS_MPHY_PU_CTRL);
+
+	/* Enable reference clock & deassert ufs device reset */
+	ufshcd_writel(hba, MPHY_DEVICE_REFCLK_OE | MPHY_DEVICE_HW_RESET,
+		      UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
+
+	udelay(1000);
+
+	ret = ufs_spacemit_wait_mphy_pll_lock(hba);
+	if (ret < 0)
+		return ret;
+
+	dev_dbg(hba->dev, "M-PHY PLL locked successfully\n");
+
+	ufshcd_writel(hba, 0x1, UFS_PHY_MNG_BASE + UFS_MPHY_BKDR_CTRL);
+
+	ufshcd_writel(hba, 0x40, UFS_ATOP_BASE + (0xC2 << 2));
+
+	ufshcd_writel(hba, 0x0, UFS_PHY_MNG_BASE + UFS_MPHY_BKDR_CTRL);
+
+	udelay(2000);
+
+	dev_dbg(hba->dev, "M-PHY init completed\n");
+
+	return 0;
+}
+
+static int ufs_spacemit_uniprov1p6_init(struct ufs_hba *hba)
+{
+	static const struct ufshcd_dme_attr_val setup_attrs[] = {
+		{ UIC_ARG_MIB(PA_TXHSG1SYNCLENGTH), 0x4f },
+		{ UIC_ARG_MIB(0x1553), 0xf }, /* PA_TXHSG1PREPARELENGTH */
+		{ UIC_ARG_MIB(PA_TXHSG2SYNCLENGTH), 0x4f },
+		{ UIC_ARG_MIB(0x1555), 0xf }, /* PA_TXHSG2PREPARELENGTH */
+		{ UIC_ARG_MIB(PA_TXHSG3SYNCLENGTH), 0x4f },
+		{ UIC_ARG_MIB(0x1557), 0xf }, /* PA_TXHSG3PREPARELENGTH */
+		{ UIC_ARG_MIB(0x155A), 0x0 }, /* PA_TXMK2EXTENSION */
+		{ UIC_ARG_MIB(0x155B), 0x1}, /* PA_PEERSCRAMBLING */
+		{ UIC_ARG_MIB(0x155C), 0x1 }, /* PA_TXSKIP */
+		{ UIC_ARG_MIB(0x155D), 250 }, /* PA_TXSKIPPERIOD */
+		{ UIC_ARG_MIB(PA_LOCAL_TX_LCC_ENABLE), 0x0 },
+		{ UIC_ARG_MIB(0x155F), 0x0 }, /* PA_PEER_TX_LCC_ENABLE */
+		{ UIC_ARG_MIB(PA_SCRAMBLING), 0x1 },
+		{ UIC_ARG_MIB(PA_GRANULARITY), 0x1 },
+		{ UIC_ARG_MIB(0x15AB), 0x0 }, /* PA_MK2EXTENSIONGUARDBAND */
+		{ UIC_ARG_MIB(PA_STALLNOCONFIGTIME), 15 },
+		{ UIC_ARG_MIB(PA_TACTIVATE), 0x64 },
+		{ UIC_ARG_MIB(PA_TXTRAILINGCLOCKS), 0x64 },
+		/* RX_LS_PREPARELEN_TIME */
+		{ UIC_ARG_MIB_SEL(0x008D, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0x0B },
+		{ UIC_ARG_MIB_SEL(0x008D, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0x0B },
+
+		/* RX_HIBERNATE_BKEN RX0 */
+		{ UIC_ARG_MIB_SEL(0x00F4, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0x9F },
+		/* RX_HIBERNATE_BKEN RX1 */
+		{ UIC_ARG_MIB_SEL(0x00F4, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0x9F },
+		/* PWM_BURST_closure_length */
+		{ UIC_ARG_MIB_SEL(0x008E, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)),   15 },
+		{ UIC_ARG_MIB_SEL(0x008E, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)),   15 },
+		/* min_stall_not_config_time */
+		{ UIC_ARG_MIB_SEL(0x0088, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0xFF },
+		{ UIC_ARG_MIB_SEL(0x0088, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0xFF },
+		/* TX HB8_TIME CAP */
+		{ UIC_ARG_MIB_SEL(TX_HIBERN8TIME_CAPABILITY,
+				  UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0x64 },
+		{ UIC_ARG_MIB_SEL(TX_HIBERN8TIME_CAPABILITY,
+				  UIC_ARG_MPHY_TX_GEN_SEL_INDEX(1)), 0x64 },
+		/* RX HB8_TIME CAP */
+		{ UIC_ARG_MIB_SEL(RX_HIBERN8TIME_CAPABILITY,
+				  UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0x64 },
+		{ UIC_ARG_MIB_SEL(RX_HIBERN8TIME_CAPABILITY,
+				  UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0x64 },
+		/* TX EQ 3DB */
+		{ UIC_ARG_MIB_SEL(0x00CD, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)),  0x5 },
+		/* RX garbage cnt = 32 SI */
+		{ UIC_ARG_MIB_SEL(0x00F2, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(0)), 0x9F },
+		{ UIC_ARG_MIB_SEL(0x00F2, UIC_ARG_MPHY_RX_GEN_SEL_INDEX(1)), 0x9F },
+	};
+
+	return ufs_spacemit_dme_set(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
+}
+
+static int ufs_spacemit_link_startup_pre_change(struct ufs_hba *hba)
+{
+	u32 value, sys1clk_1us;
+	int err;
+
+	err = ufs_spacemit_mphy_init(hba);
+	if (err < 0)
+		return err;
+
+	err = ufs_spacemit_uniprov1p6_init(hba);
+	if (err)
+		return err;
+
+	/* config sysclk and tx symbol clk before link startup */
+	value = UFS_MAX_LINKSTARTUP_TIMER;
+
+	/* clear bit0~bit3, select b0 design */
+	value &= ~0xf;
+
+	ufshcd_writel(hba, value, UFS_PA_LINK_STARTUP_TIMER);
+
+	sys1clk_1us = ufs_spacemit_get_sys1clk_1us(hba);
+	if (!sys1clk_1us)
+		sys1clk_1us = DIV_ROUND_CLOSEST(UFS_AXI_CLK_LOW_FREQ_HZ, 1000000);
+	ufshcd_writel(hba, sys1clk_1us, UFS_SYS1CLK_1US);
+	ufshcd_writel(hba, UFS_TX_SYMBO_CLK, UFS_TX_SYMBOL_CLK_NS_US);
+
+	dev_dbg(hba->dev, "REG_UFS_SYS1CLK_1US: 0x%x\n",
+		ufshcd_readl(hba, UFS_SYS1CLK_1US));
+	dev_dbg(hba->dev, "REG_UFS_TX_SYMBOL_CLK_NS_US: 0x%x\n",
+		ufshcd_readl(hba, UFS_TX_SYMBOL_CLK_NS_US));
+
+	return 0;
+}
+
+static int ufs_spacemit_link_startup_post_change(struct ufs_hba *hba)
+{
+	/* Add 0xe8 make UFS2.1 run GEAR3 + 2Lane@409M */
+	static const struct ufshcd_dme_attr_val setup_attrs[] = {
+		{ UIC_ARG_MIB_SEL(0xe8, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0x97 },
+		{ UIC_ARG_MIB_SEL(0xe8, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0xd7 },
+		{ UIC_ARG_MIB_SEL(0xe8, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0x17 },
+		{ UIC_ARG_MIB(DL_AFC0REQTIMEOUTVAL), UFS_DL_AFC0REQTIMEOUTVAL_MAX },
+	};
+
+	return ufs_spacemit_dme_set(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
+}
+
+static int ufs_spacemit_link_startup_notify(struct ufs_hba *hba,
+					    enum ufs_notify_change_status status)
+{
+	int err = 0;
+
+	switch (status) {
+	case PRE_CHANGE:
+		err = ufs_spacemit_link_startup_pre_change(hba);
+		break;
+	case POST_CHANGE:
+		err = ufs_spacemit_link_startup_post_change(hba);
+		break;
+	default:
+		break;
+	}
+
+	return err;
+}
+
+static u32 ufs_spacemit_max_gear(u32 pwr)
+{
+	return pwr == SLOW_MODE ? K3_UFS_MAX_PWM_GEAR : K3_UFS_MAX_HS_GEAR;
+}
+
+/*
+ * U-Boot counterpart of the Linux negotiate_pwr_mode() hook: clamp the
+ * capabilities to the K3 host limits. The core falls back to SLOW_MODE with
+ * a PWM gear when HS is not supported.
+ */
+static int ufs_spacemit_get_max_pwr_mode(struct ufs_hba *hba,
+					 struct ufs_pwr_mode_info *max_pwr_info)
+{
+	struct ufs_pa_layer_attr *info = &max_pwr_info->info;
+
+	info->gear_rx = min(info->gear_rx, ufs_spacemit_max_gear(info->pwr_rx));
+	info->gear_tx = min(info->gear_tx, ufs_spacemit_max_gear(info->pwr_tx));
+	info->lane_rx = min_t(u32, info->lane_rx, K3_UFS_MAX_LANES);
+	info->lane_tx = min_t(u32, info->lane_tx, K3_UFS_MAX_LANES);
+
+	return 0;
+}
+
+/*
+ * Linux calls this from its apply_dev_quirks() hook, right before the first
+ * power mode change. U-Boot has neither that hook nor device quirks, so it is
+ * called on PRE_CHANGE of the power mode change instead, without the
+ * UFS_DEVICE_QUIRK_HOST_PA_SAVECONFIGTIME and WDC PA_TACTIVATE handling.
+ */
+static int ufs_spacemit_apply_dev_quirks(struct ufs_hba *hba)
+{
+	static const struct ufshcd_dme_attr_val setup_attrs[] = {
+		/* LCC_DISABLE */
+		{ UIC_ARG_MIB_SEL(TX_LCC_ENABLE, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0 },
+		{ UIC_ARG_MIB_SEL(TX_LCC_ENABLE, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(1)), 0 },
+		/* TX_Min_ActivateTime */
+		{ UIC_ARG_MIB_SEL(TX_MIN_ACTIVATETIME, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(0)), 0x0 },
+		{ UIC_ARG_MIB_SEL(TX_MIN_ACTIVATETIME, UIC_ARG_MPHY_TX_GEN_SEL_INDEX(1)), 0x0 },
+		{ UIC_ARG_MIB(ANA_HSGEAR_CTRL_ATTR), 0x25 },
+	};
+	int err;
+
+	err = ufs_spacemit_dme_set(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
+	if (err)
+		return err;
+
+	return ufs_spacemit_wait_mphy_pll_lock(hba);
+}
+
+static int ufs_spacemit_pwr_change_notify(struct ufs_hba *hba,
+					  enum ufs_notify_change_status status,
+					  struct ufs_pa_layer_attr *dev_req_params)
+{
+	int ret = 0;
+
+	if (!dev_req_params) {
+		dev_err(hba->dev, "Invalid Parameters\n");
+		return -EINVAL;
+	}
+
+	switch (status) {
+	case PRE_CHANGE:
+		ret = ufs_spacemit_apply_dev_quirks(hba);
+		break;
+	case POST_CHANGE:
+		ret = ufs_spacemit_wait_mphy_pll_lock(hba);
+		if (ret < 0)
+			return ret;
+
+		dev_dbg(hba->dev, "M-PHY PLL locked after power mode change\n");
+		/* Set ANA_HSGEAR_CTRL_ATTR back to default value */
+		ufshcd_dme_set(hba, UIC_ARG_MIB(ANA_HSGEAR_CTRL_ATTR), 0x00);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return ret;
+}
+
+static void ufs_spacemit_advertise_quirks(struct ufs_hba *hba)
+{
+	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8;
+}
+
+static int ufs_spacemit_init(struct ufs_hba *hba)
+{
+	struct udevice *dev = hba->dev;
+	struct ufs_spacemit_host *host = dev_get_priv(dev);
+	int ret;
+
+	host->axi_clk = devm_clk_get(dev, "axi");
+	if (IS_ERR(host->axi_clk)) {
+		ret = PTR_ERR(host->axi_clk);
+		dev_err(dev, "Failed to get axi clock: %d\n", ret);
+		return ret;
+	}
+
+	host->ref_clk = devm_clk_get(dev, "ref_clk");
+	if (IS_ERR(host->ref_clk)) {
+		ret = PTR_ERR(host->ref_clk);
+		dev_err(dev, "Failed to get ref_clk clock: %d\n", ret);
+		return ret;
+	}
+
+	ret = reset_get_by_index(dev, 0, &host->rst);
+	if (ret) {
+		dev_err(dev, "Failed to get reset control: %d\n", ret);
+		return ret;
+	}
+
+	ret = clk_enable(host->axi_clk);
+	if (ret) {
+		dev_err(dev, "Failed to enable axi clock: %d\n", ret);
+		goto err_free_reset;
+	}
+
+	ret = clk_enable(host->ref_clk);
+	if (ret) {
+		dev_err(dev, "Failed to enable ref_clk clock: %d\n", ret);
+		goto err_disable_axi_clk;
+	}
+
+	ret = reset_deassert(&host->rst);
+	if (ret) {
+		dev_err(dev, "Failed to deassert reset: %d\n", ret);
+		goto err_disable_ref_clk;
+	}
+
+	host->hba = hba;
+	ufs_spacemit_advertise_quirks(hba);
+
+	return 0;
+
+err_disable_ref_clk:
+	clk_disable(host->ref_clk);
+err_disable_axi_clk:
+	clk_disable(host->axi_clk);
+err_free_reset:
+	reset_free(&host->rst);
+
+	return ret;
+}
+
+static void ufs_spacemit_exit(struct ufs_spacemit_host *host)
+{
+	reset_assert(&host->rst);
+	clk_disable(host->ref_clk);
+	clk_disable(host->axi_clk);
+	reset_free(&host->rst);
+}
+
+/**
+ * ufs_spacemit_device_reset - Toggle device reset line
+ * @hba: per-adapter instance
+ *
+ * Toggles the reset line to reset the attached UFS device.
+ *
+ * Returns: 0 on success
+ */
+static int ufs_spacemit_device_reset(struct ufs_hba *hba)
+{
+	u32 val;
+	/* Disable reference clock & asserted ufs device reset */
+	ufshcd_writel(hba, 0x000, UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
+	udelay(10);
+
+	/* Enable reference clock */
+	val = MPHY_DEVICE_REFCLK_OE;
+	ufshcd_writel(hba, val, UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
+	udelay(10);
+
+	/* Deassert ufs device reset */
+	val |= MPHY_DEVICE_HW_RESET;
+	ufshcd_writel(hba, val, UFS_PHY_MNG_BASE + UFS_DEVICE_IO_CTRL);
+	udelay(10);
+
+	return 0;
+}
+
+static struct ufs_hba_ops ufs_hba_spacemit_vops = {
+	.init = ufs_spacemit_init,
+	.get_max_pwr_mode = ufs_spacemit_get_max_pwr_mode,
+	.link_startup_notify = ufs_spacemit_link_startup_notify,
+	.pwr_change_notify = ufs_spacemit_pwr_change_notify,
+	.device_reset = ufs_spacemit_device_reset,
+};
+
+static const struct udevice_id ufs_spacemit_of_match[] = {
+	{ .compatible = "spacemit,k3-ufshc" },
+	{ /* sentinel */ }
+};
+
+static int ufs_spacemit_probe(struct udevice *dev)
+{
+	struct ufs_spacemit_host *host = dev_get_priv(dev);
+	int ret;
+
+	ret = ufshcd_probe(dev, &ufs_hba_spacemit_vops);
+	if (ret) {
+		dev_err(dev, "ufshcd_probe() failed: %d\n", ret);
+		/* host->hba is only set once init acquired its resources */
+		if (host->hba)
+			ufs_spacemit_exit(host);
+	}
+
+	return ret;
+}
+
+U_BOOT_DRIVER(ufs_spacemit) = {
+	.name		= "ufshcd-spacemit",
+	.id		= UCLASS_UFS,
+	.of_match	= ufs_spacemit_of_match,
+	.probe		= ufs_spacemit_probe,
+	.priv_auto	= sizeof(struct ufs_spacemit_host),
+};
diff --git a/drivers/ufs/ufs-spacemit.h b/drivers/ufs/ufs-spacemit.h
new file mode 100644
index 00000000000..04ed50a0acc
--- /dev/null
+++ b/drivers/ufs/ufs-spacemit.h
@@ -0,0 +1,64 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * SpacemiT UFS Host Controller driver
+ *
+ * Copyright (c) 2026 SpacemiT (Hangzhou) Technology Co. Ltd
+ */
+
+#ifndef _UFS_SPACEMIT_H_
+#define _UFS_SPACEMIT_H_
+
+#include <clk.h>
+#include <linux/bitops.h>
+#include <reset.h>
+
+/* Spacemit K3 UFS host controller vendor specific registers */
+#define UFS_SYS1CLK_1US			0xC0
+#define UFS_TX_SYMBOL_CLK_NS_US		0xC4
+#define UFS_PA_LINK_STARTUP_TIMER	0xD8
+
+/* MPHY control registers */
+#define UFS_PHY_MNG_BASE		0x1B00
+#define UFS_MPHY_RST_CTRL		0x0
+#define UFS_MPHY_PU_CTRL		0x4
+#define UFS_MPHY_BKDR_CTRL		0x8
+#define UFS_DEVICE_IO_CTRL		0xC
+
+/* ATOP base*/
+#define UFS_ATOP_BASE			0x1C00
+
+#define UFS_TX_SYMBO_CLK		0x800
+#define UFS_MAX_LINKSTARTUP_TIMER	0xFFFFFFFF
+#define UFS_DL_AFC0REQTIMEOUTVAL_MAX	0xFFFF
+
+/* Special analog register */
+#define ANA_HSGEAR_CTRL_ATTR		0x00C1
+
+#define UFS_AXI_CLK_LOW_FREQ_HZ		409600000UL
+
+/* PHY register magic values */
+#define MPHY_PU_ALL			0x87f
+#define MPHY_PU_WITH_HB8_RESET		0xb7f
+#define MPHY_DEVICE_REFCLK_OE		BIT(8)
+#define MPHY_DEVICE_HW_RESET		BIT(0)
+
+#define MPHY_PLL_LOCK_BIT		BIT(31)
+#define MPHY_PLL_LOCK_TIMEOUT_US	10000
+
+/* K3 M-PHY limits (ufshcd_init_host_params() defaults in Linux) */
+#define K3_UFS_MAX_LANES		2
+#define K3_UFS_MAX_HS_GEAR		UFS_HS_G3
+#define K3_UFS_MAX_PWM_GEAR		UFS_PWM_G4
+
+struct ufs_spacemit_host {
+	struct ufs_hba *hba;
+	struct clk *axi_clk;
+	struct clk *ref_clk;
+	struct reset_ctl rst;
+};
+
+struct ufshcd_dme_attr_val {
+	u32 attr_sel;
+	u32 mib_val;
+};
+#endif /* _UFS_SPACEMIT_H_ */

-- 
2.56.1

