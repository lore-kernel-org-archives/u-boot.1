Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA9A606A334
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=feiUjgWV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GaZrx9Rv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 571498105B;
	Sun,  6 Dec 2026 12:43:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2LExcOyNsuVp; Sun,  6 Dec 2026 12:43:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C569B810FD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561013;
	b=T+O3u7eC33jkuJylCSL67dho2Z0/s4jIg4XhFlVhLGOV1tRuIDL2ZxQ3Tnphx1ASJbET
	 yPyngYWfj7YZ+eryZ6Xwb2PIDdLcFSBy3KOL9gpvmvl8+LZTncqjRa/ugcVeMHN3gRZXv
	 56j0DAOR/rRZKy/2DwRFHOJoU8V/k4YLpbAYJ3Q3MlVNdMgjUlLlanbLkXZ3dqSuFygys
	 cod14ADBdbb/B7RnkT2tB9lX+rqcmoxxwpMrn9ZSAFX1a/qCWdi4UQRy2PWTNZRrQSrPU
	 5RRNTMKvfgnbpWIYOgMlUXL04ywtMYjZYPJQOvh8qK4fdzxR3zJLcpqwIArXVmKaicQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=V3GiYnIqHyEfWXjfNK5HCjKcQJvD/f568NYT2N1+6zk=;
	b=XOad4jsAtl95L5tBzFqd+AXJdkHMhncmScEoAwISJb4YG1O0OoNifsIV2NXZCCfvFuWa
	 5etLBqI1SXJmuCV1mXUcKP05bH0ZMwiQgYMpcVWXqX+DJydc8Qm4DdEORPTElLA7CGRX+
	 3kDM0LJlx18TEC/eMx7F8L5n58VYQwMdjUj0VgJGgvITJnHoPB1ThP0VpnCmNZlDKaV5Z
	 LM6M2CTJE+EQyV8AYEy4SSQMCGpG5Nc3tDw5Hb+hq6RtAKCaFyp+GFeC1Iee91sbwizVd
	 b+ek6s0ml9AXDbGG+iVyrri2BaHwu+COmV9vp3hTRX37qJMpjqOicCxuIczu2Ejo6qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561013;
	bh=V3GiYnIqHyEfWXjfNK5HCjKcQJvD/f568NYT2N1+6zk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=feiUjgWVvEq20g07fGXZnUsU0amkimpYhn4y9GcFqgXqTLZMne3gN2EPDN6CIhfxU
	 +KfHcHHk0XSZqL/DdI5tYERUVbRyEAA6NflrN/tKLsA3fhKdETRTZG385Esk9UH6y0
	 DtlqG5tDxY2n9bpK3A7wiJU8cvdN4JsJ0vOPTXxaPD9m8F7SHi8JAuD0ANsOIv1Qy4
	 5lvzU1Ns7XFGln0BJHFWsMc5WvjVH0XHO+Ingf5vFJUoDZVbf5D8NUce5M9v3RapVC
	 IpIYCyxkSYc3eQCgocxBVVXCWO9zuMCECmPSyrMRdWo9pagKp89Qxh2SR2JhQsFEdK
	 Wa17ome7Jezcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C569B810FD;
	Sun,  6 Dec 2026 12:43:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E930325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 347F0406E5
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E0zDqIX2m1Wv for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6422C406D7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GaZrx9Rv
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6422C406D7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:23 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-71ad099391dso1187109eaf.3
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561002; x=1797165802;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V3GiYnIqHyEfWXjfNK5HCjKcQJvD/f568NYT2N1+6zk=;
 b=GaZrx9RvGD5BM2O9SS38j16p6RFatDcz/KkRdquGE1y+924qJoBoB6RuaFwYIl3YuI
 S8LhxKQlrFvDUym9TZU5P2kmWd5DWRpEhm+485n/VoRJ3LPByE3Yp90Z+Rkj9iDQhBuU
 6J20fn7R8Rbj5j2FWxILlG/vg5s3JlnCczv14PAxDmPrjr8/ImmkE5MbeGHQwN0H6+GA
 r0P2QRJmdFMtp5jcmeH/X99Isronn8u/znfyUfShQKVISdY5IpeEUXmyM4f2qqLyCB4z
 FGv6sbWm5yNxMoTpxJbaLN8TCcwpcVsZOX9fSwF/fKFC8LuuaneyxYKt7FXtHeUh8Lfy
 CY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561002; x=1797165802;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V3GiYnIqHyEfWXjfNK5HCjKcQJvD/f568NYT2N1+6zk=;
 b=iPmYhFUge4iDyYuQCqq12+ahJOuUfFLUyAUkEezSyC7701AZlU2F1BVbNG2LVcQAiE
 ZpArobk+dGjibpPVmGm57RAxhuGMCDOZFvvOeI4h6SxjEeEsI/4EGPNEXbZSzzKsGQyc
 Sv56LzI3bswkp8bFMTT3I/BGDRqE4B49ejQbfk3am5dQRNLliGfim6UdaiioKjORNxu9
 fh9qDfzhGVwlw+aDvsjqNh5tph1SsdWa5GFZr9AU3ugFCOUvC1GXAQS845LVqA8cRtND
 3jVp2No25GBWNb3ITi5A7wwFxtFgY2WkbVBkwgArH3BDKgP2O+GHhEGodo3Qty/0Y2JK
 WhCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEbSv1g7mBJKWTXFpxpK8Zb92ptOq5K28kPNhr9+4JnOg0nUephzd9H6mp7Gu7JzTe8Gdz5YV8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+mOq2uyrFLIBPgZan4Q516DgUC9nlDjApFhII5qQVbTblP98Kq
 gfmn0hO2ZTQo9GhfYVHo0lBxdAIShvc6Ak+dpO8etpJh2+3UJeUIXYK/
X-Gm-Gg: AZFdTZf1XqEjNmCKnLO9EVSucxrti76XGHw4gYT58TXnCOXMqBkFgLHjS7SAjUwxqhG
 P4yT77otJOCLRzXefGZvgjzfo7Qb7LgCVnq5dqENUyg6Y5UuhnLGF0Mr0xchtnBd89kjYT6WOYu
 EYb3kqKtSuGA1Y6M/p37e2H1wEQ/At9okD7FZcIlVedkSlPfK7xq534i73bZg9w7bteB68MhC/L
 oJkY6MftkObk3NP7wWeZpq2XuCVGmeFMbd2DUaeCSqQhHyBQ0lyIRXckpeD+t2vqiYJeaeNTFil
 9ghm1v2PifSkPd8DZWvT3mu5awYZoiu4cg536eb5CWOEUhh9k5hayCO7oTQZABnBZv19kyyZdah
 v2B9zOFfGRqw7nfODHQqO+ge9LRpXEJ2FXHcDv70M7lRnCBrosirrfiSx30PR/bMOvbmRur9INQ
 7I0fut+6RX8NiXaH6XxO9wgl4cIrkHggSdxcIbbTMqddgFXwzCyZ1Uok+cFZzUdlsS3P51Vspxk
 rV7y0pd6OrbXToxoG4uyJayGJdtN3kkBAxaeoOfw1UPenC7NRU/dNeuNh5uox+NPSUvzQtwcy4o
 9wy/Nga/2t/gZGAYq0TgNe/FMEq1ylDwFe30gun6Nru57IoM3vOEZwDa1CLglmzWcNhjWxOXD9/
 gM/ZxPC+mZOItv5KzqfiXytX6IOHErlTCOWlaJeasfnLFZQMXPPFkMQ5UtsTMlOkzv5BFS9CQ7s
 pPvBsWZXhuavdPC5hEfVqkPHqoR28zmHjkvB0LRKJ/sHV3yIpLSFCa2Q==
X-Received: by 2002:a05:6820:60f:b0:6ed:6157:4983 with SMTP id
 006d021491bc7-71bf1ad5155mr6524664eaf.13.1796561002353; 
 Sun, 06 Dec 2026 04:43:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:07 -0700
Subject: [PATCH 10/29] mtd: nand: sunxi: write every protected user-data word
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-10-0b50b0d379ec@gmail.com>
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

H6-class NAND controllers can protect up to 32 spare bytes in a step.
Writing only the first word leaves the remaining protected bytes stale
when the controller generates parity. Fill all the words selected for
this step and keep the bad-block marker adjustment in the first step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 50 ++++++++++++++++++++++++++-------------
 drivers/mtd/nand/raw/sunxi_nand.h |  4 +++-
 2 files changed, 36 insertions(+), 18 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 86e7a334c25..b7c2dcd3e71 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1134,6 +1134,36 @@ static inline u32 sunxi_nfc_buf_to_user_data(const u8 *buf)
 	return buf[0] | (buf[1] << 8) | (buf[2] << 16) | (buf[3] << 24);
 }
 
+static void sunxi_nfc_hw_ecc_set_prot_oob_bytes(struct nand_chip *nand,
+						const u8 *oob, int step,
+						bool bbm, int page,
+						unsigned int user_data_sz)
+{
+	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
+	u8 user_data[SUNXI_NFC_MAX_USER_DATA_SZ] = {};
+	unsigned int i;
+
+	if (!user_data_sz)
+		return;
+
+	/* Randomize the Bad Block Marker. */
+	if (bbm && (nand->options & NAND_NEED_SCRAMBLING)) {
+		memcpy(user_data, oob, user_data_sz);
+		sunxi_nfc_randomize_bbm(&nand->mtd, page, user_data);
+		oob = user_data;
+	}
+
+	if (!nfc->caps->reg_user_data_len) {
+		writel(sunxi_nfc_buf_to_user_data(oob),
+		       nfc->regs + NFC_REG_USER_DATA(nfc, step));
+		return;
+	}
+
+	for (i = 0; i < user_data_sz / USER_DATA_SZ; i++, oob += USER_DATA_SZ)
+		writel(sunxi_nfc_buf_to_user_data(oob),
+		       nfc->regs + NFC_REG_USER_DATA(nfc, i));
+}
+
 static int sunxi_nfc_hw_ecc_write_chunk(struct mtd_info *mtd,
 					const u8 *data, int data_off,
 					const u8 *oob, int oob_off,
@@ -1155,23 +1185,9 @@ static int sunxi_nfc_hw_ecc_write_chunk(struct mtd_info *mtd,
 
 	sunxi_nfc_randomizer_write_buf(mtd, data, ecc->size, false, page);
 
-	/* Fill OOB data in */
-	if ((nand->options & NAND_NEED_SCRAMBLING) && bbm) {
-		u8 *user_data;
-
-		user_data = kzalloc(user_data_sz, GFP_KERNEL);
-		if (!user_data)
-			return -ENOMEM;
-
-		memcpy(user_data, oob, user_data_sz);
-		sunxi_nfc_randomize_bbm(mtd, page, user_data);
-		writel(sunxi_nfc_buf_to_user_data(user_data),
-		       nfc->regs + NFC_REG_USER_DATA(nfc, nfc_step));
-		kfree(user_data);
-	} else {
-		writel(sunxi_nfc_buf_to_user_data(oob),
-		       nfc->regs + NFC_REG_USER_DATA(nfc, nfc_step));
-	}
+	/* Fill the protected OOB data registers. */
+	sunxi_nfc_hw_ecc_set_prot_oob_bytes(nand, oob, nfc_step, bbm, page,
+					    user_data_sz);
 
 	if (data_off + ecc->size != oob_off)
 		nand->cmdfunc(mtd, NAND_CMD_RNDIN, oob_off, -1);
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index ad696e8cf1c..bbb7a114ef1 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -178,8 +178,10 @@
 
 #define NFC_MAX_CS		7
 
-/* On A10, the user data length register is 4 bytes */
+/* On A10, the user data length register is 4 bytes. */
 #define USER_DATA_SZ 4
+/* H6/H616 support at most 32 protected user-data bytes per ECC step. */
+#define SUNXI_NFC_MAX_USER_DATA_SZ 32
 
 /*
  * NAND Controller capabilities structure: stores NAND controller capabilities

-- 
2.53.0

