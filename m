Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758BE606A327
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=odgwUjzb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q7xl29Kr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3351540F36;
	Wed, 16 Dec 2026 11:31:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mXa13qqR0CXx; Wed, 16 Dec 2026 11:31:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 183C240EF6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420683;
	b=YjwrZ5258UGAOWjfWzzcd+B6n+A9SE/ioh4aFULqjhyvK2sP7AXtQD0/O/MYLp9cQj0Y
	 qsLJrZVHP+NX7hXyz9qNsNB0twTU8wG+twl4h0EDv/+igVJ0jPV/ZfnoPmQkPwVTZnpWo
	 oTEa6NemcxF4944gz3u4qHRxLxCGKB3f48eerC0vTqOxpDGrMmRzyv5UdjVAw5q5SWaFG
	 aVRaVDljH8RLCCV74NKKlHZC7rfHb13P5lQfwUgd1aLuxVarsP67uROrh+fha0XzYdJq4
	 K9l4etu3SpIZ3wYhWQujCD/WDOONnM9gRdSRarXvwh/iLUeySiPDVLR7q5hk800Xqnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EPnDN5mqPRCP4fFRs5P7OsCYt7+b0rC3dsviOcNl7JQ=;
	b=i+d8zRtHFZBpCUcnO9YgQtsUmdwIm7KTw7AoFsmL/JYncWdO4H2l52Xq+TmmC0gvUsXs
	 bZUZmYnRAhrxsoeqnqvoLP/wrTB+3m4NEuuDndS1PQen7zjJTrM6f2aGAfXEBXPDz+D60
	 Jqm7dmsIUhDgZVuvTen7G2F2e7GlIaUJCWqnzcSgZrYqv4wBA/VRQO063jk3nILV2HcC5
	 imcFjjnOEY7Vj4+jEM9Lkhbc5KZZUIaJ36A5Q8RatqxOiiLfzvOQV8SXOESQCEugxeF2H
	 pdI0bGiaRnbnYZ1Ggej3v1z6UcR4teU2VpPKKBe/aLZWhwDNg/pmfGWySpBH2hfJVxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420683;
	bh=EPnDN5mqPRCP4fFRs5P7OsCYt7+b0rC3dsviOcNl7JQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=odgwUjzbq9gElpDtJ7IBiBut1gy/ZUkZ+YC5DBzAwYGCX0dXI6hWW2tgtqIL249qw
	 cWbu9gBtMfPnTU5PMXHlXxA5FAwY3jR6JbYZmjLY8YOIVosUcA05K3vXwy4de22aHw
	 s5eGwNxe4syLUx/T5e9JY1kKnDCk5iVEhNhtePQ9tWoZLaPoCL90KMJmT1U30NFdj5
	 q23H9SYtb4xh0pI+fAV4h9hnqUVYQfcFwquCoReIAqbUVy0FYqsJYN0cOWGvzrjndi
	 IS+TQcwAdo96Ku6Ra+caFIMTeJbDQDoHpndy+JcYy/Qfwt3LeT/7hQug/90sXDRAmn
	 hBLBXKmEzpOQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 183C240EF6;
	Wed, 16 Dec 2026 11:31:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A82281A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:51:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 99E4D82125
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:51:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 57qt9CHdWzlE for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:51:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6848582124
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::533"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::533; helo=mail-ed1-x533.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=Q7xl29Kr
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [IPv6:2a00:1450:4864:20::533])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6848582124
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:50:59 +0000 (UTC)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbbe954so206071a12.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414658; x=1798019458;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EPnDN5mqPRCP4fFRs5P7OsCYt7+b0rC3dsviOcNl7JQ=;
 b=Q7xl29KrWfu9ogqcu/b6d3l4LK1w7xSfswzMnQv1avuFhEOGbBtRXxOywTozC90fSQ
 8ox+tmFTlSD4iYe6RtllVz9io4wDPxAGdYXNbmbgUYZQzP+3N0HzoFbw/G8Ffboy2gjW
 1fE7vufLdv3MyagsnSKzNE539Cigj4DL925ZLZ8eg67zvAc4/eTkbCZXN3ckEP4D7NxK
 M+FWEMJ/8hA89KGFtxhLyjQmrtc3fQ+2r+MTTc7IgD6AkMkmoJkBICqlF4xuPZA3+Do0
 VH/1vffE99bo9MndhYai1fUBpwn4U1d3P3I6ltm51ulXUuARhiOomPvX0m98hydp/fWm
 6lFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414658; x=1798019458;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EPnDN5mqPRCP4fFRs5P7OsCYt7+b0rC3dsviOcNl7JQ=;
 b=RlK3D7xcbSEoSoVbwQMffvMoOXXmj5yGxlCdxumKQAegVFMzYsJynaIasrQGwgZmoc
 9GTExIr6rYH48676JMABoVffO+bEPeQeJ8crDt+1GAxLFLgZ+d85UiiYWH9lM0xw+bT6
 Xo3iXQRlRzVKR9voS6yUi3nxyWsYr5xMus88o1av66AdNXEPRhaVsW2+ZqWi6QFlIDcR
 zEprHlb8JxAXr6I7ir3FZhsuKHvq+Y9uV2DI2i9SpB3hD7bcvoIaYNTG/AaThBp9wQnm
 i18PXNyeTOWw2uh2FAouIDrAaQrxsTl6GwENZquXbUZ8xMOaw0EFlZVOnhzyBQXrGWnT
 tjzg==
X-Gm-Message-State: AB4q+uGjR6q1+cm+AxG3BaEWeV3Op4M/PYwHQA+RvgMdp1XTPIDVN8b+
 NVGB1Gv/j8x5X5HB2rKAAForQVSya48kmhJoOnKB2//ZUrpVNp9Et70ZwFPKU5SOTuUuHL95gA4
 82KVV
X-Gm-Gg: AZFdTZcus3Nu5B270or6YB+CFFC4sBBP9SU6/35xo3o7o9krsVvrrdFawOQxb06+imQ
 BioVtlh6KlXI7wZWi8mifzYgtJEz+rGDs7fsq/qxdXCg6b+VKHVVnZv7ikcA+KAnGtCj1zVGrcI
 UsIA2CT2xIu7aXDWGkfG9pDaf/yCjr9cn90EITfz4BR8YRf1wqk9hBoCFaljScWGAmhBHoMjf9m
 QeyCX8L0zPWIFdBZcaQeFdmAnAhiYc8+/t2Ha+x2P+nvx1weV2buNCNgu2uqN10LkTmPdJvYRa6
 t/85vHv+ca25z2ejTy5elbMrkbkpyDAgPCAevhVi34VyQB7aOF7mxUFPSKXJ6F81VhYj7dWBxKF
 R5D+kDK7DYwMxjaDoTUPDaIw+3VU46aiD7kLhlqgxdgndwNQgNq9fwmqTYXXwlKPnNKJLrWxZKi
 UhkjUOMES5pW35xP3lZg03z8Xitbhsw9Iss8Zy2E+oViyvbbtf9m/APeRtoc20D/0cExbByHW2A
 YbQ9YrY2qrTyRNIm2kNmXvobqhygZqQ6AORKw+yZ3K6XCA69on7hNHWcBsNsMFHn/r/hck0B8aF
 WkKmx70m4X5Zf3cuZVs3ENLbLENIUFDyK5Qq4+klnPBMpJZM2d7oHGjghOUAJaN2nzVvbnQ6XsV
 lNMoggvcQwRpujYHQz3IeYw3p35bWS1w=
X-Received: by 2002:a05:6402:20d4:20b0:6bb:a807:c913 with SMTP id
 4fb4d7f45d1cf-6c92be98ab3mr1690269a12.0.1797414658058; 
 Wed, 16 Dec 2026 01:50:58 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805c1d950sm1645429a12.21.2026.12.16.01.50.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:50:57 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Jerome Forissier <jerome.forissier@linaro.org>,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 01/63] usb: host: re-import xhci-ext-caps.h from kernel
 v6.16
Date: Wed, 16 Dec 2026 10:49:13 +0100
Message-ID: <20261216095016.1971946-2-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095016.1971946-1-anders.roxell@linaro.org>
References: <20261216095016.1971946-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:19 +0000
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

From: Jerome Forissier <jerome.forissier@linaro.org>

Import drivers/usb/host/xhci-ext-caps.h from Linux v6.16. The file
is needed by the updated DWC3 code.

Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 drivers/usb/host/xhci-ext-caps.h | 158 +++++++++++++++++++++++++++++++
 1 file changed, 158 insertions(+)
 create mode 100644 drivers/usb/host/xhci-ext-caps.h

diff --git a/drivers/usb/host/xhci-ext-caps.h b/drivers/usb/host/xhci-ext-caps.h
new file mode 100644
index 000000000000..c93bcf4f4f7d
--- /dev/null
+++ b/drivers/usb/host/xhci-ext-caps.h
@@ -0,0 +1,158 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Imported from Linux v6.16 */
+/*
+ * xHCI host controller driver
+ *
+ * Copyright (C) 2008 Intel Corp.
+ *
+ * Author: Sarah Sharp
+ * Some code borrowed from the Linux EHCI driver.
+ */
+
+/* HC should halt within 16 ms, but use 32 ms as some hosts take longer */
+#define XHCI_MAX_HALT_USEC	(32 * 1000)
+/* HC not running - set to 1 when run/stop bit is cleared. */
+#define XHCI_STS_HALT		(1<<0)
+
+/* HCCPARAMS offset from PCI base address */
+#define XHCI_HCC_PARAMS_OFFSET	0x10
+/* HCCPARAMS contains the first extended capability pointer */
+#define XHCI_HCC_EXT_CAPS(p)	(((p)>>16)&0xffff)
+
+/* Command and Status registers offset from the Operational Registers address */
+#define XHCI_CMD_OFFSET		0x00
+#define XHCI_STS_OFFSET		0x04
+
+#define XHCI_MAX_EXT_CAPS		50
+
+/* Capability Register */
+/* bits 7:0 - how long is the Capabilities register */
+#define XHCI_HC_LENGTH(p)	(((p)>>00)&0x00ff)
+
+/* Extended capability register fields */
+#define XHCI_EXT_CAPS_ID(p)	(((p)>>0)&0xff)
+#define XHCI_EXT_CAPS_NEXT(p)	(((p)>>8)&0xff)
+#define	XHCI_EXT_CAPS_VAL(p)	((p)>>16)
+/* Extended capability IDs - ID 0 reserved */
+#define XHCI_EXT_CAPS_LEGACY	1
+#define XHCI_EXT_CAPS_PROTOCOL	2
+#define XHCI_EXT_CAPS_PM	3
+#define XHCI_EXT_CAPS_VIRT	4
+#define XHCI_EXT_CAPS_ROUTE	5
+/* IDs 6-9 reserved */
+#define XHCI_EXT_CAPS_DEBUG	10
+/* Vendor caps */
+#define XHCI_EXT_CAPS_VENDOR_INTEL	192
+#define XHCI_EXT_CAPS_INTEL_SPR_SHADOW	206
+/* USB Legacy Support Capability - section 7.1.1 */
+#define XHCI_HC_BIOS_OWNED	(1 << 16)
+#define XHCI_HC_OS_OWNED	(1 << 24)
+
+/* USB Legacy Support Capability - section 7.1.1 */
+/* Add this offset, plus the value of xECP in HCCPARAMS to the base address */
+#define XHCI_LEGACY_SUPPORT_OFFSET	(0x00)
+
+/* USB Legacy Support Control and Status Register  - section 7.1.2 */
+/* Add this offset, plus the value of xECP in HCCPARAMS to the base address */
+#define XHCI_LEGACY_CONTROL_OFFSET	(0x04)
+/* bits 1:3, 5:12, and 17:19 need to be preserved; bits 21:28 should be zero */
+#define	XHCI_LEGACY_DISABLE_SMI		((0x7 << 1) + (0xff << 5) + (0x7 << 17))
+#define XHCI_LEGACY_SMI_EVENTS		(0x7 << 29)
+
+/* USB 2.0 xHCI 0.96 L1C capability - section 7.2.2.1.3.2 */
+#define XHCI_L1C               (1 << 16)
+
+/* USB 2.0 xHCI 1.0 hardware LMP capability - section 7.2.2.1.3.2 */
+#define XHCI_HLC               (1 << 19)
+#define XHCI_BLC               (1 << 20)
+
+/* Intel SPR shadow capability */
+#define XHCI_INTEL_SPR_ESS_PORT_OFFSET  0x8ac4	/* SuperSpeed port control */
+#define XHCI_INTEL_SPR_TUNEN	BIT(4)		/* Tunnel mode enabled */
+
+/* command register values to disable interrupts and halt the HC */
+/* start/stop HC execution - do not write unless HC is halted*/
+#define XHCI_CMD_RUN		(1 << 0)
+/* Event Interrupt Enable - get irq when EINT bit is set in USBSTS register */
+#define XHCI_CMD_EIE		(1 << 2)
+/* Host System Error Interrupt Enable - get irq when HSEIE bit set in USBSTS */
+#define XHCI_CMD_HSEIE		(1 << 3)
+/* Enable Wrap Event - '1' means xHC generates an event when MFINDEX wraps. */
+#define XHCI_CMD_EWE		(1 << 10)
+
+#define XHCI_IRQS		(XHCI_CMD_EIE | XHCI_CMD_HSEIE | XHCI_CMD_EWE)
+
+/* true: Controller Not Ready to accept doorbell or op reg writes after reset */
+#define XHCI_STS_CNR		(1 << 11)
+
+/**
+ * struct xhci_protocol_caps
+ * @revision:		major revision, minor revision, capability ID,
+ *			and next capability pointer.
+ * @name_string:	Four ASCII characters to say which spec this xHC
+ *			follows, typically "USB ".
+ * @port_info:		Port offset, count, and protocol-defined information.
+ */
+struct xhci_protocol_caps {
+	u32	revision;
+	u32	name_string;
+	u32	port_info;
+};
+
+#define	XHCI_EXT_PORT_MAJOR(x)	(((x) >> 24) & 0xff)
+#define	XHCI_EXT_PORT_MINOR(x)	(((x) >> 16) & 0xff)
+#define	XHCI_EXT_PORT_PSIC(x)	(((x) >> 28) & 0x0f)
+#define	XHCI_EXT_PORT_OFF(x)	((x) & 0xff)
+#define	XHCI_EXT_PORT_COUNT(x)	(((x) >> 8) & 0xff)
+
+#define	XHCI_EXT_PORT_PSIV(x)	(((x) >> 0) & 0x0f)
+#define	XHCI_EXT_PORT_PSIE(x)	(((x) >> 4) & 0x03)
+#define	XHCI_EXT_PORT_PLT(x)	(((x) >> 6) & 0x03)
+#define	XHCI_EXT_PORT_PFD(x)	(((x) >> 8) & 0x01)
+#define	XHCI_EXT_PORT_LP(x)	(((x) >> 14) & 0x03)
+#define	XHCI_EXT_PORT_PSIM(x)	(((x) >> 16) & 0xffff)
+
+#include <linux/io.h>
+
+/**
+ * Find the offset of the extended capabilities with capability ID id.
+ *
+ * @base	PCI MMIO registers base address.
+ * @start	address at which to start looking, (0 or HCC_PARAMS to start at
+ *		beginning of list)
+ * @id		Extended capability ID to search for, or 0 for the next
+ *		capability
+ *
+ * Returns the offset of the next matching extended capability structure.
+ * Some capabilities can occur several times, e.g., the XHCI_EXT_CAPS_PROTOCOL,
+ * and this provides a way to find them all.
+ */
+
+static inline int xhci_find_next_ext_cap(void __iomem *base, u32 start, int id)
+{
+	u32 val;
+	u32 next;
+	u32 offset;
+
+	offset = start;
+	if (!start || start == XHCI_HCC_PARAMS_OFFSET) {
+		val = readl(base + XHCI_HCC_PARAMS_OFFSET);
+		if (val == ~0)
+			return 0;
+		offset = XHCI_HCC_EXT_CAPS(val) << 2;
+		if (!offset)
+			return 0;
+	}
+	do {
+		val = readl(base + offset);
+		if (val == ~0)
+			return 0;
+		if (offset != start && (id == 0 || XHCI_EXT_CAPS_ID(val) == id))
+			return offset;
+
+		next = XHCI_EXT_CAPS_NEXT(val);
+		offset += next << 2;
+	} while (next);
+
+	return 0;
+}
-- 
2.53.0

