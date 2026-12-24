Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA659606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wW5aMmQT;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=IPG1TFO0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C237860BFF;
	Thu, 24 Dec 2026 12:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZVM-g4zflWRb; Thu, 24 Dec 2026 12:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2178E60C1E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114227;
	b=A7AtadKP4Pem8Tq0LfsHYZNYExtzUzgXI868TUR4c+cbAhhN7rOlfln+j6zcksD2Whgy
	 TtjRsuZKljJVT/AyE2XTDcREMsJo5KKHvG7UeKzv8VuxHWlPVu6Zu42FXEA49kbz6KSWr
	 iw12QjLae/qAjcSWusP39Y69l3OtPcbNR/XbNLH3+D5WneQB0DJQx4mWZI8lOWmecanr8
	 HlyKrOtnquOwF92CWGB00w6ozhz7hDuo50Z6FFhAwG9ccO9nTyIf4bfPFz7wJAv7Cy5IO
	 bpdVLlM5IzffHcf857Uo6eX+42GfHw2haN/3I3EScxQmtF/vcvNRkiGOvL67u3isjJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YueF6Bl/uW2DGe5Bt63ltVnl51OliZ6zo6Fn6hSCMxI=;
	b=Ih9Ja/Q06+M4+i4gRDCG8L0B15scBWg2IwVfHuh+nIrQ7cyfkeVFvIA0mspllEhyWyeG
	 KqmnTc50E3jSvaG6Mj06lYFHBDuZU+UwIrk3HX37hkt01UfCdxN3Q+eiVY1ccoV7g9Tm5
	 jlfMO1sWsfPfaNrIV+CEhsMtkyx/lR4j26AMZ5V/CuGYPzgQldJXNdb3Uk/4XTfeYXhmw
	 IOku5jSxADUuLseYOcvwa8uwaFj+6DPc0sZC8onH1Iu5IC9SZfkYuICooH/vL+11Uaj4S
	 KXSMsLWhJKkjgW3T84Wsy8ELsfWNRBmTM6tduxf/b7HpfdwL25ya16+xNpCggelWVfw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114227;
	bh=YueF6Bl/uW2DGe5Bt63ltVnl51OliZ6zo6Fn6hSCMxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wW5aMmQT8cVqFk7q6CJed4+oM8QrZHlpCXFtGVK0Ong7sqTLGfcY/ljW3CDjhvPeN
	 8/qJmglA5aI2JobkB3RjTB2Hrbk31PQdvAbrPe+IRIqt+yv3soYg4hR2L8RhLDceVX
	 N34fyfVfybbPTri4QvnfxQyB+BYoSE0Vjgjhp+rdQhvvkkq9OABRy5nPOhQXK/rFUt
	 2C0xhpv2PvYMznlCymBtlODKNFa+w5+ywHK9vqKvyM6DxfmBCXjiSlkaTPEjoonT2n
	 psJ8kugYeSKs1vJYsPsdkXQdZoQufOW8yvDjslyJ8hVMVsozyj3ursBgDi59xRy9w8
	 CM8IGDXoBQMZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2178E60C1E;
	Thu, 24 Dec 2026 12:10:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E6D133A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B06FC811F0
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8uZD2gZw65bX for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 36DFC8112F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=IPG1TFO0
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 36DFC8112F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:16 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso1164290f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114215; x=1798719015;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YueF6Bl/uW2DGe5Bt63ltVnl51OliZ6zo6Fn6hSCMxI=;
 b=IPG1TFO0ijUsh1ke7wCPdtaKKovXWzcRgdgOEgmW5QtPb2ljLovjFGVi8t3ZNEkuzz
 ihepm13r9p838pubMUEZlhf0LwmQK/CV00HJTAKdVslvZr1R1YsRUiWIlWZzn1eoufjD
 lnmXdG0RS1qRCx4Ye9J8mJpPxo83XtzreXUMGvJXl/ZEcFwNVQX9Kyr8w1GmmhPpKCAi
 yjjXa+LvcJi907ajBzcMIkP9XhRaWhJaXIfHEEbZZqX4VnKK/eWmORjDPGq+ybvy/73y
 ROR/FqPzb+c6ooNLkFqpVzu7yidb+zBGeRgHbhoChZulUynqvW34mXp9/kvIpGuRWSyr
 9IFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114215; x=1798719015;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YueF6Bl/uW2DGe5Bt63ltVnl51OliZ6zo6Fn6hSCMxI=;
 b=cKX8syE8VogcWs4gd8ZIR20Bynd5itQ0kP0GszvLq29j4Dxzok15Tcrvr+2mTLggJI
 uEIVs++4yIMkAI0MmiNuhBEGaTuvi8cgyidCJSz5FuQNgo/TG7wxmBiWeZeUIbt6PoIy
 P9Dx57NGB301TCGr+3NW+l9h4GdCXPkE7lWFz9RZ7cl3hobKAEPIZuWeXQq9NGd7NFCc
 r7RaLkReivKkMyW2Xn6YZdf+sV79Xm063Tp7Uz2T4KimfIfH/LaUwiWt9Mz77JVuiUVO
 6lcqgTOl7rjGdrtZZdbcJhrogmgQhyTbcTkijG2goDfYkNkMGvIC+GH2SoxRPv7n1M7Z
 nJoA==
X-Forwarded-Encrypted: i=1;
 AL+hErHOUYH6cv4bhMsw+Xh/bdW9wAzZWUfh/65siIkclIje3EJOIpwhfUw/XIfn8QtBF/lesYA1bFg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEYf0jPz2e5xXZBPFNjAEE7voc8x7bT7NKTwyRLTgt5jMTUNC26
 qeA/LOZeiDCnOV1SJFXh15WuiK9FHUZDaFEnQ4dnsE129BEBRTPd0X4aTnG+EdA22go=
X-Gm-Gg: AZFdTZdL/8aMn09QfLFLHbIFxDXRagDupm+RaZobHtgh8ksjvcKXBz9ElAj1DbqZViW
 J6f0QnLGmG6CDKrpP4tITrc8PEaQBrW2iLgdI9bvd7eupGHtRAmvZd0HVGB6u4LERI2DqCUxnAW
 odM40BFZl/FHY+jDj6EFaAbQuUL17pt2ckKMcD61i7Wu/0KRRvUUuJwgS4/pDu4mTQR1LzkcReD
 E757fvb9mr57yL8doGuOMp896C8EA1yeh+stfGxY9O2U9NDf2Q4RSlP1pN6lU5RzOu6LRmN/IpR
 f7dsJSq3caKMAmpBNCvad1yzv6k0/LWtoZCHPSPRgMMpfltQtEWZET8kj77HpVJj0TCHpVdS/gn
 wFzAmlGrv3DiRLzya4EqZTQk1ml+fCmIVR0XTO2YDdOZ4qVIL8iyc4zes37xMD6LePkZw+yn87V
 FsYeUcgl8HrczoS1hkecNxfyxAogdnUhdJagPNrMnjf0pUfjYCFOfccTyYzB9TlIJCB3Jxl545i
 d7fn0bGa3MleC3lzXyLFfV3x8uJKxm+LHorp+8JIzz9JHXDUltCxoV+BsqtC80jNJKpEfvL+LDm
 HjDBvMX4QFGD43z2AuoLr3T90fF4XBPGtbdvfOPzeICu9fPXsLTSHs3cXIKGFKpEysGsk3VcD+L
 wGJXLbjPzPJlua3f+q1NzZ5VOPF/ZmxuHdR8cX4vAdO2OxMErN6ryXyNH6A8I2qzc5IfbK+I2AO
 wktYxbQJYERd+0t+WpdjixKiZ04ZK679gKZEwZrY13p8Jn4rvkZAPdUL86zoiU
X-Received: by 2002:a05:6000:260b:b0:4f1:44a9:19b with SMTP id
 ffacd0b85a97d-4f144a90af0mr8009670f8f.9.1798114214798; 
 Thu, 24 Dec 2026 04:10:14 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:14 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 04/13] clk: add Microchip LAN966x and LAN969x support
Date: Thu, 24 Dec 2026 13:08:27 +0100
Message-ID: <20261224121002.254921-5-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Import clock driver for Microchip LAN966x and LAN969x SoC-s from the vendor
U-Boot as it is based on the upstream Linux driver.

Expose generated clock rates and clock enable state through clk dump.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Add a clk dump callback for LAN966x and LAN969x generated clock
  rates and clock enable state.
- Fix pointer spacing and expand the Kconfig help.

Changes in v2:
- Patch unchanged.

 drivers/clk/Makefile                |   2 +-
 drivers/clk/microchip/Kconfig       |   8 +
 drivers/clk/microchip/Makefile      |   3 +-
 drivers/clk/microchip/clk-lan966x.c | 245 ++++++++++++++++++++++++++++
 4 files changed, 256 insertions(+), 2 deletions(-)
 create mode 100644 drivers/clk/microchip/clk-lan966x.c

diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 4b241a9240a..7aeee7582d8 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -39,7 +39,7 @@ obj-$(CONFIG_CLK_EXYNOS) += exynos/
 obj-$(CONFIG_CLK_HSDK) += clk-hsdk-cgu.o
 obj-$(CONFIG_CLK_K210) += clk_k210.o
 obj-$(CONFIG_CLK_MPC83XX) += mpc83xx_clk.o
-obj-$(CONFIG_CLK_MPFS) += microchip/
+obj-y += microchip/
 obj-$(CONFIG_CLK_MVEBU) += mvebu/
 obj-$(CONFIG_CLK_OCTEON) += clk_octeon.o
 obj-$(CONFIG_CLK_OWL) += owl/
diff --git a/drivers/clk/microchip/Kconfig b/drivers/clk/microchip/Kconfig
index 6ac7c9c5654..350be484181 100644
--- a/drivers/clk/microchip/Kconfig
+++ b/drivers/clk/microchip/Kconfig
@@ -1,3 +1,11 @@
+config CLK_LAN966X
+	bool "Microchip LAN966X and LAN969X clock support"
+	depends on ARCH_MICROCHIPSW
+	depends on CLK
+	help
+	  Enable the generated and gated peripheral clocks on the
+	  Microchip LAN966x and LAN969x SoCs.
+
 config CLK_MPFS
 	bool "Clock support for Microchip PolarFire SoC"
 	depends on CLK && CLK_CCF
diff --git a/drivers/clk/microchip/Makefile b/drivers/clk/microchip/Makefile
index 329b2c0c93f..bce4cbebd69 100644
--- a/drivers/clk/microchip/Makefile
+++ b/drivers/clk/microchip/Makefile
@@ -1 +1,2 @@
-obj-y += mpfs_clk.o mpfs_clk_cfg.o mpfs_clk_periph.o mpfs_clk_msspll.o
+obj-$(CONFIG_CLK_LAN966X) += clk-lan966x.o
+obj-$(CONFIG_CLK_MPFS) += += mpfs_clk.o mpfs_clk_cfg.o mpfs_clk_periph.o mpfs_clk_msspll.o
diff --git a/drivers/clk/microchip/clk-lan966x.c b/drivers/clk/microchip/clk-lan966x.c
new file mode 100644
index 00000000000..f8665c788b4
--- /dev/null
+++ b/drivers/clk/microchip/clk-lan966x.c
@@ -0,0 +1,245 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <asm/io.h>
+#include <clk-uclass.h>
+#include <div64.h>
+#include <dm.h>
+#include <regmap.h>
+#include <syscon.h>
+#include <linux/bitfield.h>
+
+#define GCK_ENA         BIT(0)
+#define GCK_SRC_SEL     GENMASK(9, 8)
+#define GCK_PRESCALER   GENMASK(23, 16)
+
+struct lan966x_soc_clk_gate_desc {
+	const char *name;
+	int bit_idx;
+};
+
+static const struct lan966x_soc_clk_gate_desc lan966x_clk_gate_desc[] = {
+	{ "uhphs", 11 },
+	{ "udphs", 10 },
+	{ "mcramc", 9 },
+	{ "hmatrix", 8 },
+	{ }
+};
+
+static const struct lan966x_soc_clk_gate_desc lan969x_clk_gate_desc[] = {
+	{ "usb_drd", 10 },
+	{ "mcramc", 9 },
+	{ "hmatrix", 8 },
+	{ }
+};
+
+/* Generated clock names in clock ID order. */
+static const char *const lan966x_gck_names[] = {
+	"qspi0", "qspi1", "qspi2", "sdmmc0", "pi", "mcan0", "mcan1",
+	"flexcom0", "flexcom1", "flexcom2", "flexcom3", "flexcom4",
+	"timer", "usb_refclk",
+};
+
+static const char *const lan969x_gck_names[] = {
+	"qspi0", "qspi2", "sdmmc0", "sdmmc1", "mcan0", "mcan1",
+	"flexcom0", "flexcom1", "flexcom2", "flexcom3", "timer", "usb_refclk",
+};
+
+struct lan966x_clk {
+	void *base;
+	void *gate;
+	int clk_cnt;
+	int clk_gate_cnt;
+	const char *const *gck_names;
+	const struct lan966x_soc_clk_gate_desc *clk_gate_desc;
+	ulong parent_rate;
+};
+
+struct lan966x_driver_data {
+	int clk_cnt;
+	int clk_gate_cnt;
+	const char *const *gck_names;
+	const struct lan966x_soc_clk_gate_desc *clk_gate_desc;
+	ulong parent_rate;
+};
+
+static struct lan966x_driver_data lan966x_data = {
+	.clk_cnt = ARRAY_SIZE(lan966x_gck_names),
+	.clk_gate_cnt = 4,
+	.gck_names = lan966x_gck_names,
+	.clk_gate_desc = lan966x_clk_gate_desc,
+	.parent_rate = 600000000,
+};
+
+static struct lan966x_driver_data lan969x_data = {
+	.clk_cnt = ARRAY_SIZE(lan969x_gck_names),
+	.clk_gate_cnt = 3,
+	.gck_names = lan969x_gck_names,
+	.clk_gate_desc = lan969x_clk_gate_desc,
+	.parent_rate = 1000000000,
+};
+
+static void *lan966x_clk_ctlreg(struct lan966x_clk *gck, u8 id)
+{
+	return gck->base + (id * sizeof(u32));
+}
+
+static ulong lan966x_clk_set_rate(struct clk *clk, ulong rate)
+{
+	struct lan966x_clk *gck = dev_get_priv(clk->dev);
+	unsigned long parent_rate = gck->parent_rate;
+	u32 div;
+
+	if (clk->id >= gck->clk_cnt)
+		return -ENODEV;
+
+	if (rate == 0)
+		return -EINVAL;
+
+	/* Calc divisor */
+	div = DIV_ROUND_CLOSEST(parent_rate, rate);
+
+	/* Set src, prescaler */
+	clrsetbits_le32(lan966x_clk_ctlreg(gck, clk->id),
+			GCK_SRC_SEL | GCK_PRESCALER,
+			/* Select CPU_CLK as source always */
+			FIELD_PREP(GCK_SRC_SEL, 0x0) |
+			/* Divisor - 1 */
+			FIELD_PREP(GCK_PRESCALER, (div - 1)));
+
+	return 0;
+}
+
+static ulong lan966x_gck_rate(struct lan966x_clk *gck, u32 val)
+{
+	return gck->parent_rate / (1 + FIELD_GET(GCK_PRESCALER, val));
+}
+
+static ulong lan966x_clk_get_rate(struct clk *clk)
+{
+	struct lan966x_clk *gck = dev_get_priv(clk->dev);
+
+	if (clk->id >= gck->clk_cnt)
+		return -ENODEV;
+
+	return lan966x_gck_rate(gck, readl(lan966x_clk_ctlreg(gck, clk->id)));
+}
+
+static int lan966x_clk_enable(struct clk *clk)
+{
+	struct lan966x_clk *gck = dev_get_priv(clk->dev);
+
+	if (clk->id >= gck->clk_cnt) {
+		/* If there are no gate clock then this is not allowed */
+		if (!gck->gate)
+			return -ENODEV;
+
+		if (clk->id >= gck->clk_cnt + gck->clk_gate_cnt)
+			return -ENODEV;
+
+		setbits_le32(gck->gate,
+			     BIT(gck->clk_gate_desc[clk->id - gck->clk_cnt].bit_idx));
+
+		return 0;
+	}
+
+	setbits_le32(lan966x_clk_ctlreg(gck, clk->id), GCK_ENA);
+
+	return 0;
+}
+
+static int lan966x_clk_disable(struct clk *clk)
+{
+	struct lan966x_clk *gck = dev_get_priv(clk->dev);
+
+	if (clk->id >= gck->clk_cnt) {
+		/* If there are no gate clock then this is not allowed */
+		if (!gck->gate)
+			return -ENODEV;
+
+		if (clk->id >= gck->clk_cnt + gck->clk_gate_cnt)
+			return -ENODEV;
+
+		clrbits_le32(gck->gate, BIT(gck->clk_gate_desc[clk->id - gck->clk_cnt].bit_idx));
+
+		return 0;
+	}
+
+	clrbits_le32(lan966x_clk_ctlreg(gck, clk->id), GCK_ENA);
+
+	return 0;
+}
+
+static int lan966x_clk_probe(struct udevice *dev)
+{
+	struct lan966x_clk *priv = dev_get_priv(dev);
+	const struct lan966x_driver_data *data;
+
+	priv->base = dev_remap_addr(dev);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	priv->gate = dev_remap_addr_index(dev, 1);
+
+	/* Get clock count for target device */
+	data = (const struct lan966x_driver_data *)dev_get_driver_data(dev);
+	priv->clk_cnt = data->clk_cnt;
+	priv->clk_gate_cnt = data->clk_gate_cnt;
+	priv->gck_names = data->gck_names;
+	priv->clk_gate_desc = data->clk_gate_desc;
+	priv->parent_rate = data->parent_rate;
+
+	return 0;
+}
+
+static void lan966x_clk_dump(struct udevice *dev)
+{
+	struct lan966x_clk *gck = dev_get_priv(dev);
+	u32 val, src;
+	int i;
+
+	printf(" ID  %-12s %12s  %s\n", "Name", "Rate (Hz)", "Enabled");
+	for (i = 0; i < gck->clk_cnt; i++) {
+		val = readl(lan966x_clk_ctlreg(gck, i));
+		src = FIELD_GET(GCK_SRC_SEL, val);
+		printf(" %2d  %-12s ", i, gck->gck_names[i]);
+		if (!src)
+			printf("%12lu", lan966x_gck_rate(gck, val));
+		else
+			printf("%12s", "-");
+		printf("  %s\n", val & GCK_ENA ? "yes" : "no");
+	}
+
+	if (!gck->gate)
+		return;
+
+	val = readl(gck->gate);
+	for (i = 0; i < gck->clk_gate_cnt; i++) {
+		const struct lan966x_soc_clk_gate_desc *gate = &gck->clk_gate_desc[i];
+
+		printf(" %2d  %-12s %12s  %s\n", gck->clk_cnt + i, gate->name, "-",
+		       val & BIT(gate->bit_idx) ? "yes" : "no");
+	}
+}
+
+static struct clk_ops lan966x_clk_ops = {
+	.disable	= lan966x_clk_disable,
+	.enable		= lan966x_clk_enable,
+	.get_rate	= lan966x_clk_get_rate,
+	.set_rate	= lan966x_clk_set_rate,
+	.dump		= lan966x_clk_dump,
+};
+
+static const struct udevice_id lan966x_clk_ids[] = {
+	{ .compatible = "microchip,lan966x-gck", .data = (unsigned long)&lan966x_data },
+	{ .compatible = "microchip,lan9691-gck", .data = (unsigned long)&lan969x_data },
+	{ }
+};
+
+U_BOOT_DRIVER(lan966x_clk) = {
+	.name		= "lan966x_clk",
+	.id		= UCLASS_CLK,
+	.of_match	= lan966x_clk_ids,
+	.priv_auto	= sizeof(struct lan966x_clk),
+	.ops		= &lan966x_clk_ops,
+	.probe		= lan966x_clk_probe,
+};
-- 
2.56.1

