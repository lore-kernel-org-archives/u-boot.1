Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C92F606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NMGTAG3S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMFW2k3N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 353BC80D98;
	Sun,  6 Dec 2026 12:44:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JRO6S0SghIyt; Sun,  6 Dec 2026 12:44:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2EFDB81EC1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561050;
	b=q5nBU/H880AE7fg5AwoVNP2JLMmTlmk47MbHiMbvPJV2EJ83qFDJnY1COQZyIfyzkgFg
	 6r4rXPv0JXPaQZOhQc1eQp5YeGOdkfykHJz2qJf/4WT1oQKixNKddUiLh3sNLY5MAOg+k
	 f6oXmdRW5SglTI17kTVjASpSbvuKjuS7WJsm97ayO7ZpV4vOhFxmZF1/JDn90a2flOYvi
	 W+osLuwCY7+8taPRZ1GQxKNpjO+duwudZ/XuSkDTrA0R9HkqS1dn576pvTXNGC4Uf/G/7
	 qiW4Nmou/1/C/2O6I2U5HYrtWK2lH1+YlKVprhYER1VvwRq1H/3Vn9UANEmBSWpqcFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KDj2d7ElULAoms1C017tFIl9YvIOuIpEZtHFGqFWpLI=;
	b=tbn1sw/FzvD7X10oDghe/4bpC1XQvpt9c8NyBbOK4ZOi/zjh9aqIfJ6YcAzLn4d5KTbk
	 vawnL6J+dk4so9IeacXGOJC3rKdrIH2/IbKCwGoKRcPzdCbtpBdRki5bOnPd6uU0P1rIm
	 d/1aCVXszX1Hh/6v0qr6lZjGaagO1ZabAll5J8A+LfTCoz+wqiuNOMuJ9LzUzpcpsCVzy
	 /9MAOkJrwRsxsAYdyKl7r+khyBI3WinyfanY8xHicfieEl4qOmMvpDl4vvW82ZFxMrJ6o
	 iCvGa9cKwP8o6RZw9F9pYjCHIDyERBcZblxvC0QtsnlJSCiXpQjtv9WWjpP8MfhmwSQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561050;
	bh=KDj2d7ElULAoms1C017tFIl9YvIOuIpEZtHFGqFWpLI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NMGTAG3SV8QyAeC0gbAuW2z4cNuemg0CGQHyw1uHqN88XPrlCOmMQaWdZZ6grsDd/
	 cdpSRCJJqJw4tF9J7ik/whQMmMvLT4FoDGluvZhj7+dkYeiEi2iiJF4M+4fZaNdgDm
	 eV2rQE5q+ke6WenzpvuIeADycjdM07Fzpj5oQuKGOct3gsQ3xhXIXe+7h6dEqepdch
	 5hmn65UlXS4Vx3RYkHumwatdWaffrkZzkU3wkvodRbxrwuOxGw2U+Ycvn9ENOc7iAW
	 sXFy12dZl4FEl/y8MVuMZWaV0jp8VD862QYowchAgNxSer6RfqGV+XFw8r47nHQHyc
	 9DdVVv2vZ2Hjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2EFDB81EC1;
	Sun,  6 Dec 2026 12:44:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C62E36A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8E128400AF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r0TaB6X2ByjC for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D10FF4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dMFW2k3N
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D10FF4007C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:48 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-717080a2d50so2137313eaf.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561028; x=1797165828;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KDj2d7ElULAoms1C017tFIl9YvIOuIpEZtHFGqFWpLI=;
 b=dMFW2k3NT6W6KjWTHueuS/ehRVut9jqBsHJcA7t1VFPz+5VRrFqoAnqADfO12UdOs+
 w7Pey0xfvIJ1NS1spuY3zPbTE5fQkvDsTW/br3YQpN9sMN9EDTCDQ5vD6ecj2wGfqR8K
 6nR3XSyHnwqIvmuUYN5R/JpS1kvIw0Z5aZVV5Fjq18qwbjoBE8URUEaxjQ+X5D1XBeDs
 HYiC7dM2sBb+srDKI+ede6QdW7EifRpItqWkYnBtxF3W45dIC4yPk1uGyEKEBL8x8DVP
 73oAvNATmL9yfa66FGVp8h6cMFMjfJW1b3kLnu3nxP/fB6C0TolZRQ8gguQG3DBK4/hu
 psvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561028; x=1797165828;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KDj2d7ElULAoms1C017tFIl9YvIOuIpEZtHFGqFWpLI=;
 b=rIj92BZKEOCmOy7rH5JN32KU3DLE0GZMEGSeaMteLTi712hz75UYYz0lCsgZ5XL55s
 hNzlNgPIvnfmmrCNgLetcgzFXlb9pFIyWRBlWcTCW7hq/nln9f/cgfD22HZpR/CecXHa
 SMQiMkuD2v5V2K00jBcV1ZfooH1IWxjFZTnb9vj/r6Cqc3nb1ma1xOeUru5mEig4HWja
 wcAMcPMizk1rpjXdAyxJWlmfiwWbEZY4TwmBfeKQDt2ZLIeE4ss3c1JWdv6BfN4BXt9x
 kiiZc4L9FXiKDANN3TO/bOw6XEaq/B6jo0kg0rAfkFRedLJKjbOWNJfi8SBZje6kiiBN
 gfCg==
X-Forwarded-Encrypted: i=1;
 AL+hErGVrd6vomniQ8BQ8L2BZpl5jtIQ/u2oZxoW19TIv2DrXbi76yTwcQYzg0g4xP7Zzg4M1FmItCY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8Tp7T+fHWhvlS5G/D4KG5EraXgxaYXi61pY9DqEeAcADL6RTcZ
 N5asprQZtJtIacXK4vDdMmH3bx7bXCw90sCRsX4dVZL1JdDBFyMbHgbg
X-Gm-Gg: AZFdTZe6xURHCPkoWlBYFiExZ7a/yUTo/8GFjGxyM49pimYKX4h821p3XB/WWFj+yyA
 uI61+6OfGUWZNFcQUScFZfP4cigkKLPM+X63KNEJY1V5w7OGucBfKSCFPfyy9B8OYDn6VShjcT1
 uudlVfQW1p6EdNZLL18OT0FvtRyq0pHLTZJ4+W545Ck8kyGbdm37KR4I5/HCL3BSEtqI+q23N2d
 odfWOzIrBP94kb1FnWagmQWZyswd+NOQR/pP5v6jQ8oTcZaFLPIx6EpYNVHLJ/ULNhmsrdkVw0m
 RMqSEQyqXmIMi58LuC20gK0KPS2R3vhTXWy7nSqE2SzSQg79hPm8lqvfDwj61hqdS9e6W1VylDq
 6gdyCMYEbVG+xKBdzJ2rqYBX6aC65hmnzF0dkXLvMXnc3BVW2iTAb+66bmU1zjEJtUGKXkvrTe9
 Zn5lHsFj4/oECiuhqWfKfVHNKLvgJT1tFnUZXSFPa8NIrsiyqp2C3d1r3N50xB8+W61YtpQjZrh
 4lmF7wQJo0YISSHH0EOBn8WUiLQwm1T/4tZZndVMG7UqMF9CXCS5tNV93hfnRGN8fOwPXqDOJTl
 rHZ6oz3JlxFjqg59re52sjTTGOPm3omZRS9gi3rbZZnPfMfh6Ta0T7/LREGyFr6FfO5XbHYWk1B
 4YShMKXFAIOWckuJcKmQSho/o8c7yoNYmrKMbvBJywUHseCja4+bZG1qL/d1xlz9LT+/bYg8Z2Y
 zQ8vZluNd3L2/oeH3jvjprmkqN52oqj8PWKCroul5XBzS/0S5sehShHw==
X-Received: by 2002:a05:6820:8596:10b0:71b:d03a:10c5 with SMTP id
 006d021491bc7-71bf207be5bmr4692017eaf.56.1796561027714; 
 Sun, 06 Dec 2026 04:43:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:25 -0700
Subject: [PATCH 28/29] mtd: nand: sunxi: advertise subpage reads with the
 ECC callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-28-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An unaligned data read can call a NULL read_subpage callback when the
controller uses syndrome ECC or no ECC. The driver sets the capability
for every chip, but only installs its subpage reader in hardware ECC
mode.

Set NAND_SUBPAGE_READ alongside that reader. Other modes use the
full-page fallback unless the NAND core provides a subpage reader
itself.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 63e15265f13..89713864512 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1943,6 +1943,7 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 	ecc->write_oob_raw = sunxi_nfc_write_oob_raw;
 	ecc->read_subpage = sunxi_nfc_hw_ecc_read_subpage;
 	ecc->write_subpage = sunxi_nfc_hw_ecc_write_subpage;
+	nand->options |= NAND_SUBPAGE_READ;
 	layout = ecc->layout;
 	nsectors = mtd->writesize / ecc->size;
 
@@ -2213,8 +2214,6 @@ static int sunxi_nand_chip_init(struct udevice *dev, struct sunxi_nfc *nfc,
 	if (nand->options & NAND_NEED_SCRAMBLING)
 		nand->options |= NAND_NO_SUBPAGE_WRITE;
 
-	nand->options |= NAND_SUBPAGE_READ;
-
 	ret = sunxi_nand_chip_init_timings(nfc, chip);
 	if (ret) {
 		dev_err(dev, "could not configure chip timings: %d\n", ret);

-- 
2.53.0

