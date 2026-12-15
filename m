Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BAE606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m36dN+Oy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIGSDOa2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA9CF40CC1;
	Tue, 15 Dec 2026 17:16:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IWnzelteXCdu; Tue, 15 Dec 2026 17:16:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CE2840D91
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797354995;
	b=eyp+zywY03hDzNq9rGNqob91ElrQ1zYDHgWBFJTalpStq0rELXHvGSqAzuUGzT8IZENG
	 r6eKisAk204bH3cfCx76MmwGy8korSFSg2E7wY4CUx/ky8BWVAjweSZkHe4qfLlqb5r/z
	 5S6BEFxCcpxbWF+XyaFqx8ZKlqy8gw5enUg0GfDodebXmvMbxRb3DFDzyFUzaITMoWDcv
	 OCaiG0RY7WiW5kx5l4SxDwgYRYc99oJx52t0Bp0EpW+8eozYbjgucsYWvZMNyn5eKbKXA
	 5wRsArJnJJgM/4HrUmMV+W66NMNJichWWwznr8pdbvMHvntgkL3tBxS6RRp5dHEEUPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797354995;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a7O1cm64a6dWvyo6Yb6XLILI/P1m1caE/EUZxT7c1dM=;
	b=rCAEt4/dEvciln81z2dqjdl8OwKyegysoEGFPtZ4FSrSwjbUn5NIYN/UdKX5Vs4zTsDK
	 TmKtB3qByZXZREH8Jra6t4IJgxtfnG5JlIxQ0Q2lZdYiKMzzdCOFM7fPMXUe1w9hgbNTp
	 +mfdFfKTEyFbEfDZ8p1pNej6mXD77F/2Kdo7OzyNTvoP85QFLDYoy2fxYm234oC2lzyNe
	 ILGHx2XGOty3YHjTX3QdHAN0EGYEOzCo8fq0WyKmhKOMcKCVDS69ngAuwW1vrSNNxwCwI
	 Vvxz/SJ6V8EWv4+n5PojP1j53eRIP6P5I50Mg6bbnaWYe8+My2icN457CXCYQZ+5uqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797354995;
	bh=a7O1cm64a6dWvyo6Yb6XLILI/P1m1caE/EUZxT7c1dM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m36dN+OyUC+KqBF1c5ZxwgqCmIJSDlIFv2dq04yGFRD8MIyo6PAMGQwWf0OVFMCPa
	 CZloMD1uu8YK2+rwCSTm3Pl9mnttc4XS0GYc5fnop9+fDHA2BboJFh9ws8o1IgC2um
	 xQEociUZLNmeoQ+qZ/Wu5mcw1WNkeb/93rgZWAVYSSHx5z5JBAoBkU+fdz6DjzXBv9
	 vThwRReh1hzqvJh19De2WNtgHYLqPsWVkX0iuOuCDimHF9NnQpnl/PKpeDcINMXkxk
	 K0rkbOWY+8OfUT2prukarfM5r4ZQ6Obw4isK1qQ8bjjR6QkJsuiz29B9/ntefc6GiT
	 r+DZJUZFv+vTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6CE2840D91;
	Tue, 15 Dec 2026 17:16:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4152B4AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 28268817D3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QrZ2L8m8e2yi for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F0F5580FDD
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=HIGSDOa2
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F0F5580FDD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4E29E40967;
 Tue, 15 Dec 2026 17:16:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B59E1F00936;
 Tue, 15 Dec 2026 17:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354990;
 bh=a7O1cm64a6dWvyo6Yb6XLILI/P1m1caE/EUZxT7c1dM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=HIGSDOa2Gdpp3qFWSIh3Mh0Ap9JNf/DeOTofj1R3wYmNKtyVV5zuTCxYu/fFFTsUY
 KdmjDKFkQ3soyftVnaDciVAcaWOOTqZVULpZDXC7BHPJK9HBGDpN8jladrrs47tvdQ
 vtyi0/9oLFxiFeAoksupxwg5hW7fm627lEGC+TDnndh2nJhosS1LN2He4bFIf8Sxsv
 LUJpPDIHLrxFx7QmSjPJx0toKYCWa1E4WQXAABhZ03sKFxCPh/a3uk+pQo/fANAbPz
 quem+cW7ov5J31Bt/AHZHgHnxP5wNiZQDWYKkyQCHE8rnXF8wGmfum5oolrCG9GA1r
 Cw9ICloY0RLHA==
From: Conor Dooley <conor@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: conor@kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Subject: [PATCH v1 4/5] pinctrl: add polarfire soc mssio pinctrl driver
Date: Tue, 15 Dec 2026 17:16:04 +0000
Message-ID: <20261215171608.2884526-5-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215171608.2884526-1-conor@kernel.org>
References: <20261215171608.2884526-1-conor@kernel.org>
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

On Polarfire SoC, the Bank 2 and Bank 4 IOs connected to the
Multiprocessor Subsystem (MSS) are controlled by IOMUX_CRs 1 through 6,
which determine what function in routed to them, and
MSSIO_BANK#_IO_CFG_CRs, which determine the configuration of each pin.

Add a driver for this pin controller, including several custom
properties that reflect aspects of the MSS's configuration.

Reuse the Kconfig option for iomux0, since controlling MSSIOs without
iomux0 routing a function to the MSSIOs in question is pointless, and
routing a function to the MSSIOs is equally unhelpful if none of them
are configured to make use of that function.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 board/microchip/mpfs_generic/mpfs_generic.c   |   2 +-
 drivers/pinctrl/microchip/Kconfig             |   1 +
 drivers/pinctrl/microchip/Makefile            |   1 +
 .../pinctrl/microchip/pinctrl-mpfs-mssio.c    | 483 ++++++++++++++++++
 4 files changed, 486 insertions(+), 1 deletion(-)
 create mode 100644 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c

diff --git a/board/microchip/mpfs_generic/mpfs_generic.c b/board/microchip/mpfs_generic/mpfs_generic.c
index a009e6c822b..e70093997f7 100644
--- a/board/microchip/mpfs_generic/mpfs_generic.c
+++ b/board/microchip/mpfs_generic/mpfs_generic.c
@@ -159,7 +159,7 @@ int board_late_init(void)
 						  &designver, &designbacklevel);
 	if (ret) {
 		printf("Cannot read device design information\n");
-		return -EINVAL;
+		return 0;
 	}
 
 	for (idx = 0; idx < 16; idx++)
diff --git a/drivers/pinctrl/microchip/Kconfig b/drivers/pinctrl/microchip/Kconfig
index 989f24a861d..47b443e23dc 100644
--- a/drivers/pinctrl/microchip/Kconfig
+++ b/drivers/pinctrl/microchip/Kconfig
@@ -18,6 +18,7 @@ config PINCTRL_MPFS
 	bool "Polarfire SoC pinctrl drivers"
 	depends on PINCTRL_FULL
 	depends on PINCTRL_GENERIC
+	depends on PINCONF
 	select REGMAP_MMIO
 	select PINCTRL_MICROCHIP
 	help
diff --git a/drivers/pinctrl/microchip/Makefile b/drivers/pinctrl/microchip/Makefile
index 3ae1b335934..4e6dae6efa7 100644
--- a/drivers/pinctrl/microchip/Makefile
+++ b/drivers/pinctrl/microchip/Makefile
@@ -2,3 +2,4 @@
 
 obj-$(CONFIG_PINCTRL_PIC64GX)	+= pinctrl-pic64gx-gpio2.o
 obj-$(CONFIG_PINCTRL_MPFS)	+= pinctrl-mpfs-iomux0.o
+obj-$(CONFIG_PINCTRL_MPFS)	+= pinctrl-mpfs-mssio.o
diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
new file mode 100644
index 00000000000..72e13d4233e
--- /dev/null
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -0,0 +1,483 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/errno.h>
+#include <dm.h>
+#include <dm/device.h>
+#include <dm/device_compat.h>
+#include <dm/pinctrl.h>
+#include <dm/ofnode.h>
+#include <syscon.h>
+
+#include <linux/bitfield.h>
+#include <linux/err.h>
+#include <linux/regmap.h>
+
+#define MPFS_PINCTRL_PAD_MUX_MASK GENMASK(3, 0)
+
+#define MPFS_PINCTRL_IOCFG_MASK GENMASK(14, 0)
+#define MPFS_PINCTRL_IBUFMD_MASK GENMASK(2, 0)
+#define MPFS_PINCTRL_DRV_MASK GENMASK(6, 3)
+#define MPFS_PINCTRL_CLAMP BIT(7)
+#define MPFS_PINCTRL_ENHYST BIT(8)
+#define MPFS_PINCTRL_LOCKDN BIT(9)
+#define MPFS_PINCTRL_WPD BIT(10)
+#define MPFS_PINCTRL_WPU BIT(11)
+#define MPFS_PINCTRL_PULL_MASK GENMASK(11, 10)
+#define MPFS_PINCTRL_LP_PERSIST_EN BIT(12)
+#define MPFS_PINCTRL_LP_BYPASS_EN BIT(13)
+
+#define MPFS_PINCTRL_MSSIO_BANK2_CFG_CR 0x1c4
+#define MPFS_PINCTRL_MSSIO_BANK4_CFG_CR 0x1c8
+#define MPFS_PINCTRL_BANK_VOLTAGE_MASK GENMASK(19, 16)
+
+#define MPFS_PINCTRL_IOCFG01_REG 0x234
+
+#define MPFS_PINCTRL_INTER_BANK_GAP 0x4
+
+#define MPFS_PINCTRL_BANK2_START 14
+
+struct mpfs_pinctrl_mux_config {
+	u8 pin;
+	u8 function;
+};
+
+struct mpfs_pinctrl {
+	struct regmap *regmap;
+	struct regmap *sysreg_regmap;
+};
+
+struct mpfs_pinctrl_drive_strength {
+	u8 ma;
+	u8 val;
+};
+
+struct mpfs_pinctrl_bank_voltage {
+	u32 uv;
+	u8 val;
+};
+
+/* Linux's pin data structure */
+struct pinctrl_pin_desc {
+	unsigned int number;
+	const char *name;
+};
+
+/* Linux's convenience macro to define a single named or anonymous pin descriptor */
+#define PINCTRL_PIN(a, b) { .number = a, .name = b }
+
+static const struct pinctrl_pin_desc mpfs_pinctrl_pins[] = {
+	PINCTRL_PIN(0,  "bank 4 0"),
+	PINCTRL_PIN(1,  "bank 4 1"),
+	PINCTRL_PIN(2,  "bank 4 2"),
+	PINCTRL_PIN(3,  "bank 4 3"),
+	PINCTRL_PIN(4,  "bank 4 4"),
+	PINCTRL_PIN(5,  "bank 4 5"),
+	PINCTRL_PIN(6,  "bank 4 6"),
+	PINCTRL_PIN(7,  "bank 4 7"),
+	PINCTRL_PIN(8,  "bank 4 8"),
+	PINCTRL_PIN(9,  "bank 4 9"),
+	PINCTRL_PIN(10, "bank 4 10"),
+	PINCTRL_PIN(11, "bank 4 11"),
+	PINCTRL_PIN(12, "bank 4 12"),
+	PINCTRL_PIN(13, "bank 4 13"),
+
+	PINCTRL_PIN(14, "bank 2 0"),
+	PINCTRL_PIN(15, "bank 2 1"),
+	PINCTRL_PIN(16, "bank 2 2"),
+	PINCTRL_PIN(17, "bank 2 3"),
+	PINCTRL_PIN(18, "bank 2 4"),
+	PINCTRL_PIN(19, "bank 2 5"),
+	PINCTRL_PIN(20, "bank 2 6"),
+	PINCTRL_PIN(21, "bank 2 7"),
+	PINCTRL_PIN(22, "bank 2 8"),
+	PINCTRL_PIN(23, "bank 2 9"),
+	PINCTRL_PIN(24, "bank 2 10"),
+	PINCTRL_PIN(25, "bank 2 11"),
+	PINCTRL_PIN(26, "bank 2 12"),
+	PINCTRL_PIN(27, "bank 2 13"),
+	PINCTRL_PIN(28, "bank 2 14"),
+	PINCTRL_PIN(29, "bank 2 15"),
+	PINCTRL_PIN(30, "bank 2 16"),
+	PINCTRL_PIN(31, "bank 2 17"),
+	PINCTRL_PIN(32, "bank 2 18"),
+	PINCTRL_PIN(33, "bank 2 19"),
+	PINCTRL_PIN(34, "bank 2 20"),
+	PINCTRL_PIN(35, "bank 2 21"),
+	PINCTRL_PIN(36, "bank 2 22"),
+	PINCTRL_PIN(37, "bank 2 23"),
+};
+
+static const struct mpfs_pinctrl_drive_strength mpfs_pinctrl_drive_strengths[8] = {
+	{ .ma = 2, .val = 2 },
+	{ .ma = 4, .val = 3 },
+	{ .ma = 6, .val = 4 },
+	{ .ma = 8, .val = 5 },
+	{ .ma = 10, .val = 6 },
+	{ .ma = 12, .val = 7 },
+	{ .ma = 16, .val = 10 },
+	{ .ma = 20, .val = 12 },
+};
+
+static const struct mpfs_pinctrl_bank_voltage mpfs_pinctrl_bank_voltages[5] = {
+	{ .uv = 1200000, .val = 0 },
+	{ .uv = 1500000, .val = 2 },
+	{ .uv = 1800000, .val = 4 },
+	{ .uv = 2500000, .val = 6 },
+	{ .uv = 3300000, .val = 8 },
+};
+
+static int mpfs_pinctrl_get_drive_strength_val(u32 drive_strength_ma)
+{
+	size_t num = ARRAY_SIZE(mpfs_pinctrl_drive_strengths);
+
+	if (!drive_strength_ma)
+		return -EINVAL;
+
+	for (int i = 0; i < num; i++)
+		if (drive_strength_ma <= mpfs_pinctrl_drive_strengths[i].ma)
+			return mpfs_pinctrl_drive_strengths[i].val;
+
+	return mpfs_pinctrl_drive_strengths[num - 1].val;
+}
+
+static int mpfs_pinctrl_get_bank_voltage_val(u32 bank_voltage_uv)
+{
+	size_t num = ARRAY_SIZE(mpfs_pinctrl_bank_voltages);
+
+	for (int i = 0; i < num; i++)
+		if (bank_voltage_uv <= mpfs_pinctrl_bank_voltages[i].uv)
+			return mpfs_pinctrl_bank_voltages[i].val;
+
+	return -EINVAL;
+}
+
+static void mpfs_pinctrl_set_bank_voltage(struct mpfs_pinctrl *pctrl, unsigned int pin,
+					  u32 bank_voltage)
+{
+	u32 val = FIELD_PREP(MPFS_PINCTRL_BANK_VOLTAGE_MASK, bank_voltage);
+
+	if (pin < MPFS_PINCTRL_BANK2_START)
+		regmap_update_bits(pctrl->sysreg_regmap, MPFS_PINCTRL_MSSIO_BANK4_CFG_CR,
+				   MPFS_PINCTRL_BANK_VOLTAGE_MASK, val);
+	else
+		regmap_update_bits(pctrl->sysreg_regmap, MPFS_PINCTRL_MSSIO_BANK2_CFG_CR,
+				   MPFS_PINCTRL_BANK_VOLTAGE_MASK, val);
+}
+
+static const char * const mpfs_pinctrl_function_names[] = {
+	"sd",
+	"emmc",
+	"qspi",
+	"spi",
+	"usb",
+	"uart",
+	"i2c",
+	"can",
+	"mdio",
+	"misc",
+	"reserved",
+	"gpio",
+	"fabric-test",
+	"tied-low",
+	"tied-high",
+	"tristate"
+};
+
+static int mpfs_pinctrl_pin_to_iomux_offset(unsigned int pin)
+{
+	int offset;
+
+	switch (pin) {
+	case 0 ... 7:
+		offset = pin * 4;
+		break;
+	case 8 ... 13:
+		offset = (pin - 8) * 4;
+		break;
+	case 14 ... 21:
+		offset = (pin - 14) * 4;
+		break;
+	case 22 ... 29:
+		offset = (pin - 22) * 4;
+		break;
+	case 30 ... 37:
+		offset = (pin - 30) * 4;
+		break;
+	default:
+		offset = -EINVAL;
+	}
+
+	return offset;
+}
+
+static int mpfs_pinctrl_pin_to_iomux_reg(unsigned int pin)
+{
+	int reg;
+
+	switch (pin) {
+	case 0 ... 7:
+		reg = 0x204;
+		break;
+	case 8 ... 13:
+		reg = 0x208;
+		break;
+	case 14 ... 21:
+		reg = 0x20c;
+		break;
+	case 22 ... 29:
+		reg = 0x210;
+		break;
+	case 30 ... 37:
+		reg = 0x214;
+		break;
+	default:
+		reg = -EINVAL;
+	}
+
+	return reg;
+}
+
+static int mpfs_pinctrl_pin_to_iocfg_reg(unsigned int pin)
+{
+	u32 reg = MPFS_PINCTRL_IOCFG01_REG;
+
+	if (pin >= MPFS_PINCTRL_BANK2_START)
+		reg += MPFS_PINCTRL_INTER_BANK_GAP;
+
+	// 2 pins per 32-bit register
+	reg += (pin / 2) * 0x4;
+
+	return reg;
+}
+
+static int mpfs_pinctrl_pin_to_iocfg_offset(unsigned int pin)
+{
+	return 16 * (pin % 2);
+}
+
+static int mpfs_pinctrl_pins_count(struct udevice *dev)
+{
+	return ARRAY_SIZE(mpfs_pinctrl_pins);
+}
+
+static const char *mpfs_pinctrl_pin_name(struct udevice *dev, unsigned int selector)
+{
+	return mpfs_pinctrl_pins[selector].name;
+}
+
+static int mpfs_iomux0_pinmux_get_funcs_count(struct udevice *udev)
+{
+	return ARRAY_SIZE(mpfs_pinctrl_function_names);
+}
+
+static const char *mpfs_iomux0_pinmux_get_func_name(struct udevice *udev, unsigned int selector)
+{
+	return mpfs_pinctrl_function_names[selector];
+}
+
+static int mpfs_pinctrl_pinmux_set_mux(struct udevice *dev, unsigned int pin,
+				       unsigned int fsel)
+{
+	struct mpfs_pinctrl *pctrl = dev_get_priv(dev);
+	int reg, offset;
+	u32 func, mask;
+
+	reg = mpfs_pinctrl_pin_to_iomux_reg(pin);
+	offset = mpfs_pinctrl_pin_to_iomux_offset(pin);
+
+	func = fsel << offset;
+	mask = MPFS_PINCTRL_PAD_MUX_MASK << offset;
+
+	dev_dbg(dev, "Setting pin %u: reg 0x%x offset %u func 0x%x\n",
+		pin, reg, offset, func);
+
+	if (reg < 0 || offset < 0)
+		return -EINVAL;
+
+	regmap_update_bits(pctrl->regmap, reg, mask, func);
+
+	return 0;
+}
+
+static int mpfs_pinctrl_get_pin_muxing(struct udevice *dev, unsigned int pin,
+				       char *buf, int size)
+{
+	struct mpfs_pinctrl *pctrl = dev_get_priv(dev);
+	u32 func;
+	int reg, offset;
+
+	reg = mpfs_pinctrl_pin_to_iomux_reg(pin);
+	offset = mpfs_pinctrl_pin_to_iomux_offset(pin);
+
+	if (reg < 0 || offset < 0)
+		return -EINVAL;
+
+	regmap_read(pctrl->regmap, reg, &func);
+	func = (func >> offset) & MPFS_PINCTRL_PAD_MUX_MASK;
+
+	snprintf(buf, size, "reg: %x, offset: %u pin: %u func: %s (%x)\n",
+		 reg, offset, pin, mpfs_pinctrl_function_names[func], func);
+
+	return 0;
+}
+
+enum mpfs_pinctrl_pinconf_param {
+	MPFS_PINCTRL_CLAMP_DIODE = PIN_CONFIG_END + 1,
+	MPFS_PINCTRL_IBUFMD,
+	MPFS_PINCTRL_LOCKDOWN,
+};
+
+static const struct pinconf_param mpfs_pinctrl_pinconf_params[] = {
+	{ "bias-bus-hold", PIN_CONFIG_BIAS_BUS_HOLD, 0 },
+	{ "bias-pull-down", PIN_CONFIG_BIAS_PULL_DOWN, 1 },
+	{ "bias-pull-up", PIN_CONFIG_BIAS_PULL_UP, 1 },
+	{ "bias-disable", PIN_CONFIG_BIAS_DISABLE, 0 },
+	{ "drive-strength", PIN_CONFIG_DRIVE_STRENGTH, 0 },
+	{ "input-schmitt-enable", PIN_CONFIG_INPUT_SCHMITT_ENABLE, 0 },
+	{ "low-power-enable", PIN_CONFIG_LOW_POWER_MODE, 0 },
+	{ "power-source", PIN_CONFIG_POWER_SOURCE, 0 },
+	{ "microchip,clamp-diode", MPFS_PINCTRL_CLAMP_DIODE, 1 },
+	{ "microchip,ibufmd", MPFS_PINCTRL_IBUFMD, 0x0 },
+};
+
+static int mpfs_pinctrl_pinconf_set(struct udevice *dev, unsigned int pin,
+				    unsigned int param, unsigned int arg)
+{
+	struct mpfs_pinctrl *pctrl = dev_get_priv(dev);
+	int reg = mpfs_pinctrl_pin_to_iocfg_reg(pin);
+	int offset = mpfs_pinctrl_pin_to_iocfg_offset(pin);
+	u32 val, mask;
+	int tmp;
+
+	regmap_read(pctrl->regmap, reg, &val);
+	val >>= offset;
+
+	if (val & MPFS_PINCTRL_LOCKDN) {
+		dev_err(dev, "Bank lockdown prevents setting pinconf for pin %u\n", pin);
+		return -ENOTSUPP;
+	}
+
+	if (param == PIN_CONFIG_POWER_SOURCE) {
+		int tmp = mpfs_pinctrl_get_bank_voltage_val(arg);
+
+		if (tmp < 0)
+			return tmp;
+
+		mpfs_pinctrl_set_bank_voltage(pctrl, pin, tmp);
+		return 0;
+	}
+
+	switch (param) {
+	case PIN_CONFIG_BIAS_BUS_HOLD:
+		val |= MPFS_PINCTRL_PULL_MASK;
+		break;
+	case PIN_CONFIG_BIAS_PULL_DOWN:
+		val &= ~MPFS_PINCTRL_PULL_MASK;
+		val |= MPFS_PINCTRL_WPD;
+		break;
+	case PIN_CONFIG_BIAS_PULL_UP:
+		val &= ~MPFS_PINCTRL_PULL_MASK;
+		val |= MPFS_PINCTRL_WPU;
+		break;
+	case PIN_CONFIG_BIAS_DISABLE:
+		val &= ~MPFS_PINCTRL_PULL_MASK;
+		break;
+	case PIN_CONFIG_DRIVE_STRENGTH:
+		tmp = mpfs_pinctrl_get_drive_strength_val(arg);
+		if (tmp < 0)
+			return tmp;
+
+		val &= ~MPFS_PINCTRL_DRV_MASK;
+		val |= FIELD_PREP(MPFS_PINCTRL_DRV_MASK, tmp);
+		break;
+	case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
+		if (!arg) {
+			val &= ~MPFS_PINCTRL_ENHYST;
+			break;
+		}
+		val |= MPFS_PINCTRL_ENHYST;
+		break;
+	case PIN_CONFIG_LOW_POWER_MODE:
+		if (!arg) {
+			val &= ~MPFS_PINCTRL_LP_BYPASS_EN;
+			break;
+		}
+		val |= MPFS_PINCTRL_LP_BYPASS_EN;
+		break;
+	case MPFS_PINCTRL_CLAMP_DIODE:
+		if (!arg) {
+			val &= ~MPFS_PINCTRL_CLAMP;
+			break;
+		}
+		val |= MPFS_PINCTRL_CLAMP;
+		break;
+	case MPFS_PINCTRL_IBUFMD:
+		val &= ~MPFS_PINCTRL_IBUFMD_MASK;
+		val |= FIELD_PREP(MPFS_PINCTRL_IBUFMD_MASK, arg);
+		break;
+	default:
+		dev_err(dev, "config %u not supported\n", param);
+		return -ENOTSUPP;
+	}
+
+	val <<= offset;
+	mask = MPFS_PINCTRL_IOCFG_MASK << offset;
+
+	regmap_update_bits(pctrl->regmap, reg, mask, val);
+
+	dev_dbg(dev, "reg %x mask %x val %x param %u arg %x\n",
+		reg, mask, val, param, arg);
+
+	return 0;
+}
+
+static const struct pinctrl_ops mpfs_pinctrl_ops = {
+	.get_pins_count = mpfs_pinctrl_pins_count,
+	.get_pin_name = mpfs_pinctrl_pin_name,
+	.get_functions_count = mpfs_iomux0_pinmux_get_funcs_count,
+	.get_function_name = mpfs_iomux0_pinmux_get_func_name,
+	.pinmux_set = mpfs_pinctrl_pinmux_set_mux,
+	.set_state = pinctrl_generic_set_state,
+	.get_pin_muxing = mpfs_pinctrl_get_pin_muxing,
+	.pinconf_num_params = ARRAY_SIZE(mpfs_pinctrl_pinconf_params),
+	.pinconf_params = mpfs_pinctrl_pinconf_params,
+	.pinconf_set = mpfs_pinctrl_pinconf_set,
+};
+
+static int mpfs_mssio_probe(struct udevice *dev)
+{
+	struct mpfs_pinctrl *pctrl = dev_get_priv(dev);
+	ofnode node;
+
+	pctrl->regmap = syscon_node_to_regmap(dev_ofnode(dev->parent));
+	if (IS_ERR(pctrl->regmap)) {
+		dev_err(dev, "Failed to find syscon regmap\n");
+		return PTR_ERR(pctrl->regmap);
+	}
+
+	node = ofnode_by_compatible(ofnode_null(), "microchip,mpfs-sysreg-scb");
+	if (!ofnode_valid(node))
+		return -EINVAL;
+
+	pctrl->sysreg_regmap = syscon_node_to_regmap(node);
+	if (IS_ERR(pctrl->sysreg_regmap)) {
+		dev_err(dev, "Failed to find sysreg-scb regmap\n");
+		return PTR_ERR(pctrl->sysreg_regmap);
+	}
+
+	return 0;
+}
+
+static const struct udevice_id mpfs_mssio_of_match[] = {
+	{ .compatible = "microchip,mpfs-pinctrl-mssio" },
+	{ }
+};
+
+U_BOOT_DRIVER(mpfs_mssio) = {
+	.name = "mpfs_mssio",
+	.id = UCLASS_PINCTRL,
+	.of_match = mpfs_mssio_of_match,
+	.ops = &mpfs_pinctrl_ops,
+	.probe = mpfs_mssio_probe,
+	.priv_auto = sizeof(struct mpfs_pinctrl),
+};
-- 
2.53.0

