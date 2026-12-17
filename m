Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D19606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bszgOrvj;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=QOLwoybb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65BF082333;
	Thu, 17 Dec 2026 13:34:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T52D0j6P39uT; Thu, 17 Dec 2026 13:34:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DECD182331
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514471;
	b=k2GKw/r2FC2R636SOBk4JgPfJiZTYuKQKyp43y2ia2PMP+91xMAMrrUjNR2pt5dsA2yi
	 0UtJF9AYFAEPDox/5/X+z5WlkmEKxdg2Nrvz36cImD66nERhxsPbf/CRZjOO6J+tWGYq1
	 sySmqZ7P75u3h4XNM9UsE1WQTPl0xfz4BR8C0wxBKZolPTWPOVdNlXiE4NsFyM1oJ2Y0U
	 FEoyflokpTD+sqgmCMaKxn1DQslOzxOzUFfqiHMBSXgwLZ+9bMp3MdZ8c9TuAYNf7q1Rz
	 ACuBlka80e+URAHPVp+BqtStTCNhNqO2dKDtHouoO6onTVlZOIOqthoIEr5b2ZPDchg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514471;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SZiKBsAm52KdORjK+2thE1SdezsUsTqeXkqfxWESb9I=;
	b=Jw+79SOZQWVIaHzp5sUlWpwS1/zmVKEfFCRv1rA6tIxWCoU+8EWcibTK8LwF0iU8nhgm
	 tzLmNOyZXoUF+MRKIsEMdTmZkonfyid+ypwxdAo5WjnXDNwJ0eaLF0pKO0kjGbhUElS6i
	 kbnGnM+ukIl6NZ3E9EG1QbEJkBUB1NFmpdBeTUV68eQfkH0eeOLfFJM2M3jIg3UCtPwoF
	 RIt998JciLZiKukiJen8U3f494HLzBkbo1R6b7oQtGnHrz+SM/tynv08SRZEl6vpXNzqZ
	 rOtJYopD1T+MNmNEdx06tftSH38Mpc3dooYGYawL7PgxpzYkuNXwHVbQ2pPphGY1/tg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514471;
	bh=SZiKBsAm52KdORjK+2thE1SdezsUsTqeXkqfxWESb9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bszgOrvj6T7tdbwaPW1PvhcLR4eZ2Hi98mx/pFAtnwxZ5zZhHIPO+3vEdkfDXioPz
	 0pIYmmgU1ejPcYOQY9skqjebBxEv5Zi6SgfUzIqiYxAgMkf2HmNcUc0+5WtlCwdcZm
	 8LMSLfqWahp0o96PQH/y4E+N8NbvYVYQHvQZ9BtCMkgLFDyxTsxNYTdHQBUjHZ7sPa
	 zE6MRNoKmNv2vvBAnouOurBmlG2XH3ts4Qc84c2lMoe2NQNdWFHhHFnyoSzFHoReFt
	 EkMbDgf4iY31HJi1VR+AbQxnyBq00IjMKWHiKMd6AEpikxLO7CBnoA5/nFJxQH6cEr
	 FYvGxzAhMcByw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DECD182331;
	Thu, 17 Dec 2026 13:34:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AAEAB111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:02:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9CCCA40F56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:02:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b7kVIvOzDNX5 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 87F2240C3D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=43.155.80.173
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=43.155.80.173;
 helo=bg5.exmail.qq.com; envelope-from=goumin@linux.spacemit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=linux.spacemit.com
 header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412
 header.b=QOLwoybb
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.155.80.173])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 87F2240C3D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476394;
 bh=SZiKBsAm52KdORjK+2thE1SdezsUsTqeXkqfxWESb9I=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=QOLwoybbrBe3QS0xF7tzUEHARV2ATpDgjiu7iUPAZZNDp44K7gwP7Tgek4EX4eBJF
 +FLok+QlNmsTC+yg8+iGoiDrZRZ5392yAUynBmBs4ixdnT/ez2SfkOUHzb8rgT+vhx
 gKcjRoyrXVOzIu8x+6JgIme6gXKg6uOUDkTHtDTQ=
X-QQ-mid: esmtpsz19t1797476387t16e7439d
X-QQ-Originating-IP: Lo/RcmGN2BrUa92JhEKoHWZn0lne4WiEuvG3NZkATeA=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 10:59:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1916295697639595654
EX-QQ-RecipientCnt: 19
From: Gou Min <goumin@linux.spacemit.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Eric Chung <eric.chung@riscstar.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>,
 Dave Klotz <DaveWK225@protonmail.com>, Inochi Amaoto <inochiama@gmail.com>,
 Jennifer Berringer <jberring@redhat.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Gou Min <goumin@linux.spacemit.com>
Subject: [PATCH 3/8] pci: pcie_dw_spacemit: Clean up dead code and modernize
 DT helpers
Date: Thu, 17 Dec 2026 10:59:32 +0800
Message-ID: <55FD4A6E6661911A+20261217025937.2239726-3-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
References: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: M2rJoAAR5VBfGg1YPFfAHzZ57y11S1k6d5cEbNdQG8eV03Om5pipT3VC
 F9oEm1e2Os9OyGkxakpmbXa3fIi6XAigdPI8YSV/bD09KSzxy8mu3RqWCDmASXN2DZVhdk0
 wegeeqLNKi+3DccO0eHtCZIywYCTrbL6kmJ2M2zIRlXqIYLTZ/oIRVz+rAj7TNmhrg+HDZP
 faYItUlWZ5jD0ChE+e9heybJlD8j2/A7rOT3qiBWS/XkZ/1QjZsDv7DyTQhJ/Q9Z616zpGA
 jUKAtlfJOvCaB03WbA2LoHzMm2qrEwm7lg5yHS/zJqJkze4COffnkUhIINKvXf/GB3J9NnX
 r151iVQoYEFC+gCEA0/dSkizLnnkmbOVe+QwVEW7hm/WGDwE9YVKp0IQ/r2sORgvmV/7K9I
 GqL4od/PRDU3uV/oxUtcoFFjF7m3z42U2uiG26LWj2gPHveTu5sFcGq8vHgUy/naSqSrQIA
 oy7z844W1aayyrfSAQy6jX1qfdnRYfCsYR+y83W2cSbcipwD7sP10Bl9WAiSsmfy96p34Nc
 nGyYcCkrKbl5BA1bnQh3PuDStvmAAkwLuQDBXhY3c+jO9j1Jutqt8IB/zIhwv+AqUeAqb8y
 cq3L3/Of18Y4SDoFpO0rEiP4Qd/wIHeBCzSTByj0ClwvBPoB6Q8igOUOdcDVz9lakQSVvE3
 3IrDggScmk+UIxHkkMCYs0FLlR2rp1iUehAhLd77/i1iiBMSSYjxdtJn/hWfd9iMFKglasU
 2f+1vM+/Vi/7pERL5q+gmHtDj85P6GTwaWUL+uJPo4g7HQPdwB/4y+lvIa422Mx4y/xl7FF
 uWKRw0d63HcXm4aePvBpALBYohcs7VDfHz288IvfDOCtWYcLC3IdJFYt2Ue/57Curp69zGd
 Znlnbf2nlKJqAedSgf9cdLF82YiuJFEPOogUTgUcmX4djMSgUgrgZbmFK9V5/ieNETvXxGa
 mAaJpkXWhfdDlI+yb4Vt0y7OvzNAWvkUHkPwi58PSGkyOzPFSbXzjHl0mayN60npXmcWFuh
 Q34FkW3RoMVsRWUQiZytOOo5KM+r59T+QINlxErz3eNusfS2KLkUDp3rIVqdENePonfHAVi
 ooWnsbuKBXMJAZNLAjp87PuWxEg1qj9T340EuE0bJXUOO9ynjINqhaMPE0ga80iJKvKB2Zv
 Oad2
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:33:11 +0000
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
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clean up unused code and modernize DT/driver-model helpers without
changing runtime behavior on K1:

- Drop unused DECLARE_GLOBAL_DATA_PTR, port_id, endpoint mode stubs,
  unused helper spacemit_pcie_phy_ahb_readl(), and macros already
  provided by pcie_dw_common.h.
- Use dev_read_addr_name_ptr(), dev_read_addr_size_name_ptr(),
  dev_read_u32_default(), and check ofnode_get_addr() against
  FDT_ADDR_T_NONE.
- Guard optional DM_GPIO calls with CONFIG_IS_ENABLED(DM_GPIO) and
  replace bare debug/info printf() calls with DM dev_*() logging.

Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
 drivers/pci/pcie_dw_spacemit.c | 267 ++++++++++++---------------------
 drivers/pci/pcie_dw_spacemit.h |  38 +----
 2 files changed, 104 insertions(+), 201 deletions(-)

diff --git a/drivers/pci/pcie_dw_spacemit.c b/drivers/pci/pcie_dw_spacemit.c
index 09c56d8a4c4..f8aefdc7094 100644
--- a/drivers/pci/pcie_dw_spacemit.c
+++ b/drivers/pci/pcie_dw_spacemit.c
@@ -1,12 +1,11 @@
 // SPDX-License-Identifier: GPL-2.0+
 /*
- * Spacemit K1 PCIe host controller driver
+ * SpacemiT DesignWare PCIe host controller driver
  *
  * Copyright (c) 2023, Spacemit Corporation.
  * Copyright (c) 2026, RISCstar Ltd.
- *
  */
-#include <asm/global_data.h>
+
 #include <asm/io.h>
 #include <asm-generic/gpio.h>
 #include <clk.h>
@@ -17,29 +16,22 @@
 #include <generic-phy.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
-#include <linux/err.h>
-#include <log.h>
 #include <pci.h>
-#include <power-domain.h>
 #include <reset.h>
 
 #include "pcie_dw_common.h"
 #include "pcie_dw_spacemit.h"
 
-DECLARE_GLOBAL_DATA_PTR;
-
 struct pcie_dw_spacemit {
 	/* Must be first member of the struct */
 	struct pcie_dw dw;
 	void __iomem		*apmu_base;
 	u32			apmu_offset;
 	void __iomem		*phy_ahb;	/* DT "link" */
-	int			port_id;
 
-	/* reset, clock resources */
 	struct clk_bulk		clks;
 	struct reset_ctl_bulk	rsts;
-	struct gpio_desc		pwr_on_gpio;
+	struct gpio_desc	pwr_on_gpio;
 	int			power_on_status;
 };
 
@@ -54,41 +46,29 @@ static inline void spacemit_pcie_writel(struct pcie_dw_spacemit *pcie,
 	writel(value, pcie->apmu_base + pcie->apmu_offset + offset);
 }
 
-static inline u32 spacemit_pcie_phy_ahb_readl(struct pcie_dw_spacemit *pcie, u32 offset)
-{
-	return readl(pcie->phy_ahb + offset);
-}
-
 static void pcie_dw_configure(struct pcie_dw_spacemit *pci, u32 cap_speed)
 {
-	u32 val;
-
 	dw_pcie_dbi_write_enable(&pci->dw, true);
 
-	val = readl(pci->dw.dbi_base + PCIE_LINK_CAPABILITY);
-	val &= ~TARGET_LINK_SPEED_MASK;
-	val |= cap_speed;
-	writel(val, pci->dw.dbi_base + PCIE_LINK_CAPABILITY);
-
-	val = readl(pci->dw.dbi_base + PCIE_LINK_CTL_2);
-	val &= ~TARGET_LINK_SPEED_MASK;
-	val |= cap_speed;
-	writel(val, pci->dw.dbi_base + PCIE_LINK_CTL_2);
+	clrsetbits_le32(pci->dw.dbi_base + PCIE_LINK_CAPABILITY,
+			TARGET_LINK_SPEED_MASK, cap_speed);
+	clrsetbits_le32(pci->dw.dbi_base + PCIE_LINK_CTL_2,
+			TARGET_LINK_SPEED_MASK, cap_speed);
 
 	dw_pcie_dbi_write_enable(&pci->dw, false);
 }
 
-static int is_link_up(struct pcie_dw_spacemit *pci)
+static bool is_link_up(struct pcie_dw_spacemit *pci)
 {
 	u32 val;
 
 	val = readl(pci->dw.dbi_base + PCIE_PORT_DEBUG0);
 	val &= PORT_LOGIC_LTSSM_STATE_MASK;
 
-	return (val == PORT_LOGIC_LTSSM_STATE_L0);
+	return val == PORT_LOGIC_LTSSM_STATE_L0;
 }
 
-static int wait_link_up(struct pcie_dw_spacemit *pci)
+static bool wait_link_up(struct pcie_dw_spacemit *pci)
 {
 	unsigned long timeout;
 
@@ -96,23 +76,23 @@ static int wait_link_up(struct pcie_dw_spacemit *pci)
 	while (!is_link_up(pci)) {
 		if (get_timer(0) > timeout) {
 			dev_dbg(pci->dw.dev, "LTSSM link training timeout\n");
-			return 0;
+			return false;
 		}
 	}
 
-	return 1;
+	return true;
 }
 
-static int pcie_dw_spacemit_pcie_link_up(struct pcie_dw_spacemit *pci, u32 cap_speed)
+static bool pcie_dw_spacemit_pcie_link_up(struct pcie_dw_spacemit *pci,
+					  u32 cap_speed)
 {
 	u32 reg;
 
 	if (is_link_up(pci)) {
-		printf("PCI Link already up before configuration!\n");
-		return 1;
+		dev_info(pci->dw.dev, "PCIe link already up\n");
+		return true;
 	}
 
-	/* DW pre link configurations */
 	pcie_dw_configure(pci, cap_speed);
 
 	/* Initiate link training */
@@ -121,94 +101,61 @@ static int pcie_dw_spacemit_pcie_link_up(struct pcie_dw_spacemit *pci, u32 cap_s
 	reg &= ~APP_HOLD_PHY_RST;
 	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
 
-	/* Check that link was established */
 	if (!wait_link_up(pci))
-		return 0;
+		return false;
 
 	/*
-	 * Link can be established in Gen 1, still need to wait
-	 * until MAC negotiation is completed
+	 * Link can be established in Gen 1; wait briefly for MAC negotiation
+	 * to settle.
 	 */
 	udelay(100);
 
-	return 1;
+	return true;
 }
 
-static int pcie_set_mode(struct pcie_dw_spacemit *pci,
-			 enum dw_pcie_device_mode mode)
+static void spacemit_pcie_set_rc_mode(struct pcie_dw_spacemit *pci)
 {
 	u32 reg;
 
-	switch (mode) {
-	case DW_PCIE_RC_TYPE:
-		reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
-		reg |= DEVICE_TYPE_RC | PCIE_AUX_PWR_DET;
-		spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
-
-		reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
-		reg |= PCIE_IGNORE_PERSTN;
-		spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
-		break;
-	case DW_PCIE_EP_TYPE:
-		reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
-		reg &= ~DEVICE_TYPE_RC;
-		spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
-		break;
-	default:
-		dev_err(pci->dw.dev, "INVALID device type %d\n", mode);
-		return -EINVAL;
-	}
+	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
+	reg |= DEVICE_TYPE_RC | PCIE_AUX_PWR_DET;
+	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
 
-	return 0;
+	reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
+	reg |= PCIE_IGNORE_PERSTN;
+	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
 }
 
-static int spacemit_pcie_host_init(struct pcie_dw_spacemit *pci)
+static void spacemit_pcie_host_init(struct pcie_dw_spacemit *pci)
 {
 	u32 reg;
 
-	mdelay(100);
-	/* set Perst# gpio high state*/
+	/* Deassert fundamental reset (drive PERST# high) */
+	mdelay(PCIE_T_PVPERL_MS);
 	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
 	reg &= ~PCIE_RC_PERST;
 	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
-
-	return 0;
 }
 
-static int pcie_dw_init_id(struct pcie_dw_spacemit *pci)
+static void spacemit_pcie_init_id(struct pcie_dw_spacemit *pci)
 {
 	dw_pcie_dbi_write_enable(&pci->dw, true);
 	writew(SPACEMIT_PCIE_VENDOR_ID, pci->dw.dbi_base + PCI_VENDOR_ID);
-	writew(SPACEMIT_PCIE_DEVICE_ID, pci->dw.dbi_base + PCI_DEVICE_ID);
+	writew(SPACEMIT_PCIE_DEVICE_ID_K1, pci->dw.dbi_base + PCI_DEVICE_ID);
 	dw_pcie_dbi_write_enable(&pci->dw, false);
-
-	return 0;
 }
 
-static int k1x_power_on(struct pcie_dw_spacemit *pci, int on)
+static void k1_pcie_power_gpio(struct pcie_dw_spacemit *pci, bool on)
 {
-	struct pcie_dw *dwp = &pci->dw;
-	int gpio_val = 0;
-
-	if (on) {
-		if (pci->power_on_status)
-			gpio_val = 1;
-		else
-			gpio_val = 0;
-	} else {
-		if (pci->power_on_status)
-			gpio_val = 0;
-		else
-			gpio_val = 1;
-	}
+	int gpio_val;
 
-	if (dm_gpio_is_valid(&pci->pwr_on_gpio)) {
-		dev_info(dwp->dev, "PCIe interface power %s, set gpio %d to %d\n",
-			 on ? "on" : "off", pci->pwr_on_gpio.offset, gpio_val);
-		dm_gpio_set_value(&pci->pwr_on_gpio, gpio_val);
-	}
+	if (!CONFIG_IS_ENABLED(DM_GPIO) || !dm_gpio_is_valid(&pci->pwr_on_gpio))
+		return;
 
-	return 0;
+	gpio_val = on ? !!pci->power_on_status : !pci->power_on_status;
+	dev_dbg(pci->dw.dev, "PCIe interface power %s (gpio %d = %d)\n",
+		on ? "on" : "off", pci->pwr_on_gpio.offset, gpio_val);
+	dm_gpio_set_value(&pci->pwr_on_gpio, gpio_val);
 }
 
 static int pcie_dw_spacemit_probe(struct udevice *dev)
@@ -216,12 +163,11 @@ static int pcie_dw_spacemit_probe(struct udevice *dev)
 	struct pcie_dw_spacemit *pci = dev_get_priv(dev);
 	struct udevice *ctlr = pci_get_controller(dev);
 	struct pci_controller *hose = dev_get_uclass_priv(ctlr);
-	struct phy phy0 = {0};
+	struct phy phy0;
 	ofnode port;
 	int ret;
 	u32 reg;
 
-	/* enable pcie clk and deassert resets */
 	clk_enable_bulk(&pci->clks);
 	reset_deassert_bulk(&pci->rsts);
 
@@ -229,7 +175,7 @@ static int pcie_dw_spacemit_probe(struct udevice *dev)
 	reg &= ~LTSSM_EN;
 	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
 
-	/* set Perst# (fundamental reset) gpio low state*/
+	/* Assert fundamental reset (drive PERST# low) */
 	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
 	reg |= PCIE_RC_PERST;
 	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
@@ -242,41 +188,38 @@ static int pcie_dw_spacemit_probe(struct udevice *dev)
 	}
 
 	ret = generic_phy_get_by_index_nodev(port, 0, &phy0);
-	if (!ret) {
-		reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
-		reg |= DEVICE_TYPE_RC | APP_HOLD_PHY_RST | PCIE_PHY_LANE_CTRL_MASK;
-		reg &= ~GLOBAL_PHY_RST;
-		spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
-		reg &= ~(u32)APP_HOLD_PHY_RST;
-		spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
-
-		ret = generic_phy_init(&phy0);
-		if (ret) {
-			dev_err(dev, "failed to init PHY: %d\n", ret);
-			return ret;
-		}
+	if (ret) {
+		dev_err(dev, "failed to get PCIe PHY: %d\n", ret);
+		return ret;
+	}
 
-		ret = generic_phy_power_on(&phy0);
-		if (ret) {
-			dev_err(dev, "failed to power on PHY: %d\n", ret);
-			return ret;
-		}
-	} else {
-		dev_err(dev, "failed to get pcie-phy: %d\n", ret);
+	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
+	reg |= DEVICE_TYPE_RC | APP_HOLD_PHY_RST | PCIE_PHY_LANE_CTRL_MASK;
+	reg &= ~GLOBAL_PHY_RST;
+	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+	reg &= ~(u32)APP_HOLD_PHY_RST;
+	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+
+	ret = generic_phy_init(&phy0);
+	if (ret) {
+		dev_err(dev, "failed to init PHY: %d\n", ret);
+		return ret;
+	}
+
+	ret = generic_phy_power_on(&phy0);
+	if (ret) {
+		dev_err(dev, "failed to power on PHY: %d\n", ret);
 		return ret;
 	}
 
 	pci->dw.first_busno = dev_seq(dev);
 	pci->dw.dev = dev;
 
-	pcie_set_mode(pci, DW_PCIE_RC_TYPE);
-
-	/* power on the interface */
-	k1x_power_on(pci, 1);
-
+	spacemit_pcie_set_rc_mode(pci);
+	k1_pcie_power_gpio(pci, true);
 	spacemit_pcie_host_init(pci);
 	pcie_dw_setup_host(&pci->dw);
-	pcie_dw_init_id(pci);
+	spacemit_pcie_init_id(pci);
 
 	if (!pcie_dw_spacemit_pcie_link_up(pci, LINK_SPEED_GEN_1)) {
 		printf("PCIE-%d: Link down\n", dev_seq(dev));
@@ -288,84 +231,70 @@ static int pcie_dw_spacemit_probe(struct udevice *dev)
 	       pcie_dw_get_link_width(&pci->dw),
 	       hose->first_busno);
 
-	ret = pcie_dw_prog_outbound_atu_unroll(&pci->dw, PCIE_ATU_REGION_INDEX0,
-					       PCIE_ATU_TYPE_MEM,
-					       pci->dw.mem.phys_start,
-					       pci->dw.mem.bus_start,
-					       pci->dw.mem.size);
+	pcie_dw_prog_outbound_atu_unroll(&pci->dw, PCIE_ATU_REGION_INDEX0,
+					 PCIE_ATU_TYPE_MEM,
+					 pci->dw.mem.phys_start,
+					 pci->dw.mem.bus_start,
+					 pci->dw.mem.size);
 
 	return 0;
 }
 
 static int pcie_dw_spacemit_of_to_plat(struct udevice *dev)
 {
-	int ret = 0;
 	struct pcie_dw_spacemit *pcie = dev_get_priv(dev);
 	struct ofnode_phandle_args args;
-	fdt_addr_t dbi_addr;
+	fdt_addr_t addr;
+	int ret;
 
-	/* Get the controller base address */
-	pcie->dw.dbi_base = (void *)dev_read_addr_name(dev, "dbi");
-	if ((fdt_addr_t)pcie->dw.dbi_base == FDT_ADDR_T_NONE)
+	pcie->dw.dbi_base = dev_read_addr_name_ptr(dev, "dbi");
+	if (!pcie->dw.dbi_base)
 		return -EINVAL;
 
-	dbi_addr = (fdt_addr_t)pcie->dw.dbi_base;
-
-	/* Get the config space base address and size */
-	pcie->dw.cfg_base = (void *)dev_read_addr_size_name(dev, "config",
-							 &pcie->dw.cfg_size);
-	if ((fdt_addr_t)pcie->dw.cfg_base == FDT_ADDR_T_NONE)
+	pcie->dw.cfg_base = dev_read_addr_size_name_ptr(dev, "config",
+							&pcie->dw.cfg_size);
+	if (!pcie->dw.cfg_base)
 		return -EINVAL;
 
-	/* Get the iATU base address and size */
-	pcie->dw.atu_base = (void *)dev_read_addr_name(dev, "atu");
-	if ((fdt_addr_t)pcie->dw.atu_base == FDT_ADDR_T_NONE)
+	pcie->dw.atu_base = dev_read_addr_name_ptr(dev, "atu");
+	if (!pcie->dw.atu_base)
 		return -EINVAL;
 
-	/* Get the PHY AHB base address (called "link" in Linux DTS) */
-	pcie->phy_ahb = (void *)dev_read_addr_name(dev, "link");
-	if ((fdt_addr_t)pcie->phy_ahb == FDT_ADDR_T_NONE) {
-		pcie->phy_ahb = (void *)dev_read_addr_name(dev, "phy_ahb");
-		if ((fdt_addr_t)pcie->phy_ahb == FDT_ADDR_T_NONE)
+	/* PHY AHB block is named "link" in upstream DT ("phy_ahb" in legacy DT) */
+	pcie->phy_ahb = dev_read_addr_name_ptr(dev, "link");
+	if (!pcie->phy_ahb) {
+		pcie->phy_ahb = dev_read_addr_name_ptr(dev, "phy_ahb");
+		if (!pcie->phy_ahb)
 			return -EINVAL;
 	}
 
-	/* Get APMU regmap from spacemit,apmu property */
 	ret = dev_read_phandle_with_args(dev, "spacemit,apmu", NULL, 1, 0,
 					 &args);
 	if (ret)
 		return ret;
 
-	pcie->apmu_base = (void __iomem *)ofnode_get_addr(args.node);
-	if (!pcie->apmu_base)
+	addr = ofnode_get_addr(args.node);
+	if (addr == FDT_ADDR_T_NONE)
 		return -EINVAL;
+	pcie->apmu_base = (void __iomem *)addr;
 	pcie->apmu_offset = args.args[0];
 
-	/* Derive port ID from DBI base address */
-	pcie->port_id = (dbi_addr - SPACEMIT_PCIE_DBI_BASE) / SPACEMIT_PCIE_DBI_STRIDE;
-
 	ret = clk_get_bulk(dev, &pcie->clks);
 	if (ret) {
-		dev_warn(dev, "failed to get clocks: %d\n", ret);
+		dev_err(dev, "failed to get clocks: %d\n", ret);
 		return ret;
 	}
 
 	ret = reset_get_bulk(dev, &pcie->rsts);
 	if (ret) {
-		dev_warn(dev, "failed to get resets: %d\n", ret);
+		dev_err(dev, "failed to get resets: %d\n", ret);
 		return ret;
 	}
 
-	gpio_request_by_name(dev, "k1x,pwr_on", 0, &pcie->pwr_on_gpio,
-			     GPIOD_IS_OUT);
-	if (!dm_gpio_is_valid(&pcie->pwr_on_gpio))
-		dev_info(dev, "has no power on gpio.\n");
-
-	ret = dev_read_u32(dev, "power-on-status", &pcie->power_on_status);
-	if (ret) {
-		dev_info(dev, "has no power-on-status flag, use default.\n");
-		pcie->power_on_status = 1;
-	}
+	if (CONFIG_IS_ENABLED(DM_GPIO))
+		gpio_request_by_name(dev, "k1x,pwr_on", 0, &pcie->pwr_on_gpio,
+				     GPIOD_IS_OUT);
+	pcie->power_on_status = dev_read_u32_default(dev, "power-on-status", 1);
 
 	return 0;
 }
@@ -381,11 +310,11 @@ static const struct udevice_id pcie_dw_spacemit_ids[] = {
 };
 
 U_BOOT_DRIVER(pcie_dw_spacemit) = {
-	.name			= "pcie_dw_spacemit",
-	.id			= UCLASS_PCI,
-	.of_match		= pcie_dw_spacemit_ids,
-	.ops			= &pcie_dw_spacemit_ops,
+	.name		= "pcie_dw_spacemit",
+	.id		= UCLASS_PCI,
+	.of_match	= pcie_dw_spacemit_ids,
+	.ops		= &pcie_dw_spacemit_ops,
 	.of_to_plat	= pcie_dw_spacemit_of_to_plat,
-	.probe			= pcie_dw_spacemit_probe,
+	.probe		= pcie_dw_spacemit_probe,
 	.priv_auto	= sizeof(struct pcie_dw_spacemit),
 };
diff --git a/drivers/pci/pcie_dw_spacemit.h b/drivers/pci/pcie_dw_spacemit.h
index 2c17f113b75..7bee6df986b 100644
--- a/drivers/pci/pcie_dw_spacemit.h
+++ b/drivers/pci/pcie_dw_spacemit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0+ */
 /*
- * Spacemit K1 DesignWare PCIe host controller driver
+ * SpacemiT DesignWare PCIe host controller driver
  *
  * Copyright (c) 2023, Spacemit Corporation.
  * Copyright (c) 2026, RISCstar Ltd.
@@ -11,35 +11,19 @@
 
 #include <linux/bitops.h>
 
-/* PCIe DW common registers */
-#define PCIE_LINK_CAPABILITY		0x7c
-#define PCIE_LINK_CTL_2			0xa0
-#define TARGET_LINK_SPEED_MASK		0xf
-#define LINK_SPEED_GEN_1		0x1
-#define LINK_SPEED_GEN_2		0x2
-#define LINK_SPEED_GEN_3		0x3
-
-#define PCIE_MISC_CONTROL_1_OFF	0x8bc
-#define PCIE_DBI_RO_WR_EN		BIT(0)
-
 #define PLR_OFFSET			0x700
 #define PCIE_PORT_DEBUG0		(PLR_OFFSET + 0x28)
 #define PORT_LOGIC_LTSSM_STATE_MASK	0x1f
 #define PORT_LOGIC_LTSSM_STATE_L0	0x11
 
 #define PCIE_LINK_UP_TIMEOUT_MS		1000
+#define PCIE_T_PVPERL_MS		100
 
 /* Vendor and device IDs */
-#define PCIE_VENDORID_MASK		GENMASK(15, 0)
-#define PCIE_DEVICEID_SHIFT		16
-#define SPACEMIT_PCIE_VENDOR_ID		0x201F
-#define SPACEMIT_PCIE_DEVICE_ID		0x0001
-
-/* Application register offsets */
-#define PCIE_CMD_STATUS			0x04
-#define LTSSM_EN_VAL			BIT(0)
+#define SPACEMIT_PCIE_VENDOR_ID		0x201f
+#define SPACEMIT_PCIE_DEVICE_ID_K1	0x0001
 
-/* K1X_CONF_DEVICE_CMD register */
+/* APMU PCIe clock/reset/control register (APMU + 0x00) */
 #define PCIECTRL_K1X_CONF_DEVICE_CMD	0x0000
 #define LTSSM_EN			BIT(6)
 #define PCIE_PERST_IN			BIT(7)
@@ -52,7 +36,7 @@
 #define APP_HOLD_PHY_RST		BIT(30)
 #define DEVICE_TYPE_RC			BIT(31)
 
-/* PCIE_CTRL_LOGIC register */
+/* APMU PCIe control logic register (APMU + 0x04) */
 #define PCIE_CTRL_LOGIC			0x0004
 #define PCIE_SOFT_RESET			BIT(0)
 #define PCIE_IGNORE_PERSTN		BIT(2)
@@ -65,14 +49,4 @@
 /* PHY lane control mask (bits 0-5 in DEVICE_CMD) */
 #define PCIE_PHY_LANE_CTRL_MASK		0x3f
 
-/* PCIe DBI address calculation */
-#define SPACEMIT_PCIE_DBI_BASE		0xca000000
-#define SPACEMIT_PCIE_DBI_STRIDE	0x400000
-
-enum dw_pcie_device_mode {
-	DW_PCIE_UNKNOWN_TYPE,
-	DW_PCIE_EP_TYPE,
-	DW_PCIE_RC_TYPE,
-};
-
 #endif /* _PCIE_DW_SPACEMIT_H_ */
-- 
2.34.1

