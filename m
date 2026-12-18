Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED82606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vWifnusr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 076A182425;
	Fri, 18 Dec 2026 14:20:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rPi-DnoJzJXZ; Fri, 18 Dec 2026 14:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EA0E482359
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603602;
	b=A29A+dbZYdCdgtxohno/A4O/4CjURBsCCtZlMq7qmYLsx9t1IQAj4u1gVffETa+Jzpvs
	 H41ncSXtXm6vu77lDpidRZ7NfgEwfBA3beb9RLbxBSG8hHfmUzKk76pZyLHujZJQzgz5G
	 6T951rFNjIupgiZaCwUv6JroHi+3gFLSFcf5ykasBXa/YVtf06BqNt1S7U6ZuxsOp8OKb
	 K9kdQRVSgO0kYqZ3044RLqYTvuF9LH6MaRJugOHKmTa9jsTq9LeUYyWoey4dxHj8/UKfg
	 bur+g0b/Er63XAqm75S98o6KukhvDwmmjngsoYb6+1hynEY6OqIwaMTCasKOxRZvnow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603602;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=s0++kEyOxKVPvgudmAkegFOXhAYWbCJsHPykYW2eup8=;
	b=mbLufBKjvOHJaSyNcp4k0hSqdBc+Up38p80vEUKZvh1gyufAhjK9A35D1tyqrDhw9ZFn
	 lNBZgS16NNCPFWvaFA24mwFwpeRM+ssrXiAkAcb40ysStk9Wg6sKgoc8XFdKNnem5zNvV
	 /+ZWpaE9v2zleiwE4kzwGEjTeM+MbGOVasPdfNGUEngk9HrMvpTYQYtxgZEKK0Z8PJRWc
	 ZkIsE5MJjLaDvUl/HodrayjqU2b/UUtCOXtkvYrZ57hcQa3Eox2qFKA617zymGUdbxnyC
	 eZ6GbdeOxDy4S9G84QDToL+Q4mzCP42+zz/E7Z4bW4dCFZKGkWxjmQzKNpnMx+BFjFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=phrozen.org;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603602;
	bh=s0++kEyOxKVPvgudmAkegFOXhAYWbCJsHPykYW2eup8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vWifnusrce7RcQB+Jx8PMlFHvntjE3nIaWDXip14K0Vm9UEDY5L9tSPKqn0kiCeNV
	 4OCCbOxFaR2dCHeSxaObBoBZA944qLSbK9nHLZZ5VE3xdTbGEUhXC5YI0Ec+nUtZlE
	 PE9z8lsd3lReEXENoORDu/HmrYSlrdmM1HKTi1mkUEJR/BgIbSV5aVVc40QBY/ZO/L
	 ZKBLvIC2Um4wUD3m3UUOp1PfJdMt1MkkrrQqj+bx9ic8UgLEHRNC2X4xcvUxPkquNX
	 VsE5wlrmzfE+Q1YdKf35AX10tHeQQ2+9pP9TrcAl8xWb+FnicuCY31/ukSoDw6Jlv5
	 LpuYTNOtZ/46w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA0E482359;
	Fri, 18 Dec 2026 14:20:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 47A62F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 390B6811FE
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fKziBOiSJTOx for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C41C28125E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C41C28125E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:47 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1L-00ASNf-0d;
 Fri, 18 Dec 2026 14:29:15 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 13/16] tools: mkimage: add the DSP Group image type
Date: Fri, 18 Dec 2026 14:28:56 +0100
Message-Id: <20261218132859.1113365-14-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mask ROM of the DSP Group DVF99 loads a first stage that starts
with a header of 620 bytes. The header holds the offset, the size and
the CRC32 of the payload, and a CRC32 of its own. The first stage uses
the same header to find the next stage.

Add the image type dspgimage. A file without a load address (-a) is a
first stage. A file with a load address is a next stage.

The output is equal, byte for byte, to the output of the mkbootimg
tool of the vendor (GPL-2.0-or-later) with the option --crc32.

Signed-off-by: John Crispin <john@phrozen.org>
---
 boot/image.c         |   1 +
 include/dspg_image.h |  30 ++++++++++
 include/image.h      |   1 +
 tools/Makefile       |   1 +
 tools/dspgimage.c    | 140 +++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 173 insertions(+)
 create mode 100644 include/dspg_image.h
 create mode 100644 tools/dspgimage.c

diff --git a/boot/image.c b/boot/image.c
index 289e80f23a7..bc444203cad 100644
--- a/boot/image.c
+++ b/boot/image.c
@@ -180,6 +180,7 @@ static const table_entry_t uimage_type[] = {
 	{	IH_TYPE_STM32IMAGE_V2, "stm32imagev2", "STMicroelectronics STM32 Image V2.0" },
 	{	IH_TYPE_AMLIMAGE,   "amlimage",   "Amlogic Boot Image" },
 	{	IH_TYPE_SMTIMAGE,   "smtimage",   "SpacemiT Boot Image" },
+	{	IH_TYPE_DSPGIMAGE,  "dspgimage",  "DSP Group Boot Image" },
 	{	-1,		    "",		  "",			},
 };
 
diff --git a/include/dspg_image.h b/include/dspg_image.h
new file mode 100644
index 00000000000..e79b2766c96
--- /dev/null
+++ b/include/dspg_image.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#ifndef __DSPG_IMAGE_H
+#define __DSPG_IMAGE_H
+
+#include <linux/compiler_attributes.h>
+#include <linux/types.h>
+
+#define DSPG_IMAGE_CRC32	0x00000001
+#define DSPG_IMAGE_CRC_SEED	0xffffffff
+#define DSPG_IMAGE_ALIGN	4
+
+struct dspg_image_header {
+	__le32 size;
+	__le32 flags;
+	__le32 pre_offset;
+	__le32 pre_size;
+	__le32 pre_crc32;
+	__le32 load_offset;
+	__le32 load_size;
+	__le32 load_addr;
+	__le32 load_crc32;
+	__u8 secure_boot[580];
+	__le32 crc32;
+} __packed;
+
+#endif
diff --git a/include/image.h b/include/image.h
index 15bfb3a65e5..7dd05ee3333 100644
--- a/include/image.h
+++ b/include/image.h
@@ -236,6 +236,7 @@ enum image_type_t {
 	IH_TYPE_STM32IMAGE_V2,		/* STMicroelectronics STM32 Image V2.0 */
 	IH_TYPE_AMLIMAGE,		/* Amlogic Boot Image */
 	IH_TYPE_SMTIMAGE,		/* SpacemiT Boot Image */
+	IH_TYPE_DSPGIMAGE,		/* DSP Group Boot Image */
 
 	IH_TYPE_COUNT,			/* Number of image types */
 };
diff --git a/tools/Makefile b/tools/Makefile
index a23e8af12ca..3b1dfb01cc0 100644
--- a/tools/Makefile
+++ b/tools/Makefile
@@ -120,6 +120,7 @@ dumpimage-mkimage-objs := aisimage.o \
 			generated/boot/bootm.o \
 			generated/lib/crc32.o \
 			default_image.o \
+			dspgimage.o \
 			generated/lib/fdtdec_common.o \
 			generated/lib/fdtdec.o \
 			generated/boot/image.o \
diff --git a/tools/dspgimage.c b/tools/dspgimage.c
new file mode 100644
index 00000000000..abc16aaf929
--- /dev/null
+++ b/tools/dspgimage.c
@@ -0,0 +1,140 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <compiler.h>
+#include <dspg_image.h>
+#include <u-boot/crc.h>
+#include "imagetool.h"
+
+static uint32_t dspgimage_crc32(const void *buf, uint32_t size)
+{
+	return crc32_no_comp(DSPG_IMAGE_CRC_SEED, buf, size);
+}
+
+static uint32_t dspgimage_header_crc32(const struct dspg_image_header *header)
+{
+	return dspgimage_crc32(header, offsetof(struct dspg_image_header,
+						crc32));
+}
+
+static int dspgimage_check_params(struct image_tool_params *params)
+{
+	return !params->dflag;
+}
+
+static int dspgimage_payload_verify(const unsigned char *buf, int size,
+				    uint32_t offset, uint32_t payload_size,
+				    uint32_t crc)
+{
+	if (!payload_size)
+		return EXIT_SUCCESS;
+
+	if (offset > (uint32_t)size || payload_size > (uint32_t)size - offset) {
+		printf("Truncated file\n");
+		return EXIT_FAILURE;
+	}
+
+	if (dspgimage_crc32(buf + offset, payload_size) != crc) {
+		printf("Incorrect CRC32\n");
+		return EXIT_FAILURE;
+	}
+
+	return EXIT_SUCCESS;
+}
+
+static int dspgimage_verify_header(unsigned char *buf, int size,
+				   struct image_tool_params *params)
+{
+	const struct dspg_image_header *header = (void *)buf;
+
+	if (size < 0 || (size_t)size < sizeof(*header))
+		return EXIT_FAILURE;
+
+	if (le32_to_cpu(header->size) != sizeof(*header))
+		return EXIT_FAILURE;
+
+	if (dspgimage_header_crc32(header) != le32_to_cpu(header->crc32))
+		return EXIT_FAILURE;
+
+	if (!(le32_to_cpu(header->flags) & DSPG_IMAGE_CRC32))
+		return EXIT_SUCCESS;
+
+	if (dspgimage_payload_verify(buf, size, le32_to_cpu(header->pre_offset),
+				     le32_to_cpu(header->pre_size),
+				     le32_to_cpu(header->pre_crc32)))
+		return EXIT_FAILURE;
+
+	return dspgimage_payload_verify(buf, size,
+					le32_to_cpu(header->load_offset),
+					le32_to_cpu(header->load_size),
+					le32_to_cpu(header->load_crc32));
+}
+
+static void dspgimage_print_header(const void *buf,
+				   struct image_tool_params *params)
+{
+	const struct dspg_image_header *header = buf;
+
+	if (header->pre_size)
+		printf("First stage size: %u\n", le32_to_cpu(header->pre_size));
+
+	if (!header->load_size)
+		return;
+
+	printf("Next stage size: %u\n", le32_to_cpu(header->load_size));
+	printf("Load address: 0x%08x\n", le32_to_cpu(header->load_addr));
+}
+
+static void dspgimage_set_header(void *buf, struct stat *sbuf, int infd,
+				 struct image_tool_params *params)
+{
+	struct dspg_image_header *header = buf;
+	uint32_t size = params->file_size - sizeof(*header);
+	uint32_t crc = dspgimage_crc32(buf + sizeof(*header), size);
+
+	header->size = cpu_to_le32(sizeof(*header));
+	header->flags = cpu_to_le32(DSPG_IMAGE_CRC32);
+
+	if (params->addr) {
+		header->load_offset = cpu_to_le32(sizeof(*header));
+		header->load_size = cpu_to_le32(size);
+		header->load_addr = cpu_to_le32(params->addr);
+		header->load_crc32 = cpu_to_le32(crc);
+	} else {
+		header->pre_offset = cpu_to_le32(sizeof(*header));
+		header->pre_size = cpu_to_le32(size);
+		header->pre_crc32 = cpu_to_le32(crc);
+	}
+
+	header->crc32 = cpu_to_le32(dspgimage_header_crc32(header));
+}
+
+static int dspgimage_check_image_type(uint8_t type)
+{
+	return type == IH_TYPE_DSPGIMAGE ? EXIT_SUCCESS : EXIT_FAILURE;
+}
+
+static int dspgimage_vrec_header(struct image_tool_params *params,
+				 struct image_type_params *tparams)
+{
+	tparams->hdr = calloc(1, sizeof(struct dspg_image_header));
+
+	return ALIGN(params->file_size, DSPG_IMAGE_ALIGN) - params->file_size;
+}
+
+U_BOOT_IMAGE_TYPE(
+	dspgimage,
+	"DSP Group Boot Image support",
+	sizeof(struct dspg_image_header),
+	NULL,
+	dspgimage_check_params,
+	dspgimage_verify_header,
+	dspgimage_print_header,
+	dspgimage_set_header,
+	NULL,
+	dspgimage_check_image_type,
+	NULL,
+	dspgimage_vrec_header
+);
-- 
2.34.1

