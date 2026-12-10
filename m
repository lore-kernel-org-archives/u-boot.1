Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C28606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Nyq5wmww;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ju+eogWF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23D1260B94;
	Thu, 10 Dec 2026 23:10:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wi3kehUl0KZo; Thu, 10 Dec 2026 23:10:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6CC6460B76
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944203;
	b=ipTB3UGeM0z5bqBjrp5D5FxH84bTgvEcvHsotj3doEXfzwfNA3zzefz7woRZO7Xme6Vm
	 R0DqS7BneqqFtPKKIrJ9rHBqYiSY7qCzGKLFder3TL1P/JKwYZuS2ChwgLpfRvT1olWdm
	 B8yT4pPAQGyf30jQZIIV54GG7KYp1/UUNimJObxp0odi6Y/giY/SRtBg+b4UYT/Spt9OG
	 4knCgxmVMfc4Unavhb2nn50Yz2bPVlT/w60ZRLeBmNVHcg5rJyYKDzt3xPUMtnb90TVGr
	 TXxzcZd9FOmZOb0TjzBwBkUeQdaAo9b7Bss/3DJ24iyOGScgOrwqCirG6M2YI0lFspg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oq5sgzDQ0vH8nCvc3fL2C0bwAqXhplM5qmKLf4ajp98=;
	b=hDt7N65IRgrKtCTaavRcsMHDYs6kAGyhvGHVfl2KWL1m/au0EJuT2b/7KbHzwyyXqzN8
	 CQyeroncduoN6FM1u2FK4VZ1n5lT0bVkQlam445+IeyIkV/DwUORnzah8bTwCv4sZpXAh
	 u408BJqHs98whEOOzLC0+9A+xEX9zLAic5/tsze8OsVPVCiYTLxEKkjcz1uswZelSniLK
	 wxITGv/xF5XS0hys5/6eWNeKU93LEeWp+rGNGcki6xIwjsfQBNiW5vpQn1oz/AaVAHi2v
	 qyVvrIiM9HzZ1MmS2L5kTKjIn5SZzz9GyySEDrU3CHcwnPVPRBZ57asq6WnFAynQpsA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ju+eogWF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944203;
	bh=oq5sgzDQ0vH8nCvc3fL2C0bwAqXhplM5qmKLf4ajp98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nyq5wmww/I8C3hbKSttdCovQ9pD6goadg6NlE3rhSljHn+47MSEpiWPP1lGtaDRSp
	 4Q6n2NKaFZgGA5Srnwu9LTq14BoAvrOvx5JomFfFW04bY42Vpi+4lDKAv/Zwmbm7NX
	 ynCcFGItuc1mCLPmoWuGvCFDobriJEKRFv9G0xUAjmSEFuAmxidDek7TsfjPYUi3pt
	 5Wbkx3sZhYG8uIAyjw9rbsD9jL6+OAf5RcyW/PBXe7aia6mjbLQVuKulyXgSqVwmP/
	 S089mKt78LMksuxCMYvLD5tjKwMStyyic7/0/F7AO5XrLDHC2RRPuAR6om68NajABp
	 yXroqd7ke6guQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6CC6460B76;
	Thu, 10 Dec 2026 23:10:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 12C8A325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 04F3C60BB2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NHhTpkr_cMKj for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2312D60B9C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::234; helo=mail-oi1-x234.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ju+eogWF
Received: from mail-oi1-x234.google.com (mail-oi1-x234.google.com
 [IPv6:2607:f8b0:4864:20::234])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2312D60B9C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:43 +0000 (UTC)
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-55650fe1f0dso184524b6e.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944183; x=1797548983;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oq5sgzDQ0vH8nCvc3fL2C0bwAqXhplM5qmKLf4ajp98=;
 b=Ju+eogWFYL8sWtqKipJ8hncaMTMYA1DHIPdRJHQ6UebjpInulGXiVLlR2J1G58G17A
 lflQcODmmuohTsoy+3bDECuBe8UAQzqZmUQpdJRBYfekLBOnm/fHttVIt4f2e4JgVMaz
 ue3ptUcNVIvQFnaeDkWRqPY/tcBhLuV1JpywGo3WYKZ3gcEPJI1wYHh+ikg3wH74mPGY
 vCfqjNa5uU60zc5HI/8xvZg2VMVb0VVb+GXyi45srVxkl6m+TKKNnWXlUcbq+w7XCK2E
 PS7NqqZDa24x/0P5ICmFaiL3oZ4ExFjdb0B8wUaM17ZL8XTw4Af2JKFvhi+ReTmJGGNp
 HFbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944183; x=1797548983;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oq5sgzDQ0vH8nCvc3fL2C0bwAqXhplM5qmKLf4ajp98=;
 b=F4C4ToZg0v7YbaplZnz49wu+anPed5GGxbpjCT6BwNxg+8gvfVeTG2Psix17QzBqdJ
 rr85cFuEKhcPocDu38Z7UPpb3W84Vof50WEKDZGTZ1KzG8bXOd3k5JRlgJnzGwP905bx
 /ED+z/JFD+URVuWFCPkXY5kgQIhrmYmGrm2mXtTBOaHrE1z+mT9WZjMpPAgNzUdjMFJU
 IB2qwZrFxoIL+BWKC4L6k/yg/h/eAzKgAbc7fhq3bFHmuFeGw0V6xmeVfNvCZMODopQm
 YO1oL6ih2/AsG4nvReeTQoOyWqnbxr9KQGqr6OtWR+IpC47gEbgeOzKPzY9IelmUc+er
 KEHw==
X-Forwarded-Encrypted: i=1;
 AL+hErGDM0rUVpMEZbiJL+ThMlpLVPoQnKQ9HbfUCM0CUZ/rY9r/yYRDwRD++JZ4uQ25dqPpWvPKdQE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8K6Cl+9nubWzn9F7JQ8E4BtpezFCWVUujuM5it/nRVnaJ+qAnA
 8qPfDmq4g9zC+SIzdv9bMY/Voxx3seEWizdiY/Wo7PpLQ/gJQPwZx7ss
X-Gm-Gg: AZFdTZejmZZtTxBJ06W1XRUVocna3s9ELZ0MKKkpQq7DUQkeJ6N3khn1lGwGC9qMoMa
 IegxYRnrnTdL2HscBtnBJ4SA42e8v8gFcvxky99hnsPs6pDO1lFY5LU9kGxlcwBTpNPJP7do8M2
 YWv6VdmBW0HoKOcGTBDaT5JqxnrIG8X31ThfLvgpRFvnRcH1/FCGYwvtcOQ4/EtUs2NrSIl8Hzl
 9UzEOxOusubIeCEaBEjo235XrGk2lId5qxO6pG3PdFBQumaHhRxVMOdX7zZu31t0BCYCgZefKF9
 whF2HOaohNqkdF9UXp67Yyeu1p057oW66h7r0n8IMXS68z6RGPCP0IdJJdatuTernMOQMX3APXn
 btRR5z9iM6ENK0SJdd7/28AntcwD289/QaSlMRDKt9i3TWaez4AnxFuZmtYIFoW0SEbGGHb3c+O
 A2L3lXHe9+/KVImVoSiU3OrMc91Tn1EMNREodaeOfdjEiwyd+hi3oubJv3QR9WPqDL6CfgeB9bZ
 k7FCDJcd1pHQrvn98aDbc0T/AH/RsHe+zBSvTWiIJFz1IlnTdqiwGp31LfoFBb21WrrJFLA4m9A
 ZecbP2EoiqVChvDfVsicOII25ZgCujWfa/9a/VrI35bx+8FOX0Q74WAlxZzJaFABzQWZ7XCuibg
 XCvdy+R0S/1192FRDof0nwM+hLQjq7Puk5+8DCFu2CHkR5arw7vYIfV5kS+uNM0u9M+NmsR7byC
 JrxznLijY5vm6/8G3XU6EmPIy9NZHVj5eGg4xK4i5wSCyS5IO8sWATqLWESIlSKV64KB5N9B93I
 cg=
X-Received: by 2002:a05:6808:6ecb:b0:4d6:9293:9b54 with SMTP id
 5614622812f47-57fc639f145mr1053106b6e.60.1796944182950; 
 Thu, 10 Dec 2026 15:09:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:25 -0700
Subject: [PATCH v2 23/29] mtd: nand: sunxi: avoid redundant PIO ECC
 register accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-23-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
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

A10-class controllers report pattern and error bits in the same status
word. Use that snapshot for both and read the correction count only for
a correctable, non-pattern step. On H6-class controllers the first PIO
step overwrites the first packed length register, so only the remaining
registers need clearing beforehand.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 4ff9d2bf22e..1c2e5132281 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -894,10 +894,7 @@ static inline void sunxi_nfc_user_data_to_buf(u32 user_data, u8 *buf)
 	buf[3] = user_data >> 24;
 }
 
-/*
- * On H6/H616 the user_data length has to be set in specific registers
- * before writing.
- */
+/* The first PIO command writes the whole first length register. */
 static void sunxi_nfc_reset_user_data_len(struct sunxi_nfc *nfc)
 {
 	int loop_step = NFC_REG_USER_DATA_LEN_CAPACITY;
@@ -906,7 +903,7 @@ static void sunxi_nfc_reset_user_data_len(struct sunxi_nfc *nfc)
 	if (!nfc->caps->reg_user_data_len)
 		return;
 
-	for (int i = 0; i < nfc->caps->max_ecc_steps; i += loop_step)
+	for (int i = loop_step; i < nfc->caps->max_ecc_steps; i += loop_step)
 		writel(0, nfc->regs + NFC_REG_USER_DATA_LEN(nfc, i));
 }
 
@@ -1059,7 +1056,8 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	*cur_off = oob_off + ecc->bytes + user_data_sz;
 
 	status = readl(nfc->regs + NFC_REG_ECC_ST);
-	pattern_found = readl(nfc->regs + nfc->caps->reg_pat_found);
+	pattern_found = nfc->caps->reg_pat_found == NFC_REG_ECC_ST ?
+			status : readl(nfc->regs + nfc->caps->reg_pat_found);
 	pattern_found = field_get(NFC_ECC_PAT_FOUND_MSK(nfc), pattern_found);
 	if (!(status & NFC_ECC_ERR(nfc_step)) &&
 	    (pattern_found & NFC_ECC_PAT_FOUND(nfc_step))) {
@@ -1082,8 +1080,6 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		return pattern == 0xff;
 	}
 
-	ret = NFC_ECC_ERR_CNT(nfc_step, readl(nfc->regs + NFC_REG_ECC_ERR_CNT(nfc, nfc_step)));
-
 	memcpy_fromio(data, nfc->regs + NFC_RAM0_BASE, ecc->size);
 
 	if (status & NFC_ECC_ERR(nfc_step)) {
@@ -1107,6 +1103,8 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		if (ret >= 0)
 			raw_mode = 1;
 	} else {
+		ret = NFC_ECC_ERR_CNT(nfc_step, readl(nfc->regs +
+				      NFC_REG_ECC_ERR_CNT(nfc, nfc_step)));
 		if (oob_required) {
 			sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, protected_oob,
 							    nfc_step, bbm, page, user_data_sz);

-- 
2.53.0

