Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2682606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pdw7GrxU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er2ge1MK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B601C80EA9;
	Sun,  6 Dec 2026 12:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p51uVeYUrLGD; Sun,  6 Dec 2026 12:43:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D7AFB810CA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561026;
	b=lYz/g9zA+gQOEb0dM0X8RxrVvjL2PLqoasGzTCYkLIGlZckMW3lBM7+SKOWzpaCcmP/C
	 mVKPi0feLvySIstQ2vY1w/NF8SLR4jyB2W+ULtCufhvUEzkuwfKm3InSF6FTfRVBv2TiT
	 wDeYLshSKLNIDYZgIAY7W+aUdgUsUJJe0Hsvp6wgygfdEU6vNoQ8DGPIY1+gL+BswyU1h
	 98DR4k3zpQAQ/juwSH2cuXg1aHEuy9pUAGg5haX8oGV3wefEmObyUBbXcNkepKwz1AbJo
	 GfN9QCmxF/OfFrnulZxcWCdIvBJkVXh/+szDz+Gk7fti+6j2GHKoCf6kMW56eQNltPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561026;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wkb6DxECczGf7xIBnzEqC5O+m3jHhxd7Zbu4iMc13jk=;
	b=VJEk4B8T4292aHekjiGwE2egDYSq/Pb+PQwzsAKctbGURYCtTG9n0PDaGmUAfnZRULvK
	 hc3nvzK7+fD6TcOGHHMz7L8zucKhKd3begwx1HCyQfia7rhv4lnHs0DkDGeq+8OABwMIx
	 QobkkMJQBtLg03BZZBfXkEPvH0k/98FLBtMyQ7PR+Ohhh17SgzO2nZQjqXyX4HmXxHwFR
	 lMTKHYQ/uJ78c8WhFbt4YUZmV4ZylzMqysx/xUPjqldAIRpA2i4xj0tzTgbaUldo2k9X1
	 P2nNErD9eIYNgI05sfrmu7lEVDZZIllxD4l/+SDuPJZ18mhnjyYDc8x639CUG9gY+AA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561026;
	bh=wkb6DxECczGf7xIBnzEqC5O+m3jHhxd7Zbu4iMc13jk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pdw7GrxUEroGM/D4Uy6L+XqoQvCWRh2XwFGRHJ8unHFsqWF5rjA5SNxKYozrJ0OnV
	 lMdRGnjPaTSiZXn/SOIcZ6IEqnUfpKVHoTP1jd4d+zXA2wAMfqAPdTapUWUzQCt+bd
	 sDILRt8Tffy6tLWEiOqJWphjQyCNZNmssvh9cIzL8YXktASqBZvhpRBDab0FV8whN9
	 t71t1Cllm7HmMpEsFaWwMffvWcL30fE5U52OPr+P9vvafp0wC/fat8hch01lca5TV0
	 LXtjFqzdExLdwbt5IUPqKA/ndrLEFxfOZG+Vw6TP6F5JtlgbI2Ts1j82SUz8LUG2jr
	 zlNr+CRJ9nwsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7AFB810CA;
	Sun,  6 Dec 2026 12:43:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1109B36A
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EB3066061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2PIVRiYTkv8N for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D1D16061C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=er2ge1MK
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2D1D16061C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:32 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-70bf1671c21so1243872eaf.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561012; x=1797165812;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wkb6DxECczGf7xIBnzEqC5O+m3jHhxd7Zbu4iMc13jk=;
 b=er2ge1MKop9ljdg7bAv39fvrYIv6sYofevUKZ9Ggs6DcqXMywniSN77jpYwCWydRR8
 5JNozcHOXrCv0y8cChPoaJ2i9ykVuIe0fqnKNR8aB1hVYbj5mhLOoMOslFgDXe1BvRUT
 lmfgltzgnQszDT7lOyBUmMR/ZNc5kSvAKESTMk6SXoeklqP9sb8LfyGON9Zro5XTE6gC
 0LMkFafimdnnJtO5f+Gf85PL9NbCl2QtKVkpyWpq1MuA5fv+aKVXpBLhSNDI21y1vUwJ
 K12Cl2a+qZe1wcii5IzDpFk9ojs+ARdEvMK3sVzfFW+TSixtM6/vmFgK2qSIMi/T0uIC
 AKgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561012; x=1797165812;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wkb6DxECczGf7xIBnzEqC5O+m3jHhxd7Zbu4iMc13jk=;
 b=qr/lz9ssBff0NPIeUR9mi3JWtw5WjsV0rpSqnzHbooSIvHDSQN/Gn008eOW3m9wHN6
 JsfzKC2iqfJ5AwzHmCrZjE+8ct7lB/RHwyCVSr4WsUNzQ1XAm/emT9C4WCzCffdo2YH1
 l7v3u02LU8wbUCoE6Ux7BIjV8DW62oO4qIBDUVpUfUw4q8sh8IDaR9cS2+MYNhNjQqfK
 uf2EuTYVQWNDBUeN1vv+owLoSVBFKR9i8m9oFQBIqkUr0JYtf2zeaobz7uV6sfzzMr34
 ibVek77v4Y+AJweSRGTV0ZmxIp2x55/SzuNGYnLwlWQ2CMw+6kYK9o9fvf9MkmLKrJBf
 PycA==
X-Forwarded-Encrypted: i=1;
 AL+hErFaAKotXl3G40cxQDmbbTa6vZkMwm8mY8FEymcuTgL51Hzmg0N67z1M1wiVU085mGXxLs7JrD0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/kepE9FEvSR13BYeiiEMX8JAn0iObWOwF/ppDNLnEvJNlG4aY3
 E2/UkgOX7z0MUV4jKsS7w1hiJoQi2YQBX40rlzlH8vD4hHwHBlqbAoIg
X-Gm-Gg: AZFdTZdTEU0zqchz96NfOV30Ndb9Vc10o5Q4uuVVOkNibn5rWiThm/K/xWeod3+UU04
 xigeW8t/5z7NgDYDI4+zoOY/ZqZoAouEiF+bYDEAgHQkj+vIchI+aVoQ5KWFvUsbWjjOT4rylpY
 I+M6lC1pEmiMpBr07JvZBiIe+qZAUUFbf992Wdb9HWFl2aAEqgR8bGdnxe2jtn+c/RPKlkY7g+g
 sMtB5ChiuOyLZEg3tdLUQYIkE9F4xqUfjJvDL7/gldrIQmIPWKV/xRQXD7FQyWQCRYHEPqRzfbq
 WLKI30flCyyL0bVWCFjT1A9h5EoLZsiWFnneouFuYs59AN+d+C5Mx32M+RAg0s0DqYo8FTR1scx
 Xhk0h0FndT4GqAKqQP51+zIQCbs9ju2YKJ+MorEzhCDeeS4LZxvi3n35g/tBs40Og5PnSozlQBq
 s0kSYjcYYiLDefwi49lpGJBaYlIxUIG8yJ2hGv4qFZvHEzKLTIxuPTTtIwoNeGFtZe5WSZxqBJD
 IQX0BQIzWWrrYblkkE/E1RtrVSfHxsActYm+o2YSvRdhTJ1zIdO+LxODlrv8mIh5E4G5+UNEFfS
 aDEG9CcZrFkK1muJGKV2fsfYfQgNrakqgg60qdWz7nMTHuuv66aR84gmsJQEQ/81+Sno7VXMPQw
 w4TMRs0GslHsu8AINIuoAHoV4z9aY64nlrkqOl+OvJ34KP3YvxvZ77m1SRVgLBQI5ZlMmqXZqjC
 pAKEMt9knrHXTYVx54e81i3+pdiEY5F3M6/uuQzMdz75hKSEn7jFK3bg==
X-Received: by 2002:a05:6820:5709:10b0:716:d143:46ab with SMTP id
 006d021491bc7-71bf20875b6mr4196809eaf.41.1796561012084; 
 Sun, 06 Dec 2026 04:43:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:14 -0700
Subject: [PATCH 17/29] mtd: nand: sunxi: skip spare transfers on successful
 data-only reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-17-0b50b0d379ec@gmail.com>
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

A read of corrected page data can still fail if an unnecessary spare
transfer times out. Read parity and corrected metadata only when the
caller requested OOB. Keep the raw spare read on an ECC failure: those
bytes are needed to identify an erased step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index fecc427ebf2..cc167e89c63 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1058,7 +1058,8 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 			pattern = 0x0;
 
 		memset(data, pattern, ecc->size);
-		memset(oob, pattern, ecc->bytes + user_data_sz);
+		if (oob_required)
+			memset(oob, pattern, ecc->bytes + user_data_sz);
 
 		if (marker_len && oob_required) {
 			sunxi_nfc_read_column(mtd, page, oob_off);
@@ -1095,18 +1096,16 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		if (ret >= 0)
 			raw_mode = 1;
 	} else {
-		/*
-		 * The engine protects user_data_sz bytes of OOB data per chunk.
-		 * Retrieve the corrected OOB bytes.
-		 */
-		sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, protected_oob, nfc_step,
-						    bbm, page, user_data_sz);
-		sunxi_nfc_read_column(mtd, page, oob_off);
-		sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz,
-					      true, page);
-		if (nfc->io_error)
-			return nfc->io_error;
-		memcpy(oob, protected_oob, user_data_sz);
+		if (oob_required) {
+			sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, protected_oob,
+							    nfc_step, bbm, page, user_data_sz);
+			sunxi_nfc_read_column(mtd, page, oob_off);
+			sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz,
+						      true, page);
+			if (nfc->io_error)
+				return nfc->io_error;
+			memcpy(oob, protected_oob, user_data_sz);
+		}
 	}
 
 	if (ret < 0) {

-- 
2.53.0

