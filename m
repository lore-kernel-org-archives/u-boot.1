Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D340606A330
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 14:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EEbiT3je;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8MN7wQE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B55684054B;
	Wed,  9 Dec 2026 14:00:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g-nXC5-6ZOoC; Wed,  9 Dec 2026 14:00:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 74010405B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796824817;
	b=DANC7BywJWt7muZRpZNJlHKgjq4HI+z8wWVJjy7zKMriWHPR5o8Qwlk5SUSp7TlciBBO
	 LqumkIkXG/kLTbgQQQWOlIzHbfgzaZIxit1tPv+zmLzSDZSb9yljocNbbmdDDXl4M2M7W
	 haRbEHNGJrJy/NXnwNhRLnyCkztRPGjFAcY1k4rTNUTyowC3bFt89DcdvFMmK9PNswMPO
	 84DVFJtteIG2plhiNHhAACQKtIDMFkymShdksdE/eNvhiaZR1zi02VYfjRnUzrUUrw3AV
	 HGJWyYT0kzYVH5iyMiTzhQLpFknShZtDg9NGVfGKbI2kKaPutF0CHcETfmdK3hqve9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796824817;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jdlBpmpUQFYjbOsxojgQJOM92vVEGbgkF3+A9XmjTQY=;
	b=jrl4+Lib6qiKemrhQWmyn+O7Iho00TTlQ67cY4HW5GgiD6EsHVsBikr4hk4HP8CqOe8k
	 FSks5sKXDlk5e0lyYN3Q+96jULRCMsO11lNNu/jEyI5OmVQ4nO0ufbmvyQeWQKl1/oK0B
	 7NKYCTpNpts0/olk5oaW52+Oc9jIvN0GsM+515qyVm7QufIbouH6EYgHXZmMBWsAMvWg+
	 Ji7gNCo8wKyltCEwTs1lHy1Mm3kU8pM4tFW+dKxYIOzIz2PgO3YU1aVay/pCBe8bBg1TS
	 eMzW/M7RCt2/DDoIXiQUsmF1JdSvs+whVcP1mGzMInYekexRBhfh0TZ95jRoFngoG1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796824817;
	bh=jdlBpmpUQFYjbOsxojgQJOM92vVEGbgkF3+A9XmjTQY=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EEbiT3jenwIelIPLHhwogbWJoSQjFzkCLgf0c/XFpGf9JVDxkCEtkYJ7uJZG2REJa
	 I+fowkx4uAi6d5USFMoV4dgtWFpehxCbCRQLWKixa7pgfrwFd2O2A6zLodFLuysiTK
	 gsnkAEukpS+L83am4pwrAbTwyQxWgjiXsIxUykqXiw0/ZaBu63h5e1iZzE8U5K57hb
	 /cTbRD+OK3WrKjjOgjWrKEEqwFLgtKoQh8MW1LO6hJpHWon0hlkKmZq+lk/+Ho1QOY
	 5BHD0IOeGMscfaoTUBX5voBmXEq0mUsioIyUL3SjInd3HkIf9xrclyygdrxZ0JO0R/
	 BHESPrE0N7qfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74010405B2;
	Wed,  9 Dec 2026 14:00:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C18B11C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:57:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B1DB3606D9
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:57:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qkf2dbQFn70k for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 08:57:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C6E54605D6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1036"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com;
 envelope-from=gigadevice2025@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=a8MN7wQE
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com
 [IPv6:2607:f8b0:4864:20::1036])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6E54605D6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:57:54 +0000 (UTC)
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so357111a91.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 00:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796806674; x=1797411474;
 darn=lists.u-boot-project.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jdlBpmpUQFYjbOsxojgQJOM92vVEGbgkF3+A9XmjTQY=;
 b=a8MN7wQEGsKLivuBhPRxTEqeXnv2W2nOr0CAhd9uKdlgDmAiVNydr2WEXorbXhUODv
 urwnIlV6tgJWP8NitenLO9YV3rzQZYzMaEEYB/2hrPCzwzeOpa07z9H01dJQYuz8Q6ad
 lcB+G0an/aMdHLbyTfLxsQxnJMkpXRAN3oo8MyUT58ybIYfShxh7UIBcYkSRg6I0gp4+
 93fYL2IcupovqQgA0awBof+btKTuQlW9nbABEFyWf2cKkxRIcr9VjJ0oyVxr4eubhtIw
 8s9qKFSGhczXMj+C4vYFY8gbOjc3K6tSXLkYa+ofDS/eQOuWDBTuKJscvK8+YTTt0ktp
 iC3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806674; x=1797411474;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jdlBpmpUQFYjbOsxojgQJOM92vVEGbgkF3+A9XmjTQY=;
 b=R6oYtN84azbAmQkbIGms+VpC/12msLUw8wHhUwMZ4/UUfaB7C8l9egf692vopa0b/t
 gLxCr1OPsghFTdy3WqeJyoKIUub9yZ0/nhU6L9RvT8WOJx+vEJM4/K2EMR+hezR2pYig
 dyK/CfeOkb2g/W4MkIHIH7okJUFExfKs9nFXicJlNY667iu48FF1g1pMeke5jCWAi+OH
 EpQIbUKOsq4n9LPX/gRdTGzMCArSLj6cJP8V6CqwYTT8bDP/G96JtAvpXr+aLe2Xo4dJ
 2r7iPcUSoPJIYJaTshjQn0jj1dmQDp6c47fscVAW004FOuT1VXVLAHhGsCJ8GBkAKQVV
 pTTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHJVp/MQGRVH5pqq7XROb3eGnsL6WWB9Mj4MW1JGwCWcD9g+cGtqrSAoIETng3wgKp3PzbOfCc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGs4f3kNSNhwFxDlPDYEy3T8cvIHBX1KOJC5bNaZjRP8HOBqWaH
 Cu0X/CjjwzRqsU4f02fFTzUIjMip4GnWRndoT5zGGgLW7hPW7Xi70VDR
X-Gm-Gg: AZFdTZdCBRZPaPpvUaWuUDXQ9RsPHqxjhLZpHvTghbPP7ELtZ1aW1nC+v6Qe9Gjsn86
 XoKU13V2xHASMl2uIdCSFjYmxBiIBxD+Ozr44Sj/WNPCgwfT37Gr09gmyqFT0HgJjY/TU7xANKr
 fNrmUfJzuw6s+hW8JubwWFU0tG/xkp9lHcRentVB6FPbiUIPUcylFS4TrBTYofCKS4etFVoFcLf
 XQ0DmmucZ0rfw8cqaAXRriHvvhp8+iZxbFHM4KTzdnyQWRVu25Q1cV1OHY3AiuO1f4nJ+1zPnJx
 APwUTOLrXVDmrWtn06E+jBAheyZqdMnljZb0aH7xkPLQF+PcrWxng6kE8GQE/GwH/xr7WxTQMi1
 jfZtvwUe7CskKPb375k+Lfi8uFvlzigURzPiv5sixLIX5Z2acqYNKAznu5YnuaY4y8SoHrHYFrH
 mr//VcRiqJv6Tbt8n2p1dpKwO4c+uh4Tl90DPIccgiOXHabgyfXG/sNAOxNG5c3Nub6a+FcOT/s
 6HwiAN/zQ4e5o9OJwqShgwk4fSBI/TFspYZumZwWGuOeveyTzO2EJQ12scY3DHwOWEPAfJsP92b
 ABz20KPu24yVCYMuV3aPwP6BYGB2mzSq
X-Received: by 2002:a17:90b:4b8b:b0:3b4:184c:c216 with SMTP id
 98e67ed59e1d1-3b86f70ced6mr2190094a91.53.1796806673556; 
 Wed, 09 Dec 2026 00:57:53 -0800 (PST)
Received: from gigadevice ([218.17.198.186]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b873440280sm1165984a91.3.2026.12.09.00.57.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:57:53 -0800 (PST)
Date: Wed, 9 Dec 2026 16:57:48 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
Subject: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55 series
 flashes
Message-ID: <93d1420fad6348d2a512bf28419ac157@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Mailman-Approved-At: Wed, 09 Dec 2026 14:00:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add flash_info entries for the following GigaDevice GD25/GD55 series
SPI NOR flashes:

  - gd25b512mf  (64 MiB,  3.3V, 0xc8401a)
  - gd55b01gf   (128 MiB, 3.3V, 0xc8401b)
  - gd55b02gf   (256 MiB, 3.3V, 0xc8401c)
  - gd55f01gf   (128 MiB, 3.3V, 0xc8431b)
  - gd25lb512mf (64 MiB,  1.8V, 0xc8601a)
  - gd55lb01gf  (128 MiB, 1.8V, 0xc8601b)
  - gd55lf01gf  (128 MiB, 1.8V, 0xc8631b)

Also enable SPI_NOR_HAS_LOCK on the existing gd55lb02gf (0xc8601c)
entry for consistency with the rest of the family.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

Tested on ASPEED AST2700 EVB (U-Boot 2027.01-rc3, aspeed_spi_smc):
verified sf probe, sf update, and SPI boot across the GD25/GD55F series
(e.g. gd25b512mf, gd55b01gf, gd55b02gf, gd55f01gf, gd55lb02gf,
gd55lf01gf).

Corresponding Linux SPI NOR patch series:
https://lore.kernel.org/linux-mtd/6377b02c698e42e9b1ffcb92d4d4b367@gmail.com/

 drivers/mtd/spi/gigadevice.c | 37 +++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi/gigadevice.c b/drivers/mtd/spi/gigadevice.c
index b961d9b6c98..cfafc3ad8cb 100644
--- a/drivers/mtd/spi/gigadevice.c
+++ b/drivers/mtd/spi/gigadevice.c
@@ -42,6 +42,21 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	/* adding these 3V QSPI flash parts */
 	{INFO("gd25b256", 0xc84019, 0, 64 * 1024, 512,	SECT_4K |
 	SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)	},
+	{
+		INFO("gd25b512mf", 0xc8401a, 0, 64 * 1024, 1024,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
+	{
+		INFO("gd55b01gf", 0xc8401b, 0, 64 * 1024, 2048,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
+	{
+		INFO("gd55b02gf", 0xc8401c, 0, 64 * 1024, 4096,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
 	{INFO("gd25b512", 0xc8471A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd55b01g", 0xc8471B, 0, 64 * 1024, 2048,	SECT_4K |
@@ -56,6 +71,11 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd55f512", 0xc8431A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
+	{
+		INFO("gd55f01gf", 0xc8431b, 0, 64 * 1024, 2048,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
 	{INFO("gd25t512", 0xc8461A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd55t01g", 0xc8461B, 0, 64 * 1024, 2048,	SECT_4K |
@@ -128,10 +148,25 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		     SECT_4K | SPI_NOR_QUAD_READ |
 		     SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB)
 	},
+	{
+		INFO("gd25lb512mf", 0xc8601a, 0, 64 * 1024, 1024,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
+	{
+		INFO("gd55lb01gf", 0xc8601b, 0, 64 * 1024, 2048,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
 	{
 		INFO("gd55lb02gf", 0xc8601c, 0, 64 * 1024, 4096,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_4B_OPCODES)
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
+	{
+		INFO("gd55lf01gf", 0xc8631b, 0, 64 * 1024, 2048,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
 	},
 };
 
-- 
2.34.1

