Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B281606A322
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1MYMYI82;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bz1hmOjZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71C9A4071C;
	Mon,  7 Dec 2026 13:15:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xlmSjFaUu3yE; Mon,  7 Dec 2026 13:15:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76BBB406EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649312;
	b=naimyy9sw2aFdpBttjA7xigVDbvAGNrwn9niB7DpGyWGvCJbymvYuT92UMI8tR2I0l8P
	 oIRlPax3oXuo9w3GCG0TswhfGGrL5ll9uhpuxVonApwhDA0cB9hNqi1mKu2y920dB10Xb
	 stT4dtQPfIY5MO+os8qgACOR3TwRIRoFBwjc/O04gFhMOBIM7uvCh06yXtfr9Jttq6ZLB
	 cyzWobHWf4Ml9IKBkHIOHIGTbyzXZVSbH78eTBjySSSoXzHzIgwgqmTTe3uJdsDTHdW9C
	 weGT7p4pkuzsCfDm1zNv7hhXPhnt+DVVpRRDlCCD3/5nC6MuyjsH+9LqsxEV2q37jmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649312;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=GH/77PQKuvZXnciNflbeWftLuFqeigSZlF20fQJP26U=;
	b=LrjXxZDLVT7TPfdFNUpVo6SvXkdOB+MV9zjgiqJEflV2CCDy4OH5G8g2JwMsH4nYQMB+
	 4be8aZ1ix75W+UkACl/GUhXvZhFCva5oFaCCDVtD2VTWTF6hARZZJgR5f4QvASsGX3OAI
	 xxAXsXVw54KO1jazO8kDffjLuwL+LUHbc9hBMQoXmpRe264EPQTOf+BlnXWovzghaw/Q+
	 wPlqKd+P59MinIbanXh5s7CXfzofm3TUB9ljsXiDN9pFyevoNMZnvAxq8DkaDNMsr/KVf
	 bWRHBH/sXq01kPrj5Fst/PiVELpgpLF2Prbq+xs9BbRHKQ7ek54rkY+X2kPIkbyIvBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bz1hmOjZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649312;
	bh=GH/77PQKuvZXnciNflbeWftLuFqeigSZlF20fQJP26U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=1MYMYI826TqyDHiLA9st0i6oxhz0BnkRIs+fX60KUJp82YfqWQ5ow5ZAZdPu5h+zO
	 XmHxDd7O/51NryITUt/yDZ2LN0wToggmRMG61QolOm7YPnFZzXzOSEvQbynF13LbMZ
	 4uTYAYcMAj9TCIs2xhJFf70IuOSp4A/14fHtI6zMYvQkIgepJjRVcEJxYB5Mtjv3ru
	 3Rus2QNSo4pP+GKfXF/Qeqnb7v+Nufq0XGDU6CinKVQn6HakOq8DgYaC7+rZZsFpNE
	 coPmCyNFIoiTmuCcKHyRT9cqpn/M9x7n1OOMDGANWLbAJjlLz+Xk03bOHUJEf8XUg9
	 cEm/debjI/9IA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76BBB406EF;
	Mon,  7 Dec 2026 13:15:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D8D7E0
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 23F02405B6
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BrCMcG6Pokhx for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 19:29:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 43355405F8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bz1hmOjZ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 43355405F8
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D76D760D9F;
 Sun,  6 Dec 2026 19:29:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E30D11F00A10;
 Sun,  6 Dec 2026 19:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585340;
 bh=GH/77PQKuvZXnciNflbeWftLuFqeigSZlF20fQJP26U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=bz1hmOjZfsp4KZZAcHMVPTQgTQSJoU4YxAb+Miw30OlzpnypX8JWY6qH0WdIwsJgB
 9GTEs15nY6I3qMTLOVoXdKBBaSNcuhcf4O9IWp8nmR36R6wTWKvV9v+Gu5NxbuBEcL
 CIImy7p6OGZSpj3NpnCFGvDtnGFleq/KVOyPJvxmPLTVenRl023La3g0GcWmnZRgsx
 zBYc4q8YC5pVEeRLQ/nWjsfw9lgANG05onSQgJK6tyK2NbhsTRqU/IF2N8GENmOU6S
 YxcE95MNqGXMfZkSS+NXeREpSC1NqgqooOavpaqF9MrSdujOvEY04DSNLDFfaN23PO
 j42zqGSG0ReVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7324D5088F;
 Sun,  6 Dec 2026 19:28:59 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:18:08 +0100
Subject: [PATCH 2/6] pinctrl: qcom: add SM8750 TLMM driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-qcom-sm8750-support-v1-2-097c8842f1c5@gmail.com>
References: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
In-Reply-To: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585337; l=4652;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=eElDZpsdBds5gBu/y9ysmBliyXjYLFDRM+f7/xZKxW8=;
 b=wHIt6dDujrXpY6OytaYm6+ZcCY4Omu5Ll8/A7prz7y1cxI3zP0tdIafGgMBRQWa5e+YTC4Cns
 +zZb3aiXehfADKopMxhe552igkO5mz7BB4pEzgsF9KXhakCHIcBUNmO
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Add the Qualcomm SM8750 TLMM pinctrl driver supporting 215 GPIOs plus
the 4 special pins (ufs_reset, sdc2_clk, sdc2_cmd, sdc2_data) and
console/PCIe pinmux functions.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/pinctrl/qcom/Kconfig          |   8 +++
 drivers/pinctrl/qcom/Makefile         |   1 +
 drivers/pinctrl/qcom/pinctrl-sm8750.c | 101 ++++++++++++++++++++++++++++++++++
 3 files changed, 110 insertions(+)

diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
index fa0385f1..cefff90e 100644
--- a/drivers/pinctrl/qcom/Kconfig
+++ b/drivers/pinctrl/qcom/Kconfig
@@ -203,6 +203,14 @@ config PINCTRL_QCOM_SM8650
 	  Say Y here to enable support for pinctrl on the Snapdragon SM8650 SoC,
 	  as well as the associated GPIO driver.
 
+config PINCTRL_QCOM_SM8750
+	bool "Qualcomm SM8750 Pinctrl"
+	default y if PINCTRL_QCOM_GENERIC
+	select PINCTRL_QCOM
+	help
+	  Say Y here to enable support for pinctrl on the Snapdragon SM8750 SoC,
+	  as well as the associated GPIO driver.
+
 config PINCTRL_QCOM_X1E80100
 	bool "Qualcomm X1E80100 Pinctrl"
 	default y if PINCTRL_QCOM_GENERIC
diff --git a/drivers/pinctrl/qcom/Makefile b/drivers/pinctrl/qcom/Makefile
index 97d59f5e..4c94803c 100644
--- a/drivers/pinctrl/qcom/Makefile
+++ b/drivers/pinctrl/qcom/Makefile
@@ -27,4 +27,5 @@ obj-$(CONFIG_PINCTRL_QCOM_SM8150) += pinctrl-sm8150.o
 obj-$(CONFIG_PINCTRL_QCOM_SM8250) += pinctrl-sm8250.o
 obj-$(CONFIG_PINCTRL_QCOM_SM8550) += pinctrl-sm8550.o
 obj-$(CONFIG_PINCTRL_QCOM_SM8650) += pinctrl-sm8650.o
+obj-$(CONFIG_PINCTRL_QCOM_SM8750) += pinctrl-sm8750.o
 obj-$(CONFIG_PINCTRL_QCOM_X1E80100) += pinctrl-x1e80100.o
diff --git a/drivers/pinctrl/qcom/pinctrl-sm8750.c b/drivers/pinctrl/qcom/pinctrl-sm8750.c
new file mode 100644
index 00000000..639d746c
--- /dev/null
+++ b/drivers/pinctrl/qcom/pinctrl-sm8750.c
@@ -0,0 +1,101 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Qualcomm SM8750 TLMM pinctrl driver
+ *
+ * Pin count and special pin register offsets derived from the mainline
+ * Linux SM8750 TLMM driver.
+ */
+
+#include <dm.h>
+
+#include "pinctrl-qcom.h"
+
+#define MAX_PIN_NAME_LEN 32
+static char pin_name[MAX_PIN_NAME_LEN] __section(".data");
+
+static const struct pinctrl_function msm_pinctrl_functions[] = {
+	{ "gpio", 0 },
+	{ "qup2_se7", 1 },
+	{ "qup1_se3", 1 },
+	{ "pcie0_clk_req_n", 1 },
+};
+
+#define SDC_QDSD_PINGROUP(pg_name, ctl, pull, drv)	\
+	{						\
+		.name = pg_name,			\
+		.ctl_reg = ctl,				\
+		.io_reg = 0,				\
+		.pull_bit = pull,			\
+		.drv_bit = drv,				\
+		.oe_bit = -1,				\
+		.in_bit = -1,				\
+		.out_bit = -1,				\
+	}
+
+#define UFS_RESET(pg_name, ctl, io)			\
+	{						\
+		.name = pg_name,			\
+		.ctl_reg = ctl,				\
+		.io_reg = io,				\
+		.pull_bit = 3,				\
+		.drv_bit = 0,				\
+		.oe_bit = -1,				\
+		.in_bit = -1,				\
+		.out_bit = 0,				\
+	}
+
+static const struct msm_special_pin_data msm_special_pins_data[] = {
+	[0] = UFS_RESET("ufs_reset", 0xe2004, 0xe3000),
+	[1] = SDC_QDSD_PINGROUP("sdc2_clk", 0xdb000, 14, 6),
+	[2] = SDC_QDSD_PINGROUP("sdc2_cmd", 0xdb000, 11, 3),
+	[3] = SDC_QDSD_PINGROUP("sdc2_data", 0xdb000, 9, 0),
+};
+
+static const char *sm8750_get_function_name(struct udevice *dev,
+					    unsigned int selector)
+{
+	return msm_pinctrl_functions[selector].name;
+}
+
+static const char *sm8750_get_pin_name(struct udevice *dev,
+				       unsigned int selector)
+{
+	if (selector >= 215 && selector <= 218)
+		snprintf(pin_name, MAX_PIN_NAME_LEN, "%s",
+			 msm_special_pins_data[selector - 215].name);
+	else
+		snprintf(pin_name, MAX_PIN_NAME_LEN, "gpio%u", selector);
+
+	return pin_name;
+}
+
+static int sm8750_get_function_mux(__maybe_unused unsigned int pin,
+				   unsigned int selector)
+{
+	return msm_pinctrl_functions[selector].val;
+}
+
+static struct msm_pinctrl_data sm8750_data = {
+	.pin_data = {
+		.pin_count = 219,
+		.special_pins_start = 215,
+		.special_pins_data = msm_special_pins_data,
+	},
+	.functions_count = ARRAY_SIZE(msm_pinctrl_functions),
+	.get_function_name = sm8750_get_function_name,
+	.get_function_mux = sm8750_get_function_mux,
+	.get_pin_name = sm8750_get_pin_name,
+};
+
+static const struct udevice_id msm_pinctrl_ids[] = {
+	{ .compatible = "qcom,sm8750-tlmm", .data = (ulong)&sm8750_data },
+	{ /* Sentinel */ }
+};
+
+U_BOOT_DRIVER(pinctrl_sm8750) = {
+	.name		= "pinctrl_sm8750",
+	.id		= UCLASS_NOP,
+	.of_match	= msm_pinctrl_ids,
+	.ops		= &msm_pinctrl_ops,
+	.bind		= msm_pinctrl_bind,
+};

-- 
2.56.1


