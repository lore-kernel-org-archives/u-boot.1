Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B982606A330
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JdgSZ3Ne;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuJMUKex
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 25FB040731;
	Sun,  6 Dec 2026 12:43:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nScuMatfBEKi; Sun,  6 Dec 2026 12:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3144D406E5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561006;
	b=Ar/Hr6eVrGyLlT7fm36NkDBEmfTt39N95TuHvDa30tf+t/6Z4cgFVS0SByWoR6Wf68YI
	 O+N0FXchevZyUOnoP+obXZiAtoKJIlDUEwg7twDsHEOKp1jzV7cySH/HT/s9DwMWxjwwC
	 JMVyNF9C0uTA12RbUzx3NOwTnjemKiVPsL1Fg34ZqptruqmOpXSkDZi+nZxMz3oo+fHbY
	 tezemhSdMkM1wsYJ6UcZpDqGZw43ssHyPDcZRRLbLG0fhlYKOr5wvDSyNyaM9qEkH0gcC
	 bsgnwR7B9bq7Dn+JZyp3WrWfbS4l563RRdS6/ZHWAf1prn8d80x5PODA7wo3OpvVZuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rTaQdKqHWwVfwRLFSGnRXkVVN8wOY99sN9i/2XrnodM=;
	b=QbyryH9+IlVOpuaZLRQ6T4uoc3M/rz6donjS6OTVxBFRG8TuhyJBMCxgMLNU7oLCKKVI
	 EP2y9sLdQM/TEn/JWnlX17epus9KBhU3kAdTcWo53TmC+CUlA0o+vA/K8uMxVjHYOOije
	 RcF/qxuxye5ZBFtC0h7fOCZuDbooBmyd3ZIjocixHbuoLkCnFBXEQ87lD8e1BNg2B9dRO
	 UfNPy9lp9FjLiYJ94zjQ+3Vs9SAD55MyNz1yrwHUBZJ3vhi5aVshkNVT4krc5wX1UOVPD
	 JCQ1nbipZzNmRyZmijw9ybiucklgvIcsExvzrayWgMaU21c500thPIJ9X1Yjg8J6C6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuJMUKex;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561006;
	bh=rTaQdKqHWwVfwRLFSGnRXkVVN8wOY99sN9i/2XrnodM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JdgSZ3NeuL7D3QPKMiGm5MoACXPRNSckk2bg7LZoBFJddIjkd9/aT4s2YiO2Aqypc
	 PQuvktWJJBAUL9NRMJhdO8WcvCr7q7/fcBBoIEnDrDOoczAssEktA0bycuIvrz4eb9
	 ugDDQkDUhOCa2Y4JGsNvU/BvpPl57q6plrQo2NPFoe8WztTxrz7tKFvGvvfkJuhNYl
	 7Jk3p9rm8nQb2IwS3vo0J5h1EbegN1Dh2p9+QeJuZPpVcKbVOSz+uZrDhpGNsT5LGf
	 nyaZRovSLXSAsJAKerp07fWYUjjSys/kWI9R/2MW9J2yuY/hVxBOa3X9SHuydM/7zo
	 wpfiszCbFDQ7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3144D406E5;
	Sun,  6 Dec 2026 12:43:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B7701325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9E1434070A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iKyN1JlFO9dO for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A80BE406D7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QuJMUKex
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A80BE406D7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:17 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71b45386310so1238281eaf.3
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560996; x=1797165796;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rTaQdKqHWwVfwRLFSGnRXkVVN8wOY99sN9i/2XrnodM=;
 b=QuJMUKextDMd5j/AwWFD+JDq9ZRfBgkL51gx2fYVVRAkSTbMjt3jV3aHJ+U8qYul3W
 iUqCg8lI9rfypTQVcpKZsBnThG8j9UoRGBHm7iqaQ4rr3S8XRW8UEl1E4Fp7oRhGjmGs
 CaZ2eGpshZmpavTMIjjrrH1H4Fru9k4bKqR/D2VFtFrQt9IhWr9yuPUiaVvjfimz3+oX
 4Vx6Oura1/bYcDqDfKI+STnnpL6Z7yVRqIixDghHi7Lokvwa11D9lD1YDH7Ot5Gjbvh8
 9CV+FltgCT9lxL/CQ+zgWnzQLrZzDw6F7ecnAbiadvhvKciMjfPhLgIZiLK6zTaVm11q
 1JIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560996; x=1797165796;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rTaQdKqHWwVfwRLFSGnRXkVVN8wOY99sN9i/2XrnodM=;
 b=vAu+ifnQ0MBVuHxIzEXmE2zzdOrxT7a9jyO8MrhQuUD/f+JV5C67In6P3hzfBA6pVR
 Xj0K0PWmejKJ39Ls+puRgIuhawSFLyFSiiP/EtgJ1a/lU+amgYAheOIc6iu3wA0qF5AC
 t5LuGUwGFYfV75ayl9KaEfwugDRxoOOlaCcqlWWYsinBAt229hSZiAzYZo2Vui1wk19J
 1quOhzNzQcdSDowrME00nDVRogkYXhjcNEjSqYEKDSBx8ffJJA4Px+w2WWDj3aTp5iIZ
 44742fSlviADuRxhzATqgxjuUdV2CR8qqg48ND5+WtWqn0Mmoy7moT8kOw9bhZuPgetk
 UpxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFe180LPs/t75dTvpgpLk9DA2GE5d1WS4msSsDgzy4L2Vp6jG0ka+7fB35sbZjVB4xbY4h2HPQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8aT+qHAIYzBFhCPyh3A4EXfpc5SFX2glk2EYkM7YHGE1kuy+R+
 SSzY4pqIcbUMnJhUyL0Ymy2536HHFVeWT5BhHMPXpk9QHq+GSMiBd7sP
X-Gm-Gg: AZFdTZeqfEah0f8EbY6twYl9ClsgRQKtoTysKI7RZW3/oHRDjzaallEYeW7DwOPCFtP
 qonljkCPhwRGqL3Hau3jWkNslsaRWqQoYseiis5dbP8Bv8Mv+HbVjbYu7JlvXscmqqXYjZSgj9p
 I77b5vhjyyD+HVam1aMeHnuKmDBMXT0ohPZcaJ1p/rTu/CsOR1buRblDOXITR6TOFyZ59GlWSOI
 Hl3VVej1Cj8D0gqTmuEQteE0ey1ao7XD5Kw5ZSZZ1ZX9T4oGRhJ2OCeTS3A7JlOSWniR/NSNHEN
 4OcyosJyGXX921XOqxW7CZTeMnkTzi87es+AmdVIjfY0tABKBs9EUoKv98809NX2v3k5VtxJ/H9
 Z5RbDGM6KKTcA+8jV2VY0h/gmYLjYotvLYEQQk8obZXytHuiEOoojoumE2LcWI3TiXRFuMLHVi+
 pYw2l8kXOeIxYb6+MuBIlsoNBEbpjZfon2+pl67oaD5JVDyrocKxWojxnSmwqfoKoMjmDc2PpAm
 bIgGSzIvPozQCpohXGZn0E986T9LOowjUzpcsMceGbWu+CfopZcYGlgoAQyVUPVkeOelggWurX2
 Lv1qaqP4a8ZwQKZPhbrs9700m8wh46ih9oYNRitwGoJNRORlnKk5eZoTmjA/EiG5y4nqB35GUa7
 nEhOCwf9NzVDL3EA2Agha8L43X4VGJKuUMGlOyjQSYMmexQPaiVEtoYH+IkIkdDjkAOuOZmxnfU
 qMfSaN1VwrxSrTWnMWipzqp2rXvPJK/S9be472PIymHT3Pl1H4skf5ug==
X-Received: by 2002:a05:6820:c5c1:10b0:6dc:99b3:2edc with SMTP id
 006d021491bc7-71bf21b6791mr3925693eaf.84.1796560996533; 
 Sun, 06 Dec 2026 04:43:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:03 -0700
Subject: [PATCH 06/29] mtd: rawnand: check legacy I/O errors before
 counting a page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-6-0b50b0d379ec@gmail.com>
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Legacy command, buffer and ready callbacks cannot return a controller
error. A page can therefore look complete even if a transfer or ready
check failed. Give controllers that latch these errors a way to report
them before the core copies spare data or counts the page. Keep the
progress already reported for earlier pages.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 42 +++++++++++++++++++++++++---------------
 include/linux/mtd/rawnand.h      |  3 +++
 2 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 2790aa10e27..4a93eb0eca3 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2304,6 +2304,13 @@ static int nand_setup_read_retry(struct mtd_info *mtd, int retry_mode)
 	return chip->setup_read_retry(mtd, retry_mode);
 }
 
+static int nand_io_status(struct nand_chip *chip, int ret)
+{
+	int err = chip->get_io_error ? chip->get_io_error(chip) : 0;
+
+	return err ?: ret;
+}
+
 /**
  * nand_do_read_ops - [INTERN] Read data with ECC
  * @mtd: MTD device structure
@@ -2343,6 +2350,9 @@ static int nand_do_read_ops(struct mtd_info *mtd, loff_t from,
 	while (1) {
 		unsigned int ecc_failures = mtd->ecc_stats.failed;
 
+		ret = nand_io_status(chip, 0);
+		if (ret)
+			break;
 		schedule();
 		bytes = min(mtd->writesize - col, readlen);
 		aligned = (bytes == mtd->writesize);
@@ -2386,6 +2396,13 @@ read_retry:
 			else
 				ret = chip->ecc.read_page(mtd, chip, bufpoi,
 							  oob_required, page);
+			if (ret >= 0 && (chip->options & NAND_NEED_READRDY)) {
+				if (!chip->dev_ready)
+					udelay(chip->chip_delay);
+				else
+					nand_wait_ready(mtd);
+			}
+			ret = nand_io_status(chip, ret);
 			if (ret < 0) {
 				if (use_bufpoi)
 					/* Invalidate page cache */
@@ -2409,14 +2426,6 @@ read_retry:
 				memcpy(buf, chip->buffers->databuf + col, bytes);
 			}
 
-			if (chip->options & NAND_NEED_READRDY) {
-				/* Apply delay or wait for ready/busy pin */
-				if (!chip->dev_ready)
-					udelay(chip->chip_delay);
-				else
-					nand_wait_ready(mtd);
-			}
-
 			if (mtd->ecc_stats.failed - ecc_failures) {
 				if (retry_mode + 1 < chip->read_retries) {
 					retry_mode++;
@@ -2455,7 +2464,7 @@ read_retry:
 
 		/* Reset to retry mode 0 */
 		if (retry_mode) {
-			ret = nand_setup_read_retry(mtd, 0);
+			ret = nand_io_status(chip, nand_setup_read_retry(mtd, 0));
 			if (ret < 0)
 				break;
 			retry_mode = 0;
@@ -2702,13 +2711,7 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 		else
 			ret = chip->ecc.read_oob(mtd, chip, page);
 
-		if (ret < 0)
-			break;
-
-		len = min(len, readlen);
-		buf = nand_transfer_oob(chip, buf, ops, len);
-
-		if (chip->options & NAND_NEED_READRDY) {
+		if (ret >= 0 && (chip->options & NAND_NEED_READRDY)) {
 			/* Apply delay or wait for ready/busy pin */
 			if (!chip->dev_ready)
 				udelay(chip->chip_delay);
@@ -2716,6 +2719,11 @@ static int nand_do_read_oob(struct mtd_info *mtd, loff_t from,
 				nand_wait_ready(mtd);
 		}
 
+		ret = nand_io_status(chip, ret);
+		if (ret < 0)
+			break;
+		len = min(len, readlen);
+		buf = nand_transfer_oob(chip, buf, ops, len);
 		readlen -= len;
 		if (!readlen)
 			break;
@@ -3284,6 +3292,7 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 		ret = chip->write_page(mtd, chip, column, bytes, wbuf,
 					oob_required, page,
 					(ops->mode == MTD_OPS_RAW));
+		ret = nand_io_status(chip, ret);
 		if (ret)
 			break;
 
@@ -3425,6 +3434,7 @@ static int nand_do_write_oob(struct mtd_info *mtd, loff_t to,
 
 	chip->select_chip(mtd, -1);
 
+	status = nand_io_status(chip, status);
 	if (status)
 		return status;
 
diff --git a/include/linux/mtd/rawnand.h b/include/linux/mtd/rawnand.h
index 3e80b134063..cdf90532fea 100644
--- a/include/linux/mtd/rawnand.h
+++ b/include/linux/mtd/rawnand.h
@@ -821,6 +821,8 @@ struct nand_manufacturer_ops {
  *			low 8 I/O lines
  * @write_buf:		[REPLACEABLE] write data from the buffer to the chip
  * @read_buf:		[REPLACEABLE] read data from the chip into the buffer
+ * @get_io_error:	[OPTIONAL] report a latched error from the legacy I/O
+ *			callbacks without clearing it
  * @select_chip:	[REPLACEABLE] select chip nr
  * @block_bad:		[REPLACEABLE] check if a block is bad, using OOB markers
  * @block_markbad:	[REPLACEABLE] mark a block bad
@@ -925,6 +927,7 @@ struct nand_chip {
 	void (*write_byte)(struct mtd_info *mtd, uint8_t byte);
 	void (*write_buf)(struct mtd_info *mtd, const uint8_t *buf, int len);
 	void (*read_buf)(struct mtd_info *mtd, uint8_t *buf, int len);
+	int (*get_io_error)(struct nand_chip *chip);
 	void (*select_chip)(struct mtd_info *mtd, int chip);
 	int (*block_bad)(struct mtd_info *mtd, loff_t ofs);
 	int (*block_markbad)(struct mtd_info *mtd, loff_t ofs);

-- 
2.53.0

