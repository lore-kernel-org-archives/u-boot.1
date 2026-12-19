Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF510606A33A
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=03h7HM+y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JdsLA7/9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3178A411FD;
	Sat, 19 Dec 2026 07:24:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EH5aw6bKCMGr; Sat, 19 Dec 2026 07:24:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E7D3D411CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665092;
	b=sxQzM49klNpWG+6pW4WmWv3fO71k0uVHvD+uihVHGuvTwbgcMO3z6lr8oOKenFM2gnsD
	 m4fGQd8XoiCrcW1J2G0yR3FBj5Hd1QayCTke2wbqE48K49azC2AnChRqx2Jg16raP0oTM
	 cn3dgAHBHYLDHP3JKjJNpeqw+nwLMnmv6u94lNek72JosioQXQoWMNQPdHmcDoxhHOu9g
	 47oX3BJo1RVjNxPsHruZtpTWbJ6wSDTOnTqAdw4AEL5HCXZ/aP4tG6qLU5esQy8zv0SJB
	 uVoCr29opx4YwQgL1HoQtI9GTxPKQLnehP+S99H4QFwZU2aM28xpIO9esg6Xm6ED89A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=P7UufuXbN++MHN+I1zkjA1WhcVs3xAxLygKdMqyqxx8=;
	b=Xdy2TdRh0S+lGrQOajBddDSEbHstzzOJEHc0oEZlkLc50iR6ehuKVINPqikLzNqfdYsH
	 xTffOUvfK/IV6nQSlBCWO4ai64ZUf0e0rrrMi+yVQgliq0N5l/5q+D2aYVQAVCflorCit
	 3MAjGx26LNyLZ4Wdh4dWlbQ9KQv4ECsNMGJcp0J294ChWF8HauT/wD4HT0xKh464UcnCb
	 cR7uX9gq7MBX0vVLwCqMhOjZAo2bbdvOH5Tw0k+mmCQd8zHOXyFvyf9Cwym7doDTCPsxT
	 XYupV+/wwvGDypCsWb4jumv5nOoi20YY/XV2SqRVhnVJY0JqX8Xl/PaJvaT7yoqjVZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665092;
	bh=P7UufuXbN++MHN+I1zkjA1WhcVs3xAxLygKdMqyqxx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=03h7HM+yhNJCnu1TMyJTEdlIzAC5u93rA7kVpiFAjBkCaJsSaPSqBZ9Vmv/jNGZMt
	 g8aVAdgkg/7GWTTmepKpgAO8/qxCIyBpp00D5+3FLWxp/AqaZ6JCbsAYeOuX+H++un
	 ddb0XiODUinb/ZJjY4xd2JozmcRxpcHugxR/PPwttP5pzs3mBWiqI8tohqEQR9LORK
	 PloPY+Woer8cUDnEsKZxSAeJQKlDz5zqU8xXrI/GqlJ1zWtPJWbtS8xWZJ90vpuxG9
	 N/HZW6JH6Wi4s4l/LFBJI2HnBzURBZDYU+Dv2I6sj+nvCqNJ934jBQTZ6Uk2su2VMA
	 PYxfmi2+OHZHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7D3D411CF;
	Sat, 19 Dec 2026 07:24:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E2DC19DF
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C951D81109
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZylPpRsTgqpG for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 02:47:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05CAE810EA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::82d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::82d; helo=mail-qt1-x82d.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JdsLA7/9
Received: from mail-qt1-x82d.google.com (mail-qt1-x82d.google.com
 [IPv6:2607:f8b0:4864:20::82d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 05CAE810EA
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:18 +0000 (UTC)
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-55e0e8bdd43so19815721cf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797648437; x=1798253237;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=P7UufuXbN++MHN+I1zkjA1WhcVs3xAxLygKdMqyqxx8=;
 b=JdsLA7/9JZNldSbTanec0hS9j5c5dllyt3OTWkoQwJKMFA0UUjPK1BKH54Q9CpTCNu
 5gqaCGZhCy3ApCMJOV73Tg1+r9rYV/dXVfwQlp7ep96jqt2RBAJin1/GH2iLSEtaS2k6
 A6HRvveIfaO2bPaPDaP6x7XPi8RpOVzNUwp/4+k9qWRYT8sHWTHou/52e12WAn1K+5Y/
 KYNmLkpb6weZNoaGABkh1GCFDTqizNs0PnZOUP6QfmKED1n+msRzm2jydDX8hxfsX4RP
 fMFeD//Ts5CJoqh2uywPFuSk6/4lW324xYrOC5n0jecdldoTfkmsFdT3asf/9w01WvW1
 +KuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797648437; x=1798253237;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=P7UufuXbN++MHN+I1zkjA1WhcVs3xAxLygKdMqyqxx8=;
 b=YMeUvhXMUSd3mcxpxdtcUhZ+ZhThHUPylPPdYr4mQ0IVdqth5x3eOcaXwbZMDRfJfL
 dVx3qGVqTO5F1qUhuhpbx3j8TlTxGPgsY+7qNBxejhUMTdcFgFx6C2sEpyrWLtE3njrE
 xGv8BAw/lExaH0su8wMlrT25Q2sDkxa70dd1Dffsvi7GVvTITBBzmwEGP6ol/nwO+WMW
 RfCG5MpjjfR615rIU1Pi0XU2/S9u4jQroQgQHSWs8jfIklKOey0iXJ7H3f1KSU4oTMzy
 EDlpB2M75xgwFybx4boxiXULcvSO3chMc0pOisMNzAhOBqRf4sf93qyrlTd0E14EEIZr
 rFkw==
X-Forwarded-Encrypted: i=1;
 AL+hErHJmuXZAHB/m9ZwzP8s+76oaWFvG6ZppTKU8oXCp1mBtMHE4yQ3gL3UloZ3+BhOdeffnY6g8RU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGvFTBV+0n22Tg8pfEmAc0bj4dMdRoOtDRnfgTSy57X+VPFhykq
 4F2TPZXyomzAknN/NjsbjUd+lIR82d20OoAKhMCzvA+yR/8akTgsgv7j
X-Gm-Gg: AZFdTZcOINFglgepkEbOn6EH5HFVjWLQPtcybN2VT000m/0+P2ZBm61Ht2rQ/YnKysF
 rYbCJaSV4JdqBPW13NQ4vZnPgT29MFwpuYKkWU7FrxTZJK4xQIJacIGsV3h66BU53H0HthC6pBV
 jNiXm5riufJWnNQDGybXPTVsITmrL3beLIXYDa8bDndV8k4Tykqf4kdML7Agb/lMAtO4gv32+Kl
 HHZ/p/RqNqxeKEcuSr2r4UrX9gq07fL/I4TU2X9DItcRxWkoJU6HMH45PZohLXbwMX7ZuBZ/4TF
 oHUGddzfxG1nbcJDyhdK8rm1evNR3Wu6h4YlBpFbojlQa/h1meBuuVy1Q9ZOhrSMFR9l2OZBK+u
 43ZVZ9+Rqp9ZOEEv6pfeaL304XKovVdts+jryOeiWBT9DU2MF16pv19pL/W1zDg+W1TFaQvmVhP
 OTlQUQXQ2JjZr0qPV8pVMnaHE4YtJWJJ1OrbTgLvoabMCDUJySJBtgKUzleU5vy4c85INaGCJxV
 QTJ/7151zF3D25ZDbJrw4HiLjlgcucWcZyEuzmQfYapX3/946+0S+H548hBYaV56B+5+GWNSxSH
 cYqI4LmrK5F7eapNik8ZGdEFSF+/zlL7qHpP86lV/E2chtJEktJL9TO7HctH0D2fpLZYlXkkhP7
 B
X-Received: by 2002:a05:622a:8304:b0:535:1fe4:64df with SMTP id
 d75a77b69052e-5606a50f36amr8874171cf.12.1797648437559; 
 Fri, 18 Dec 2026 18:47:17 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:7657])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a66d768sm4365171cf.20.2026.12.18.18.47.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:47:17 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas Karlman <jonas@kwiboo.se>, u-boot@lists.u-boot-project.org
Subject: [PATCH 4/4] misc: rockchip-otp: Add PX30S support
Date: Sat, 19 Dec 2026 02:46:46 +0000
Message-ID: <20261219024646.401591-5-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219024646.401591-1-pmazzini@gmail.com>
References: <20261219024646.401591-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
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

The PX30S (RK3326S) has a different OTP controller than the PX30, at
the same address and with the same compatible in the device tree. On
it the PX30 read times out, misc_init_r() fails and U-Boot hangs.

Detect the PX30S like checkboard() does and read the OTP the way the
Rockchip vendor kernel does: one 32-bit word per read access, with the
non-secure area starting at word 224.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 drivers/misc/rockchip-otp.c | 83 +++++++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/drivers/misc/rockchip-otp.c b/drivers/misc/rockchip-otp.c
index 7f46daa3456..7b53ce26079 100644
--- a/drivers/misc/rockchip-otp.c
+++ b/drivers/misc/rockchip-otp.c
@@ -7,6 +7,7 @@
 #include <command.h>
 #include <display_options.h>
 #include <dm.h>
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/iopoll.h>
@@ -68,6 +69,24 @@
 #define RV1126_OTP_NVM_RDATA		0x24
 #define RV1126_OTP_READ_ST		0x30
 
+#define PX30S_OTPC_MODE_CTRL		0x2000
+#define PX30S_OTPC_IRQ_ST		0x2008
+#define PX30S_OTPC_ACCESS_ADDR		0x200c
+#define PX30S_OTPC_RD_DATA		0x2010
+#define PX30S_OTPC_REPR_RD_TRANS_NUM	0x2020
+#define PX30S_MODE_DEEP_STANDBY		0x0
+#define PX30S_MODE_STANDBY		0x1
+#define PX30S_MODE_ACTIVE		0x2
+#define PX30S_MODE_READ_ACCESS		0x3
+#define PX30S_RDM_IRQ_ST		BIT(0)
+#define PX30S_STB2ACT_IRQ_ST		BIT(7)
+#define PX30S_DP2STB_IRQ_ST		BIT(8)
+#define PX30S_ACT2STB_IRQ_ST		BIT(9)
+#define PX30S_STB2DP_IRQ_ST		BIT(10)
+
+#define PX30_DDR_GRF_CON1		0xff630004
+#define PX30_DDR_GRF_CON1_SPEC		GENMASK(15, 14)
+
 struct rockchip_otp_data {
 	int (*init)(struct udevice *dev);
 	int (*read)(struct udevice *dev, int offset, void *buf, int size);
@@ -283,6 +302,55 @@ static int rockchip_rv1126_otp_read(struct udevice *dev, int offset, void *buf,
 	return 0;
 }
 
+static int rockchip_px30s_otp_mode(struct rockchip_otp_plat *otp, u32 mode,
+				   u32 flag)
+{
+	writel(mode, otp->base + PX30S_OTPC_MODE_CTRL);
+
+	return rockchip_otp_poll_timeout(otp, flag, PX30S_OTPC_IRQ_ST);
+}
+
+static int rockchip_px30s_otp_read(struct udevice *dev, int offset,
+				   void *buf, int size)
+{
+	struct rockchip_otp_plat *otp = dev_get_plat(dev);
+	u32 *buffer = buf;
+	int ret = 0;
+
+	switch (readl(otp->base + PX30S_OTPC_MODE_CTRL)) {
+	case PX30S_MODE_DEEP_STANDBY:
+		ret = rockchip_px30s_otp_mode(otp, PX30S_MODE_STANDBY,
+					      PX30S_DP2STB_IRQ_ST);
+		if (ret)
+			return ret;
+		fallthrough;
+	case PX30S_MODE_STANDBY:
+		ret = rockchip_px30s_otp_mode(otp, PX30S_MODE_ACTIVE,
+					      PX30S_STB2ACT_IRQ_ST);
+		if (ret)
+			return ret;
+		break;
+	}
+
+	while (size--) {
+		writel(1, otp->base + PX30S_OTPC_REPR_RD_TRANS_NUM);
+		writel(offset++, otp->base + PX30S_OTPC_ACCESS_ADDR);
+		ret = rockchip_px30s_otp_mode(otp, PX30S_MODE_READ_ACCESS,
+					      PX30S_RDM_IRQ_ST);
+		if (ret)
+			break;
+
+		*buffer++ = readl(otp->base + PX30S_OTPC_RD_DATA);
+	}
+
+	if (!rockchip_px30s_otp_mode(otp, PX30S_MODE_STANDBY,
+				     PX30S_ACT2STB_IRQ_ST))
+		rockchip_px30s_otp_mode(otp, PX30S_MODE_DEEP_STANDBY,
+					PX30S_STB2DP_IRQ_ST);
+
+	return ret;
+}
+
 static int rockchip_otp_read(struct udevice *dev, int offset,
 			     void *buf, int size)
 {
@@ -333,6 +401,13 @@ static const struct rockchip_otp_data px30_data = {
 	.size = 0x40,
 };
 
+static const struct rockchip_otp_data px30s_data = {
+	.read = rockchip_px30s_otp_read,
+	.offset = 0x380,
+	.size = 0x80,
+	.block_size = 4,
+};
+
 static const struct rockchip_otp_data rk3568_data = {
 	.read = rockchip_rk3568_otp_read,
 	.size = 0x80,
@@ -366,6 +441,14 @@ static int rockchip_otp_of_to_plat(struct udevice *dev)
 	plat->base = dev_read_addr_ptr(dev);
 	plat->data = (const struct rockchip_otp_data *)dev_get_driver_data(dev);
 
+	/*
+	 * The PX30S (RK3326S) has a different OTP controller at the same
+	 * address; DDR_GRF_CON1[15:14] is 3 on it.
+	 */
+	if (IS_ENABLED(CONFIG_ROCKCHIP_PX30) && plat->data == &px30_data &&
+	    FIELD_GET(PX30_DDR_GRF_CON1_SPEC, readl(PX30_DDR_GRF_CON1)) == 3)
+		plat->data = &px30s_data;
+
 	return 0;
 }
 
-- 
2.53.1

