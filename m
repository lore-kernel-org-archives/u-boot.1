Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E192F606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o3uYS5OZ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=gIaa/VWA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE9FE822DE;
	Thu, 17 Dec 2026 13:34:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WoG0-hYQg78C; Thu, 17 Dec 2026 13:34:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D47BD822FF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514461;
	b=dR7qVS8VMjXO1I6iIwmk94+cvTqfesG2CQi48sigPHqclobadTAQqUJfEyUWNmLqv5uv
	 FwcwnOS/ql+eG/n+BI7QYClvioCktDm1sHOEg11Kr7wasAq/bzwILqsnlpaw3u1+JxGfx
	 FWTf8sW/GMR6njXjgIQUUn4iuLAvz2CKUCTBdJa1EkrlH/JtHfxuI55F5JzcBUyEFcV4n
	 QCz1SBtEk7es3KVB16j7rBT1oAT2lKvn8SzPThBLCVayMlZSDOysCeqE7oRVpCMauJ+sN
	 eoOi7DnzehJ3fSHE0n9ZGPxfVmS9ruj/I0bl8lCG06NHrOUB8i9oYXnj1ycrrCdvQjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514461;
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
	bh=xbvGigbsABsf6gcITxDj+VKGadc9epHkTDA/BOeg2As=;
	b=RbDp+VFz+gTKc10HArI2V9De8Oa5rbL/e5yIvwPVjU2/zh236KPNx7Pff3OWsbBetil7
	 5gzWA5lO4grO7Rh0zneVEQEyKx+vuCcnwA0btZWpbtNX/2n4NdQdxojiMNgT/Q6ITVGPr
	 dLJfdtsZUNqpbfNupm1dRu8E+9Icwrt3ZmgD/z6GT8uRvBmP+s2YbVO68bD9FDXIp9kt2
	 uqu1BEBzYSockoWbC1XJhuYfyfTv/QtIHk9dMQp8Un9J7pUbfnKCYGrY2jKFN0PWIS3CP
	 ZtqZhPi20xzc5onKjr4An5weom3mbdjlfBtw8b1JegpJhoCvroLhr9Hk+Gc5Kj3yvTA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514461;
	bh=xbvGigbsABsf6gcITxDj+VKGadc9epHkTDA/BOeg2As=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o3uYS5OZGaCqUem3uqvfO51LZxjNPtxzszWSCoumJnhFpPguBGf9epMwmG8IJxTrO
	 NLMiB4WzZ/jiWCqMvrWnIbKt7O7Ku0QafAluajbGsSCloBKRjkMGB2ugmcm7KkZCor
	 GnGHPd8p6mDY2JkCL+NN8I+2uRm9zA0523FJLTf/Q4lu9Z10lJREYmf+Doj9vonfPY
	 TqKqLoE5MIhqc1WBmwAhVpxbHI7EqUlNaS1G74wsn4Oc+uqcyW55VJZ1bTQBXu0TMl
	 EGT+vw8fNPJDX0MeVS+s2VvOk+vnyTQrRzTwVt3t19trWomH1udyb4BGRrPXMG9fuS
	 C7IJcOglJMgVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D47BD822FF;
	Thu, 17 Dec 2026 13:34:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 553771BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4664140CE7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id axQzLmS6qfsD for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:01:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 956D540C3D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=43.155.80.173
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=43.155.80.173;
 helo=bg5.exmail.qq.com; envelope-from=goumin@linux.spacemit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com
 header.a=rsa-sha256 header.s=mxsw2412 header.b=gIaa/VWA
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.155.80.173])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 956D540C3D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797476388;
 bh=xbvGigbsABsf6gcITxDj+VKGadc9epHkTDA/BOeg2As=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=gIaa/VWAuCaEcSt1mZK4zkdJGA163T/xrHGSY3bTwraAzeiApvZAcga4DtMApkiuO
 4ZwIjbDqU2sTR7QRvb6UpFTU3mRlcrb8/nvbK8SqGasTmFgrnFWdUo3ytI5DsoUHmh
 bIT7ivyyOGsfpN2+xvPan9R7iijodqftwmzlGKF0=
X-QQ-mid: esmtpsz19t1797476380t14191f05
X-QQ-Originating-IP: 5cY2aAM3M8VTXlSkFsjyf7QDIc2qNvysqaLOX/huCsk=
Received: from work.tailfc8e48.ts.net ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 17 Dec 2026 10:59:37 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 199030647935472080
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
Subject: [PATCH 1/8] clk: spacemit: k3: Add PCIe DBI clocks
Date: Thu, 17 Dec 2026 10:59:30 +0800
Message-ID: <19348D0E3A82048F+20261217025937.2239726-1-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
References: <275CB84675F30260+20261217025917.2239607-1-goumin@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MWbMgqgvco727C8Lvaix6FGBEZQnhjjfc2MxFmDWuHWRNtOnZpoWWtec
 iDKClnP46tJ4PjQvOGmOyYzWZV1SxxUIRoxDP4ipglSICo7ThL0R/ooIJSpjAuMVHpHoJG5
 wdcfBpzY4qUsLd3UaJjaaprFww4r3Fx6d2s6nS1mnoCPcrjek1ZdxW11GTTIkW4giBRWgui
 GwLLi2KC5gn36nbRX0v3PmFUUSREnJN6ofD5kf0HwBPkS7/qfHzRO7Jc+h/mvVwlmJ6N1ga
 ZRsxI5Dd3ImnD+eFNgZg4apWMJh2o/S+tZU15Iix8I16Pd+hOWw2JlIq4Y0HXOk6FFkETSM
 yPX8ypTYiLyyTbK/rGHfwokBanxe7jG860ECCXG6zs7nhABdZXNn5RVFIFn2RDoo2U6jts1
 75hebEz/f9pdEaXLiBO1NRxryd9osWWDBwVe0/mVQk3RUb6b3fM59PJHtE1KeeBhrjYUxpH
 vNLEqqugFyW5RPA5TixGSOSf2JGIDbXLim0/BR5XvP5EN0UoTyaxVp5TtTWKUhEYePTUuRF
 ZHCxtew/QbDRfDoRIIb/Sl94s5ItXRff3qhojjw6xtkMdQwg51rRv8NZI0RYn66IWzLd+VD
 occVwaQ606f8cl4U0jZ69ykyV6Gef4UQuY+HC4ZMpBDR5JB3hRYJwNwpunTHZBP3AkJ/RfY
 G+36mMU+pJWluxpAXlEuhR55ZDgJtpkKLndYKeQbvmnmXfrZVzFX0/X6Vcfv3jbci/9ouDV
 hFU9DP661+10piEuRFoIdpyouJ6BySJEtT8XC9mB0OPKL4zwAoe0dL3oyu7El3YoJH0U6Ps
 Z1h7x8uFoReFw4mZWN19BVbD7h1HqxTeCDwuvQvV2aon4cwyprUI/Z4P6qmuZvfTVS9u3EK
 CM7jTS0K/nkwvT9sC4/M/Zp0a6mHY89xrowTTzgMNUHzNRBvQTzZASM7vYz6NdxwIvtiO0H
 I7vxy9Fu4Bow+WVy7+9ZyKRHD1XzzwsyfCMiA062FN3Jmt6pWfufqv8v0Xv42QaX8vKtL7e
 DtHxs1iPgf+0lrs7hQvXS1FjWRacptI1T3VcRxjB0ADXmIy0ja+QkC55Cd6KvGt1pRWuVhM
 xqDI2p8T0ksqc8NrhvWx3fWxXeQPi0Spt5EuovDQ4OOt4mu1WE1jVSlJXURtJ/LfXOHf2Xf
 A3b81NwdTwxSVnnd48sJ8c/+Bkl8x2N9Yf/E
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CLK_APMU_PCIE_PORT{A..E}_DBI are defined in the K3 clock binding header
and upstream Linux drivers/clk/spacemit/ccu-k3.c [1], but are not
registered in U-Boot, causing PCIe host controllers referencing them to
fail clock lookup.

Add the five PCIe port A-E DBI gate clocks parented by axi_clk and gated
via BIT(0) of APMU_PCIE_CLK_RES_CTRL_[A..E].

Link: https://git.kernel.org/torvalds/c/e371a77255b8 [1]
Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
 drivers/clk/spacemit/clk-k3.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/clk/spacemit/clk-k3.c b/drivers/clk/spacemit/clk-k3.c
index 5136b4dad74..bc9e999468c 100644
--- a/drivers/clk/spacemit/clk-k3.c
+++ b/drivers/clk/spacemit/clk-k3.c
@@ -1137,22 +1137,32 @@ CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTA_MSTE, pciea_mstr_clk, pciea_mstr_clk, "pll2_
 		APMU_PCIE_CLK_RES_CTRL_A, BIT(2), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTA_SLV, pciea_slv_clk, pciea_slv_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_A, BIT(1), 0);
+CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTA_DBI, pciea_dbi_clk, pciea_dbi_clk, "axi_clk",
+		APMU_PCIE_CLK_RES_CTRL_A, BIT(0), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTB_MSTE, pcieb_mstr_clk, pcieb_mstr_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_B, BIT(2), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTB_SLV, pcieb_slv_clk, pcieb_slv_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_B, BIT(1), 0);
+CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTB_DBI, pcieb_dbi_clk, pcieb_dbi_clk, "axi_clk",
+		APMU_PCIE_CLK_RES_CTRL_B, BIT(0), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTC_MSTE, pciec_mstr_clk, pciec_mstr_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_C, BIT(2), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTC_SLV, pciec_slv_clk, pciec_slv_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_C, BIT(1), 0);
+CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTC_DBI, pciec_dbi_clk, pciec_dbi_clk, "axi_clk",
+		APMU_PCIE_CLK_RES_CTRL_C, BIT(0), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTD_MSTE, pcied_mstr_clk, pcied_mstr_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_D, BIT(2), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTD_SLV, pcied_slv_clk, pcied_slv_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_D, BIT(1), 0);
+CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTD_DBI, pcied_dbi_clk, pcied_dbi_clk, "axi_clk",
+		APMU_PCIE_CLK_RES_CTRL_D, BIT(0), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTE_MSTE, pciee_mstr_clk, pciee_mstr_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_E, BIT(2), 0);
 CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTE_SLV, pciee_slv_clk, pciee_slv_clk, "pll2_d6",
 		APMU_PCIE_CLK_RES_CTRL_E, BIT(1), 0);
+CCU_GATE_DEFINE(CLK_APMU_PCIE_PORTE_DBI, pciee_dbi_clk, pciee_dbi_clk, "axi_clk",
+		APMU_PCIE_CLK_RES_CTRL_E, BIT(0), 0);
 
 static const char * const emac_1588_parents[] = {
 	"clock-24m", "pll2_d24_125",
@@ -1605,14 +1615,19 @@ static struct clk *k3_ccu_apmu_clks[] = {
 	&edp1_pxclk.common.clk,
 	&pciea_mstr_clk.common.clk,
 	&pciea_slv_clk.common.clk,
+	&pciea_dbi_clk.common.clk,
 	&pcieb_mstr_clk.common.clk,
 	&pcieb_slv_clk.common.clk,
+	&pcieb_dbi_clk.common.clk,
 	&pciec_mstr_clk.common.clk,
 	&pciec_slv_clk.common.clk,
+	&pciec_dbi_clk.common.clk,
 	&pcied_mstr_clk.common.clk,
 	&pcied_slv_clk.common.clk,
+	&pcied_dbi_clk.common.clk,
 	&pciee_mstr_clk.common.clk,
 	&pciee_slv_clk.common.clk,
+	&pciee_dbi_clk.common.clk,
 	&emac0_bus_clk.common.clk,
 	&emac0_ref_clk.common.clk,
 	&emac0_1588_clk.common.clk,
-- 
2.34.1

