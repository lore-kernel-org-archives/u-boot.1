Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773C1606A337
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iecMe5Rd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIIo1cYs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E020980EA9;
	Sun,  6 Dec 2026 12:43:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Ip_et8RBYZW; Sun,  6 Dec 2026 12:43:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7762580E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796560996;
	b=pRQHQFZVeJaSdssL/c1mpUkocYZilRqQI4mjrO41khXpksuVQYKdPBx2xqx/Yekh6B5Z
	 QMo9rx9P9bOasuyqGt5xLOq+8rHmkLdrVlCkwuJ1JHd2QArrekU8df7L6aucxUqqoCBD4
	 rBh+Nfz35UOn0O0+AYH6WCzpk97C1VrLPmKf0cyAr3Elm3dsp4bCF4gSrh8d1EbOU5Y5I
	 3SkwkIjoNP45iPPR36d/VjjPtkRN3OWDMauFcpEzO0jLJLvgaoDV88evijF01YacFDzmW
	 NxYf96wqjWe40lsKHipfjLkkD9dXZfE7+oS3/ZamPMA52Pd+DqNTx04vDhVZ4vsDKyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796560996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EeNSCnZrmb+7pYDtnfQqPDNprCxh0ImuK0+ft1Qf/9Q=;
	b=DEpGCMoXHXhMVH1uMP7ci9ZCu+zWBDOVuHt1p9E/Q7U0CDNMGlaMalWergOpgmzXJk+1
	 zGJOsXf1/5VWQHWtoPAh0NvTRiSAYAw8/qNBpEXvmPCmw0rG5X7kAIcGTFSe3yYaY4zA0
	 NOV38AwNR4eFMkgiMkZvQV4xmlgjJOT9sswlejvbV7YBrh39il3bDXwUwzvjnfAKU3cYc
	 WA/Bcbfeh5K3Uti4r+/eM7oIDJVvT/O0SsovKD+i5zyRqzAVXUlS4FX5diXXaGyAkPjLn
	 hwd5B8agyPc7hI0ac5t/HpUyWCOC1lBKD4r8BkbhCzQ2tdGfqTL+xTlQKeFwWyKAuXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796560996;
	bh=EeNSCnZrmb+7pYDtnfQqPDNprCxh0ImuK0+ft1Qf/9Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iecMe5RdBZyJ7QOd0TzFKrU+eRHbNnhnSJrLWaKvJQojV3W2oF4SjvcZNc1O478sG
	 VzkBcdOEIhw0bN5EQcE0p1vDf775PCTeiHcAyViZix8vqgv+A3JFklmWVUGpjr0HUE
	 /mQ0JfwkypGgLHV4j3Q73a1Kchyjr/aub4TouwmC9dC0Wf4C2Cz+kIy927QfD3R2Dk
	 nuqLysJhz9mQh2KtQ1OwWXZAV2/3TyQN5kGcDkK+oKW9Qp76koru681fsdwrqGAFdM
	 O61i0lBwa/XqMau8nQopVGN87ruF4N02dIKJUN4/MqgPte/hk8T+0IllYZ5FCA7iWq
	 XmQx8mLXfp2Pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7762580E1C;
	Sun,  6 Dec 2026 12:43:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DF8FE2FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BAE19406F6
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w6yXQv8ZwnmB for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E45EC406D8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MIIo1cYs
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E45EC406D8
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:11 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-716c0217635so2485383eaf.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560990; x=1797165790;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EeNSCnZrmb+7pYDtnfQqPDNprCxh0ImuK0+ft1Qf/9Q=;
 b=MIIo1cYsLvOwCDEfc9XJVtUaprCV2/NKYHbOvcSjQfhgbnOc0hXsoIx8g19Byb14+8
 Yzn+znxEp8KEHNhvPEmW583fkWwCWACmw/QTVLlmf7yWfl5cBiOlno3pS0x1twWGujrN
 RkU82d5X4CIS5k8GMrsyUjBE0U6eX2tP57heAVPlmuMInWm4i2U9vO/mV/mNBNHIQSNu
 /JzlWCeVMHxmdAceal5iilFIZTsXjNJHkl9Ipv+Ll3rfOV4qa9xTlS84hMLM2zOj6a+U
 WxHBiOUMsRLykNFM2o1wMmab//0D0zvrVPY74GcQTUpZev7YepcvbeUy55YmXjswScIs
 h7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560990; x=1797165790;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EeNSCnZrmb+7pYDtnfQqPDNprCxh0ImuK0+ft1Qf/9Q=;
 b=gZdFqBb5fiaKQBnrE1Wa+c18GVSo2H9EAp+0NHnWvBrNv6XAEzNaARSVmNrV1ZXEN1
 C8NLY0zXCAhfpuD3Ny2PkEV3q3V8LVJGRzpJFXjwTeBnVFKbJ/72cLWMI5MCdzSfiptK
 AQHukdAc0o8JLfAeLDfZx7VVtczbItwrbAF+PaTL6wsKP3Oe1rYZXc5NTIDs3j8CPeeZ
 YDw+43Ezy96GwoDkg2z00D0d9h7xdrK1jq/C4cQ17M/nIiFw27NgFRyUMwSs2ZuDPA3/
 M5CN+BO0ifak4aHu7m9+hpgc2QvOUU5FT9gAt/09Y2OYdozh9WGIWTijwrc5XlOtqQkq
 r47Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGzwXSQVFsGvrGpW15FXZcxsj0HbLkWZUsbigxC8Z40SWh/l1jZrXteQQso/39D5MQVBxXvUpk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8wrO+36LioPH0arl1a8KY46seDKtRQBMRtgRIH7l16VY4rin6v
 l8DKZXvpSGj9qToMdKh3bFEIr2MTUsysidOunCW2ZwRg8B/p2cJDFnTV
X-Gm-Gg: AZFdTZd2Le+DiM/talrcakdIW3Cr9RGmNou/1TfcHBMPHwEgGInFeBWfmqAQt4XgPWw
 Ubu7KyGzedJZ/nCm7JPvJbqGSM6s01Czu1G9hiUkXEdQ5Zu0uG7bArQ3sRp+f4bU8gBUtmtd36D
 GkpbOtk0lBpr3nC1wzHHeAauKMtzt9GX4KwyfzlErpDFmlq5m07FH9/Af11WyBDcTZgHoQuj3mq
 SZ+Q7kSNv/vVp4q9GZVGGO/hq1mfDH0bTuzGVzGu+Nr7IXrrxPl8ZkxFzyAkzsHal+PiWaVUmco
 4vjVI1H4qIGCAzxSBsx4dXeDVqqMgj9JSBAY0qSxJRtaiPgEUh8QunbZSPI1A35R1lDTjj3ZyUT
 xrcFNepOzeKoELqFW38yxtd/7s26fMZ9sd8AQYEfeyF9lBhwySXmqJJCnPqogp0eVyV5Fy6TLya
 BpTkbCglZOrWT24XLQYdWI5btkiSlFkCkW3wS0HoKgaaJ7/mNxvfQ1em3XPJ04GOGvIVa21qIoL
 AjjALNZ5fxR+surYXlsMg+ydwKfaqeumEXpKnva7Kk05D+AIYtkPt6YQKrIbjMW8dN0Ctcdf7gT
 pQQ1vXWrdDWzz75kklYzq+8lRpM/JXrff3J5Q04T1gevJUPLGbCnyGU4IAozyS9yRHLxkeQXAH5
 bpeV4h3/LXynLyFNvaSYJpP87xHBeU7f7yUYhsB5XMw6CmrFkNL8ntqj73JtAMNk+ldPtQJ4GwL
 jHoXzxjQ4d1kkybimja9IWA/3yAwwgp8Aik9IDhyFeMs3GpTwaf56U3A==
X-Received: by 2002:a05:6820:c0c9:20b0:716:f261:d8c0 with SMTP id
 006d021491bc7-71bf1ab885fmr2975017eaf.2.1796560990625; 
 Sun, 06 Dec 2026 04:43:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:42:59 -0700
Subject: [PATCH 02/29] mtd: rawnand: sunxi: describe tADL and tWHR delays
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-2-0b50b0d379ec@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A NAND delay longer than the largest field value at the selected clock
makes timing setup fail even when a slower clock would work.

Describe tADL and tWHR as lookup tables. On A10 the old shift selected
fields 0 through 3 for up to 7, 15, 23 and 31 cycles; keep those
thresholds. Use the maximum delay of each of the four fields to bound
the clock before doing the lookups.

Link: https://git.kernel.org/linus/147f2a5743f8864bfc265654b1856af11c8c0031
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 1705441e570..baea6dd2c41 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1254,11 +1254,15 @@ static int sunxi_nfc_hw_syndrome_ecc_write_page(struct mtd_info *mtd,
 /* Internal NDFC clock cycles for timing field values 0 to 3. */
 struct sunxi_nfc_timings {
 	s32 tWB[SUNXI_NFC_TIMING_STEPS];
+	s32 tADL[SUNXI_NFC_TIMING_STEPS];
+	s32 tWHR[SUNXI_NFC_TIMING_STEPS];
 	s32 tRHW[SUNXI_NFC_TIMING_STEPS];
 };
 
 static const struct sunxi_nfc_timings sun4i_a10_nfc_timings = {
 	.tWB = { 6, 12, 16, 20 },
+	.tADL = { 7, 15, 23, 31 },
+	.tWHR = { 7, 15, 23, 31 },
 	.tRHW = { 4, 8, 12, 20 },
 };
 
@@ -1285,6 +1289,7 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 				       const struct nand_sdr_timings *timings)
 {
 	const struct sunxi_nfc_timings *nfc_timings = nfc->caps->timings;
+	const unsigned int last = SUNXI_NFC_TIMING_STEPS - 1;
 	u32 min_clk_period = 0;
 	s32 tWB, tADL, tWHR, tRHW, tCAD;
 
@@ -1348,7 +1353,16 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 	if (timings->tWC_min > (min_clk_period * 2))
 		min_clk_period = DIV_ROUND_UP(timings->tWC_min, 2);
 
-	/* T16 - T19 + tCAD */
+	/* T16 - T19 must fit even at the longest programmable delay. */
+	min_clk_period = max(min_clk_period, DIV_ROUND_UP(timings->tWB_max,
+							  nfc_timings->tWB[last]));
+	min_clk_period = max(min_clk_period, DIV_ROUND_UP(timings->tADL_min,
+							  nfc_timings->tADL[last]));
+	min_clk_period = max(min_clk_period, DIV_ROUND_UP(timings->tWHR_min,
+							  nfc_timings->tWHR[last]));
+	min_clk_period = max(min_clk_period, DIV_ROUND_UP(timings->tRHW_min,
+							  nfc_timings->tRHW[last]));
+
 	tWB = sunxi_nand_lookup_timing(nfc_timings->tWB, timings->tWB_max,
 				       min_clk_period);
 	if (tWB < 0) {
@@ -1356,16 +1370,18 @@ static int sunxi_nand_chip_set_timings(struct sunxi_nfc *nfc,
 		return tWB;
 	}
 
-	tADL = DIV_ROUND_UP(timings->tADL_min, min_clk_period) >> 3;
-	if (tADL > 3) {
+	tADL = sunxi_nand_lookup_timing(nfc_timings->tADL, timings->tADL_min,
+					min_clk_period);
+	if (tADL < 0) {
 		dev_err(nfc->dev, "unsupported tADL\n");
-		return -EINVAL;
+		return tADL;
 	}
 
-	tWHR = DIV_ROUND_UP(timings->tWHR_min, min_clk_period) >> 3;
-	if (tWHR > 3) {
+	tWHR = sunxi_nand_lookup_timing(nfc_timings->tWHR, timings->tWHR_min,
+					min_clk_period);
+	if (tWHR < 0) {
 		dev_err(nfc->dev, "unsupported tWHR\n");
-		return -EINVAL;
+		return tWHR;
 	}
 
 	tRHW = sunxi_nand_lookup_timing(nfc_timings->tRHW, timings->tRHW_min,

-- 
2.53.0

