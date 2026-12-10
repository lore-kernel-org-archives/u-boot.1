Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CC5606A331
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D/5oG1cL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbWNfJVM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D461C60B9D;
	Thu, 10 Dec 2026 23:09:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NVm20YGm6cuH; Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 178DC60B9C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944177;
	b=DeRKtB/L0DvWvcgkktYzav64R1BSrXhTsJkg9AsDadyVMYOM1j2kZaBGVkHHjlN0ulCp
	 fx3H9vnSn6SiUEh/BzKM8dBkeytYo1iAGdIciQp93VBCkM7fqtg+lC5XBlSY1KeD8NVxM
	 VdT+R8v0Jxyg3s0Mq0RBSDQbFMDtbMHhmPqPwzkkmxFJ6+zH3MbTZoEz1xHv7ad/wOrI0
	 QvhDhCzN1SZNbI8tsGeujjGaJpXwO+RUiAjQ2pOrCgpLfiGDSJshLh6qi4f4yq9Hf3ldG
	 yBDrqmk7R0346ggmx5BLmnIaRtRPD8X56mS6ii/5UQBp173f49omDMntZeCGeEII2uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944177;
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
	b=nGcP/lHR+Gz22Il1v02Q8SpWsLBn2tdAkhVdzKT6SJEzD/K6IfzIyUXb07uBJSYNIRnA
	 vbZrNUu+Vh9CkCsEC2SE7vlzsfpoxe6C4h4wT610+zQ7R6DOdoXb7l/mr3nwDpgtQZ7UV
	 mDsXsZ7tceylJoKp8xsRig3ScfIcSoA26R7vJrsY8jxV5ltidjCPxpm0/OYOC/XEyHNnA
	 fVCoeafyZDaXH3/exf4PKOop3UVQgh/Ng5Xboln/y8El/GzSM3JGRFFsPAk7Vnpvf8bUm
	 AfuVkibYh1sQO9JrXVo0J3hBobkABsudO0pYcc2JmMMZmGsmtgHCNVwAcgYop6XZvCQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbWNfJVM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944177;
	bh=7CZPcRQTDWywGbyyfjpkj2kvg8wyImMeRwHnN0qPB0k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D/5oG1cLtBMtgXPemDYznWvPlL0qGpMd/q/i2Qu/ZxZ5enFKEfbx4wQwnV6X8oJ21
	 ji09pwNhwP2b0XEbpVkdBJEOtsK2K10gtnujiYXtCF7G+/xzv/y/LndP6LfNqoJYvY
	 kQR6VBEYnxWCx98/+xfs/bb0bitEJNfaPzBa4M7GZc3bw2OdcSKSJRodRK0avZsl4g
	 WJVnh+D6QRwgqPZt7rlStah20n/CnFNk0ePqCTD6ByMzfSA5Jt9/Tp0K84P5C/T7ne
	 LF05Pj4CTXRPmMqbPLc38RmsBIA93+YYSnnkvUeBRfJIvZw2wnuUFCTPYYBXHAIMBu
	 yph2fSUL1zbMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 178DC60B9C;
	Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E0330325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C4C2560B7B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RF19KefwIM_Z for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 165F960B71
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::232; helo=mail-oi1-x232.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PbWNfJVM
Received: from mail-oi1-x232.google.com (mail-oi1-x232.google.com
 [IPv6:2607:f8b0:4864:20::232])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 165F960B71
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:24 +0000 (UTC)
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-57728d87699so134850b6e.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944164; x=1797548964;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7CZPcRQTDWywGbyyfjpkj2kvg8wyImMeRwHnN0qPB0k=;
 b=PbWNfJVMls6nMdbLZuXO9X41azaL8r7BXMIMnMYra5bg/AFYaWtN8no9DciM8CHQrE
 sx1vIfaMEoPEZS1UaSRXYRhqogni38yIN4gyfHi8wG/RG85GdioR7sJJp69GT8yCCidF
 CKxBKVtVQpBMO7SWYSJ0tRRiI8v6Tx4iy/2jTlZWGBAQT7C8feVykQCeoTSF4AD347r8
 l76OZPkP2zKKC8ojBqWnnBPQv52YOGyScZYFFNtXEuZS0pzooIXPI5MmkDlMgGo+5InC
 Q4kJITOsnNGysWkoFxefUDja1KEwXNvYXvw2wHS8rJVxvyMF1rONEt1AHUDgHuaaqsds
 8E8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944164; x=1797548964;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7CZPcRQTDWywGbyyfjpkj2kvg8wyImMeRwHnN0qPB0k=;
 b=uoxW0AXYxzHvpJZQAtO8aHrW50wrV0EHoiHRftcwN7iFHs3c/RYeYtA4TyLG13D2iH
 9S1Oao2msx2dJYtOSPRReTIjFAbe2NuNPppOfJU7BAKXo5a+IoTAO/khwsZ2wEya/ak3
 wiUPlIbWzYwpJP59JOwsChkt25gN0xvVbRdeQ2U7LVxQ3GarlSua/648HBmFZkRAonhO
 hd0OKpbHVOSc82UeTWqz6RyM1Ch3ZsTY4ZlsPlBNXwo0C04aEDVyVtMG5ldfqFOVIjny
 nc4vYvFrbTK7AMWoa+BO/bX2CxaXW64edYmska5TDoa4uDteMAKw1h+TfUqSSr6uokFA
 ev/w==
X-Forwarded-Encrypted: i=1;
 AL+hErE7/6OH2W+4BdxRekG3raDWG15Dou67vLbv63kn9mNuLVXYBm4j/QhVBf5avsZW8nVxU5ZxHj0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/wKR9/W/FC25fIvZqMZE3fYpNiZAgm2JAAlFf09uuxG5tqpiBo
 ONIkpN3Be6M6awI7qjqBEayVTecBvVxIwuZIYw8Qd3Kw4Ubq8Dv/raNgHWTy8UOyqMg=
X-Gm-Gg: AZFdTZeCoJ6MuVJ5sB5a90d3jSEKsY53rC4/nHeHGYWs652h30j0+SdV0seJsig+K97
 ML6X8qTSdAWFOad5/QAA4F+nHoiw8BhVNxFSa4kqH7lHG0FdjDIsuLDGPXfC15zktQ6EIE3DKmc
 kBp8EnEKCG2bAq5F+DAr0RxW3RJZ2ZxBzYgVn4C+RZt2qKPUEByJQvhalsLNRYwKl4Xh1ro57Ya
 tjc3ErNPnPy7FTZMArqozF8fWlBM6sXDxZNrfazKjHiBlGw8ULYF4qk8pyVYDf3GHe1gcASnOjE
 hYoBjX1nghnrAD7/Bj13IVtPG9RPHah2lv3xh/3RUNKAVEADgcmVGKzC9mMNKOw2oiMBqdatc0j
 6osrsWbPHebTUTwMDDYKvO50+LN5hlky36MoE8kUlcCSciab7iOsTTIcC/dOaqf03CbF85ul0cC
 GkrxOoaymdN+YTbVajhB8jHOe8NT7FMmSrHbaH5Hu+zIt7fN2g+vOqD85i+r/YouUW7WtJvHSLs
 EnuYL9wiO/gxvCkPEcIbvsBAn/Fd+CQejDVkRjCUctYl9ZPPouAugiTS/YATYfWJdzkF/JmwM2S
 I+UJpnHLd2qAW5AroU5X6mDurujuIN0lZunjPdJuogdhZSUWyaTy6yBW8Tau/GEKF9zbrq0bGsR
 SqAx++gdNvOSz2/lTht2aMyEk5JqUaKBKbxXLhzJ2BxvxJFB5l2ZUK/5DFvWy3J2ICPkaI6icjW
 9lngnYkE4qYbAA8hQtnw2fDDGCfmAmD7z5tjwsbu3Va0G8YQf2MqkwjTSHAshYGewHcyYMw3W6C
 1k=
X-Received: by 2002:a05:6808:5092:b0:4cb:b6dd:2fe2 with SMTP id
 5614622812f47-57fc5e85eafmr1061608b6e.4.1796944163852; 
 Thu, 10 Dec 2026 15:09:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:11 -0700
Subject: [PATCH v2 09/29] mtd: nand: sunxi: program the user-data length
 for one PIO step
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-9-d1da81f81c67@gmail.com>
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

