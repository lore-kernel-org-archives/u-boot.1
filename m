Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97472606A33A
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 02:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d9c0moIc;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnNuVIoS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65E996088B;
	Sat,  5 Dec 2026 02:45:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kJPepN-gp93v; Sat,  5 Dec 2026 02:45:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 621BC60862
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796438724;
	b=hdCtYuBeKlNHnrjuSuYyjBvnbSqoaagv9pYFhGNWk3Zpu0URfGxfp0B0k08x/KgX+FLZ
	 yn1HxHJnSQKTM46qrQIk8A2d/SkQu9YOm8VRWt/ZCH0jccGrEifDdnqNVAC8EHsVSNiHd
	 JCl2repJYEav/ui26cKY3Ka1EXpeq9ojNkqFaPyyA176XEVTr05oea6P2ixR7zJDOWI3T
	 wvFFlzMMyw6DwYlzj55FW+bL4nf1KLtwaIC/orJumvVrc33CnoDnszzXms7hpvSsVvOpo
	 TGSKm1JZFpL0NtbnpNaNwPau1/LXvNSu27/6jmmCdAl15V2ETrRMHOnDJUSsL7GAvzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796438724;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=B5IK1A9lyBnt7xseTmJUQ/piM1Yx/7kfKNfYRFao63c=;
	b=j/cN/mMdlCI9OXWOyhpug0UgEygf0uMkeNMIkUrWBeVzZmtq6iAWCxw35xoQqDhUKZyK
	 PzxnFTwSTjRFW0I9lxyRSd0oU87haVwXjEWK6Lrza/xoEdH+Pvs0PH5YKgz0SnrsylcwN
	 qin4TiKWeKDqCTEyeeTc2C6efkuKrmxH26v431OnzMEz4889J/IcwAo/Giwx7jZe2FxsT
	 15P6JKXFDQ59Tn7cukC5VrMGrRhK5QW2F4JR7qohkgEDlt/BeMHksO3D/f7zoVefgiirf
	 dtqRB+K0fNIs2YerfFcnPrDwjg7t31QEfTqR0hxiSZoEzJau3Z1X9vOmD0b5nZIew0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnNuVIoS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796438724;
	bh=B5IK1A9lyBnt7xseTmJUQ/piM1Yx/7kfKNfYRFao63c=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=d9c0moIc/Ia5V6W9V8yVxI6vqtHXbofN2fQDMbBbl6cfcB6zYrHraLugCaPXZAzXJ
	 YbJ1nhT2JQYbLJBfS9dyHqp7Oyvv2aWI5IeQlwu3aPXvElFEVtDsbJvsTeGfJVAokD
	 e8Mq0mufvKZoAQQYaPGaiTzTW/TvTYy3TKdGlQjcgGukcOuOFVfm4yH5LgeNIuMCDf
	 ZGLffbpt6cFN+tUWicMZtFpVJcB2qgJFMakhuF37jQO43cz1nb6LYYrWtKLrqqVciJ
	 3G7mcSRrhSqjwFF49Jm75cJCVz1t+rFzjIp+8ZzLN1r/Q7sRc6ToBvkyz9LYdo+V0R
	 xSUhKmnbOfHaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 621BC60862;
	Sat,  5 Dec 2026 02:45:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 82743A0E
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 02:45:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7306F60808
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 02:45:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sUm1U939JcQO for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 02:45:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89CE660806
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VnNuVIoS
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com
 [IPv6:2607:f8b0:4864:20::132f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 89CE660806
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 02:45:21 +0000 (UTC)
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-3874cf7625cso1999776eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 18:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796438720; x=1797043520;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=B5IK1A9lyBnt7xseTmJUQ/piM1Yx/7kfKNfYRFao63c=;
 b=VnNuVIoSbrFWHnOlWxM1FUw00csUClolNONhoqUwK+lveFFTyw+I2JFjVKRuAXpzvb
 EPWQsx+3JIEJmvHwG/5yJX+7o4yJ1G0ZYDr9OOlfBd0Jcxs/dcplHlxHPHNPdK/hWqGo
 hCagBRVfgHYSbGWW27buzN80WzXUo2zH3ytEWzeoIzp8ERdKCVDo2AYPOmcMGsBTvfXD
 8m1jnpJ9a99tD+yr3K4w++RVAtlZPgMZtORmGACZ8CX7JfvWgiLmC+pkkrWMG97EBk7B
 HXMAdK/4yqBSl2yywzARXi+jBfwGHTyMfVoOpMh0Jdl0eXjsQcSHHZIzyQus5l6XQsRQ
 iGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796438720; x=1797043520;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B5IK1A9lyBnt7xseTmJUQ/piM1Yx/7kfKNfYRFao63c=;
 b=IrkYvS+t9s/S6ptbboZm67ojjzNO5hnUz/AjSDfsC8Eg1ZJZxjQ8ByOPVxLPSHEUI9
 TEyvnXmQ3lf8vcvKYJPUfwSAUKdrlPSouWC8kxl54rdbMavxTpaEqokEFSo2KbHaN9GC
 4iIZmhhivPlkxOZT9Uluhu/j4ySsitFR+J733BB2B7kch20YUKKelD1UgLVVnMnrLsIJ
 G3jjVJ7dsMLzx37B2hLME5UR3wJWgBzY2M4GnTJ7R/vgRs5X+jQWK9GWQjJVxId+LRZK
 +BfWp+I35FX5x9U784rbsfnRR5P86Br06sjma75D6HMyKX4bzjKxqwaURgl5S6gpfHRM
 lOmg==
X-Gm-Message-State: AB4q+uEC8G9cdItd2eQKu961FH8PzHc0ZWsznfXaND1kJv+5/VMXuMRi
 caf05Ou9+5863+RukoaFMi8IAeC9CHmSY5qLh6m+wHGNNQ29XYRUReNSdgVn4w==
X-Gm-Gg: AZFdTZeqbZxmttUOKwO6RaFia8akMnbookkQ41GwGQGvavNjsakviDde/qesLVUiIn9
 vYIqS5tTeROabUzcKvfqt/jq1MjCh+vacKZj8GJgBMQ8yZzpgRmFPI7YQRyfn/ewkDT63djmc8U
 Zj8KX4IvvSg8xGhSxEHMg1FJEGB8U6QYLXu8zc0SV0JSB6yh7+6Oe2/2p0i+K+4NULXtF2vR2hh
 dwxmeo3Uj+5Q6QL2feaVeWU1PsCEljGUdq2uaunCznmVPJ3YGecPZ8nyVrLZXKp2gGUMNF05vjC
 HZL8dk/ed7iTB4kJQzUinQNGbhdcxaap5BV2m58T9NWoqTpx/2hihjDmr3Qay6V5tQu2Zoy7xnH
 AGx8DMNJQruZjVeslIOGJKtnQMh0VMaZ5E1t3swuIxm7m0e71ZS6AVr1mXaCRKSn2EIgobucowc
 9XFrHDQ5TSWS8BSM0UCw2Lfr5sFxdx/VUmXj/fM8tYOtLnp+GEWZr7b0JbauMp6QUlEee9AF/qH
 klB4TMMwb8INqDz8ukOjXsZgAS7wTf53WRF52+C59dj4S/8IuIjWMi6kQzyDVpsYfCKkwkg1cW4
 NkUGHinjq8m3AbZqI9CXU94But5hPdLdYiVGrWM1zG65lS/LodY54kmqG4vg+iRLWR5g
X-Received: by 2002:a05:7300:51d0:b0:36e:b05e:9a74 with SMTP id
 5a478bee46e88-387521b3166mr3602183eec.30.1796438720092; 
 Fri, 04 Dec 2026 18:45:20 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224895asm13082592eec.27.2026.12.04.18.45.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 18:45:19 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: ryan_chen@aspeedtech.com, chiawei_wang@aspeedtech.com,
 BMC-SW@aspeedtech.com, joel@jms.id.au, trini@konsulko.com,
 neal_liu@aspeedtech.com,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1] misc: aspeed: add read-only AST2600 OTP support
Date: Sat,  5 Dec 2026 08:14:11 +0530
Message-ID: <20261205024411.74546-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BMC bring-up needs a way to verify OTP contents against a known
reference before booting Linux. Provide access through Driver Model
so the existing misc command can be used for those checks.

The bootloader may inherit the OTP controller in programming mode
from earlier firmware, so the read path must establish a known mode
before accessing fuse data. SEC54 can raise the protected boundary
until ARM reset, so a value sampled once at initialization may become
stale.

A timeout leaves the command state uncertain. Relocking prevents new
commands but does not abort one already running, and no safe retry
sequence is documented. Stop further accesses after a timeout to
avoid issuing a command while the previous one may still be active.

Adapt the OTP read sequence from Neal Liu's downstream AST2600 OTP
utility in cmd/aspeed/otp_ast2600.c. The original utility was added by
commit 681f71949136 ("cmd: aspeed: add otp utility for ast2600").
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/misc/Kconfig      |   7 ++
 drivers/misc/Makefile     |   1 +
 drivers/misc/aspeed_otp.c | 249 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 257 insertions(+)
 create mode 100644 drivers/misc/aspeed_otp.c

diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index 05e67c8d566..12b3a34452a 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -380,6 +380,13 @@ config SPL_MXC_OCOTP
 	  Programmable memory pages, that are stored on some
 	  Freescale i.MX processors, in SPL.
 
+config ASPEED_OTP
+	bool "ASPEED AST2600 OTP read support"
+	depends on ASPEED_AST2600 && MISC
+	help
+	  Enable read-only access to the ASPEED AST2600 OTP controller.
+	  AST2600 secure boot controller through Driver Model
+
 config NPCM_OTP
 	bool "Nnvoton NPCM BMC On-Chip OTP Memory Support"
 	depends on (ARM && ARCH_NPCM)
diff --git a/drivers/misc/Makefile b/drivers/misc/Makefile
index e68bbe34ab1..05ce89cfdbc 100644
--- a/drivers/misc/Makefile
+++ b/drivers/misc/Makefile
@@ -96,3 +96,4 @@ obj-$(CONFIG_K3_BIST) += k3_bist.o
 obj-$(CONFIG_ESM_PMIC) += esm_pmic.o
 obj-$(CONFIG_SL28CPLD) += sl28cpld.o
 obj-$(CONFIG_SPL_SOCFPGA_DT_REG) += socfpga_dtreg.o
+obj-$(CONFIG_ASPEED_OTP) += aspeed_otp.o
diff --git a/drivers/misc/aspeed_otp.c b/drivers/misc/aspeed_otp.c
new file mode 100644
index 00000000000..0e7b66ace10
--- /dev/null
+++ b/drivers/misc/aspeed_otp.c
@@ -0,0 +1,249 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2021 Aspeed Technology Inc.
+ */
+
+#include <asm/io.h>
+#include <dm.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/iopoll.h>
+#include <linux/string.h>
+#include <misc.h>
+
+#define ASPEED_OTP_PROTECT_KEY		0x00
+#define ASPEED_OTP_CMD			0x04
+#define ASPEED_OTP_ADDR			0x10
+#define ASPEED_OTP_STATUS		0x14
+#define ASPEED_OTP_COMPARE_1		0x20
+#define ASPEED_OTP_COMPARE_2		0x24
+#define ASPEED_OTP_EXTRA_PROTECT	0x54
+
+#define ASPEED_OTP_UNLOCK_KEY		0x349fe38a
+#define ASPEED_OTP_CMD_READ		0x23b1e361
+#define ASPEED_OTP_CMD_WRITE_MODE	0x23b1e362
+#define ASPEED_OTP_STATUS_DONE		0x6
+#define ASPEED_OTP_TIMEOUT_US		100000
+
+/* Internal OTP addresses written to ASPEED_OTP_ADDR. */
+#define ASPEED_OTP_CONF0_ADDR		0x800
+#define ASPEED_OTP_MR			0x1000
+#define ASPEED_OTP_MRA			0x3000
+#define ASPEED_OTP_MRB			0x5000
+
+#define ASPEED_OTP_CONF0_SEC_SHIFT	16
+#define ASPEED_OTP_SEC_RANGE_MASK	0x3f
+#define ASPEED_OTP_SEC_UNIT_WORDS	32
+#define ASPEED_OTP_DATA_SIZE		(8 * 1024)
+#define ASPEED_OTP_WORD_SIZE		4
+
+struct aspeed_otp_priv {
+	void __iomem *base;
+	unsigned int secure_words;
+	bool initialized;
+	bool failed;
+};
+
+static int aspeed_otp_wait_idle(struct aspeed_otp_priv *priv)
+{
+	u32 status;
+	int ret;
+
+	ret = readl_poll_timeout(priv->base + ASPEED_OTP_STATUS, status,
+				 (status & ASPEED_OTP_STATUS_DONE) ==
+				 ASPEED_OTP_STATUS_DONE,
+				 ASPEED_OTP_TIMEOUT_US);
+	if (ret)
+		priv->failed = true;
+
+	return ret;
+}
+
+static int aspeed_otp_wait_complete(struct aspeed_otp_priv *priv)
+{
+	/* Wait at least 1 us after issuing an OTP command. */
+	udelay(1);
+	return aspeed_otp_wait_idle(priv);
+}
+
+static int aspeed_otp_unlock(struct aspeed_otp_priv *priv)
+{
+	writel(ASPEED_OTP_UNLOCK_KEY, priv->base + ASPEED_OTP_PROTECT_KEY);
+	if (readl(priv->base + ASPEED_OTP_PROTECT_KEY) != 1)
+		return -EIO;
+
+	return 0;
+}
+
+static void aspeed_otp_lock(struct aspeed_otp_priv *priv)
+{
+	writel(0, priv->base + ASPEED_OTP_PROTECT_KEY);
+	readl(priv->base + ASPEED_OTP_PROTECT_KEY);
+}
+
+static int aspeed_otp_read_pair(struct aspeed_otp_priv *priv,
+				u32 addr, u32 data[2])
+{
+	int ret;
+
+	writel(addr, priv->base + ASPEED_OTP_ADDR);
+	writel(ASPEED_OTP_CMD_READ, priv->base + ASPEED_OTP_CMD);
+
+	ret = aspeed_otp_wait_complete(priv);
+	if (ret)
+		return ret;
+
+	data[0] = readl(priv->base + ASPEED_OTP_COMPARE_1);
+	data[1] = readl(priv->base + ASPEED_OTP_COMPARE_2);
+
+	return 0;
+}
+
+static int aspeed_otp_init_read_mode(struct aspeed_otp_priv *priv)
+{
+	static const u32 mode_addrs[] = {
+		ASPEED_OTP_MRA, ASPEED_OTP_MRB, ASPEED_OTP_MR,
+	};
+	unsigned int i;
+	u32 data[2];
+	int ret;
+
+	/* Earlier firmware can leave the OTP macro in programming mode. */
+	for (i = 0; i < ARRAY_SIZE(mode_addrs); i++) {
+		writel(mode_addrs[i], priv->base + ASPEED_OTP_ADDR);
+		writel(0, priv->base + ASPEED_OTP_COMPARE_1);
+		writel(ASPEED_OTP_CMD_WRITE_MODE, priv->base + ASPEED_OTP_CMD);
+
+		ret = aspeed_otp_wait_complete(priv);
+		if (ret)
+			return ret;
+	}
+
+	ret = aspeed_otp_read_pair(priv, ASPEED_OTP_CONF0_ADDR, data);
+	if (ret)
+		return ret;
+
+	priv->secure_words = ((data[0] >> ASPEED_OTP_CONF0_SEC_SHIFT) &
+			      ASPEED_OTP_SEC_RANGE_MASK) *
+			     ASPEED_OTP_SEC_UNIT_WORDS;
+	priv->initialized = true;
+
+	return 0;
+}
+
+static int aspeed_otp_read_words(struct aspeed_otp_priv *priv,
+				 unsigned int word, u8 *buf, int size)
+{
+	u32 data[2];
+	__le32 value;
+	unsigned int index;
+	int ret;
+
+	while (size) {
+		ret = aspeed_otp_read_pair(priv, word & ~1U, data);
+		if (ret)
+			return ret;
+
+		for (index = word & 1; index < ARRAY_SIZE(data) && size;
+		     index++) {
+			value = cpu_to_le32(data[index]);
+			memcpy(buf, &value, sizeof(value));
+			buf += ASPEED_OTP_WORD_SIZE;
+			size -= ASPEED_OTP_WORD_SIZE;
+			word++;
+		}
+	}
+
+	return 0;
+}
+
+static int aspeed_otp_check_read_range(int offset, int size)
+{
+	if (offset < 0 || size < 0)
+		return -EINVAL;
+
+	if (offset % ASPEED_OTP_WORD_SIZE || size % ASPEED_OTP_WORD_SIZE)
+		return -EINVAL;
+
+	if (offset > ASPEED_OTP_DATA_SIZE ||
+	    size > ASPEED_OTP_DATA_SIZE - offset)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int aspeed_otp_read(struct udevice *dev, int offset, void *buf, int size)
+{
+	struct aspeed_otp_priv *priv = dev_get_priv(dev);
+	unsigned int word, extra_words;
+	int ret;
+
+	ret = aspeed_otp_check_read_range(offset, size);
+	if (ret || !size)
+		return ret;
+	if (!buf)
+		return -EINVAL;
+	if (priv->failed)
+		return -EIO;
+
+	word = offset / ASPEED_OTP_WORD_SIZE;
+
+	ret = aspeed_otp_unlock(priv);
+	if (ret)
+		goto out_lock;
+
+	ret = aspeed_otp_wait_idle(priv);
+	if (ret)
+		goto out_lock;
+
+	if (!priv->initialized) {
+		ret = aspeed_otp_init_read_mode(priv);
+		if (ret)
+			goto out_lock;
+	}
+
+	/* SEC54 can increase until ARM reset, so sample it on every read. */
+	extra_words = (readl(priv->base + ASPEED_OTP_EXTRA_PROTECT) &
+		       ASPEED_OTP_SEC_RANGE_MASK) * ASPEED_OTP_SEC_UNIT_WORDS;
+	if (word < priv->secure_words || word < extra_words) {
+		ret = -EACCES;
+		goto out_lock;
+	}
+
+	ret = aspeed_otp_read_words(priv, word, buf, size);
+
+out_lock:
+	/* Relocking blocks new commands. A timed-out command may still run. */
+	aspeed_otp_lock(priv);
+
+	return ret ? ret : size;
+}
+
+static int aspeed_otp_probe(struct udevice *dev)
+{
+	struct aspeed_otp_priv *priv = dev_get_priv(dev);
+
+	priv->base = dev_remap_addr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	return 0;
+}
+
+static const struct misc_ops aspeed_otp_ops = {
+	.read = aspeed_otp_read,
+};
+
+static const struct udevice_id aspeed_otp_ids[] = {
+	{ .compatible = "aspeed,ast2600-sbc" },
+	{ }
+};
+
+U_BOOT_DRIVER(aspeed_otp) = {
+	.name = "aspeed_otp",
+	.id = UCLASS_MISC,
+	.of_match = aspeed_otp_ids,
+	.probe = aspeed_otp_probe,
+	.ops = &aspeed_otp_ops,
+	.priv_auto = sizeof(struct aspeed_otp_priv),
+};
-- 
2.47.3

