Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85F9606A326
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sMRSI3g0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FnftaOri
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6AE340732;
	Sun,  6 Dec 2026 12:43:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ilv3jCxoXkaE; Sun,  6 Dec 2026 12:43:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 144084070E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561011;
	b=Mi4kP/3bmOKxVoGoL3C35h3AOTnqhqZs0pj6HWrFESiCEJYVDqhnQD0LAYnMeRX4Jlwi
	 DMEfazd/QVoyxwhmAmDL+8F2oCZkMS9exNqk50/Q913bfEhULYiXj8hyqk+0WNWeKrmxz
	 0It2bHP4SO9t/xZ1XpKsPm/8bpSvkJl31VrQWK5Q+LognM+HDX8OVNDsHZQxCu+BLAM1C
	 xlaOCSGXjvi+wsLovXol/byxrq4F6BZm9APynQLgAl1ODIUqvAFtz94+MLXwJqbWrrDiR
	 ilxCyWZb7UU579RyaC1B/Er1VbSE0M1n7PZw/8x2dIYEIW9G74QChe6kI6cGxA2TvrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7CZPcRQTDWywGbyyfjpkj2kvg8wyImMeRwHnN0qPB0k=;
	b=gsdI9jaI4v3TxIjCwsJmpPgJgb9ShL1y/D2331F8WS/F7uOXCq3m4SPT+K8ztVPAPcFV
	 7JW46LwUtIxAgJiKUbW/2C03p3Kc1j8wi0/rZNIwo22BgOBDNyjR168wb4YQ++K6AVFxU
	 5M4j7+AOZznrmesP+mQOJb0zN70zd5ksUzE1Wk36rhkoo+zembVVEZB+R6lzn54JVqvy5
	 LoegOcCIdKW4E5+q7iIdvtr09LUti4qN0SWkhiBthLsbYVlvZLl0yVOrjYT3YX5YOdW9s
	 HX0luldX+aU5+rdcVE/nhTLVWJnHi6ri66CXT93FtGXRIArkYStfL+vokejfuPnfx+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561011;
	bh=7CZPcRQTDWywGbyyfjpkj2kvg8wyImMeRwHnN0qPB0k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sMRSI3g0D5TwyrzPW+fdteYvzACmzoeyO68zrEHfJutbph5BEEhTiP86XjFCZOuQW
	 8f8j4CiAhSdFL5fH5nuMvyX8SWw6gO7iD2LAa5SQo7qlvZC+JCTGgsoL3rFAh4pjS4
	 NcAzFNoX53z8js553EkGOUqoE1DIPGdXc3ho4pWMseDllfP10cD8Bpctnl2yd/CMa/
	 p1jRE6fECpQfGUzvg1a7MomlznHWRWkSy7CK6qf5qAB7L3F4upnoSykkYgfwULmU8R
	 QMuO4jko/9OrUSuA+af+iq4DNym2StTrEGRjcGocKJTbVSexCWzw8oXabjdV5p5Zi1
	 Rbie3Ar6gtsdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 144084070E;
	Sun,  6 Dec 2026 12:43:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E84AE2FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CE31F6061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BOdYoaaucdVF for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1FC9E6061C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FnftaOri
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1FC9E6061C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:21 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-70b875f6f1fso2052078eaf.2
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561001; x=1797165801;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7CZPcRQTDWywGbyyfjpkj2kvg8wyImMeRwHnN0qPB0k=;
 b=FnftaOriCIfSYLVxXCoOCAFWhgI9hJGg0OQbQtWtAZS75fRiCbfzB5ciaujyO3TDRE
 thrU3sVxLzABorQ+/IPFWqG8VjqsAKQ786bqqZir1M6HB6SiBIaHPHv8kBy6jPUDML/v
 bRnmHnnrDf7Ggncx6MLuxbxoawgSzZgZZm4QhLzN3qh2QwOR0aM8/cUo9lDv7e9Vdt9A
 IEpFlgJkA7u8THFQ4tO3Kj34ZSNuSD3h7qxsC+zCuWCDL3oM5SScziL80sTFRos2SVCa
 HeBTwG5KMtFYshJEG5K+EpBvgWAAjGP3kA7qzoXbtx9RCXB3F6i7anmohBtVFXiJeWfb
 U0cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561001; x=1797165801;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7CZPcRQTDWywGbyyfjpkj2kvg8wyImMeRwHnN0qPB0k=;
 b=IphAPRltLeq+iVPM4GV6ORzlaUyeoULNHnX4E5LNCInfxANTzSZp7dHTA45rI73yhM
 asbj/m+u3u04yieGQHkFL0JZGL5gPpORs1cD8bKMxj7XAdrPkA7Jj4vmqFEKpPGIkFTX
 3mwXx0RPpePHYYv/z5iAHgESmTQdBTRhkS8hBIV1/iBHNQLi7DJMS6Iawz9xVCbZatTT
 7c8zXOz49v5SRAgQKTXHS0/X/NNbg6wNT7pYqP+INlJcFEIypodHkxookY3knjrI3uKD
 h+ntSLJ7rZqtvX6Dz1T/AXKYL6KXezEmsnT2ReIOdPW04WG1VX14BYZ5VEAOtyWnHMoW
 wnKA==
X-Forwarded-Encrypted: i=1;
 AL+hErHu2GTuiiEbF5NafrdRYC9ElpoMzC9ceHnuhovYALoxOu3q+QZORYfXygvbaWwi85fQKpYvuDE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8tNWDjBtjdFM8NtkA+NohVsrQ0ZaZac2UGh7XmRfXQy4xGEuPk
 QPxfmWvcVb9RsjwJjkW9aLMa6/vHJzjaFbHtqGVddR3oVhFd3r7XJUeq
X-Gm-Gg: AZFdTZfzrG5jTQs7/1/jihPzE5ZIyt/NDRpnvoYXv60ejAm0FxkfpI0sr8Vj00rwCdq
 OVWsXZCCUU9RdQFI9zl6mD6fp6QKZsV1lGYVQeMFEIAB2d7NG0FzIrO8TV2yvN8V73NyLCxOFUj
 Kqb5JtltcLqxRf1RCSWs+tm3YJELi7dCmr7QEh8Njy98MysJuIcWVucr2yVp0upBxyhdK+vrODw
 jDMRJqI9WblDV/YEXQU/9Ffy5/mUZ9RPCmVQZ618wTSYzrd+rKuK8FXRNi899DyrneIwL2FrkVV
 ULFv5+cNiwG24reJlv0U7LoZTKRhWqJ0bh0j1RKSKVhWfgHb6ALUfyBWwwDC69wtB5Y29iaEUaR
 sIgLMeUcodLkVvJYhQDDwvCmp2ex2rjenoBc25QouNcFRl7mGkRIjfuBNzu2gHDL+YdTCz84bjN
 lZHc5IZxg3DKSEWJrreoI5VyD8u+XzV2gmyqB1scVHrxSz/odkElN8FMo3PZOCMPK5QTbENSj/x
 RvSW4r4IEbGf2H7IBw/+w3NsC2jBKEed9XXK5GUpR9skzz2aS65nSGjTCt6/x1ZP2vD1q3B4FZA
 zf0Y00VcNXBDmvan+bz+PK7R4n7i1a2X+WBJeww5w+1jdkrdgBRhjWi2BrXeTpxJDBj2A0pP3B8
 y386yoWy4P4FLg/tTyY8bPz1HZHNLoIyCKPPnrHWX0mMaAfBdbRa2kyM9vQUMQrvLE/KtOLEEnY
 tO8jP40UVzSshgO+eaXHRLiwTE+0GkNqscJQB8e/fSeheK+KnwFjXsag==
X-Received: by 2002:a05:6820:61a:b0:71a:f6d5:73ba with SMTP id
 006d021491bc7-71bf2087da5mr6124564eaf.63.1796561000861; 
 Sun, 06 Dec 2026 04:43:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:06 -0700
Subject: [PATCH 09/29] mtd: nand: sunxi: program the user-data length for
 one PIO step
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-9-0b50b0d379ec@gmail.com>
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

PIO sends a single ECC step per command. The controller always uses
length slot zero, even when the length comes from a later logical step.
Write the slot directly using the encoding for this controller.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 44 +++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 25 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index f5795ddca5d..86e7a334c25 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -904,35 +904,29 @@ static void sunxi_nfc_reset_user_data_len(struct sunxi_nfc *nfc)
 		writel(0, nfc->regs + NFC_REG_USER_DATA_LEN(nfc, i));
 }
 
-static void sunxi_nfc_set_user_data_len(struct sunxi_nfc *nfc,
-					int len, int step)
+static int sunxi_nfc_user_data_len_code(struct sunxi_nfc *nfc, int len)
 {
-	bool found = false;
-	u32 val;
 	int i;
 
-	/* not all SoCs have this register */
-	if (!nfc->caps->reg_user_data_len)
-		return;
-
-	for (i = 0; i < nfc->caps->nuser_data_tab; i++) {
-		if (len == nfc->caps->user_data_len_tab[i]) {
-			found = true;
-			break;
-		}
-	}
+	for (i = 0; i < nfc->caps->nuser_data_tab; i++)
+		if (len == nfc->caps->user_data_len_tab[i])
+			return i;
 
-	if (!found) {
-		dev_warn(nfc->dev,
-			 "Unsupported length for user data reg: %d\n", len);
-		return;
-	}
+	dev_warn(nfc->dev, "Unsupported length for user data reg: %d\n", len);
+	return -EINVAL;
+}
 
-	val = readl(nfc->regs + NFC_REG_USER_DATA_LEN(nfc, step));
+static void sunxi_nfc_set_user_data_len_pio(struct sunxi_nfc *nfc, int len)
+{
+	int code;
 
-	val &= ~NFC_USER_DATA_LEN_MSK(step);
-	val |= field_prep(NFC_USER_DATA_LEN_MSK(step), i);
-	writel(val, nfc->regs + NFC_REG_USER_DATA_LEN(nfc, step));
+	if (!nfc->caps->reg_user_data_len)
+		return;
+	code = sunxi_nfc_user_data_len_code(nfc, len);
+	if (code < 0)
+		return;
+	writel(field_prep(NFC_USER_DATA_LEN_MSK(0), code),
+	       nfc->regs + NFC_REG_USER_DATA_LEN(nfc, 0));
 }
 
 static u8 sunxi_nfc_user_data_sz(const struct sunxi_nand_chip *sunxi_nand, int step)
@@ -1018,7 +1012,7 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	if (ret)
 		return ret;
 
-	sunxi_nfc_set_user_data_len(nfc, user_data_sz, nfc_step);
+	sunxi_nfc_set_user_data_len_pio(nfc, user_data_sz);
 
 	sunxi_nfc_randomizer_enable(mtd);
 	writel(NFC_DATA_TRANS | NFC_DATA_SWAP_METHOD | NFC_ECC_OP,
@@ -1186,7 +1180,7 @@ static int sunxi_nfc_hw_ecc_write_chunk(struct mtd_info *mtd,
 	if (ret)
 		return ret;
 
-	sunxi_nfc_set_user_data_len(nfc, user_data_sz, nfc_step);
+	sunxi_nfc_set_user_data_len_pio(nfc, user_data_sz);
 
 	sunxi_nfc_randomizer_enable(mtd);
 	writel(NFC_DATA_TRANS | NFC_DATA_SWAP_METHOD |

-- 
2.53.0

