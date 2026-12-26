Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AD2606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SXJjXcfz;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=JysRxlkz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5002360656;
	Sat, 26 Dec 2026 10:35:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ogsSLGbsWnPE; Sat, 26 Dec 2026 10:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 32194606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798281326;
	b=V8a+6ktPinCPjE/ZQ0jPTPKcXq5iAHI1k13IfzRlY6I5yRhGQ6IH2h7wGI0Rnph79OP4
	 gMlq17tZgctDYbvkmvvPKG92s9ZJfQBLZt0l9x9AnLe4Jf8JboIljTIckLm3Sr8yRFSfB
	 cl9w8Y0nLLfze9/8ZU+8VuoTC4jRMfG0ZRgYWT6ew0Vr26TIDjE9iwsUDVKzBIe/LBhLu
	 EWcP49O0IYZu1lyrRs708mazJt2YUxU6ZvZadljTDxfxnzT0YebDSfWPF3nO5jABwDPJy
	 ie2gytCwW3veqNJrfzPj2MBKt+VG96UmNMGJ71Ocs0RlhsPQ9tkvb2bELXkOO7no48w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xlmSRzRR6XPbOH9veJ4n2E7ZZytCoS2VRSN2wkGUlmo=;
	b=oXDlnHV1BglB5B4wBvXaWKw4pneKsrZffO0zEiFZXoxIsaL8WsvCSTcU9jr/tMtjYRve
	 bn1TgMJOBeyvEZdyW35vjvpDLYl5qvHp2nnpBm4aP6jGCsY5vY51bJgOt/F863gntqDLw
	 2bosITgtVGXpKuwj/IP7tCWofiO1C0RtBtN0iFt3nOizRLqSWn/DoI0pp47PqUZ5rpxtW
	 sH/XtWElC4shJPakB9HfkdLW7Z1hZwMLiZFoSg3yu6Q4kin3oUCyuE3Q/xs8p5lvyNH9T
	 PVea7k5C25eOXO+Ucvn8XC1BAgyr2LFDXB8CfkeWNObeDtzz6NNmaewaSPoickESkig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798281326;
	bh=xlmSRzRR6XPbOH9veJ4n2E7ZZytCoS2VRSN2wkGUlmo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SXJjXcfz2uSrnvKonz2Qiliqb/cvgYhtU1vX92NI6W6wMHBZhN9P0IedwoSHEu5GZ
	 lf7+4QiCR5TDhIVmB+vE/cTvMjFs4ErMGkrhmhM0uKKm9t8yEHQvxXgcnPfaWWAOGd
	 FzLItcLWB5EzvAkRNqJZ2YC9hYTjpJizylUHNdT9cMZlUTBM3Y5oROss2j2GIddPFc
	 wSKV9G6WRvcBBwbNUD/T8Sx9gHaNzGAusPgUFJv1eZXsrxFmhEyy5BpPxBsrt9GqgR
	 NhzdXtEVehI1thSxYrKq+1Try7hWDYWPaOXxPWfCZ1GtsQe9VNpEBIyl5jd7U6M5Br
	 tYzCHyRChXoCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32194606EB;
	Sat, 26 Dec 2026 10:35:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 94BB322B
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7A68780D07
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6mvdjFuNoP3n for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:35:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E0D75809CA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=JysRxlkz
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E0D75809CA
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:23 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=JysRxlkz9Fgo7CybvZrTd6kpF5Je5f/6UnVX+7hgGkV6zBDFpO3yrVt7rWStdKEWxnmIDUJ6gX8gEiSplwDTE2OLsWmY1uwFbjNX3wk0s5Z5vfxtTsjHL2OcpswxF5HVccFGXdNLE79BTzgYWugNOiFQr46RrjYMTtr/rfoyN/4=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=xlmSRzRR6XPbOH9veJ4n2E7ZZytCoS2VRSN2wkGUlmo=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798281298207553.3976593728551;
 Sat, 26 Dec 2026 02:34:58 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Sat, 26 Dec 2026 18:33:17 +0800
Subject: [PATCH v2 4/7] riscv: spacemit: k3: Initialize the Port A USB3 PHY
 for fastboot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-k3-fastboot-v2-4-9e0ea0249e6a@pigmoral.tech>
References: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
In-Reply-To: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
X-Mailer: b4 0.16.0
X-ZohoMailClient: External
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USB3 Port A requires USB3 PHY configuration even for USB2 operation.
Configuring the USB2 PHY alone is therefore insufficient for USB
fastboot.

Configure the PHY_PU_SEL register from a board-level post-probe event
hook to support the fastboot command in U-Boot proper. Keep this
temporary initialization out of SPL, since SPL fastboot is only used
for USB boot, where the BootROM has already configured the PHY.

This temporary implementation only supports gadget mode for fastboot.
Once the kernel PHY support is ready, we can port it to U-Boot and
remove this board-level initialization.

Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 board/spacemit/k3/Makefile |  6 +++++-
 board/spacemit/k3/board.c  | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/board/spacemit/k3/Makefile b/board/spacemit/k3/Makefile
index 67f30a40e6c..f0345d11290 100644
--- a/board/spacemit/k3/Makefile
+++ b/board/spacemit/k3/Makefile
@@ -2,4 +2,8 @@
 #
 # Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
 
-obj-$(CONFIG_SPL_BUILD) += spl.o
+ifdef CONFIG_SPL_BUILD
+obj-y += spl.o
+else
+obj-y += board.o
+endif
diff --git a/board/spacemit/k3/board.c b/board/spacemit/k3/board.c
new file mode 100644
index 00000000000..6fd7414f67a
--- /dev/null
+++ b/board/spacemit/k3/board.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
+ */
+
+#include <asm/io.h>
+#include <dm.h>
+#include <event.h>
+#include <linux/bitops.h>
+
+#define PHY_PU_SEL			0x40
+#define  PHY_PU_SEL_CFG_STATUS		BIT(9)
+#define  PHY_PU_SEL_OVRD_STATUS		BIT(10)
+
+/*
+ * Port A requires USB3 PHY configuration even for USB2 operation. Provide
+ * temporary initialization for fastboot until a USB3 PHY driver is available.
+ */
+static int porta_phy_init(struct udevice *dev)
+{
+	void __iomem *phy = (void __iomem *)0xcad30000;
+
+	if (!CONFIG_IS_ENABLED(USB_GADGET))
+		return 0;
+
+	if (!ofnode_equal(dev_ofnode(dev), ofnode_path("/soc/usb@cad00000")))
+		return 0;
+
+	clrsetbits_le32(phy + PHY_PU_SEL,
+			PHY_PU_SEL_CFG_STATUS | PHY_PU_SEL_OVRD_STATUS,
+			PHY_PU_SEL_OVRD_STATUS);
+
+	return 0;
+}
+
+static int dm_post_probe(void *ctx, struct event *event)
+{
+	struct udevice *dev = event->data.dm.dev;
+
+	if (device_get_uclass_id(dev) == UCLASS_USB_GADGET_GENERIC)
+		return porta_phy_init(dev);
+
+	return 0;
+}
+
+EVENT_SPY_FULL(EVT_DM_POST_PROBE, dm_post_probe);

-- 
2.56.1

