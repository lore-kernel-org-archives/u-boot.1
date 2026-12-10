Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE65606A327
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SJ8hCdsh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v8tKKSbB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9AB881FD6;
	Thu, 10 Dec 2026 23:09:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tPDAibJ5XEks; Thu, 10 Dec 2026 23:09:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D0CF81FD5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944170;
	b=qjMYXFBcHaaqIlkDeo0aeW4crR5SoeFm+OJFRxW4E4Srww66ao7reeciTNi/oJSHxKS2
	 R07GpC9IIYMva+Qo3szjUT7AgKIt3+ZOx8Zdqux0iQI3n+CNqjTFt0Rae0G5fETzBITVL
	 e0Mw7EngyWIeXR4eS4eRKlb/TwALp5ezhuDW+OiIdQ6H0yA9iOdYJnwMl56vS6TQmsuuj
	 9Bw8UMUK3NYNvpZaItQR6IYFjMKIl1E7PDcNxy7i+JQCZ/eohc7G7hFr9wxBOwK3L+pBK
	 59pLg4MYyYqTFyak9L8gdPGytCv8f4OFwxABUxrWNeU423cZE/++Ndluu0tYZd4ZxwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944170;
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
	b=Ywjorcppq7BYbTCDwZ2zEI0TSDYDETSHmQUMx2hp06Cwu3o5/bGUzmNp4yK4+CFxpMMG
	 1KQlDNfiZ/6BI+tQRBk65GGsKcb8HF96bD6mvKqtGuKmrDMgJNaLo41bd8KY0e2MHS9x3
	 zWfMWZ5N4tmO5ONnuu86FS5ur5NKL6/H9AA7a+h6HKQiQGhdTBHnxsRjwJSQ7zyOYTV6p
	 +JtGBt3zWwl2lFFcEnBeEaKh6EzN5ur+YlLwiAtDgQvwAUrpr+EVC58CXtO0zcuSII3Dx
	 2XF5RVQ3pbzoThawPLwQRulR9L2vOJHAMWny2FIhj/wuWE8xxEgUEfXeKddlirR0JIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944170;
	bh=rTaQdKqHWwVfwRLFSGnRXkVVN8wOY99sN9i/2XrnodM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SJ8hCdsheP2lIhib6uJjGalDGJ8rvqU54O34G5lCN0+Gvnet0+T2DvkxYqnjUJLVH
	 FQvDc3RkfP3XdjwPEJGAExYjGdScbug9OEkK/NgPqxmaT9oZH01nB8McU89ON7YGqE
	 CX+YhXXLUzXXYFVTn/v184XNUduf8isI9X4kYN9Kk3G+7BsH7qgwxaoIFWlSF558vT
	 wKcw2OGXzNk9lBqVBKj94EfsxfOIcEKwXu+HmZ+yGaP4PvKTVVEL8YbOiE9SDKXzlm
	 MvERlPuawOwnjSopIsm9CztC1PBDkR6x/GDjs5dtFfWfLfLd7lj/JDGX8Walb102Y4
	 MgfPhzG7DzBGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D0CF81FD5;
	Thu, 10 Dec 2026 23:09:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C76B4364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B94B440149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3A5_sLR25Ay3 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F164E40658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=v8tKKSbB
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F164E40658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:20 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-8451a619da7so247782a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944160; x=1797548960;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rTaQdKqHWwVfwRLFSGnRXkVVN8wOY99sN9i/2XrnodM=;
 b=v8tKKSbBXNKgwuasGHSY5x7PKRlrm7gOAWJFkmolxfHlBnPI+5kdPL8z5G7JUtSpPj
 clNBI72UAyGFFosW4Z6ba1YU+D8v8WfCKHcalr/VfKbbqwypNsRIP1foSG8i2SoSNgfb
 cSajyLK0vl3DmMMW0B8gHOiCt2W23bm61egjVS+ldGrRYNqh9xmlT2aCrNsbYMRVwI/e
 zqRMaeATt8uOtRNfxsLazXAz7EqN5EspzHQL4QYFidtUyOKRTnqSWDfvrsQObOA79OoR
 tcQlBujGXXob5i2ikSAsLQP6AvqhbAn+M0aaWgFQOtPfbE1koLWW+zVYxbb/6CMCA09s
 O/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944160; x=1797548960;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rTaQdKqHWwVfwRLFSGnRXkVVN8wOY99sN9i/2XrnodM=;
 b=lx026L31HQN3EEqH9NZPP0D66pId+c8cvIJP2iM565Vk3hFDEhGQxsccVA7Ez0kfzR
 28Aa+9vfD3kWvKZDsnPXVG8AcZpqzcinXnOIobpEtJ9IF9DYApRFB30ZGxyDK2+FEKZr
 fLUPqWgi+F1Uo9KmLv7CVat8s9RUmhKBMH1Z9x9VFE2XLZpYcAKpdXCad/MagetbEbkW
 7pSxTo66oxRl4LqI5N0DDMGAXLypX6pI0+HKNjNc95cXMX2byJ6Tvzfq7jh9XetWUjBM
 RpzYHmMeo9SsfAw73nj4b4v5ni/c70MLkgB2yUtrxdcN+s+Y6N20q3uLiEkT+KZLlnQ4
 a+MQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHqCivV8BQG5mELIliq/tm109GU+2rlCDRVADgSfNljl1fYwqFJLaf6q3CbCLRSgibk5vF/gBM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHENn5wqjnZGRSRq8wpeY8o6F1yIeH4wM0gIH1tkzVFrr7VRzav
 10o2SsQe82xXAOU9Ajs2qw60CLgz1HTzakDHVMT4v59Mzn5BSwBYZiUr
X-Gm-Gg: AZFdTZf4hQCxpje/1RDknC8VOZZvdYv31PK/1s2glPel5oiIyyJeAvmtgLkUF9bnHJX
 IEjdKIZ8YgOcfwkpBfGLP9d3DslLM1oWhyr+L0YpkgKV6UNvu+0pKQPzeHASW3GWDq0Fm2U3dVx
 Ey1ld6azVwfQmT+OyhZRNZzrAd+NDcOV5fjMhSuCxt3EG1DMOYEX7fmsTdg2/LuAQSoGceGYwMM
 gH4YiLHy0QEBnd8nhW7sMRNb0Dofw4yisuzcEhuIIvgeov1itTfod+qimTuyM5N0b6hXNPlo1PA
 b7Li+yyvK2s6wKaiqO0Ao7fza0TuLQb5yvGcdQdkbBI7XO7lIThELdSDMwsNyZkBaaRTPdzA311
 V3DNOP2/GMUDA/gDufIo49n+9yYckQ/foXELRyLAjj+kS2roswdUxYlxSH3+EGjNFh8ZouS0sst
 W/ESnsNVGbsCLFFwAtkzCHYyu5lpGS28C4nV8ln9f+QU+Lp8Riug0XwtcxG8hZO7eewGvvsCJYc
 X83BR1PLe5NFBUEXfg2f6jjpjykqTZ55nOkV1gUBSD2khQI2voT/rYvy6xFpYzUHvw0ZRL0Ay4X
 ycXjly8TNKMBUaG3OjysqOS3gLWaSd7apw+5/ffUwKzmlsX6o3Hp+Yov1k9S8Al6BPRct3CTN5y
 1kPemMxZ6OcEuUyI8beXF60lmlXMt71yHVaxBKGAD4yJPoqNzBRckbGorsNl5mxHX6h91/98+Gb
 +V5K3tDZjVfeVbq0Yc2iO8SXm7/S5eJoeZJhhq94tkqUv6AILtYdwEE0s79j9YH3wPQTG9OlJ4R
 iQ=
X-Received: by 2002:a05:6808:1a16:b0:578:c3ab:6abc with SMTP id
 5614622812f47-57fc63190e9mr934219b6e.32.1796944159694; 
 Thu, 10 Dec 2026 15:09:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:08 -0700
Subject: [PATCH v2 06/29] mtd: rawnand: check legacy I/O errors before
 counting a page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-6-d1da81f81c67@gmail.com>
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

