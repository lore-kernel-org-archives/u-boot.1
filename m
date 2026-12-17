Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2275E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n1xgCgPf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLBBxNuk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBB60410BD;
	Thu, 17 Dec 2026 13:34:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VBF8ccaJToE4; Thu, 17 Dec 2026 13:34:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 33ECE41206
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514441;
	b=Z+lKnXJ2Zy+SmhXQTqbtHd5NKYx/bSznyXNFyTKKQnRuKbOaSyLlJsFgpUnvs6cTT1Ps
	 4IiAEWyJIKLMjzmygW9k8bgO8nu8EOpdtnlYlL7bxmubtj+arZH4GnxE+DyphFGPWPnLB
	 y6GZXNiiLxqP/YM9hYhBCqtTadxpxgLDj3FKFlpWFRK6Gxau4BLvTOGMCYZcVXjhNOKWU
	 Ay+iSo5gBCUhEYI5WFcfKNnhs91UJEJjXqx0Ux6kl8S/Rayj5opCZSxtJ6ZGzhCITTPwc
	 x8T9Lrojg5So+alLUXxGej0qD5SkXoLHtuIZHKxEIqWPn5315N7t4DvQky46nYtLQ4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514441;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=3H2BHAFlbgCnpbwmBwt+ivTsRKt67A0AlnqKNqWsqMI=;
	b=X+Vz35ftj49BZ3gmnmvJxt80jQPZtibuegiQNGy1qqO8Y9doG0gNyHQ7WHSRSq/loiIe
	 iHi6nZVmrt7VDVvnfC6by/cnzQQUrZXocdVQBkhSrLjgNZH7SzX8o2Vi61HoMbyr6qPfN
	 wbdDvqdqRujAGRQpJBC+eYFqKU5n9fDoQMbkG68wkndd7ILvazBY69rSUPk+7d5lk3gEr
	 MER/efHiEUGBT+yMVD0h0h1emHjgbWTM2GVbiug6KdPWjO19+dJHcEgJ1hG96ecj5Juda
	 KOM1lLdIjmudc5LrBytOxAcMLrZMAxKGfS1o4SdmpsG9IbBWetmMFGz3tYkbCAPYhiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514441;
	bh=3H2BHAFlbgCnpbwmBwt+ivTsRKt67A0AlnqKNqWsqMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=n1xgCgPfE64BpRX6VlF4t05WKpC1+4PDN/8GlJ5uHwkPTGx+vDgXzeGspip8nOQrV
	 UB58COjE4wfPXittUhBgX+1UzJslROpn/OgeOis0eBYzvdoFdV67mpJWcfLkLeTrrV
	 JoKLA5WgDVJ2/monJ7BqTGKaK1FLiHMsjUl1EHZsZDAv/hKQ1qGBe5rNOK8OpUc1pA
	 b9IunQyh/aiKrUAJZX6bldsBff0rs0KN6PuIGb8kIwqemVLMioDO/phGSQeanDgTCf
	 hfXv6+mNCp00mprWwxFhQEie5juMee4jIAd9jRxH13lgA6gQQRt07bk1ANt7YXbsjo
	 JYQcQh/uQBEuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33ECE41206;
	Thu, 17 Dec 2026 13:34:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 43278E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3DF6A40C82
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2AAkOLQFGp2i for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:02:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 413C040722
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=aLBBxNuk
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 413C040722
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A867B400E3;
 Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D37FD1F00936;
 Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512567;
 bh=3H2BHAFlbgCnpbwmBwt+ivTsRKt67A0AlnqKNqWsqMI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=aLBBxNukukiQalU/w0dSr1IR+ea7lVG6P8Z2lIAT8vnaeXkBBNG4wAO0SU8PtYK/S
 ugTv/OUB6MEVieCuF7A4ZPNG+cS2a0NS8z4sehjegRgnwFrS3g+NcS+3QQB5Y7JHGy
 /aDcvz+BEe7j0goIkbej4eav1J1cAoTimLOd7t7h9e2yMDT3LdFTPL7A8sTX00qswf
 gSBHLEYMkS0UiH+jm0K5QWMqbZvbW3skl97gnfCiKozBfa8lqc/ePNkgGm1hFRryDX
 AGWZjjrfo+v+/ZAU+yR0oIwKINiUhofOkcad1jKTwiLz9Ej3cLf6Brto8dyJn3bMPC
 uLhALv09x9K/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5EBB554C83;
 Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 14:02:39 +0100
Subject: [PATCH v2 4/8] pinctrl: qcom: add SM8750 TLMM driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-qcom-sm8750-support-v2-4-c3270d36bfa4@gmail.com>
References: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
In-Reply-To: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512562; l=4846;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=sfn3WHPxIARimHnnGgjAO7Q+RDVAmoMOZZuVX6KH3Xc=;
 b=oGZMBl11P/3GGdJtrlms20SrSZNODN8E61hpYna3GO+bD/wlwd+8EXICCiMGWxM3iOKM7E+CI
 SErKdKgpeU5A3R/kZgm+RGk7hxCcPjUL8FAZKkF81eIGgAXSRqX+UdH
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Add the Qualcomm SM8750 TLMM pinctrl driver supporting 215 GPIOs plus
the 4 special pins (ufs_reset, sdc2_clk, sdc2_cmd, sdc2_data) and
console/PCIe pinmux functions.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
---
Changes in v2:
- Match the Linux SPDX identifier (GPL-2.0-only) as requested by
  Sumit Garg.
- Add Sumit Garg's Reviewed-by.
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
index 00000000..5a4fe133
--- /dev/null
+++ b/drivers/pinctrl/qcom/pinctrl-sm8750.c
@@ -0,0 +1,101 @@
+// SPDX-License-Identifier: GPL-2.0-only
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


