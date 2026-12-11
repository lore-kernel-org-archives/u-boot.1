Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969D3606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 19:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C/V8C7ll
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7798140C5D;
	Fri, 11 Dec 2026 19:27:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W_kZadmvlOES; Fri, 11 Dec 2026 19:27:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9780D40C3E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797017268;
	b=Hab4INVRPF6SD08RhB2g47jFvtewxzcjlajc0GdJN0h+fvot0h1eLHSct3nBnPFWXUXq
	 XIueyUmO3DxT2Fmw1dZ3rPHZuxTy7y0FoZ1ulag9w7mwSuh0LmAsnnTT9cfgvV3yfFtS0
	 5gu8a+VmWBzQzljM6Cjelj5oyYRPe8lPkGCWjenuOqMxVoImCT3X3h8zXykdZS4BzJRg8
	 xmEo7zoDV65prODutTQ0CVPwBveaiNiTOe4hCteb1Rj18YHKxVerN2doOmqniNFl5DCX1
	 s6IHgjsOS3hB37fJ5ASiHVMr60f3e1vQ8Va3ro0SkkZmiCoIh+IoSuBdMJIAgq929gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797017268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 In-Reply-To:References:Subject:To:Cc:Message-Id:Date:From:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VD1tnljqnoWGTz1AK/2uNSXBxtpCnxCNjGztgdCF/bA=;
	b=DyPj7sC83jMljAH5ws8KJAdz94H8bG2tm+7iwW4MWMZagkJWY49sAD6oN8ghHMMzRQC/
	 Fa3gAQmAD6ioYYTyggd5QI94B7gfqUXdaRz2YiwDXpcgshok7Rv2WrCD1VCU0IEO6cR31
	 UWNi6Vn9OwdSIAlI97hBx+R2QKqtM+NidX9MTdFNEN5IUh8K9321nskVQdxpv7Hv0ihFS
	 JOw+J/840MzI+9BXs9id9IutVN2WiJgs0BpQ19FqeBWdaAP7tj/aXjl3kWr/SZnMc2fQo
	 XWKhiMNA2BDAVjKX+cJ5aBW7IPj1iJSMfILaYlCCN7cla2WqURuCJsTjsHsQLDCeWYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797017268;
	bh=VD1tnljqnoWGTz1AK/2uNSXBxtpCnxCNjGztgdCF/bA=;
	h=In-Reply-To:References:Subject:To:Cc:Date:From:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C/V8C7llDF5Ijnb39HetIidOQxD4Vf94awjRJ+KBBwZqIQUa+cIUQSR00XhkaA+UD
	 ZkUbG9FJOWG7Fp7ZjOL49Xt+E1fbAQ2maArsY+1lgGS7helkvmPk4mOzcEVqHoJn58
	 axztmfEm4eRVVYH7uNPDfRqncd3R20YrdIBlOs2drM2GDq159xpyJwPMziviUHCa9k
	 nEVWd0uzghwzvtB0h7t6NqsxQuswIcgGfR0lOq4e9IF7fn9fNpBdSemoT2O3XuympP
	 xX8F2KghSgsVliNyvoa33DG60zq0KJPiI3H/DjPcdnOyHqT+bdtPgjySEg1Fycd07f
	 z5GtyVxv6x+PA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9780D40C3E;
	Fri, 11 Dec 2026 19:27:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 286BFF3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:27:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0E63160B04
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XRIehupgg83b for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 19:27:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2120160B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=213.95.11.211
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.95.11.211;
 helo=verein.lst.de; envelope-from=duwe@lst.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lst.de
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2120160B02
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:27:45 +0000 (UTC)
Received: by verein.lst.de (Postfix, from userid 2005)
 id 0EBC668D12; Fri, 11 Dec 2026 20:27:41 +0100 (CET)
In-Reply-To: <20261211192538.48AD568C7B@verein.lst.de>
References: <20261211192538.48AD568C7B@verein.lst.de>
Subject: [PATCH v2 3/4] mfd: Add support for RPi5 RP1 chip MFD
To: Peter Robinson <pbrobinson@gmail.com>, Matthias Brugger <mbrugger@suse.com>
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>, Anshul Dalal <anshuld@ti.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Johan Jonker <jbx6244@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>, Yixun Lan <dlan@kernel.org>,
 Simon Glass <sjg@chromium.org>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>,
 Anders Roxell <anders.roxell@linaro.org>, u-boot@lists.u-boot-project.org
Message-Id: <20261211192741.0EBC668D12@verein.lst.de>
Date: Fri, 11 Dec 2026 20:27:41 +0100 (CET)
From: duwe@lst.de (Torsten Duwe)
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Torsten Duwe <duwe@suse.de>

MFD base driver for the RP1 chip, similar to Linux'
drivers/misc/rp1/rp1_pci.c

Signed-off-by: Torsten Duwe <duwe@suse.de>
Co-authored-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
---
 configs/rpi_arm64_defconfig |  1 +
 drivers/mfd/Kconfig         | 10 +++++
 drivers/mfd/Makefile        |  1 +
 drivers/mfd/rp1.c           | 86 +++++++++++++++++++++++++++++++++++++
 include/pci_ids.h           |  3 ++
 5 files changed, 101 insertions(+)
 create mode 100644 drivers/mfd/rp1.c

diff --git a/configs/rpi_arm64_defconfig b/configs/rpi_arm64_defconfig
index 21949a8770b..5db4293702e 100644
--- a/configs/rpi_arm64_defconfig
+++ b/configs/rpi_arm64_defconfig
@@ -41,6 +41,7 @@ CONFIG_SYS_DFU_DATA_BUF_SIZE=0x100000
 CONFIG_SYS_DFU_MAX_FILE_SIZE=0x200000
 CONFIG_BCM2835_GPIO=y
 CONFIG_RP1_GPIO=y
+CONFIG_MFD_RP1=y
 CONFIG_MMC_SDHCI=y
 CONFIG_MMC_SDHCI_SDMA=y
 CONFIG_MMC_SDHCI_BCM2835=y
diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 79f4db9849c..6b92d461063 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -2,3 +2,13 @@ config MFD_ATMEL_SMC
 	bool "Atmel Static Memory Controller driver"
 	help
 	  Say yes here to support Atmel Static Memory Controller driver.
+
+config MFD_RP1
+	bool "RP1 MFD driver"
+	depends on PCI
+	help
+	  Support for the RP1 peripheral chip.
+
+	  This driver provides support for the Raspberry Pi RP1 peripheral chip.
+	  It is responsible for enabling the Device Tree node once the PCIe endpoint
+	  has been configured.
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index 4454815a981..c81ee5789b5 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -1 +1,2 @@
 obj-$(CONFIG_MFD_ATMEL_SMC) += atmel-smc.o
+obj-$(CONFIG_MFD_RP1) += rp1.o
diff --git a/drivers/mfd/rp1.c b/drivers/mfd/rp1.c
new file mode 100644
index 00000000000..08c5ecc93ac
--- /dev/null
+++ b/drivers/mfd/rp1.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2024 EPAM Systems
+ *
+ * Derived from linux rp1 driver
+ * Copyright (c) 2018-22 Raspberry Pi Ltd.
+ */
+
+#include <asm/io.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <dm/of_access.h>
+#include <linux/io.h>
+#include <linux/types.h>
+#include <pci.h>
+
+#define RP1_C0_CHIP_ID 0x20001927
+
+#define RP1_PLATFORM_FPGA BIT(0)
+
+#define RP1_DRIVER_NAME "rp1"
+
+#define SYSINFO_CHIP_ID_OFFSET	0x00000000
+#define SYSINFO_PLATFORM_OFFSET	0x00000004
+
+static int rp1_probe(struct udevice *dev)
+{
+	phys_addr_t host_base_addr;
+	void __iomem *regblock;
+	u32 chip_id, platform;
+
+	/* Turn on bus-mastering */
+	dm_pci_clrset_config16(dev, PCI_COMMAND, 0, PCI_COMMAND_MASTER | PCI_COMMAND_MEMORY);
+
+	/*
+	 * All addresses of peripherials on the RP1 chip are relative
+	 * to BAR1, but device tree syntax cannot express this.  The
+	 * DT assumes that the BARs are allocated as the Linux kernel
+	 * does it, which is "biggest range first".  The sizes for
+	 * BAR0, BAR1, BAR2 are 16k, 4M, 64k respectively, so Linux
+	 * assigns BAR1=0, BAR2=4M, BAR0=4M+64k.
+	 * Thus, the 'regs' properties in the device nodes only match
+	 * their actual hardware if BAR1 == 0. Instead of rewriting
+	 * U-Boot's resource allocation or even sillier workarounds,
+	 * simply set BAR1 to 0:
+	 */
+	dm_pci_write_config32(dev, PCI_BASE_ADDRESS_1, 0);
+
+	/* And move the now-colliding BAR0 right after it, out of the way. */
+	dm_pci_write_config32(dev, PCI_BASE_ADDRESS_0, 0x400000);
+
+	/* Get the absolute physical address, including the PCI bus base. */
+	host_base_addr =
+		(phys_addr_t)dm_pci_map_bar(dev, PCI_BASE_ADDRESS_1, 0, 0,
+					    PCI_REGION_TYPE, PCI_REGION_MEM);
+	if (!host_base_addr)
+		return -EADDRNOTAVAIL;
+
+	/* Get chip id */
+	regblock = ioremap(host_base_addr, 0x1000);
+	chip_id =  readl(regblock + SYSINFO_CHIP_ID_OFFSET);
+	platform =  readl(regblock + SYSINFO_PLATFORM_OFFSET);
+	iounmap(regblock);
+
+	dev_dbg(dev, "chip_id 0x%x%s\n", chip_id,
+		(platform & RP1_PLATFORM_FPGA) ? " FPGA" : "");
+
+	if (chip_id != RP1_C0_CHIP_ID) {
+		dev_err(dev, "wrong chip id (%x)\n", chip_id);
+		return -ENODEV;
+	}
+	return 0;
+}
+
+static const struct pci_device_id dev_id_table[] = {
+	{ PCI_DEVICE(PCI_VENDOR_ID_RPI, PCI_DEVICE_ID_RPI_RP1_C0), },
+	{ 0, }
+};
+
+U_BOOT_DRIVER(rp1_driver) = {
+	.name			= RP1_DRIVER_NAME,
+	.id			= UCLASS_PCI,
+	.probe			= rp1_probe,
+};
+
+U_BOOT_PCI_DEVICE(rp1_driver, dev_id_table);
diff --git a/include/pci_ids.h b/include/pci_ids.h
index cfff275daba..bf656b62cd8 100644
--- a/include/pci_ids.h
+++ b/include/pci_ids.h
@@ -2555,6 +2555,9 @@
 #define PCI_VENDOR_ID_TEKRAM		0x1de1
 #define PCI_DEVICE_ID_TEKRAM_DC290	0xdc29
 
+#define PCI_VENDOR_ID_RPI		0x1de4
+#define PCI_DEVICE_ID_RPI_RP1_C0	0x0001
+
 #define PCI_VENDOR_ID_TEHUTI		0x1fc9
 #define PCI_DEVICE_ID_TEHUTI_3009	0x3009
 #define PCI_DEVICE_ID_TEHUTI_3010	0x3010
-- 
2.51.3

