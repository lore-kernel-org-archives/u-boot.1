Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B208606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aEBF9nl8;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i3hwcr6Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 388DA8107D;
	Wed,  2 Dec 2026 15:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iT-JwlguG1sI; Wed,  2 Dec 2026 15:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 852B08109A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796227038;
	b=Cy1e3V0wJt1XmD6qKhLLQTDWCZy7EsaoAR9LtqcfcL5DyNGAZ8Rqzb+ujmd2iXUewVuI
	 ceiKEWiK2HiR5NnwEkaqI+OWPP6icDpkfJzNclZ9M/F+74l/XN6f3fZQrq0PBKoiN0v1J
	 Q3X3rf9aSa4doVoEfmHxJtaXEBzEO6WsUXtPLiM5rBTwXZ9fpFLzJQ1+nad3Ih8AUQmwD
	 0FeBMYTxoYc3TYwGYtHUxGqXNo6EHrnPdmeZFiyr+d4FTcH4goRH6k2LXl7FB+Rpv+u5Q
	 U8NQV+pV4pWFh5AHoQkKDxH0Xzs0DTSgYUQooFd62lsM+49dY2ni4lc/4LTEUWCSQIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227038;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FNYkK7G2sY32F5b4L6dSQRqm4E22Zpmjxkpvxgg+2Jc=;
	b=YTBIPjp+sW8vh5m/M9UdA3fIo6YL1r5tok9S/a1HXaaguKrwSC0wwN3YXMN4uXg7Q6pJ
	 Jes0sedbKSlSb/C+9Sdqh+NMBqmSl1g62cmR+k5Wyxukn2FNOx0tXYqc2g+p6S151P2Gq
	 oDTnNGTXsWkvgqiCikWHmT72tcgoSdobq4jo+PQvIfCh7zL0UCpyP8bfazbsCbh44E6LH
	 bdTS7UHDkyRjFzqnnzJ5EqEbuGfQS1XYrVZs/ScAg4uwPLGcnHWmbPq3e10eK4j+EVaHO
	 zLTqyUWlpZbbTcpfCl1GvnxW/Xz/RMqoEqR3p/yulJkG+F4kJLRkJPEYnChxmEEq8vA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796227038;
	bh=FNYkK7G2sY32F5b4L6dSQRqm4E22Zpmjxkpvxgg+2Jc=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aEBF9nl8KmBeZJcWafuYt4bmmZOsqxow9qqPwVO/2dqne1bHLMytGpzqooiLMfQjg
	 DnP5CGOqUgVYkfeGutHS/pOyfYD/xs0P23GwLT9/jIsMSwALiqWESP9NfYik+lLbh1
	 MQTwrlrKU1RD80Tz9Yl21ZU7xZszAHqVRgOtz9YhyavZepHAAMI00pKW/Ul+21Na1l
	 6l6f6TqYNYsjwuCr9G5tPpeC74b8KVkg45efoxIQjaJPSUzSinnctAFmUNKfR+pQXH
	 SEHaD2GkRgBcO7TsKsRZE1ietEiaMVouSGPOS3wO/vc9TuduIXNhNp564ZHsc4rOCW
	 UtlXBCytqHd4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 852B08109A;
	Wed,  2 Dec 2026 15:57:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5EC193D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5C8E9607D4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xObI_1vEAhiH for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 074EE606B6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=i3hwcr6Q
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 074EE606B6
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 01AFF1A18CA;
 Wed,  2 Dec 2026 15:57:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C31666075F;
 Wed,  2 Dec 2026 15:57:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C98EA11EA181C; Wed, 02 Dec 2026 16:57:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796227032; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=FNYkK7G2sY32F5b4L6dSQRqm4E22Zpmjxkpvxgg+2Jc=;
 b=i3hwcr6Q6U2dPRInhTTBmiIEXjG5zQxFMlEssEMBT5Q60hDOGBYpyBKbrTGJYA4nVgprlf
 Oh52+eTqgPG1mtS49A2Ne2KSYWOYC7qU4rE6+ht3mY7KSUjFqq/VNDbMuwfLW/VJLqHn0P
 jVNJZw6Y5NxWI7meL3nGKwnNo3p/WnINKDCbtBM9mrouNexRjdTqFSKGsVTunpS1h5/8zC
 +EGQdkLWhaiXRnMQb0FSgfbYZ67b78Ak3GV9Vn2wvp5f4UjJR2xp0Uq2t6tHaUw638AHHE
 IKndt4/1KGgFkN7An4Gf56MmKWog6P3Zajq2tAkOkRO00Cedvwh6+JU3OMIWDw==
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
Subject: [PATCH 0/5] mtd: spi-nor: add generic flash support
Date: Wed, 02 Dec 2026 16:57:04 +0100
Message-Id: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqAIBBA4avIrBtQ6Ue6SrSQHGs2Kg5EIN09a
 fkt3msgVJkEVtWg0s3COXWYQcFx+XQScugGq+1sjB5RCmPKFSWGgmHyPtLiXJg99KRUivz8u21
 /3w9lXrx4XgAAAA==
X-Change-ID: 20261104-spi-nor-sfdp-d5aafe788d6a
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Cheng Ming Lin <chengminglin@mxic.com.tw>, 
 Cheng Ming Lin <linchengming884@gmail.com>, 
 Alvin Zhou <alvinzhou@mxic.com.tw>, 
 Tudor Ambarus <Tudor.Ambarus@microchip.com>, 
 Cyrille Pitchen <Cyrille.Pitchen@microchip.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SFDP provides enough information to successfully initialize a NOR-flash
chip. Yet if the JEDEC ID of a NOR-flash isn't listed in one of the
manufacturer tables, its initialization fails, even if it contains SFDP
tables.

Add a "generic flash" to be used as a fallback when the JEDEC ID isn't
recognized. The initialization then relies only on the SFDP parsing.

Also add support for parsing the optional 4-Bytes Address Instruction
Table to be able to support generic flash bigger than 16 MiB.

Patch 1 to 3 prepare the introduction of the generic flash support.
Patch 4 adds the generic flash support
Patch 5 adds 4BAIT support

Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
---
Bastien Curutchet (5):
      mtd: spi-nor: always check SFDP table
      mtd: spi-nor: ensure nor->manufacturer exists before accessing it
      mtd: spi-nor: add spi_nor_get_sfdp_header() helper
      mtd: spi-nor: add generic SPI-NOR
      mtd: spi-nor: parse SFDP 4BAIT

 drivers/mtd/spi/sf_internal.h  |   7 ++
 drivers/mtd/spi/sfdp.c         | 176 +++++++++++++++++++++++++++++++++++++++--
 drivers/mtd/spi/sfdp.h         |   4 +
 drivers/mtd/spi/spi-nor-core.c |  35 +++++---
 include/linux/mtd/spi-nor.h    |   1 +
 5 files changed, 204 insertions(+), 19 deletions(-)
---
base-commit: ab279909bd433e32668ee80a6a41d2fadc303182
change-id: 20261104-spi-nor-sfdp-d5aafe788d6a

Best regards,
-- 
Bastien Curutchet <bastien.curutchet@bootlin.com>

