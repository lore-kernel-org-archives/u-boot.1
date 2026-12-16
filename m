Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5E7606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mWYChz55;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=T9iXjlr3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B06F40B5C;
	Wed, 16 Dec 2026 15:58:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AnznhGzj7sC1; Wed, 16 Dec 2026 15:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2E7AD40C12
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436706;
	b=bmLJH9gn6nzq0aaAY9Rle4EsZJwyClF4WNmrjyzIvbQ7oHeh2PCjvTI6EJ8xWGuF//tT
	 HYPhSicGCBIooN1ewWFN0RMGz4K16RxRspzv+9KmGfr2Pj2AMGB6P3ErSDJnCNAbQLlRd
	 Rt7noHFvVravGEqXX+ypWTj8RgTxdGdFBxoImELVHpRJqtngdZT9kVNfAMOdAZANyYwKs
	 UFfEaFcl9+XrW5kcO25fkGEClsra/pOf/PcyRvtYvsFvgeB80MDoBLao0/E6Z1MNpZrRJ
	 zCiLcDAMg9MQpkVbZMLgDAwbf++rVBDSNJQdFxuGvPoc9FIdvH7o654HXpsSzP5uLDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436706;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:X-OQ-MSGID:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=keF/Owmn248s2sJnqWWKlCCigWTdIOCkpMgFpTwbXJQ=;
	b=c2lg/Igq2BNodnt2q1scciEgjBAHSY0uOQMYgCm0vuFHWl6bYNJQsGR3qi7EPKQWkeMy
	 yOGp8VMWewVnvyahr5P31KZ7u29Addpgp8dwYo9FiH+A5+51d2ASMo7UGGGELk0NGAEZ6
	 3Lti/SWwQvOYWDSzPNes36To9hZ1hLsqZFkVihdjJ2r48HrEmUO0glykZoaa2Y1t67TEu
	 GRNtAkvVlaK2IYiu2jm6Ha5Cybf2wGKYyFdHcIGxXLwiX/QR9cvIjy61DYwNMthDYkYDo
	 uVgSxgbmvqsL81hvMPpza8ArsYoqtX9HA0BzuQJOn8YpQ1M6QqmQt4UyGIJjyjZ/CDw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436706;
	bh=keF/Owmn248s2sJnqWWKlCCigWTdIOCkpMgFpTwbXJQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mWYChz553EceUm6cTqqMCehCvki6hfx1sESPLcepbfLFvdfh7yDvkBFZDb2Q5ZJz1
	 20/A+et4XyCSWuMPo/MTT3ricvFo+JVFESkTHlQKIQOy+4le1Lyf4m4PPoQSbI0Ob6
	 o5tFbGDMhKI84uL92Q3lSo1ZAe6M93yHHFpmXguGJd9J6I/uA2tqNGxGQdVFP07H49
	 fCQUUdrIG3H5cYAuywTVDoYh9PLQR6PlVgKHUJEw1huwUw2hG6MWyKio8/ujEX/bzQ
	 dhtDyJm5+TPqKFSf8iJw4j5yj6GFxJN+AxXZaRdmSWVZ9JyeYeRbiS9mazOoIlglSI
	 w/piYydaf4MNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E7AD40C12;
	Wed, 16 Dec 2026 15:58:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 90D0C2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:51:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8E46D820D2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:51:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MhJf27guFkkX for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:51:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3A985820D0
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=gmx472@qq.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=qq.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256
 header.s=s201512 header.b=T9iXjlr3
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A985820D0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:51:48 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 55AD684119; Wed, 16 Dec 2026 16:51:45 +0100 (CET)
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com
 [162.62.58.69])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 0773D8056B
 for <u-boot@lists.denx.de>; Wed, 16 Dec 2026 16:51:36 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=quarantine dis=none) header.from=qq.com
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=gmx472@qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797436292; bh=keF/Owmn248s2sJnqWWKlCCigWTdIOCkpMgFpTwbXJQ=;
 h=From:To:Cc:Subject:Date;
 b=T9iXjlr3tWTPPU8lxArRzyC1U26gaDMraoYJjw6+EPbSmeOv/SBaNmM7XUtNQx6Gl
 VTIz67sdxECyj9Jhd7nv6XhT77s47nejv8e4h+pFQZLcgsZ+FC7BJZ9Fp1nwS12dOE
 cvRq3knp8aM1WerpD7YREvDHFxPn+0NFPa41+Yug=
Received: from [127.0.0.2] ([58.247.23.192])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id CDE84015; Wed, 16 Dec 2026 23:51:30 +0800
X-QQ-mid: xmsmtpt1797436290tr2w03mbi
Message-ID: <tencent_F724E73855CA6EE9AA24F7556F467F2D6805@qq.com>
X-QQ-XMAILINFO: Md0EpfRTqfgWwbIFmdbsVQRgrY0/rlvam/B8lgUBJo1vMIihwA2I6/uSigs7V9
 HC/XPZQiyGXSPYorRf1T4njc77QNXaKz0gv1e9TNeTV86UGOL+tM0IU+obFFPsd+KRE7WwrmNTQp
 srO5JDfnNa5l1XxC2goF5KkeqXhjwwq33H6Pf/ZZP/9hTpekWRPxVV06VvWk4NiES4xk16DSx7tO
 yWqBqOL2QiBgxKGSP9UxEpoVyEDkYTXxK0mB4o2gzkGY4otQWvXNNJ1FbkoCyn4RtmcdF/OpanPv
 E7+MZ4m7mQTfool9NQ8pb7XSNlG2XTFPyL8pI4WM9rAw/sw6L9iQG8kitklnUb7Jw7GjY9TZ06D7
 qxW9/By1dp06nG7HFrtgUpq+895KNMuPrvCoXQgOcxQNF3AApJLwQNZVzlO/bqCbiMKbgcSSGgts
 TZKw62LEmTxK+pfDUWmQJacvc0TSvW8+mC+UppRrO0Jl5YUalCHg1hGpfhxMkxNPKvFiIn2dOQ/R
 NaMz4Q6oLj/InmKVz/T3LyViZ6STEjeGCD2c7sanYYfpGJ+wgJFyk59gVk5WLRij6VELuqFy0VG6
 VpqesF5myTT4GJRpik4827VHl1V1rR9clGAWemZnXoO90j9GWRwUCA7LHyIZzkS11oy4f50rjrI2
 bSqoCu2fSVDWiQ2RIOOx/8llagObN/8y8pUFFzo134/bw0mQq446Zes9VnZTl1jczUhymP2h6pQW
 76cXn2lqeeiPb5E/+43zkbWiWCVRgczU0Pp2/b6b3spHhi4Q9kR6QTLYQJt7Bf0FCI0qapGIpBwd
 6pqpCfZHGGDxqrRA50in8MT47238ce1cqYiNdWU6cDAecCw1YHztkfIlTEnrm1aJgU6jzLVHTWXY
 +8AsbNfYMu2eZD4m29mnrxR+EurFOMPwfjaGhq0+IF/615YnSMGbFRcgB8NaeLTOEWR4zLMj7gwz
 GZEk+Z9oU6svZSGeBC8n9hv4J1citPrTqKlPJvTbXE65hdpiJ+sAJTkZs15E2ipnmtC/uCJWfrLY
 Mo2WrRJchmY3aEya3e5lYX0u4yrVkGlSzn4YfDXL6zzS7X9OPPUORM+iWYW/UGA1O1PAGOOFF0eK
 Q/GoULw52+lwDIjY6Y7Fjw9Ecx2t6Fs2d4VPJ5
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Mingxuan Guo <gmx472@qq.com>
To: Heiko Schocher <hs@nabladev.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
    u-boot@lists.denx.de
Subject: [RFC PATCH] i2c: geni: Bound the abort wait and handle late completion
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 16 Dec 2026 23:51:30 +0800
X-OQ-MSGID: <179743629038.3453142.6229598776651583667@qq.com>
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Wed, 16 Dec 2026 15:58:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TX and RX paths time out after 100 ms, but geni_i2c_xfer()
then waits indefinitely for the serial engine to abort. A stuck
engine can therefore hang U-Boot.

Use read_poll_timeout() with a one-second timeout, matching the
Linux GENI I2C driver's abort timeout. Preserve the transfer's
-ETIMEDOUT even if the abort itself times out.

If M_CMD_ABORT_EN arrives during the next transfer, the FIFO
handler can mistake it for an error on the new command. Track
outstanding aborts per controller. Check for a late completion
before qcom_geni_i2c_conf() clears the IRQ status. Until the abort
has completed and the master sequencer is idle, reject further
transfers with -EBUSY.

Acknowledge the abort through SE_GENI_M_IRQ_CLEAR, as the FIFO
paths do. The current abort path writes to SE_GENI_M_IRQ_STATUS.

Signed-off-by: Mingxuan Guo <gmx472@qq.com>
---
I'd appreciate feedback on two aspects of recovery after an abort
timeout.

1. If M_GENI_CMD_ACTIVE clears before we see M_CMD_ABORT_EN, is it
   safe to issue a new command, or can the abort interrupt still
   arrive during the next transfer?

2. If the abort interrupt never arrives, this patch keeps returning
   -EBUSY on that controller. Would it be safe to reset the serial
   engine and allow a retry instead?

I cross-built U-Boot with qcom_defconfig and tested the TX and RX
paths on the host with simulated register accesses and time.

When I delayed the abort interrupt past the timeout, an immediate
retry returned -EBUSY without any register writes. A later retry
succeeded once the interrupt was pending and the sequencer was
idle. I haven't forced an abort timeout on hardware.

 drivers/i2c/geni_i2c.c |   46 +++++++++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/drivers/i2c/geni_i2c.c b/drivers/i2c/geni_i2c.c
index fbe5ab0ad0c6..302c008ca585 100644
--- a/drivers/i2c/geni_i2c.c
+++ b/drivers/i2c/geni_i2c.c
@@ -15,6 +15,7 @@
 #include <linux/errno.h>
 #include <linux/err.h>
 #include <linux/bitops.h>
+#include <linux/iopoll.h>
 #include <asm/io.h>
 #include <i2c.h>
 #include <fdtdec.h>
@@ -65,6 +66,7 @@
 #define GENI_I2C_IS_MASTER_HUB	BIT(0)
 
 #define I2C_TIMEOUT_MS		100
+#define I2C_ABORT_TIMEOUT_US	1000000
 
 struct geni_i2c_clk_fld {
 	u32	clk_freq_out;
@@ -81,6 +83,7 @@ struct geni_i2c_priv {
 	struct clk se;
 	u32 tx_wm;
 	bool is_master_hub;
+	bool abort_pending;
 	const struct geni_i2c_clk_fld *clk_fld;
 };
 
@@ -262,11 +265,32 @@ static int geni_i2c_xfer_rx(struct geni_i2c_priv *geni, struct i2c_msg *msg, u32
 	return geni_i2c_fifo_rx_drain(geni, msg);
 }
 
+static bool geni_i2c_finish_abort(struct geni_i2c_priv *geni)
+{
+	u32 status = readl(geni->base + SE_GENI_M_IRQ_STATUS);
+
+	if (!(status & M_CMD_ABORT_EN))
+		return false;
+
+	if (readl(geni->base + SE_GENI_STATUS) & M_GENI_CMD_ACTIVE)
+		return false;
+
+	writel(status, geni->base + SE_GENI_M_IRQ_CLEAR);
+	return true;
+}
+
 static int geni_i2c_xfer(struct udevice *bus, struct i2c_msg msgs[], int num)
 {
 	struct geni_i2c_priv *geni = dev_get_priv(bus);
 	int i, ret = 0;
 
+	/* Check for a late abort before configuration clears the IRQ status. */
+	if (geni->abort_pending) {
+		if (!geni_i2c_finish_abort(geni))
+			return -EBUSY;
+		geni->abort_pending = false;
+	}
+
 	qcom_geni_i2c_conf(geni);
 
 	for (i = 0; i < num; i++) {
@@ -284,24 +308,16 @@ static int geni_i2c_xfer(struct udevice *bus, struct i2c_msg msgs[], int num)
 			break;
 	}
 
-	if (ret) {
-		if (ret == -ETIMEDOUT) {
-			u32 status;
-
-			writel(M_GENI_CMD_ABORT, geni->base + SE_GENI_M_CMD_CTRL_REG);
+	if (ret == -ETIMEDOUT) {
+		bool done;
 
-			/* Wait until Abort has finished */
-			do {
-				status = readl(geni->base + SE_GENI_M_IRQ_STATUS);
-			} while ((status & M_CMD_ABORT_EN) == 0);
-
-			writel(status, geni->base + SE_GENI_M_IRQ_STATUS);
-		}
-
-		return ret;
+		writel(M_GENI_CMD_ABORT, geni->base + SE_GENI_M_CMD_CTRL_REG);
+		if (read_poll_timeout(geni_i2c_finish_abort, done, done, 10,
+				      I2C_ABORT_TIMEOUT_US, geni))
+			geni->abort_pending = true;
 	}
 
-	return 0;
+	return ret;
 }
 
 static int geni_i2c_enable_clocks(struct udevice *dev, struct geni_i2c_priv *geni)

