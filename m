Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28436606A333
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eRPpuqsa;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=sRd2Jg7H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 026D5411BE;
	Thu, 17 Dec 2026 13:34:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rjyaCxORnzS4; Thu, 17 Dec 2026 13:34:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 600A040E7A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514463;
	b=FNrcJGR/oPd3RGf6hj1VqUuGgVJSzHdSP56hNY3DuPmF2Xq70Yydq9gaYuBB7jTycrIr
	 d+jJQ8EbuMOE7fEiyJrTe9gnOJ9ETdPHEIrOYSyHnLJ+/jldIUENbeEyYUP342evncizX
	 im1iesQl8h2xZPyy8lXU9UuCvwfnXAzTWMInQ0PE3zMFlqk2y0ZddcYlJt52TOLYnx7RZ
	 7rqgEBY3qvQXLHlQPBOo6d94gBAWtL1e6NsbQZBEbxV6lsjQJoS65Vcfnw0pcF/LdPdYx
	 /uZate67AZiRNcBkOlmdHcC1ACU8lmRi2mGzB5m+ODwurYin74NGSbI3dCXZWMOmhLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514463;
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
	bh=klpOB9fbIIi/3v6QW8CuO884Agj1t6j4rbaSUZkJQ7A=;
	b=cI7mapNzjVqL6jNupxMFt6fUdT+rHVN7iqD0rvPZyunsMNYbc0/TK2b4XXRvLuGptujr
	 Esc2JtZBTwK3kv23hTtNgb6lMmnBVD4Rink3l4xjeQBx+sC0KoO6jqLHEeOaZw9zyphFJ
	 m8Av6JL9cYszmnbOgwmZVop8n6HFxjm+nKx3pKXPy+a/vfXU/9PPCXDT2HW19ArnQbS6r
	 BW/+afITWJ+ylUgZGREhkFK0ycsW8R/WvIX/SHqhNKch4F1pgIPvcxcv+brWnnBK9hsZT
	 o5zSL0htR34isGOphrTCEZnilRW5atoDd4FHab1A9DJMJg+RZkLxYGISzBTlDtkC6BA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=sRd2Jg7H;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514463;
	bh=klpOB9fbIIi/3v6QW8CuO884Agj1t6j4rbaSUZkJQ7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eRPpuqsakk3C3U1kdv4YFO8YUQ1qWQ7zC4unV9remL2lvDyFl1KMtBJrEOJiv+BNO
	 xcZMOXEFAdf5fgAdhdmw13r1d28bTB8Wb25GSJ/bEwgjeEqaflT8aCWdf9VpOLQRnw
	 Zex0uBBXWhY4kZ1QfBSMjUO/4yEyXdteLGX44vs7mpTR1u1VDL4od49R2kOpU0R3x0
	 EmsqivyqGZbzP4HVRKCsIHwKw8qq7UN7tkwelICpFfQ0aLd3cmtTri0A0+oLBdQ9zB
	 llurNi1EvMB3FQmWJZnd+xRMpv0KFPGayA/oQmj/zqjFd/rr3EIOSUH7hdHiPZtuDd
	 eb7ihkfCDr7LQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 600A040E7A;
	Thu, 17 Dec 2026 13:34:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 178DBF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0764540CE7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Xf9Z1wjsXpe for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:01:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B04A840C3D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=43.155.80.173
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=43.155.80.173;
 helo=bg5.exmail.qq.com; envelope-from=goumin@linux.spacemit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=linux.spacemit.com
 header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412
 header.b=sRd2Jg7H
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.155.80.173])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B04A840C3D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476402;
 bh=klpOB9fbIIi/3v6QW8CuO884Agj1t6j4rbaSUZkJQ7A=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=sRd2Jg7H4h6uutFwAc2YAXcP9+dajriCBsPV8XstAeaOCbKMbXS3XkrMUg/lbgevi
 /oB3VUEdOY61aJmMR0xuCC3l6ft9Ev7GbZomPWeyE8/c/sy6a6gubRX+OXhnRm/uhh
 NNaKZce6mZvQ8L13zoL6jcMhQv2oSQZMvv5fUrlo=
X-QQ-mid: esmtpsz19t1797476396t8be66abe
X-QQ-Originating-IP: vLzARgsgNzSuHEUbeuED5rYu87xyhhfe/HgzZtUhMdA=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 10:59:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 108808466283938398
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
Subject: [PATCH 6/8] pci: pcie_dw_spacemit: Add SpacemiT K3 PCIe host
 controller support
Date: Thu, 17 Dec 2026 10:59:35 +0800
Message-ID: <5DD11D37E9E1B419+20261217025937.2239726-6-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
References: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: N/JfvVykw+7cKU9k+stWdpydVXyw7o9UMXTFVEU3c8O9qnV/UkaiWsiN
 hecIW6HXak+TYLqrULOi5z7XoSxMS1x6kEY0wbXrgPf3fxjcZKQhhIiFooRKiXl9q3tgqww
 PwIMxG1h6uXUSyvlmDgr+6XN4YfpyVOk0tC7+HHnLPIoSfGfyuJFaFyWKX9jWPIFX2Pc5fz
 v2NKVkGg0gkN+32bBQ+cgi2UkNQr17r6e2w9HZmIgaHUWE6Pk38m7sB6G/7kzcJvwexEdwI
 IvfqQpXzEDMNXjTOKJ0pcuZNzNr3fR2G4kJhzONjZqKCq0+58oumSRgK2npek5nAV4eSqft
 NwAoj4KXjHvFGMgiE765MUEFjSSEqAlU/OtFctsjc427CqscWNlbKD+vY0TM62I/buCCIaF
 HXKyEEbEF2+uVucBTYYfjSwUbJiVz0sACTa9Viftx+7f3rYpMj09oAp27RHbkk4WHgQrBPe
 aUOpW9z7yz2NnJlhlb6ByT2dJ9kIbO0t3offM8hiavVh1O5ykHxTh27ewB+oQryj0cC2taB
 kAZhU9Qy9HM7WuU7yI7eMIrIn2u+iDdEGF5Uo3S9iaeGD61Q4kIcby0HEyEX8vO4ZDZ+6N9
 ikPUbiOmWrQlWUPc9d/jm2so7sxOMTWBMXxPRiZHcIyh/mnGJOs9u4EgJD8Bc9CkaeoRCuz
 TYAyeSLzGx+ipWcESiCjZ8wJPL3xg6HlD4bNlUYwO8bJoPCu2kPEVAx/vT9btInGZ2ke9L6
 BUEvJCq5iiLqzjphRTTIPuhytAX5smLBJ4SbA19R5LBzAbCZV9EkicRh4c3W/kqc9vc9IQL
 yy9tslpy27XX2OprO7KcgZtrC4NZksMPSmwpK36u7G36d4Vfv+YwiaRqZ0gMMX5TEFOXrBu
 9xISdCHFvL+OK7CgG4XWUvNenLpBSgw6BDawFYWrFzQLmXGx40m20YHo+AJiHTVpLYB0Dvp
 nWieS2EUM4zSQXXWtAYV70Gvzhe2a04pRP6X9C4DcsKJKu/v247vWwzfGBjKnx0BxF8mVE7
 10ippQH01R8rRd5ubGHInSWakPbCNm/CB5YNVd/r2KXgqzNjir3AJPFSFrwFhzGZZOC7D5f
 oEs7lqSPO8ckXluRccKTnORsSLwLonyAS7t+8YKrkGSixYXtyMeBHgBrimabLv7Y3RvV5le
 9JwRJ7Arzuir1R1esHmuMVXhIg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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

Add support for the SpacemiT K3 DesignWare PCIe host controller
("spacemit,k3-pcie"), ported from the upstream Linux series [1]
(drivers/pci/controller/dwc/pcie-spacemit-k1.c).

The K3 path supports up to 6 PHYs per root port, optional vpcie3v3-supply
slot regulator control (root port with host-bridge fallback), soft reset
and PERST# control via PCIE_CTRL_LOGIC, Gen3 equalization preset setup,
coherency AWCACHE configuration, link status polling via the link AHB
block, ASPM L1 suppression, non-fatal link-down probing, and full
resource teardown on device removal or probe failure.

Link: https://lore.kernel.org/spacemit/20261125041523.242588-1-inochiama@gmail.com/ [1]
Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
 drivers/pci/Kconfig            |   7 +-
 drivers/pci/pcie_dw_spacemit.c | 216 +++++++++++++++++++++++++++++++++
 drivers/pci/pcie_dw_spacemit.h |  16 ++-
 3 files changed, 235 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index c32cf344f81..37f7030a255 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -499,10 +499,11 @@ config PCIE_DW_IMX
 	  iMX SoCs.
 
 config PCIE_DW_SPACEMIT
-	bool "Enable Spacemit K1 PCIe"
+	bool "Enable SpacemiT K1/K3 PCIe"
+	depends on CLK && DM_RESET && PHY
 	select PCIE_DW_COMMON
 	help
-	  Say Y here if you want to enable PCIe controller support on
-	  K1 SoC.
+	  Say Y here if you want to enable DesignWare PCIe host controller
+	  support on SpacemiT K1 and K3 SoCs.
 
 endif
diff --git a/drivers/pci/pcie_dw_spacemit.c b/drivers/pci/pcie_dw_spacemit.c
index a877d484f24..6d89045c7e5 100644
--- a/drivers/pci/pcie_dw_spacemit.c
+++ b/drivers/pci/pcie_dw_spacemit.c
@@ -14,12 +14,14 @@
 #include <dm/ofnode.h>
 #include <dm/read.h>
 #include <generic-phy.h>
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/delay.h>
 #include <linux/kernel.h>
 #include <pci.h>
 #include <pci.h>
+#include <power/regulator.h>
 #include <reset.h>
 
 #include "pcie_dw_common.h"
@@ -50,6 +52,7 @@ struct pcie_dw_spacemit {
 	struct reset_ctl_bulk	rsts;
 	struct phy		phys[SPACEMIT_PCIE_MAX_PHYS];
 	int			phy_count;
+	struct udevice		*vpcie3v3;
 	struct gpio_desc	pwr_on_gpio;
 	int			power_on_status;
 	u32			num_lanes;
@@ -102,6 +105,67 @@ err_exit:
 	return ret;
 }
 
+static void spacemit_pcie_phys_exit(struct pcie_dw_spacemit *pci)
+{
+	int i;
+
+	for (i = pci->phy_count - 1; i >= 0; i--) {
+		generic_phy_power_off(&pci->phys[i]);
+		generic_phy_exit(&pci->phys[i]);
+	}
+}
+
+static int spacemit_pcie_enable_resources(struct pcie_dw_spacemit *pci)
+{
+	int ret;
+
+	ret = clk_enable_bulk(&pci->clks);
+	if (ret) {
+		dev_err(pci->dw.dev, "failed to enable clocks: %d\n", ret);
+		return ret;
+	}
+
+	ret = reset_deassert_bulk(&pci->rsts);
+	if (ret) {
+		dev_err(pci->dw.dev, "failed to deassert resets: %d\n", ret);
+		clk_disable_bulk(&pci->clks);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void spacemit_pcie_disable_resources(struct pcie_dw_spacemit *pci)
+{
+	reset_assert_bulk(&pci->rsts);
+	clk_disable_bulk(&pci->clks);
+}
+
+static int spacemit_pcie_enable_supply(struct pcie_dw_spacemit *pci)
+{
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(DM_REGULATOR) || !pci->vpcie3v3)
+		return 0;
+
+	ret = regulator_set_enable_if_allowed(pci->vpcie3v3, true);
+	if (ret && ret != -ENOSYS) {
+		dev_err(pci->dw.dev, "failed to enable vpcie3v3-supply: %d\n",
+			ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void spacemit_pcie_disable_supply(struct pcie_dw_spacemit *pci)
+{
+	if (!CONFIG_IS_ENABLED(DM_REGULATOR) || !pci->vpcie3v3)
+		return;
+
+	regulator_set_enable_if_allowed(pci->vpcie3v3, false);
+}
+
 static void pcie_dw_configure(struct pcie_dw_spacemit *pci)
 {
 	dw_pcie_dbi_write_enable(&pci->dw, true);
@@ -138,6 +202,13 @@ static bool k1_pcie_is_link_up(struct pcie_dw_spacemit *pci)
 	return val == PORT_LOGIC_LTSSM_STATE_L0;
 }
 
+static bool k3_pcie_is_link_up(struct pcie_dw_spacemit *pci)
+{
+	u32 val = readl(pci->phy_ahb + K1X_PHY_AHB_LINK_STS);
+
+	return (val & SMLH_LINK_UP) && (val & RDLH_LINK_UP);
+}
+
 static bool wait_link_up(struct pcie_dw_spacemit *pci)
 {
 	unsigned long timeout;
@@ -226,6 +297,26 @@ static int spacemit_pcie_parse_port(struct udevice *dev,
 		return -ENODEV;
 	}
 
+	if (CONFIG_IS_ENABLED(DM_REGULATOR)) {
+		struct ofnode_phandle_args args;
+
+		/* Binding places vpcie3v3-supply on the root port; fall back to host bridge */
+		ret = ofnode_parse_phandle_with_args(port, "vpcie3v3-supply",
+						     NULL, 0, 0, &args);
+		if (ret)
+			ret = dev_read_phandle_with_args(dev, "vpcie3v3-supply",
+							 NULL, 0, 0, &args);
+		if (!ret) {
+			ret = uclass_get_device_by_ofnode(UCLASS_REGULATOR,
+							  args.node,
+							  &pci->vpcie3v3);
+			if (ret)
+				dev_warn(dev,
+					 "failed to get vpcie3v3-supply: %d\n",
+					 ret);
+		}
+	}
+
 	return 0;
 }
 
@@ -303,6 +394,120 @@ static int k1_pcie_init(struct pcie_dw_spacemit *pci)
 	return 0;
 }
 
+static void spacemit_pcie_toggle_soft_reset(struct pcie_dw_spacemit *pci)
+{
+	u32 reg;
+
+	reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
+	reg |= PCIE_SOFT_RESET;
+	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
+	/* Read back so that the write has landed before the delay */
+	spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
+
+	mdelay(2);
+
+	reg &= ~PCIE_SOFT_RESET;
+	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
+}
+
+static int k3_pcie_init(struct pcie_dw_spacemit *pci)
+{
+	u32 reg, val;
+	int ret;
+
+	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
+	reg &= ~LTSSM_EN;
+	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+
+	spacemit_pcie_toggle_soft_reset(pci);
+
+	/* Ignore PERST# input and assert PERST# output low */
+	reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
+	reg &= ~K3_PCIE_PERSTN_OUT;
+	reg |= K3_PCIE_IGNORE_PERSTN | K3_PCIE_PERSTN_OE;
+	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
+
+	ret = spacemit_pcie_enable_resources(pci);
+	if (ret)
+		goto err_assert_perst;
+
+	/* Clear pending link interrupt status */
+	val = readl(pci->phy_ahb + K3_PHY_AHB_IRQSTATUS_INTX);
+	writel(val, pci->phy_ahb + K3_PHY_AHB_IRQSTATUS_INTX);
+	val = readl(pci->phy_ahb + K3_PHY_AHB_INTR_STATUS);
+	writel(val, pci->phy_ahb + K3_PHY_AHB_INTR_STATUS);
+	val = readl(pci->phy_ahb + K3_PHY_AHB_INTR_STATUS1);
+	writel(val, pci->phy_ahb + K3_PHY_AHB_INTR_STATUS1);
+
+	ret = spacemit_pcie_enable_supply(pci);
+	if (ret)
+		goto err_disable_res;
+
+	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
+	reg |= PCIE_AUX_PWR_DET;
+	reg &= ~APP_HOLD_PHY_RST;
+	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+
+	ret = spacemit_pcie_phys_init(pci);
+	if (ret)
+		goto err_disable_supply;
+
+	mdelay(PCIE_T_PVPERL_MS);
+
+	/* Deassert fundamental reset (drive PERST# high) */
+	reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
+	reg |= K3_PCIE_PERSTN_OUT | K3_PCIE_PERSTN_OE;
+	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
+
+	/* Request Gen3 equalization preset 7 */
+	val = readl(pci->dw.dbi_base + GEN3_EQ_CTRL);
+	val &= ~GEN3_EQ_CTRL_PSET_REQ_VEC;
+	val |= FIELD_PREP(GEN3_EQ_CTRL_PSET_REQ_VEC, BIT(7));
+	writel(val, pci->dw.dbi_base + GEN3_EQ_CTRL);
+
+	/* Configure master AXI AWCACHE attributes for cacheable DMA */
+	dw_pcie_dbi_write_enable(&pci->dw, true);
+	val = readl(pci->dw.dbi_base + COHERENCY_CTRL3);
+	val &= ~K3_CACHE_MSTR_AWCACHE_MODE;
+	val |= FIELD_PREP(K3_CACHE_MSTR_AWCACHE_MODE,
+			  K3_CACHE_MSTR_AWCACHE_BEHAVIOR);
+	writel(val, pci->dw.dbi_base + COHERENCY_CTRL3);
+	dw_pcie_dbi_write_enable(&pci->dw, false);
+
+	return 0;
+
+err_disable_supply:
+	spacemit_pcie_disable_supply(pci);
+err_disable_res:
+	spacemit_pcie_disable_resources(pci);
+err_assert_perst:
+	reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
+	reg &= ~K3_PCIE_PERSTN_OUT;
+	reg |= K3_PCIE_PERSTN_OE;
+	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
+
+	return ret;
+}
+
+static void k3_pcie_deinit(struct pcie_dw_spacemit *pci)
+{
+	u32 reg;
+
+	reg = spacemit_pcie_readl(pci, PCIECTRL_K1X_CONF_DEVICE_CMD);
+	reg &= ~LTSSM_EN;
+	spacemit_pcie_writel(pci, PCIECTRL_K1X_CONF_DEVICE_CMD, reg);
+
+	/* Assert fundamental reset (drive PERST# low) */
+	reg = spacemit_pcie_readl(pci, PCIE_CTRL_LOGIC);
+	reg &= ~K3_PCIE_PERSTN_OUT;
+	reg |= K3_PCIE_PERSTN_OE;
+	spacemit_pcie_writel(pci, PCIE_CTRL_LOGIC, reg);
+
+	spacemit_pcie_phys_exit(pci);
+	spacemit_pcie_disable_supply(pci);
+	spacemit_pcie_disable_resources(pci);
+}
+
 static int pcie_dw_spacemit_probe(struct udevice *dev)
 {
 	struct pcie_dw_spacemit *pci = dev_get_priv(dev);
@@ -495,8 +700,19 @@ static const struct spacemit_pcie_data k1_pcie_data = {
 	.is_link_up		= k1_pcie_is_link_up,
 };
 
+static const struct spacemit_pcie_data k3_pcie_data = {
+	.device_id		= SPACEMIT_PCIE_DEVICE_ID_K3,
+	.max_phy_count		= SPACEMIT_PCIE_MAX_PHYS,
+	.disable_aspm_l1	= true,
+	.keep_link_down_alive	= true,
+	.init			= k3_pcie_init,
+	.deinit			= k3_pcie_deinit,
+	.is_link_up		= k3_pcie_is_link_up,
+};
+
 static const struct udevice_id pcie_dw_spacemit_ids[] = {
 	{ .compatible = "spacemit,k1-pcie", .data = (ulong)&k1_pcie_data },
+	{ .compatible = "spacemit,k3-pcie", .data = (ulong)&k3_pcie_data },
 	{ }
 };
 
diff --git a/drivers/pci/pcie_dw_spacemit.h b/drivers/pci/pcie_dw_spacemit.h
index 0f9996baa18..3bfa2156235 100644
--- a/drivers/pci/pcie_dw_spacemit.h
+++ b/drivers/pci/pcie_dw_spacemit.h
@@ -26,6 +26,14 @@
 /* Vendor and device IDs */
 #define SPACEMIT_PCIE_VENDOR_ID		0x201f
 #define SPACEMIT_PCIE_DEVICE_ID_K1	0x0001
+#define SPACEMIT_PCIE_DEVICE_ID_K3	0x0002
+
+/* DesignWare DBI registers for K3 */
+#define GEN3_EQ_CTRL			0x8a8
+#define GEN3_EQ_CTRL_PSET_REQ_VEC	GENMASK(23, 8)
+#define COHERENCY_CTRL3			0x8e8
+#define K3_CACHE_MSTR_AWCACHE_MODE	GENMASK(14, 11)
+#define K3_CACHE_MSTR_AWCACHE_BEHAVIOR	0xf
 
 /* APMU PCIe clock/reset/control register (APMU + 0x00) */
 #define PCIECTRL_K1X_CONF_DEVICE_CMD	0x0000
@@ -44,11 +52,17 @@
 #define PCIE_CTRL_LOGIC			0x0004
 #define PCIE_SOFT_RESET			BIT(0)
 #define PCIE_IGNORE_PERSTN		BIT(2)
+#define K3_PCIE_PERSTN_OE		BIT(24)
+#define K3_PCIE_PERSTN_OUT		BIT(25)
+#define K3_PCIE_IGNORE_PERSTN		BIT(31)
 
-/* PHY AHB link status */
+/* PHY AHB link status and interrupt registers */
 #define K1X_PHY_AHB_LINK_STS		0x0004
 #define SMLH_LINK_UP			BIT(1)
 #define RDLH_LINK_UP			BIT(12)
+#define K3_PHY_AHB_IRQSTATUS_INTX	0x0008
+#define K3_PHY_AHB_INTR_STATUS		0x0010
+#define K3_PHY_AHB_INTR_STATUS1		0x0018
 
 /* PHY lane control mask (bits 0-5 in DEVICE_CMD) */
 #define PCIE_PHY_LANE_CTRL_MASK		0x3f
-- 
2.34.1

