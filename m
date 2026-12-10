Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71FB606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y8f0fnXH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FF1SUkR1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9519A60B8A;
	Thu, 10 Dec 2026 23:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HG2AMvQqUTIQ; Thu, 10 Dec 2026 23:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1079B60B76
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944209;
	b=jPpzivaDWR6vb0o/xHtJF9Y861n2B9a3x1yjkEjXOeaiU1ILCZvOxIibAccnBoy/IbSv
	 3e7sslHRo1DjxRTNajmVcqApN+sESqj/4qEpYbliCLNze6BWSlIDwIlmFf/4WSrl75eVK
	 viC+TKiB3O8XpWaYYUggzPwIUdmjDxzk5VUgB9ui2rUty2pgCHoUOvCnzO3v6/MaQVecv
	 W3tHYpk0XNTyv3ZH6oV9CbZccrwmoVjm0Cxc4caGF/M+I8ZiKEx8c5OfqPjv3HrDD/EyY
	 +XWoos1n0tcxWEIeoAGF+/MhNsWNzY9jx71+qfpJ7LOZFfAy0IVDel0IAUouxH+Hryg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944209;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sUhEqAAvJP2DCgjVYk6bBhSHquLDgF6hOI6iggTqHtc=;
	b=Z/ragvdM8jumwGMHJi2oxShQGd/vBd0VwnjKswbpohLrJh2q/oWT9zGdJnMidw189Plu
	 b86CNtpqNbvM/Rn3TLOacWsKrzxtNW/CKZO+6ZCya0a83bqdhfsUKQWmfA9kfPc3pp/AL
	 vXs7TWW6pY2hpQD6WlYjoeTdBzIkceTniLx6+SNc3VD6x2ogCHwzFQg/jI8X4B7LkxFQ/
	 VwJuH0w6vRKdFXmHXUE2SuZ75FMlXAo9zJiakHsqKMRUZQVkviyUGbMcK0x4pC4J8NCEr
	 bG7455IpUnzqxxQlftnDm89MHjJjrSnIdF4hQmarHJc4gF44Xh9exX1GnTr6Rg4Lqyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944209;
	bh=sUhEqAAvJP2DCgjVYk6bBhSHquLDgF6hOI6iggTqHtc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y8f0fnXHZFDfUJeMEB3ymmti/ZVGna4WAr7TFX3Wskpxh1/ElY1V7v70IvW54zxkV
	 xq1PuX8gRmRoYyfp1iUEii/Pya5FYKdCBf2gtqJxVCISnNV9XZel7IFFA8SoxR5/Zd
	 x9+ExnOoPYtdghS+IXZDmLpTYE0cLRXUGICzJ6D5OcAAuHQi+syw5ehXTE5/UwNKd6
	 PbhYLoxbLAZwGOFljTBKb8SSaWMMDR/49e+5BVnU61NePWFaFp9b23Wgh9FJnHQIjd
	 XwnAsPwEupRIzKvzGSuXg1ATSGjeEnc5tusMhBJ3lyO/iRJtWg1I9/h6x5l5x04YRC
	 JemX9jMVpOxCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1079B60B76;
	Thu, 10 Dec 2026 23:10:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id ED6B5426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CACEF82079
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b6aFc-5QOyX0 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0BCDA82052
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FF1SUkR1
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0BCDA82052
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:42 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-6d290b10a35so177455eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944182; x=1797548982;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sUhEqAAvJP2DCgjVYk6bBhSHquLDgF6hOI6iggTqHtc=;
 b=FF1SUkR1EGw5M7JUB6K9Lgpq1UzfDGYVYCmu8e4q0Vpu9f6aHVqWqXUVJsptGMCDwh
 WPUTl9lZdFdbCM2C+YXWfaierC2YOiWgy1UFcqHlRT2gt+c0qn3QkJNXt7AQYGn5k0T8
 HjEkA1FLQ3JOubKsPYM2MH5R1u+rBJHgviNcCttTSsHWNhT+7kQELewNdQ+kfKVx1AsT
 6cgy8oWGKFa/23uNvBrLfaQDR94EOV+KN/Hrtg3fVI/y3IO4antypOMsy4bHpz5WewYO
 3gaWvOTwLMVswyR4uKjPgXBn+8exaFpT/uzTVLPQulCu+Vpewe3xD1HQXTwqxn0CdkGy
 qm9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944182; x=1797548982;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sUhEqAAvJP2DCgjVYk6bBhSHquLDgF6hOI6iggTqHtc=;
 b=EDif3GTTlwiy5EjKMFyFcdKI6wzeT58JLnFy0h0yMeyqdbCgHFRD05LQJW7wXQT/S5
 jXDx4vkiEiufXD9p7jStbyf+9Q+QfFI39smXu+qs5Ab9p7F9MBJ4aZiKLOx4k959F0ln
 SKebc6jCUCS/S7mXymhjSXNQmkyXQPWDG5dd6VcsZmILdRB0dt0Z0dXSqogfEny3pJ1O
 bLLfw+LoOvVsO85fz07uDNQbUrUH34UcpD0K4ficbmc5v+FeHmYfmSncN6nESYwYXMwW
 xaaS5kCjU/N654vJFdoMHldZqyLTZ2HSd01LDJ5Me2zZAzI/YtIyXb33mfXNPVIBSNXn
 hFow==
X-Forwarded-Encrypted: i=1;
 AL+hErF94Fx9soqRIGGaxzYgvIPAKrxfzrqtovoU1/oJSdA3ceCmKxq9e/5KUnmz97Q1u15OToVjhRw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF3VwIvoZHFbU8G/emyEmT5jCv3Hpzmq0qT102TQfCn6DM67YYR
 rhit6u8GY4feIw3Z+5F7oHjvs1heCsaDgccHKf2jVrvI9kAsiffsjM7S
X-Gm-Gg: AZFdTZfDRyB3B9d1Wvw5AZwNtiLkD7TQ5vP90V6YxtyZHaRXLYawGg5ILT94rJ+q4J2
 0GwVMOdzP2h3q9j6qRhrIw5DjBeXxFLmndd7rVBXcyAl6AwzPoLqOZnY3nrYlHStQwcLhI1/Gf3
 UZZRNddKTNDACokFVbQfuOkcAj8DzPhmYQPc48pFxMWJNjuiaUTs7dPzTGKC5BYZIeQ3aXSfRqD
 v7UkxAvIf0YeJs8okvQO8q6u2ZNJMJrw6fORuOAg88mup+J27lhzxRJtk6YXD0bROLOQHEgSweb
 LNCa6/htijhe7F/GUzSJnhU3rLRZu6tuXaI8e3LjCc5PXYXAkbzY8PIazfG5eiQFOF/T0oAgxEn
 iFHOx79/uvDwXDtvDdsl3r+EbECJcdfYgkCTUlfIZWMbQUkYRjC3BahoG59xAC0/WeD4HwHe15Z
 wg8vGSv8JbvRxz35PvXcesUUBtuBX5Zr70+PQ3oVa9FUWilLawJE0XQIQDw4epCOjsU/8Rx9NKs
 BjCmhumszovVayB6I5tChLXuRNaTU3w6GPaRktgOmsCHIIChe026P0yoCXsknoioWYGvPWjV8AC
 PbX7PYk7ViT3ec38r3InmmqOBf92u0MXck9jrow0hFjJhADQC7QLHBjBtcwNfkzRyfHWjBDsbld
 UViDHof4wRCq6P/rOtubGZXSH29Pt00AlPofFy7dFBxvWOK4Td8PF9POkY/El/ZE/oBlbc2uo4t
 cv1WXk3I2Sf3MkKoCstr+vMaxtyL32dVgP7bIcoRJabNh4X9QF8UmdZTza0CqUTcvHB2q/WHPen
 xECQ5Thdai0YRwYKVsh1UuY
X-Received: by 2002:a05:6808:199e:b0:53c:7298:35a9 with SMTP id
 5614622812f47-57fc5e86f84mr1075509b6e.8.1796944181603; 
 Thu, 10 Dec 2026 15:09:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:24 -0700
Subject: [PATCH v2 22/29] mtd: nand: sunxi: derive protected spare offsets
 from the page geometry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-22-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

H6-class controllers assign protected bytes to the first ECC steps in
four-byte units, up to 32 per step. A10-class controllers always use
four bytes per step. Derive the prefix from these rules so there is no
per-chip array to allocate or walk when locating a step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 95 +++++++++++++++------------------------
 drivers/mtd/nand/raw/sunxi_nand.h |  4 +-
 2 files changed, 38 insertions(+), 61 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 420864f7f30..4ff9d2bf22e 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -115,7 +115,8 @@ struct sunxi_nand_hw_ecc {
  * @clk_rate:		clk_rate required for this NAND chip
  * @timing_cfg		TIMING_CFG register value for this NAND chip
  * @selected:		current active CS
- * @user_data_bytes	array of user data lengths for all ECC steps
+ * @user_data_step:	maximum protected bytes per step, or zero for the fixed layout
+ * @user_data_total:	protected spare bytes on variable-length controllers
  * @nsels:		number of CS lines required by the NAND chip
  * @sels:		array of CS lines descriptions
  */
@@ -130,7 +131,8 @@ struct sunxi_nand_chip {
 	u32 addr[2];
 	int cmd_cycles;
 	u8 cmd[2];
-	u8 *user_data_bytes;
+	unsigned int user_data_step;
+	unsigned int user_data_total;
 	bool registered;
 	int (*read_oob)(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops);
 	int (*write_oob)(struct mtd_info *mtd, loff_t to, struct mtd_oob_ops *ops);
@@ -910,14 +912,14 @@ static void sunxi_nfc_reset_user_data_len(struct sunxi_nfc *nfc)
 
 static int sunxi_nfc_user_data_len_code(struct sunxi_nfc *nfc, int len)
 {
-	int i;
-
-	for (i = 0; i < nfc->caps->nuser_data_tab; i++)
-		if (len == nfc->caps->user_data_len_tab[i])
-			return i;
+	/* Each code counts four-byte words; larger codes are reserved. */
+	if (len < 0 || len > nfc->caps->max_user_data_len ||
+	    !IS_ALIGNED(len, USER_DATA_SZ)) {
+		dev_warn(nfc->dev, "Unsupported length for user data reg: %d\n", len);
+		return -EINVAL;
+	}
 
-	dev_warn(nfc->dev, "Unsupported length for user data reg: %d\n", len);
-	return -EINVAL;
+	return len / USER_DATA_SZ;
 }
 
 static void sunxi_nfc_set_user_data_len_pio(struct sunxi_nfc *nfc, int len)
@@ -933,12 +935,20 @@ static void sunxi_nfc_set_user_data_len_pio(struct sunxi_nfc *nfc, int len)
 	       nfc->regs + NFC_REG_USER_DATA_LEN(nfc, 0));
 }
 
-static u8 sunxi_nfc_user_data_sz(const struct sunxi_nand_chip *sunxi_nand, int step)
+/* Earlier ECC steps take their full share before later steps use any bytes. */
+static unsigned int sunxi_nfc_user_data_before(const struct sunxi_nand_chip *sunxi_nand,
+					       unsigned int step)
 {
-	if (!sunxi_nand->user_data_bytes)
-		return USER_DATA_SZ;
+	if (!sunxi_nand->user_data_step)
+		return step * USER_DATA_SZ;
 
-	return sunxi_nand->user_data_bytes[step];
+	return min(step * sunxi_nand->user_data_step, sunxi_nand->user_data_total);
+}
+
+static u8 sunxi_nfc_user_data_sz(const struct sunxi_nand_chip *sunxi_nand, int step)
+{
+	return sunxi_nfc_user_data_before(sunxi_nand, step + 1) -
+	       sunxi_nfc_user_data_before(sunxi_nand, step);
 }
 
 static void sunxi_nfc_hw_ecc_get_prot_oob_bytes(struct nand_chip *nand, u8 *oob,
@@ -963,15 +973,12 @@ static void sunxi_nfc_hw_ecc_get_prot_oob_bytes(struct nand_chip *nand, u8 *oob,
 		 * contained in 32 user data registers, but not at a specific
 		 * offset for each step, they are just concatenated.
 		 */
-		unsigned int user_data_off = 0;
+		unsigned int user_data_off;
 		unsigned int reg_off;
 		u8 *ptr = oob;
 		unsigned int i;
 
-		for (i = 0; i < step; i++)
-			user_data_off += sunxi_nfc_user_data_sz(sunxi_nand, i);
-
-		user_data_off /= 4;
+		user_data_off = sunxi_nfc_user_data_before(sunxi_nand, step) / USER_DATA_SZ;
 		for (i = 0; i < user_data_sz / 4; i++, ptr += 4) {
 			reg_off = NFC_REG_USER_DATA(nfc, user_data_off + i);
 			user_data = readl(nfc->regs + reg_off);
@@ -1129,13 +1136,7 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 static int sunxi_get_oob_offset(struct sunxi_nand_chip *sunxi_nand,
 				struct nand_ecc_ctrl *ecc, int step)
 {
-	int ecc_off = step * ecc->bytes;
-	int i;
-
-	for (i = 0; i < step; i++)
-		ecc_off += sunxi_nfc_user_data_sz(sunxi_nand, i);
-
-	return ecc_off;
+	return step * ecc->bytes + sunxi_nfc_user_data_before(sunxi_nand, step);
 }
 
 static void sunxi_nfc_hw_ecc_read_extra_oob(struct mtd_info *mtd,
@@ -1743,30 +1744,16 @@ static int sunxi_nfc_variable_init_user_data(struct nand_chip *nand, int nsteps)
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
 	const struct sunxi_nfc_caps *caps = nfc->caps;
-	int remaining_bytes = nand_to_mtd(nand)->oobsize - nand->ecc.bytes * nsteps;
-	int i, step;
+	unsigned int oobsize = nand_to_mtd(nand)->oobsize;
+	unsigned int parity = nsteps * nand->ecc.bytes;
+	unsigned int available;
 
-	if (nsteps <= 0)
-		return -EINVAL;
-
-	sunxi_nand->user_data_bytes = kzalloc(nsteps, GFP_KERNEL);
-	if (!sunxi_nand->user_data_bytes)
-		return -ENOMEM;
-
-	for (step = 0; (step < nsteps) && (remaining_bytes > 0); step++) {
-		for (i = 0; i < caps->nuser_data_tab; i++) {
-			if (caps->user_data_len_tab[i] > remaining_bytes)
-				break;
-			sunxi_nand->user_data_bytes[step] =
-				caps->user_data_len_tab[i];
-		}
-		remaining_bytes -= sunxi_nand->user_data_bytes[step];
-		if (sunxi_nand->user_data_bytes[step] == 0)
-			break;
-	}
-	if (sunxi_nand->user_data_bytes[0] < USER_DATA_SZ)
+	if (!nsteps || oobsize < parity + USER_DATA_SZ)
 		return -EINVAL;
 
+	available = min(oobsize - parity, nsteps * caps->max_user_data_len);
+	sunxi_nand->user_data_step = caps->max_user_data_len;
+	sunxi_nand->user_data_total = round_down(available, USER_DATA_SZ);
 	return 0;
 }
 
@@ -1789,7 +1776,6 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	struct sunxi_nand_hw_ecc *data;
 	struct nand_ecclayout *layout;
 	const u8 *strengths = nfc->caps->ecc_strengths;
-	unsigned int total_user_data_sz = 0;
 	unsigned int nfree = 0;
 	int nsectors;
 	int ret;
@@ -1882,16 +1868,14 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 			goto err;
 	}
 
-	total_user_data_sz = 0;
 	for (i = 0; i < nsectors; i++) {
 		unsigned int len = sunxi_nfc_user_data_sz(sunxi_nand, i);
 
-		total_user_data_sz += len;
 		if (len > (i ? 0 : SUNXI_NFC_BBM_SIZE))
 			nfree++;
 	}
 
-	if (mtd->oobsize < ecc->bytes * nsectors + total_user_data_sz) {
+	if (mtd->oobsize < sunxi_get_oob_offset(sunxi_nand, ecc, nsectors)) {
 		ret = -EINVAL;
 		goto err;
 	}
@@ -1914,9 +1898,6 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 
 err:
 	kfree(data);
-	kfree(sunxi_nand->user_data_bytes);
-	sunxi_nand->user_data_bytes = NULL;
-
 	return ret;
 }
 
@@ -2141,7 +2122,6 @@ static void sunxi_nand_chip_cleanup(struct sunxi_nfc *nfc,
 	kfree(nand->buffers);
 	kfree(nand->data_interface);
 	sunxi_nand_ecc_cleanup(&nand->ecc);
-	kfree(chip->user_data_bytes);
 	kfree(chip);
 }
 
@@ -2424,10 +2404,6 @@ static const u8 sunxi_ecc_strengths_h6[] = {
 	16, 24, 28, 32, 40, 44, 48, 52, 56, 60, 64, 68, 72, 76, 80
 };
 
-static const u8 sunxi_user_data_len_h6[] = {
-	0, 4, 8, 12, 16, 20, 24, 28, 32
-};
-
 static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 	.timings = &sun4i_a10_nfc_timings,
 	.layout = &sunxi_nfc_fixed_layout,
@@ -2459,8 +2435,7 @@ static const struct sunxi_nfc_caps sunxi_nfc_h616_caps = {
 	.pat_found_mask = GENMASK(31, 0),
 	.ecc_mode_mask = GENMASK(15, 8),
 	.random_en_mask = BIT(5),
-	.user_data_len_tab = sunxi_user_data_len_h6,
-	.nuser_data_tab = ARRAY_SIZE(sunxi_user_data_len_h6),
+	.max_user_data_len = SUNXI_NFC_MAX_USER_DATA_SZ,
 	.max_ecc_steps = 32,
 };
 
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index 74c7282a4a8..001b28e4368 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -212,7 +212,8 @@ struct sunxi_nfc_user_data_layout {
  * @pat_found_mask:	ECC_PAT_FOUND mask in NFC_REG_PAT_FOUND register
  * @ecc_mode_mask:	ECC_MODE mask in NFC_ECC_CTL register
  * @random_en_mask:	RANDOM_EN mask in NFC_ECC_CTL register
- * @user_data_len_tab:  Table of lenghts supported by USER_DATA_LEN register
+ * @max_user_data_len:	Maximum programmable user-data bytes per ECC step
+ * @user_data_len_tab:	Table of USER_DATA_LEN encodings used by the SPL reader
  *			The table index is the value to set in NFC_USER_DATA_LEN
  *			registers, and the corresponding value is the number of
  *			bytes to write
@@ -236,6 +237,7 @@ struct sunxi_nfc_caps {
 	unsigned int ecc_err_mask;
 	unsigned int ecc_mode_mask;
 	unsigned int random_en_mask;
+	unsigned int max_user_data_len;
 	const u8 *user_data_len_tab;
 	unsigned int nuser_data_tab;
 	unsigned int max_ecc_steps;

-- 
2.53.0

