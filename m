Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DABC606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UxlDds6V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iytPIFe5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F3D1660A80;
	Mon, 14 Dec 2026 22:24:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g88NTF-_U6W4; Mon, 14 Dec 2026 22:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 31E9F60A9B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287043;
	b=KkoP2ClRqgnG7PHkWdeXsKr7HnwMzr6eIwu11jjeVvQgziCnaPtgEwYxMIigCG75srW6
	 KkUnW2xXMJP4XSNGpry+zu4X0aPKUjjKaMHHxiFEmL/tYA2Ti4Z0anf234RPr209JEMdO
	 lvF0NeQTovMFHFAIgyXp3tWkfq573tE7ftVljauCoPc2KB1nADkwtYqnMW0P0WC57hOFs
	 hwtt1xJr8iHJFHa1qhBI7TiuKJEN26TPrZNUDEbSI+JoxgEIw4tIHwHOjUsXCIOEMzfsm
	 Ll96Z+4hfHyTEBIKBMxo9d/X7k0d0pPsz4qrb1syteSE5ekdpEE3hnkSjiZvREBpcDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ox+MGbV0A2uZXftW+xyJ99X3eGCtUc5QhbHfxsQiopM=;
	b=hzeRDSOGKaW7dXeEQbz27k9Yav9TtH0bjS+GiC2lsMeCX4SYNJM+gipuYRmd2v/EFg4A
	 VzFMWMlklX48/kx/8JnIu3Z3N/E+6h7QtkdNFPlzd36P5aCJd1z5h7IHEBeumy3qHFo4p
	 vmIt/wU0yfjU9HPbnEEJvhMHCWwjVlmT5K6gc2OSTpw2CpRseQTmxxPkOi5uuC/D+tSXY
	 JKDBXMixns6Y7ZAp6WwBIx/LlT7QbgOD41jR04iFTV9dzbigz9WFKsMbNC2jw+57S+gCC
	 HjiBmMHdUZ/9bWXT69NBg2Dugu3llf1GRb6ux/cs9lg5Iivdnr3DF6jmNdmqG5s5YSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287043;
	bh=Ox+MGbV0A2uZXftW+xyJ99X3eGCtUc5QhbHfxsQiopM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UxlDds6VPw5NphH/v4cTswLBCEe7zM3U1jL/NIeKwysYg6YgqfWGeiNLVU5Q82V7y
	 8bsbCSolAwbCGQ4S49FC2AHN3P1SA+QZnVXmDpCRnvnD1IdL+tnaGUvuka1N/S5R/3
	 zAzY0RGbvIg+JP7a7L6Sx+Q8MpKAVVq4aXjRyxBSKKN63M9BPxiMIj8BJWjuLkgQLQ
	 AKieaKbLpNsxsMWtrPIpndcOKjqZ66SpbtsYZMbYWP3fgqPs3iVLoRBvDq3GqCQ/TU
	 Qm950eYoRD4/Vz+JQw1I5fPcGDjdioeDZpxQJUq2sgkJyJ1YXuYC7nan3YxdpTCH5C
	 YNOj4mXl3XFrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 31E9F60A9B;
	Mon, 14 Dec 2026 22:24:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 306EB111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1690D4050A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y7eeBU3n0uVs for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:34:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 16E1440483
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iytPIFe5
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 16E1440483
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:47 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so36213465e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273286; x=1797878086;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ox+MGbV0A2uZXftW+xyJ99X3eGCtUc5QhbHfxsQiopM=;
 b=iytPIFe5XanmYPMhVwMsnwsfsQkynmuwZHy5csY+fKbdXwxSQitOEeami2iVIxFk+T
 GOLrFiA6Mk/82pynH0F+QOIfSKfAX2W8bgLZRBKOFcj+ZhSO2jAItj/jDnekgmxSfhHR
 THzQnK91RkYyA9xkRLPvjjpP7nohsBdWdct3vdLrIsp2OMv8R2MbiPgN6qo0BgRzkiQy
 dbVU4W+scW+an4rSXv1nIhg2ETYITbUo3G1NyK6gjkJO/liB69UhyabJ2FQSEAPI+PoT
 JNR9iLZTcUFZv/roCsOQ4WmqK7jTMuYGWDtPrLtSZcsyfHY8FgSoX4nQsFsCeRGRStAM
 ssIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273286; x=1797878086;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ox+MGbV0A2uZXftW+xyJ99X3eGCtUc5QhbHfxsQiopM=;
 b=v+9iqWDE42Q+yZ67mi6sMxBwmcyO6W/iYGTWM3i/AO/ZyqprAf0d6sYp+2d93D6juG
 RFkaahDO++/kgf0VaYApJTjK2+LvNPuHao3Nb80YwfM8EU99jwsjcYAmBmUbpzrIZIRc
 95Zigk9UiWoVfOrD1r77BNd4d1mKmauLfSHmniPY9rXW9Flmg6rlTgG5+iobyzV+soKv
 cHvOs3wcf3nPKWvm0XNW6P9eWTEiXPvWeW7keDWXYEZy+Cv/RQPYSedUiF5DDpJsrS7X
 naJOV670NF8Hx3FdAO8R80O/zg4DtJgJsZluEfGwrUVxULmbmJE60IndDcnpkxeBQXZr
 GW3g==
X-Forwarded-Encrypted: i=1;
 AL+hErH3qLgfOTxhJoy62L4QTaG3/bbswiB9f63VoafhtTqKjNEKk/I9XbtQhyF2VdqRAd+cscK4aWU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/04CYPPUhOgBwWZAXOXD8p+YJfwijfOdo44HNZexgiYD8st837
 J6nHmnftvxqi8TJoPphjEwYmIg/y3UIdtoMcPYdGbe/SrfWfBbOjWzVE
X-Gm-Gg: AZFdTZed1Tut3PT/qXcJqka34PwCDacx6Qd4gh7iVArXotdM42eKRsTNULvgzwJOPCA
 IhYSmclDAhCt7+uMzKo4ZNCFCrUocZkeQSdz1gFvo9f8YiOzkggG/b89W9TWUZYUPWCNZgcxjxp
 Oxfvilah+kw6Ul2+8IJraLhuPok8UglyrNrOOcEyeUooksvwjVbrOmmB/wBj4+oBuKUDL1l4o/o
 PZCAADOoAZHw3qs9tI0JhPmjVmmS0yCYWplv4lnv1NTlJWVCjRlcBsiRpBJhgHSmDq0xCZ9xCMx
 WxMJX0YT3blCjRRUc/DEUsG1J000y7mdvjn03FnRozvOkngokT9V8Ol2JMU13Ftxg8RD2OiIR9H
 xawN/crrrUb41gino4Ma0sYXw6f12s/4szVNSHm4UEiuT5+GqKOMV+Op7VXO4xdRDOlePa/oUAA
 eiSrcUpTUdQKlEFI6vBFysCf+044EXA7ICcnuy/j9XaYn3gnI03+aInQmZm0PJKVO6Etor3aTYF
 fXK6ws6JXTprlimgCkkIZ9ogyVF2oYH8LA9lX7H8kCHF+WApNMWeu2grixvMpl1lMSm3qxE7H/5
 gw3QDTyBBPDJNFfRuHRpzo/szcdyIdHywyo6LAD8WlK/27Pq2oH6W9K702ruCOPGgHR5O2QP/oN
 JroUvg7qW/qvPZ0968/QJ0eS1EVvQhq4WHQ==
X-Received: by 2002:a05:600c:19c9:b0:4bd:812a:58d with SMTP id
 5b1f17b1804b1-4bd82464e47mr67402145e9.8.1797273285724; 
 Mon, 14 Dec 2026 10:34:45 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:45 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>, Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Yao Zi <me@ziyao.cc>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Charles Perry <charles.perry@microchip.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>
Subject: [PATCH v13 06/10] misc: fw_loader: implement request_firmware_size()
 OP
Date: Mon, 14 Dec 2026 19:34:07 +0100
Message-ID: <20261214183418.1308958-7-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214183418.1308958-1-ansuelsmth@gmail.com>
References: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 22:23:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It might be useful to get the firmware size before reading it to allocate
the correct size. This is needed for case where the firmware size change
across different firmware version and is not always the same. In such case
the only way to handle this scenario is to allocate a big-enough buffer to
read the firmware.

To better handle this, introduce the request_firmware_size() OP to get the
firmware size before reading it. This way proper buffer can be allocated
and dynamic firmware size can be better supported.

FS loader is updated to handle the new .get_size() handler.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/misc/fw_loader/fs_loader.c        | 28 +++++++++++++++++++++++
 drivers/misc/fw_loader/fw_loader-uclass.c | 19 +++++++++++++++
 drivers/misc/fw_loader/internal.h         |  7 ++++++
 include/fw_loader.h                       |  9 ++++++++
 4 files changed, 63 insertions(+)

diff --git a/drivers/misc/fw_loader/fs_loader.c b/drivers/misc/fw_loader/fs_loader.c
index d33c75b7257c..c3ccafec5b6d 100644
--- a/drivers/misc/fw_loader/fs_loader.c
+++ b/drivers/misc/fw_loader/fs_loader.c
@@ -192,8 +192,36 @@ out:
 	return ret;
 }
 
+/**
+ * fw_get_filesystem_firmware_size - get firmware size.
+ * @dev: An instance of a driver.
+ *
+ * Return: Size of firmware, negative value when error.
+ */
+static int fw_get_filesystem_firmware_size(struct udevice *dev)
+{
+	struct firmware *upriv = dev_get_uclass_priv(dev);
+	loff_t size;
+	int ret;
+
+	ret = fw_get_filesystem_mount(dev);
+	if (ret)
+		goto out;
+
+	ret = __fw_get_filesystem_firmware_size(dev, upriv->name, &size);
+	if (ret)
+		goto out;
+
+	ret = size;
+
+out:
+	fw_get_filesystem_release(dev);
+	return ret;
+}
+
 static const struct fw_loader_ops fs_loader_ops = {
 	.get_firmware = fw_get_filesystem_firmware,
+	.get_size = fw_get_filesystem_firmware_size,
 };
 
 static const struct udevice_id fs_loader_ids[] = {
diff --git a/drivers/misc/fw_loader/fw_loader-uclass.c b/drivers/misc/fw_loader/fw_loader-uclass.c
index a6097e2851bc..adb3398460b3 100644
--- a/drivers/misc/fw_loader/fw_loader-uclass.c
+++ b/drivers/misc/fw_loader/fw_loader-uclass.c
@@ -208,3 +208,22 @@ int request_firmware_into_buf(struct udevice *dev,
 
 	return ops->get_firmware(dev);
 }
+
+int request_firmware_size(struct udevice *dev, const char *name)
+{
+	const struct fw_loader_ops *ops;
+	int ret;
+
+	if (!dev)
+		return -EINVAL;
+
+	ret = _request_firmware_prepare(dev, name, NULL, 0, 0);
+	if (ret < 0) /* error */
+		return ret;
+
+	ops = fw_loader_get_ops(dev);
+	if (!ops->get_size)
+		return -EOPNOTSUPP;
+
+	return ops->get_size(dev);
+}
diff --git a/drivers/misc/fw_loader/internal.h b/drivers/misc/fw_loader/internal.h
index 9ff43e872554..1abe7504a81e 100644
--- a/drivers/misc/fw_loader/internal.h
+++ b/drivers/misc/fw_loader/internal.h
@@ -32,6 +32,13 @@ struct fw_loader_ops {
 	 * @dev:	Firmware Loader device to read firmware from
 	 */
 	int (*get_firmware)(struct udevice *dev);
+
+	/**
+	 * get_size() - get firmware size from Firmware Loader driver
+	 *
+	 * @dev:	Firmware Loader device to get firmware size from
+	 */
+	int (*get_size)(struct udevice *dev);
 };
 
 #define fw_loader_get_ops(dev)	((const struct fw_loader_ops *)(dev)->driver->ops)
diff --git a/include/fw_loader.h b/include/fw_loader.h
index 99c47380a172..01f242dcbefd 100644
--- a/include/fw_loader.h
+++ b/include/fw_loader.h
@@ -38,6 +38,15 @@ int request_firmware_into_buf(struct udevice *dev,
 			      const char *name,
 			      void *buf, size_t size, u32 offset);
 
+/**
+ * request_firmware_size - Get firmware size.
+ * @dev: An instance of a driver.
+ * @name: Name of firmware file.
+ *
+ * Return: Size of firmware, negative value when error.
+ */
+int request_firmware_size(struct udevice *dev, const char *name);
+
 /**
  * request_firmware_into_buf_via_script() -
  * Load firmware using a U-Boot script and copy to buffer
-- 
2.55.0

