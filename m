Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C11606A339
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fyORI81Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuAkUJ6K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BA6D80D98;
	Sun,  6 Dec 2026 12:43:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eZ7Xj1Oww_g3; Sun,  6 Dec 2026 12:43:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF7DF809A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561020;
	b=swuAyubikfUFDiI64Ev49z7hvYNsEsefkSbfeJKMc7hhdIqRXDFgkpFvp1vb528Rhbiy
	 04WMeyy3HFKbBm6orixEydxxDwS3gLXelK6C3T2Y14v50Pj7TAncDLfIqkIKByH6FLRK1
	 t4dqVNpycTH61b50S3hYUyVmCkui7GUpKd7M0B7KsF8pRHB5LPAIuasAZffYZ2i2iMlgD
	 2kXPCIxgilfp3Iav66qxPUs2Sy5GpYOzRqWZypcQmARCLRBslB29zyNqBzt3fDdRlnfzT
	 nu+y8PkT5WVyrHTNsrPfhQvwh/K5kH/E2l9jxhqsr2jHdcgyQTPycjJtN/t9HeyOpQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4owIMLDwrrfFYj4lAhZC2xeEo1f7IZ+ZB3OpawJf3PA=;
	b=rCMUN1WLSEfHjafA45IIz4i81Ahofq5nbHpuQverDbkAhig/Ll8/gJ9SKdI2uF/yxQ6p
	 UwEYgdHYt4/pEBV3anqzmcQQ635GPhWXFrHBofiJoANK0lEM4LgeDqJutaW0fyhp4hGvu
	 y78HGA5MJqNxcEFC/VCaawE/NaTbErlAJvXx+8naWJpFMJilS6b3Yjf4SrxdW2QsJ2nTq
	 enXzYjHmtkBz5gtGyYt5aejPTHHuIn6fpWsdjLJuKPEH3hDvvPTOMmnAZUI12MEsQ+iOU
	 cPhqDnpAiZ7TsWHPjnPcbOBNXpy0FYOAhabe8HcNxq2PULQN4ovyjvWU0DlB2RV6FJw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuAkUJ6K;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561020;
	bh=4owIMLDwrrfFYj4lAhZC2xeEo1f7IZ+ZB3OpawJf3PA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fyORI81QTYWnGxkv5BHZZMGfhaPoNwybDKYqDvPYWw/mrM4sV7c/7sgF6hUpEbime
	 pS8ceOq2Q/5GfclgON8ijpYpXxE173yzuLpP5ybQQrbZItxxkbsdiTzfcWe5KHtJWO
	 49bxIPBf9GvrhLDzYKIaYBZr5Ojgs6th57bO3JGuSW8N3EpLJmPoxzB1SKmNC32VcH
	 o4dL7JK/LqRcRoY6c8WLtT9Z3qC164wiSRNYdFA1GdD6CLRPzge47q800JsE1kq/bs
	 0d+lCdDY/FOdPpqKCVb3bbTXhorWi43b+WzBiP2NsarSsj654IoG+IGKEn7vsQ9aG+
	 5r6NaTO5RgfyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF7DF809A4;
	Sun,  6 Dec 2026 12:43:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3991D325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1F53F810E3
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qfLbUhzCTqRz for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0ACDE810DA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=SuAkUJ6K
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0ACDE810DA
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:27 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71ad047710aso1394384eaf.3
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561007; x=1797165807;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4owIMLDwrrfFYj4lAhZC2xeEo1f7IZ+ZB3OpawJf3PA=;
 b=SuAkUJ6KEZ0gnOIsk+pgS8au/dVE23/Tcv7gDmXyHZSZNxHOPWIsXQQ5JRSlSzbJPN
 1VmzZ4E/Yq5qRmWq7kG3TgkwZQvf+8k4IzxBTmPMUVnJY2+gdpCoyTMEHO5z5XfP+b77
 zDyVBniSjHbLUicvmfJiJIqD6qiHscZYwrGmsh3mhGSEYJE8lwTqENT1pp38VomvMvAW
 xf2e9y4lyBnEdIMcehHw8Bw2Rxc4lWpLmKJ7L6RWvBRIg57CODSqXfjc6HSWAQ3Pmq/9
 hn+Wr16m50EzA1R7Cx8mWVraafhuaSFsMN9hTd9IwkauokpQYFdqwk2wf3s7T5CvIkSP
 wHwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561007; x=1797165807;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4owIMLDwrrfFYj4lAhZC2xeEo1f7IZ+ZB3OpawJf3PA=;
 b=iNzW9OThRFd06DeO6qqmJHK/U3tIMUuwvXYtsjiIdZIdIW1RwKDvd87YJ6otyVdJst
 0JTx+Rr09+KCoGV50GTiZIArENcDajFACVBukgYJC0SrUKxIWTF2R+InroY/rppxcXcq
 EBBKaHavjug3o5nizRMqaS52WW6qYmlleYm0aV/8loNpN8riIjXuldIcMXP+Cv7CznVL
 Z0GuX2s1kikg2k9vy97xFPtWDyifeuoORaqnIPaM/3I8Rli0nJ5DTcwHg51zejpb6f8/
 ys//tT0dK2IS8IkGaDeN1ed6bD4ZLaTbneGd5lLwAdqjyWoaajHAApBtjickhD2lopsR
 g9cg==
X-Forwarded-Encrypted: i=1;
 AL+hErFSRbaysyWXmuVQCq62uIMb2WmaA4AR5nqDrBrHUoGSeakjHQXuyZQvk+ojjT8+mceOBEpO8lQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/dwyRC9rm0R0En13YKiiJNB2f2ucEUVZwpBVZU4A74vcIFsC6f
 qeqRmII/HGkHxidrh8Qat0xknIkEU2NgYRs1pGuG5Z7QUsLRwwD6S/ep
X-Gm-Gg: AZFdTZfC/W7shOOdyMhIWQzp01AGQFX8fLZPWKO2d1V+9NUcg4bT3rzvGbUEQFpCFFv
 mcS+RdQjGofuR+F4I1J9fsx2LHZToQYPs3mBe3kqw5SDoaOkgnkA9caRqs1cxV+AzBDLDWllVh0
 RSS+y/PVNaLNneo+tR37+gUtw5RJgS9vp6nCIsK0Wh4s0tmgtCawBvcw3stCoTRyR/5v+TctZWk
 xZdvqqwXjgA+JbUBye7kgQKG2KOxi6clTs0T1rPHj3nl0KpPRNEuqoeBk8Pci9XDd+lDRA8imkF
 06nmBcNAqNx4RHj/EGxeo8xI9GMh4BTrAlXdSpz6Rd3FReZz6sx0js11jtZ3zMyXwqV7bLFywBl
 F+PhZ39KmN9jT6YzcYg5ICzzvqVRhMhIu12PQkp4O1gTuczRV0FD4TdTGiK9DoE2r0h9Tfvsqrl
 vNAfH1e0jdygaoj6DGBKcgRVxP3qMVzXV3RQLkvWv3CHIR2VA4tbeElZVk29CCRtxuCqYZgrE59
 kYwfTBdyZ4GEB24WFPe1Xlifp9pTgfHYEKedSV8x/DuiuCcHt6Qat0pI4f0xqoFlMBeBfZDyNVD
 UvNNK5wenyayn1CW2prmcqYV8OX2/5A7JytPPuPi3o/tzwskeBm68OL3gtOqFQvX4vbFr2U3Q6I
 lngMTM94rGGsiPS+cAw5C3XQNlkIr2ywJBHIJ+xp+5AWTQdiNA2pGixUPAv/bbW/88/txn82q30
 8qBDrM4QSlB2HOpj8JEfX6GYXX21axy21ImpkMkp6tcxe3c3cd6crSkg==
X-Received: by 2002:a05:6820:c5d2:10b0:71b:cf2c:76a3 with SMTP id
 006d021491bc7-71bf21b393bmr4215083eaf.64.1796561006719; 
 Sun, 06 Dec 2026 04:43:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:10 -0700
Subject: [PATCH 13/29] mtd: nand: sunxi: reject ECC layouts that overlap
 the bad-block marker
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-13-0b50b0d379ec@gmail.com>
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

On small-page 8-bit NAND the core looks for the factory bad-block marker
at spare byte 5. The normal sunxi hardware ECC layout only reserves
bytes 0 and 1; on A10 byte 5 can contain parity. A good block could
appear bad after programming it.

Check the chip's actual marker position before installing that layout.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 8 +++++++-
 drivers/mtd/nand/raw/sunxi_nand.h | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 356dacfe08d..ee27bb1de99 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1903,6 +1903,12 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 	int i, j;
 	int ret;
 
+	if (nand->badblockpos >= SUNXI_NFC_BBM_SIZE) {
+		dev_err(to_sunxi_nfc(nand->controller)->dev,
+			"cannot store bad-block marker at OOB byte %u\n", nand->badblockpos);
+		return -EOPNOTSUPP;
+	}
+
 	ret = sunxi_nand_hw_common_ecc_ctrl_init(mtd, ecc);
 	if (ret)
 		return ret;
@@ -1916,7 +1922,7 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 
 	for (i = 0; i < nsectors; i++) {
 		unsigned int user_data_sz = sunxi_nfc_user_data_sz(sunxi_nand, i);
-		unsigned int bbm = i ? 0 : 2;
+		unsigned int bbm = i ? 0 : SUNXI_NFC_BBM_SIZE;
 
 		/* A zero-length entry terminates the legacy free-section array. */
 		if (user_data_sz > bbm) {
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index bbb7a114ef1..8ff111c0820 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -178,6 +178,7 @@
 
 #define NFC_MAX_CS		7
 
+#define SUNXI_NFC_BBM_SIZE	2
 /* On A10, the user data length register is 4 bytes. */
 #define USER_DATA_SZ 4
 /* H6/H616 support at most 32 protected user-data bytes per ECC step. */

-- 
2.53.0

