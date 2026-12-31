Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088EC606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZeQhpdG1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kF2VFPtT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C315A40681;
	Fri,  1 Jan 2027 01:46:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aRm0QfYgniqS; Fri,  1 Jan 2027 01:46:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 767CA4067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767981;
	b=J3ulQMhWZBFuwSYku2ac+bTO93zC7lkPHQ/8tOdKZArf/psQwn35dFB3BoQAf8NB+5R+
	 8oXNhw7ZwDgRR2Mup+FVYdd2BIQvQgY0vlP0dJZrpHvIjHKlBq97OGatAy+ae0jliFht7
	 6zDThjLxuX+O7W4O4fgMwk51/uPbmZXhH33TzWUhHww6Ltc/ZM7AIQmtBH53bOpxbJ0U3
	 gdglDZyZ/9dBCsS/8ITwpTfi0nvaat+euLSmUhelSYRDAZ9iobpeYSSY//GB9VMQaIDMM
	 w/MCpAcYzHQMRXe9ogwe/5+06II6G3ymDFMMp96E9QmstFCjuBEazLmwFuzPRqpfWJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767981;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=uOK4OGclq1Koyq8DHbp4fwOzBPUoRQuoiSgYRfQrPTM=;
	b=sPAcgLXLbhKE6RRgcFUUO7iyVHLxNKF+hiOUUzXXnN+XD0XMsuXNmcSvIEMWa6lowybU
	 VOEomFAMvTXiaCaNrJr8b+207t2ViE4f/ezaM59RAfkRkika9ggF+mimYmufOnAETCPNV
	 aKCZ09va+UfRuF77jsYN0ZaTJNwduCFdmPZuIpZeKaFOppDdmyaR53XehKkbLoGuqtbHD
	 Dgl8OjBQiF2hGnuRZA+5acF/0AIMS2zfjEl0WunKJaNc/mak2OHb5ALbzydsMoRwlPBFP
	 PA0MhFy6OmR9T4Fju4l2px2Eb/1mHlQ32XE3Je5rbKTmqbfQvNUNIuQwvbFNu2bvQ3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767980;
	bh=uOK4OGclq1Koyq8DHbp4fwOzBPUoRQuoiSgYRfQrPTM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ZeQhpdG1QShT0OPGdlnV6ycmj0GnJRt6zskWP4svGCE03FM86YfWGIkxRYV9iqIlE
	 3lm2/5H7QwhyGQ0Q9ZpodwoOyb18t1durkvNp89cNB4JpvrNYG5dAtqyg5h5ENlSMH
	 Jsrj8uG4OWsU1RipnSQoL/9O4m3wFKK3Ntpm6RXRvB4w6/v7qt3dUYt1xKuNW+ySk0
	 fXbs6m8xhTv996bJv9RWiGmuszmbVdlgSMiaDYCFkfkEdm9iCJVCQyTXIkyDdCxdY2
	 MSUFFKemG+ZWGDQPPO1e9Xp9qTHc+F4YP9LRVILw/Fe43A6CqWUIl1LyL2tS3vkWf1
	 iE6p42NK9Cm7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 767CA4067A;
	Fri,  1 Jan 2027 01:46:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 56E3643
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 51126605CE
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6vv6bxkg1nM3 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 55657605C9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kF2VFPtT
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55657605C9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EE92160F30;
 Thu, 31 Dec 2026 19:23:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 16AEE1F000CA;
 Thu, 31 Dec 2026 19:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744992;
 bh=uOK4OGclq1Koyq8DHbp4fwOzBPUoRQuoiSgYRfQrPTM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=kF2VFPtTMRwyIbUuTXVW/gkobT/u4U22cs8Ewgc5SAJKP/CpcXS36i4uslPUSqUdK
 Opykp+LYc1cep6b/tMsFUk+8sFPY40CDcV04CXXQizmCD3aVBsJhhX1rEU5wB0cZtP
 mIiyMRd/mzg3mvy9t8irdeHHb/5rh1zd7TtcJ4gEPPYU0j+7+czq2EZmCEC/Q+yNS9
 XGFAFbwcxtVK2f054ZdpS2uOvUgH0k05uWCJRzMYRkuUWI1lpYsiC84RK/jpkv6+eM
 xCZDgkarNs8aR0bLNM0v0nbWLR7dRl6RTKLWYXDGQF3VjuT+2PEbv5KPllYbk1hIh6
 3FNO18un/oVuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9F29754E87;
 Thu, 31 Dec 2026 19:23:11 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:06 +0100
Subject: [PATCH v3 01/14] clk: rockchip: rk3399: add the clocks the DSI and
 VOP paths need
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-1-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=4764;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=DWL+6Sb0UKHtaRyFNRn/U6dVyi+umy67me0dzhefWiA=;
 b=1Xyv8Za/f93AljvTcIpACsok8efw/QFu5LVAui5X3g9lfeYoZ9NX2rMMXIRt8YmINsTwqLuT0
 08FVOFnNxqiDmZNmVRPfN8nUVW+GWVtJmg1FQd9U0Cx/oQTbYn6wkrY
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Handle SCLK_DPHY_PLL (fixed 24MHz), set_rate for ACLK_VOP0 and
HCLK_VOP0. Add enable/disable for SCLK_DPHY_TX0_CFG and PCLK_VIO_GRF.

Implement set_parent for the VOP dclks, so that the assigned-clock-parents
of the VOPs are applied instead of failing the probe: the dclk divider
selects VPLL, CPLL or GPLL, and the dclk selects the divider or the
fractional divider. The rate is still set by rk3399_vop_set_clk().

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/clk/rockchip/clk_rk3399.c | 88 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/drivers/clk/rockchip/clk_rk3399.c b/drivers/clk/rockchip/clk_rk3399.c
index 6e87db18be0..640d91facb9 100644
--- a/drivers/clk/rockchip/clk_rk3399.c
+++ b/drivers/clk/rockchip/clk_rk3399.c
@@ -231,7 +231,10 @@ enum {
 	DCLK_VOP_DCLK_SEL_DIVOUT        = 0,
 	DCLK_VOP_PLL_SEL_SHIFT          = 8,
 	DCLK_VOP_PLL_SEL_MASK           = 3 << DCLK_VOP_PLL_SEL_SHIFT,
+	DCLK_VOP_DCLK_SEL_FRAC          = 1,
 	DCLK_VOP_PLL_SEL_VPLL           = 0,
+	DCLK_VOP_PLL_SEL_CPLL           = 1,
+	DCLK_VOP_PLL_SEL_GPLL           = 2,
 	DCLK_VOP_DIV_CON_MASK           = 0xff,
 	DCLK_VOP_DIV_CON_SHIFT          = 0,
 
@@ -977,6 +980,7 @@ static ulong rk3399_clk_get_rate(struct clk *clk)
 	case SCLK_UART3:
 	case SCLK_USB3OTG0_REF:
 	case SCLK_USB3OTG1_REF:
+	case SCLK_DPHY_PLL:
 		return OSC_HZ;
 	case PCLK_HDMI_CTRL:
 		break;
@@ -1064,6 +1068,8 @@ static ulong rk3399_clk_set_rate(struct clk *clk, ulong rate)
 	case DCLK_VOP1:
 		ret = rk3399_vop_set_clk(priv->cru, clk->id, rate);
 		break;
+	case ACLK_VOP0:
+	case HCLK_VOP0:
 	case ACLK_VOP1:
 	case HCLK_VOP1:
 	case HCLK_SD:
@@ -1160,6 +1166,71 @@ static int __maybe_unused rk3399_pciephy_set_parent(struct clk *clk,
 	return -EINVAL;
 }
 
+/*
+ * The dclk of a VOP comes from a divider, fed by VPLL, CPLL or GPLL, or from
+ * a fractional divider. This only selects the parents, the rate is set by
+ * rk3399_vop_set_clk().
+ */
+static int __maybe_unused rk3399_vop_set_parent(struct clk *clk,
+						struct clk *parent)
+{
+	struct rk3399_clk_priv *priv = dev_get_priv(clk->dev);
+	void *reg;
+	ulong div_id, frac_id;
+	u32 sel;
+
+	if (parent->dev != clk->dev)
+		return -EINVAL;
+
+	switch (clk->id) {
+	case DCLK_VOP0_DIV:
+	case DCLK_VOP0:
+		reg = &priv->cru->clksel_con[49];
+		div_id = DCLK_VOP0_DIV;
+		frac_id = DCLK_VOP0_FRAC;
+		break;
+	case DCLK_VOP1_DIV:
+	case DCLK_VOP1:
+		reg = &priv->cru->clksel_con[50];
+		div_id = DCLK_VOP1_DIV;
+		frac_id = DCLK_VOP1_FRAC;
+		break;
+	default:
+		return -ENOENT;
+	}
+
+	if (clk->id == div_id) {
+		switch (parent->id) {
+		case PLL_VPLL:
+			sel = DCLK_VOP_PLL_SEL_VPLL;
+			break;
+		case PLL_CPLL:
+			sel = DCLK_VOP_PLL_SEL_CPLL;
+			break;
+		case PLL_GPLL:
+			sel = DCLK_VOP_PLL_SEL_GPLL;
+			break;
+		default:
+			return -EINVAL;
+		}
+		rk_clrsetreg(reg, DCLK_VOP_PLL_SEL_MASK,
+			     sel << DCLK_VOP_PLL_SEL_SHIFT);
+		return 0;
+	}
+
+	if (parent->id == div_id)
+		sel = DCLK_VOP_DCLK_SEL_DIVOUT;
+	else if (parent->id == frac_id)
+		sel = DCLK_VOP_DCLK_SEL_FRAC;
+	else
+		return -EINVAL;
+
+	rk_clrsetreg(reg, DCLK_VOP_DCLK_SEL_MASK,
+		     sel << DCLK_VOP_DCLK_SEL_SHIFT);
+
+	return 0;
+}
+
 static int __maybe_unused rk3399_clk_set_parent(struct clk *clk,
 						struct clk *parent)
 {
@@ -1168,6 +1239,11 @@ static int __maybe_unused rk3399_clk_set_parent(struct clk *clk,
 		return rk3399_gmac_set_parent(clk, parent);
 	case SCLK_PCIEPHY_REF:
 		return rk3399_pciephy_set_parent(clk, parent);
+	case DCLK_VOP1_DIV:
+	case DCLK_VOP0_DIV:
+	case DCLK_VOP1:
+	case DCLK_VOP0:
+		return rk3399_vop_set_parent(clk, parent);
 	}
 
 	debug("%s: unsupported clk %ld\n", __func__, clk->id);
@@ -1261,6 +1337,12 @@ static int rk3399_clk_enable(struct clk *clk)
 		if (readl(&priv->cru->clksel_con[18]) & BIT(10))
 			rk_clrreg(&priv->cru->clkgate_con[12], BIT(6));
 		break;
+	case SCLK_DPHY_TX0_CFG:
+		rk_clrreg(&priv->cru->clkgate_con[21], BIT(1));
+		break;
+	case PCLK_VIO_GRF:
+		rk_clrreg(&priv->cru->clkgate_con[29], BIT(12));
+		break;
 	default:
 		debug("%s: unsupported clk %ld\n", __func__, clk->id);
 		return -ENOENT;
@@ -1356,6 +1438,12 @@ static int rk3399_clk_disable(struct clk *clk)
 		if (readl(&priv->cru->clksel_con[18]) & BIT(10))
 			rk_setreg(&priv->cru->clkgate_con[12], BIT(6));
 		break;
+	case SCLK_DPHY_TX0_CFG:
+		rk_setreg(&priv->cru->clkgate_con[21], BIT(1));
+		break;
+	case PCLK_VIO_GRF:
+		rk_setreg(&priv->cru->clkgate_con[29], BIT(12));
+		break;
 	default:
 		debug("%s: unsupported clk %ld\n", __func__, clk->id);
 		return -ENOENT;

-- 
2.56.1


