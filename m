Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24D0606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 00:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fMvsh7qi;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=dD0D9DgR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15A8750A74;
	Thu,  3 Dec 2026 00:28:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ovccMHS5vcZ1; Thu,  3 Dec 2026 00:28:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 08B9250A70
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796257735;
	b=HpTlopconxyNlO7UxHrlNsN238vlutIACn1MuQHrcGU4g9ueCA1dGAalwYO6qbPuYLQP
	 mF/aKFuBr06JShqdZ8fbmsVVeNEaLzAVMjwCAstg6WMjASzrsT3h/cmNpmFddH2o4CZrd
	 laa46QukHd0iaJFZcj91QbUPCckKZg8oJQH/BSbJkPCPmxmUtlr4bjX0+Guje18KROryw
	 05p2i8enItLTmFRJyHTVPCBJb3htGD2X/DiOVhuquhQGjAEL2e9APIoKAFZwN+cWy4QQU
	 pc0sFnhIO8/bvt1EsXZm80L0iQ0BgAXcJNtqsyo0AsOO2hNetKvOfpOseBmP72j4KsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796257735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=M3AaJ+UL81Z/wnfXHcfrOYvpNwKq3iWy6NA7JYHPw2Y=;
	b=Y+jYftz+QEHH+Jq2EtYcNHqIMkgo4WJaPFaNiQXr6h3Jejymc1KvAL+TIJsxoo69sDua
	 4HsRpP5dpIF/3tmJ95UxPQNSNNTf2SMT0FbZN3jT6eGLp/5c8k3njBSRUAsGzeLH4kPRY
	 1mgNhz8VHQybntNTfNwXMyP1RMtvQV0JAqT053pCgi9RSw5nW+siZtSXv/3FIPc4bNMkr
	 zyRi4vJTxhVoLxKZar0nLIYFHfkzUFxv1dWxb2j5ItVP5DH+LvMyF9DG4pj3E79OhwDCv
	 UxWMrzVYlz86ltKK49MhOuB/nI8r4eFZRFprOmTCCa4ka5uzZxCCmkl0dnmpT4az6/A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796257735;
	bh=M3AaJ+UL81Z/wnfXHcfrOYvpNwKq3iWy6NA7JYHPw2Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fMvsh7qi/VKUSXUDu4V0ed1otZwZpCG+cUJk3xOjUJGt1+uuTZT3b3qPw/dNF4LeI
	 VWkyDDvJ7Cpdhzai1M2HyMjT9cuexuuiD4yuZbRdYH9MpRchmPiURFiKtlOm0SvCNg
	 dpKskJvX94Lyzx9haGm9YHLyjPnLupKJD1v3/cKGJgoB7GTcYpBoDp9mLCiQkNo37n
	 W8sMu2VTRYU2MTGxzGcOlWJWBHNY2JwgH2UGWzxCEn2EWImwQFtNyOJ09zSXxJ2ih8
	 +lg87n9mX1ME5oQQV2tNbzxyZEcqivF0ZXlNb9ldgXURXbohSwSSlDcSkC4fvjNSjc
	 AECnkz0uiYmdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 08B9250A70;
	Thu,  3 Dec 2026 00:28:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C41F3109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B577886758
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LkOyvf08LnsE for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 00:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D6FF8672C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1130; helo=mail-yw1-x1130.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=dD0D9DgR
Received: from mail-yw1-x1130.google.com (mail-yw1-x1130.google.com
 [IPv6:2607:f8b0:4864:20::1130])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6D6FF8672C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:28:47 +0000 (UTC)
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b4d26094beso119128337b3.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 16:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796257727; x=1796862527;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M3AaJ+UL81Z/wnfXHcfrOYvpNwKq3iWy6NA7JYHPw2Y=;
 b=dD0D9DgRINDMN4421D3LdL93gd72ZncSZeyEdUOFKTbBLrmaRn1amhKPz+I6TKmpc0
 7u55XKCFeUnvMv/rSsI4ST+6IAtEa13ziwhB/f9QHIYq6YASoGIQkme9sngAhk0olMUy
 1gNgiswVWnXqfUdfSvi3E35CIw0evIMCuFRuK0kEnUXIYt43u9Haa5Gx59uUSlbkNizm
 kd0hu9GqoKulto3R4eevhwIMaWCXOcMqYWwUGkkiGIQGggCtrRmQJN+/B1Nhs4BpOEMG
 E9eC1kEGoLhbEhPa5aiCMnqZ4PuSxV5/LEPR5lhJmXL8lImd+6bh/GH1GPj+8Q2D0w+l
 u/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257727; x=1796862527;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M3AaJ+UL81Z/wnfXHcfrOYvpNwKq3iWy6NA7JYHPw2Y=;
 b=H+PWE3h2Kwj4742ZslYRc3F/WClw4qSyWTnxCKlCuUbzSqRt+7cbIEY5bUYsPtnyZX
 VQCcATB5HGX5oHbNWND7WFQs4NWj7ut8mPM2uXWZ9gkruld1bv0fXRG+S1A0oXxe1/3Z
 Oy5PWOK5KoXeSgSju7IR+qBP2I3yZnmvguXtyR5/wb4QAUvRfivt84UZa6tEK/3ryS/i
 0QquTr4tOlXcSoyjhjWTnNfpZHTePL9VoJb+pIzmz2pgl+phOaj8+dJyYdt5Emg4OF2u
 5zu43Pdd2SG2G3PxicIiaXJm2QS0QMUcQK6civqgoMy/iDYdoDFTOk68MPBaWTqDydmU
 upZA==
X-Forwarded-Encrypted: i=1;
 AL+hErG5lr0j57cXZbex7cyOe/99IWWqwwF8B39PL9qijdU9MiW5AB31gG7gRFNnyo+QQf+Py8ukcSU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/+cjPMsmp8pJ07sWEWLqCAoxo7FzIXv9AmrGBmL6BCr+zpeIZk
 OTzoe6oWTbk5tEtky3dslhmM/z1TN8b1T9dfP1tKeJEGTVrs5vge3XtM3W/PWFKD9z4=
X-Gm-Gg: AZFdTZfc1+4UZko2doA2Kvd1Snk/H63vFUPx5kzjK6rCxwKX12MwBa3LNLJ9pyzJrET
 rxIirKliyDoTYNvVBPjVpjzc9ZAqU5sTCME8PVfYXFof7KgBaSwpWzTHSeJXVvSGLMAqkV/CI98
 N5y0Xz3PVjPmZRdhceHExR6PiE8KdsPqH5b0fYWhU16hBtXIO9iy917A4RnPZMAWOvTis/lOPPS
 o1BJi2pvXzHsAM4sM8j9UFS1KuMTzjBbjZvokTMuKmuyF8tE8VahGi8cFFMtwdO+cHkt3EIZ/um
 4VRAk4pCnMbFu4RvsV5nps7C/THo5Ytn7KjUjXUbOa3qlrH487vSegaTLUW6IlROf3qYPX9l/YL
 w/V4wr5ykvjITcIT1QAdOauzgsxATWrvI4mQIVsXB9QuZU8l4cZsIHivV1Z91xXMdRgYCeEu4XU
 ntXTd+n1Vna5Rcbu3Js8qIlloCkYTEbACMfjbHDw1+ShbMAModQ86G806fQYLsEs7MswE8vWKyN
 Jt7foC8I1daw6+dJiVnQEnkzcbSeFw3EDfZmETL75MTLcNO8tKKArEGJuH1M9aqRDrMUUfIXvah
 bgwUlDoVLi3ViPXTL01zoQQsVwgo+9ImtYooyUTjT/IDTypjVpZVjP2NOMFlk9FvRTcTc/w5d9S
 w7idM0tB/
X-Received: by 2002:a05:690c:9986:b0:8b4:c71b:e4d6 with SMTP id
 00721157ae682-8b5204b4e2dmr189454197b3.35.1796257726887; 
 Wed, 02 Dec 2026 16:28:46 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:5424:4b10:52d3:9c44])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b5202bc515sm170501037b3.19.2026.12.02.16.28.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:28:46 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Wed, 02 Dec 2026 18:28:38 -0600
Subject: [PATCH v3 1/2] mtd: spi-nor: Add variant of mt25qu256a chip
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-spi_fixes-v3-1-0b87af2005b5@oss.tenstorrent.com>
References: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
In-Reply-To: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org
Cc: Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>, 
 Ssunk <ssunkkan@gmail.com>, Jeffrey Yu <jeyu@issi.com>, 
 Shiji Yang <yangshiji66@outlook.com>, 
 Boon Khai Ng <boon.khai.ng@altera.com>, 
 Flaviu Nistor <flaviu.nistor@gmail.com>, Vincent Jardin <vjardin@free.fr>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Anshul Dalal <anshuld@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current mt25qu256a entry has a JEDEC ID with an extended device ID
byte of 0x44. A variant of this chip this (model mt25qu256aba1ew9), has
an extended device ID byte of 0x40. The current JEDEC ID parsing code
incorrectly detects this as an n25q256ax1, which results in 4 byte
read/write opcodes not being used for this chip even though it supports
it.

According to Page 34 in the datasheet (linked below), the differences in
the JEDEC ID (Bit 3 in the Extended Device ID Data) correspond to
whether Pin 1 functions as a Hold or Reset pin. This shouldn't affect
any functionality in U-Boot's communication with the chip.

Document this chip and it's JEDEC ID so that U-Boot uses 4 byte opcodes
for this chip.

Link: https://www.mouser.com/catalog/specsheets/micron%20technology_mict-s-a0001400588-1.pdf
Reviewed-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
The differences in the functionality of Pin 1 (Hold/Reset) also reflect
in the model number of the flash chip, as per Page 2 of the datasheet.
The existing entry in U-Boot (0x44, Pin 1 reset), should have a model
number mt25qu256aba3xxx, whereas the chip I'm trying to document (0x40,
Pin 1 hold) should have a model number mt25qu256aba1xxx. I didn't want
to change the name of the existing entry in U-Boot, so I've left it as
is.
---
 drivers/mtd/spi/micron-st.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/spi/micron-st.c b/drivers/mtd/spi/micron-st.c
index 9982e9d660a..6288e581d9c 100644
--- a/drivers/mtd/spi/micron-st.c
+++ b/drivers/mtd/spi/micron-st.c
@@ -20,6 +20,8 @@ static const struct flash_info micron_nor_parts[] = {
 	{ INFO6("mt25ql256a",    0x20ba19, 0x104400, 64 * 1024,  512, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_4B_OPCODES | USE_FSR) },
 	{ INFO("n25q256a",    0x20ba19, 0, 64 * 1024,  512, SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | USE_FSR) },
 	{ INFO6("mt25qu256a",  0x20bb19, 0x104400, 64 * 1024,  512, SECT_4K | SPI_NOR_QUAD_READ | SPI_NOR_4B_OPCODES | USE_FSR) },
+	{ INFO6("mt25qu256aba1",  0x20bb19, 0x104000, 64 * 1024,  512,
+	  SECT_4K | SPI_NOR_QUAD_READ | SPI_NOR_4B_OPCODES | USE_FSR) },
 	{ INFO("n25q256ax1",  0x20bb19, 0, 64 * 1024,  512, SECT_4K | SPI_NOR_QUAD_READ | USE_FSR) },
 	{ INFO("mt25qu128ab", 0x20bb18, 0, 64 * 1024,  256, SECT_4K | USE_FSR | SPI_NOR_QUAD_READ) },
 	{ INFO6("mt25qu512a",  0x20bb20, 0x104400, 64 * 1024, 1024,

-- 
2.43.0

