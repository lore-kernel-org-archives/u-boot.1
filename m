Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF7D606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0vbpQJ4f;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H68aO5q1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4918408AC;
	Wed,  2 Dec 2026 15:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CFURRDl_UcsO; Wed,  2 Dec 2026 15:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0CA86408F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796227042;
	b=K8XFw+20Rq0qyR4hUZ4w21HYHz3NjjAcp3qzjR3MjdRdipHTzPq/mEixczquOCb/wmjw
	 CWAlAu/i0sOIWDgnSW6cyMIHiEn6tAIgcIqDdV02MNA9tp9Q4iIuTIZHxb/aYDmD8YVtI
	 nxEY8Xvx/ddSDcUBOs0ddj1nKoBVHk5AVtHt3ugm3nWF+/UoB2FGqpRXfZXYnC1j13+AM
	 pT35V6P/+TzgkATcviwgBWj4hq/nDlMu3gLVqCrYju1WCx3R4kRytbo/ZgHcBkX66UAZ1
	 LTgJWMx57rrKiJiXFLBZxy4ZTfDzaBRMNSxmV3A9SoK5afZtwI9/CPsLUyF6UbEnc8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227042;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vjRxO3w+fHutIMFSFZ8iOuVYtPUe+zMXx4nJPx6o0DE=;
	b=XM1jKOp/IeIobIl7hhBGvCK/YZcsCHDpOgeNbijOoquMFLnozeufWPev41lLEtvnhQvL
	 Ds9DKCr928V2XqjVqUIWk+W9ploZUBNAIMkFav55GfkINU8tBN9mJHMEqnIkAsOSO6bkh
	 eK0oM5/4tTKr2lKICSGvsNXOjBLLS7qVe4AkuophTvKKG1wJGs35pg0r3qkDA4C9BUQ75
	 Z34qRzNxMGy9wI7BcA1Sw9AIWoxp5m8sMBwZIT7/EtZdlGxdzNmX+6JGpQHUjlXUyAcjk
	 vUupkXJVaKvec141UvyaJquNyzbS8bQjtKeR+JD536RdTV+Fa3LvtesSFagKCUxriAw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H68aO5q1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796227042;
	bh=vjRxO3w+fHutIMFSFZ8iOuVYtPUe+zMXx4nJPx6o0DE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0vbpQJ4frhbKFpTIle0HGaTg7TUxps1Q7GfIeLB4BsSONsMFeMZSWHreOmTigjYev
	 YMKzH8DZfaIJ/nYafGXeT7d5WfovD5HR1x1KYQuRIFBvinfuV8sS/heiDQqQ/M9CTs
	 8LYpAJBGs2kaeRAiA1IWY1XMAi/ycE+xiJcPnu2gSdUYLBzsG/3WUYlLDq1FH7vsqW
	 Yrkfv1VgT1Yz0OXkAk/MD9JeSG/6+LZcXcs2Z9GhjMXJz3so4G6ynmZQxAxGb+Mi9a
	 /dNVAQG/FIwVl/5a+z35OrhqedQAhTh+ftTsSXXWJCE0hKl4V4iXSUTMNundJsQJPn
	 9rAnNZgEPgEfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CA86408F4;
	Wed,  2 Dec 2026 15:57:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DB9C0765
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C2070408F4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id todK49QNRGup for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 727A4408AC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=H68aO5q1
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 727A4408AC
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 328CB1A18DE
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 072106075F;
 Wed,  2 Dec 2026 15:57:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8E15311EA1B0E; Wed, 02 Dec 2026 16:57:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796227034; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=vjRxO3w+fHutIMFSFZ8iOuVYtPUe+zMXx4nJPx6o0DE=;
 b=H68aO5q1/kP0PNzH7WSiJXWWdtwMfpvKliKsfUZ674pxQT63/vL6CElM+Ab7cOoTff+zh3
 o/QmGXfWLU45keC1A4GStOZ/9OJv3wCq298potK7jucAd8U+Roc078kFG9fmhiNMPx5eCR
 Bk1ufBnZkkuRtQ8M60jPfOKFB6yPvneG2N4aG1DrHHqJwi6K/ppcgmvTpEX6RzHT87u/h3
 uuJ44dHnh7YjOM/Gu6kvgPH6ohVK8Z3CLTOOTRiHBXy9H/oA7s9cRGHw6yv1Ynvc6ij52c
 fIkDDR2msDvv5gHkxur11mAPxNdBbblTWkGxKIIZL4Tt4XFjRmJ3eS+dwgna2A==
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
Date: Wed, 02 Dec 2026 16:57:06 +0100
Subject: [PATCH 2/5] mtd: spi-nor: ensure nor->manufacturer exists before
 accessing it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-spi-nor-sfdp-v1-2-7da74b91566d@bootlin.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
In-Reply-To: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we try to access the manufacturer fixups, we don't check beforehand
that the nor->manufacturer isn't NULL. So far it doesn't hurt because
all NORs are tied to a manufacturer but support for a generic NOR is
about to be added and this generic NOR won't populate the manufacturer
attribute.

Always check that nor->manufacturer isn't NULL before using it.

Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
---
 drivers/mtd/spi/sfdp.c         | 3 ++-
 drivers/mtd/spi/spi-nor-core.c | 6 +++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/spi/sfdp.c b/drivers/mtd/spi/sfdp.c
index db9dda12e27..e0bc6ddb444 100644
--- a/drivers/mtd/spi/sfdp.c
+++ b/drivers/mtd/spi/sfdp.c
@@ -221,7 +221,8 @@ spi_nor_post_bfpt_fixups(struct spi_nor *nor,
 {
 	int ret;
 
-	if (nor->manufacturer->fixups && nor->manufacturer->fixups->post_bfpt) {
+	if (nor->manufacturer && nor->manufacturer->fixups &&
+	    nor->manufacturer->fixups->post_bfpt) {
 		ret = nor->manufacturer->fixups->post_bfpt(nor, bfpt_header,
 							   bfpt, params);
 		if (ret)
diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index c18eecb4d22..4521b1b625b 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -1997,7 +1997,7 @@ spi_nor_set_pp_settings(struct spi_nor_pp_command *pp,
 static void spi_nor_post_sfdp_fixups(struct spi_nor *nor,
 				     struct spi_nor_flash_parameter *params)
 {
-	if (nor->manufacturer->fixups && nor->manufacturer->fixups->post_sfdp)
+	if (nor->manufacturer && nor->manufacturer->fixups && nor->manufacturer->fixups->post_sfdp)
 		nor->manufacturer->fixups->post_sfdp(nor, params);
 
 	if (nor->fixups && nor->fixups->post_sfdp)
@@ -2007,7 +2007,7 @@ static void spi_nor_post_sfdp_fixups(struct spi_nor *nor,
 static void spi_nor_late_init_fixups(struct spi_nor *nor,
 				     struct spi_nor_flash_parameter *params)
 {
-	if (nor->manufacturer->fixups && nor->manufacturer->fixups->late_init)
+	if (nor->manufacturer && nor->manufacturer->fixups && nor->manufacturer->fixups->late_init)
 		nor->manufacturer->fixups->late_init(nor, params);
 
 	if (nor->fixups && nor->fixups->late_init)
@@ -2792,7 +2792,7 @@ int spi_nor_remove(struct spi_nor *nor)
 
 static void spi_nor_set_fixups(struct spi_nor *nor)
 {
-	if (nor->manufacturer->set_fixups)
+	if (nor->manufacturer && nor->manufacturer->set_fixups)
 		nor->manufacturer->set_fixups(nor);
 }
 

-- 
2.56.1

