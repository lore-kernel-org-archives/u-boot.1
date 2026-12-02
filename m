Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58092606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r6LeFf5G;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Td3Zzsjn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04AF2607F8;
	Wed,  2 Dec 2026 15:57:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fUzoivmNzs58; Wed,  2 Dec 2026 15:57:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4FFAE607D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796227040;
	b=L1QLoDytp30OzoRsk8iWc8j7ymF/lvS/Xk5AFZd6DplLFo4o9Sa/QMVNjlIkBsErvSEs
	 xZ7msUwt+M9Lep15GTr4+15pePPoXGYnqfRYfqSIrBvY6JwOV6hJQBI3SkCkmPCsCNgV+
	 86GC5bC4btNyxzfVbcYOto2lqfICIEtw4biQiyhRFw16FlLWpJn/1ZLmhNOlcJf4IrVUl
	 g300bVHkHxF5PykbFJqUjLuLEWEY2BBCnztiG6OjfA0nsbgFa/hnk/ExBilIvGjSqG+Km
	 rkK2jTL08R2wYWz4TlNQzE4/qd0/OLrJ3qPY1u7HuGsjRLccZkqV2BOcIZ10wQw0drg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=C6QsVaZJqff1KSDMZJm/IkdIveEQWWovBXansjDLepQ=;
	b=arTpmc3bgWTBZemiqNp3/+tasZhFOAFi9JY58KkUGR/Mjz8E3QUzxHLVFjWk1pcvmjPg
	 UVmtbXKBJ66f1XrX4tiEVhuk3tx+yQEBohMF8POCarQLhRUOKMKYTMLg0ScAtqbMNvrWj
	 pVEkj+/afyvjx4nEO7qR0XT5GJLjQHht4j/nVnaD8RSTPfZehUH+Ct+HdjBX6F4n+Q8E+
	 qepU9fCAeW+bgzxiWKv/MDF79eTqK+VM0M4jrm5P7AAvsS6vaKaZp8km6eG5LQEUUOh5i
	 KmGYjHXiN2AZ/ZAqBuDFFVvqB+fUuOsM9dC9p4FClBwZuQHoIBwvF5DmGRV93lIRmyg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Td3Zzsjn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796227040;
	bh=C6QsVaZJqff1KSDMZJm/IkdIveEQWWovBXansjDLepQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r6LeFf5Gey1kBO2pplurC5a1LfADokVxgdGIvI398VHYn3LT/zpj9o/Ge0OB9sMRy
	 Tk83afkLfzZ+Em8n/noLMxxeQp+Jc+LGqcQQEnGE2HqvBivoFGtSSUjfswowrZj02o
	 FqfgUpvxtxJ/7UF8h2OUAYcXyjK4bzmKBgxp9NTn1/E2OaV2w9HmJC1CnWOiJlplmw
	 2v1aXHMYAPZxvdkFRibH/ENbnXUf0iu2b4o+4FJcR7ka/5D1fZNL18Qg1sCJ7ocR94
	 KChrX8WLIgKx28Ek42WZqEa9s25X1krX4yVyj4A3XbU3Uc0ukCM/MjyAeyTa6ugtI6
	 BymeQb+hZEzzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4FFAE607D4;
	Wed,  2 Dec 2026 15:57:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7904E3D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6001E606B6
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TrOcEFm9dZYd for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B29AD6069C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=Td3Zzsjn
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B29AD6069C
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3B52D4E4184A;
 Wed,  2 Dec 2026 15:57:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0B1A66075F;
 Wed,  2 Dec 2026 15:57:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4887311EA1ADA; Wed, 02 Dec 2026 16:57:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796227033; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=C6QsVaZJqff1KSDMZJm/IkdIveEQWWovBXansjDLepQ=;
 b=Td3ZzsjnSAVdpndh8ZnaaTovrmDeK4XqZrpR6hAkUCIWSE1JlUslbrZLj45XMYJ0IZdw49
 36OXGRhkqa86dd6X2n06f3desDTaT0RCulFP5A1hp5X7iCB4TSG5w8IhDhwypxbyU9WY0a
 POKoWTaXjnJxMGzurwIluJ0ZlThPn+m85CXOKrXYh7TydVHBTlLR8GoALPdQnkojXb9l08
 QgxV6+OMcG1/O1drMhGi94Lf9cv1Or69nMyFUjoZT+CWMyQ55StUtsQG8xv2Nj8Zw7QKqk
 V3PFXGFlYKaZXFAXBd/RPPU2xqvkfyXOGL4TIBv47l3ZbDnW3RpFfWfpG+x8Yw==
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
Date: Wed, 02 Dec 2026 16:57:05 +0100
Subject: [PATCH 1/5] mtd: spi-nor: always check SFDP table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-spi-nor-sfdp-v1-1-7da74b91566d@bootlin.com>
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

We check that the NOR supports either DUAL, QUAD or OCTAL reads before
trying to parse the SFDP table while SFDP can also be accessed with the
nominal 1-1-1 SPI mode. In any case, if the SFDP parsing fails, we
simply ignore it and the initialization keeps going.

Remove this useless condition and always check the SFDP header.
Only keep the explicit disabling with the SPI_NOR_SKIP_SFDP flag.

Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
---
 drivers/mtd/spi/spi-nor-core.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index 308629cd32e..c18eecb4d22 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -2121,9 +2121,7 @@ static int spi_nor_init_params(struct spi_nor *nor,
 	/* Override the parameters with data read from SFDP tables. */
 	nor->addr_width = 0;
 	nor->mtd.erasesize = 0;
-	if ((info->flags & (SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-	     SPI_NOR_OCTAL_DTR_READ)) &&
-	    !(info->flags & SPI_NOR_SKIP_SFDP)) {
+	if  (!(info->flags & SPI_NOR_SKIP_SFDP)) {
 		struct spi_nor_flash_parameter sfdp_params;
 
 		memcpy(&sfdp_params, params, sizeof(sfdp_params));

-- 
2.56.1

