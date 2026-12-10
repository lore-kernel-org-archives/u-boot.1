Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E604606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=t0aFJPa/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClvQ3+3x
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4150A60B64;
	Thu, 10 Dec 2026 23:09:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SK67VoBKI0DY; Thu, 10 Dec 2026 23:09:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F72A60B69
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944161;
	b=jz6/LuQSpkI+mOsxj74Bj+TYg3v3jOSO8O+5InfJAFdgJXLWd5QY/w9EiFF+sWy819Ki
	 OCGpd8mo0pKdKZ2ls3K8KEAs0yCWzuejYXXknYeIyT405Zoz09RWj4ozZJp/K2IRR5ALg
	 S5ILX3aqzryc2ka/cvQWgCHuGZTGYe+BdCtjuY9PYYbRZZ/6ffCbbAPQVzxmgZwi8unRo
	 QQoguVVjhUyR2su0F3E94egQu9wJK2UmQjwfb8utk9zEChWYCG+E8E1+wrA7Eud2ymuj4
	 n5IS+20HkrD19K/uq1On5tIb9nQBkvFrTNivCuiBGBskwTOS0gt0c6DsFLlb7udKtew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944161;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dDlNKZw8qldPakVKNYD+2YG6/uuZb1TAsJAKHauXLgA=;
	b=s0TN0PYbMcAIwD6I1Ch84w92EOVy0ComPct1E6FlfzQT6VlKS5yDv6pgklruKqJ3G9CD
	 Nx87y63fc/xn9zIyx02q3g2xV4NU1ZKZ/OrtdZGJSBewt4+Hc0vyZ/HmehMiygfrK4rh8
	 UA+MY0Ikm+xbD5XWSr3kgAmPyU+UecrTLaq6w4dx/CWGO+tMZ89ayxhh6JRDA4sGxIWhN
	 T8wozcuPOUm5HV4Cn21RHjVjKT96HRwcYxNKfx8qG1/1B2DwIyTk+DlE8crjNE8vcmzzW
	 55Hv0yKpEk5fRHoyomdYB1wLgTSCkjNVwyYKo59rL9K/NUD2T+DUCLxjYiDQYtbwksg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944161;
	bh=dDlNKZw8qldPakVKNYD+2YG6/uuZb1TAsJAKHauXLgA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t0aFJPa/tW0dHgIEs8JNByjBrxtPzLPDRNtwKhYOQvCJWjdZtcqZ4DQ5qGLW9ytW5
	 +RyotNnMkKKqVEwqjiiL59gucNZiiEFAmfEnyfqVdCcnYKPF85UYdpM7ZLeJifvRmB
	 NozNKxUWRhx84wPYsX/IIbbl7JslsViKwWcM98Wxm+8WIskslglVMwWwdJ8SS0QsoZ
	 G+j5oIcEQ13xRKTPpKPnRhtgN9V92wpT/ulzUsWrS9pm0UEWb84k5BxlkqH7iYpidH
	 36b6rllT00HbhGnrABFrHqc9skXH3qAvnTYf3HXqn8ZADdmZ9mMO9uphA0RByAs50N
	 XXARciL2byfIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F72A60B69;
	Thu, 10 Dec 2026 23:09:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 99CA836A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7FB4940658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Aqb9pP52LKRc for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 84F0740149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ClvQ3+3x
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 84F0740149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:15 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-8643d4fae53so189800a34.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944154; x=1797548954;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dDlNKZw8qldPakVKNYD+2YG6/uuZb1TAsJAKHauXLgA=;
 b=ClvQ3+3xWx1FTXyEQawbGKtVvbJVJaXy19Z2YNrVWkWH/pyLheZdruvOaHDc+d+R1S
 XFgu8xTeY42T3WOmW7kMamYjzoX/j29FOIwP6Xv8xgnRtIQbe69DnIZDjOGmqG/V9m7g
 WJTZ7wn4WBBkH5fCRxk2DJtE26gGF8dFbWaJDOSNDrv+lzvIgPq3Q2eSEfr3wj6y4Arv
 +43zYKHK0DiJmZLvymFIXf6Cv5puKGnvY80M7BQxUPY+t/Ly9dHabZbKky6b68xBK/M0
 VAXAX6fOhTT7J7Meo9+gCp/vH5tVncrGZCPwb+qdxWEFn8ELkEzIRUksdik4blTylqf3
 RZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944154; x=1797548954;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dDlNKZw8qldPakVKNYD+2YG6/uuZb1TAsJAKHauXLgA=;
 b=ygq8r5OErAv7ido4IQ3amb5w2u0ov5G9trpSvQnuLtRxryni8GHVTCSnkBYAI9ehoE
 mIhjHxJ5bqh9Gqqj6c0gGav5rwqdyUdLsYVC4V/JL9MZzx7BlRpMnqB9hXZScGgPdjJV
 z92WRzDdHyw7FBZDLLS/feaSyERd6oUIFFNMofzhVWQcv3cFx2nwYwmGagKtB+pBPfJH
 g3QRLl+juo+uqIiIMZ/IGZfCSb+HyW+n2j9edFU9n1ZjYQx8/R6BAtYeBuhOIqmhzFCG
 qm4zGA6PyBRWBv5+mzc67WV6IH3tVt6GVsPSiIT0i/SCbVET1PCiyxll7k8HKlm8cElb
 fpxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF2KZhi/BfwV/SiwZWeD2DzWzjbN+0ZuhgMiztofe/ODk/17zon6F9cxY2lT8vHXnhshuZwuRQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/l5f05a7ZKxcPp/M8QkXUwYNx9ruJ207uohTwx8cND3PryJMgK
 Rf2aaCdIoEOJifYRW4goW5/lzrrdbF9UgUhqYYHdrrF63RwqlYn1Z5W7
X-Gm-Gg: AZFdTZdrVefVmy/LCkYx+aTnYCDlnsFYF2OVLVyCwzbLj9J3n1YBK9+eqF/4zjQhRF5
 ccVthKpP9z5T0TkSSit4VWY2k2+hfahhunwa02qqnKSy4W9vuSOFrp3VwCPts0dazIKfSpSatP6
 Kpm/ZBZU/ADtKHOLsG6diirS8DhFxg4XTy/1uEKFmc2Z+GkC4Wd8qZvwLTT22JGDga2lpTovF85
 /2WMt+Nj/L7/u6aebm2auzZP5tP5sL/JzCGrJxLuNySkQDlEZdi9/Dm6duo6ZR6gWFcWzKhffxb
 gS1rG5OijhCAhXfRwF+cxgBYJ7Qu34Fx2AIOrCP6HAfB2DkrMYnYkrKh0F6d+DAFee+aijG0E4U
 NoTqL+Zqmg2XBvyTrfnxiNK3Vg8CIIu1JCR3Oul7etC3E6EGv2ZOSn+PeBRtLiNlxCfp8SDijdF
 Ve/YlC96LrEihQXXBUDQuEER3vGCrxWh4FlX9pp+hA7/5tUFbSFGA8oEmDm3DhSpqjGlvaM/R/0
 0aNjV7a8Us6/08Xeujmiea18aNqq/FDSJ5lvOwOqmcGe+t0N3SUPjlvUid2wqsHzVlCoBQPJ0dw
 y0tn/njQ38PHREIjFe2YhHZMFVwO40zWydS/9ejbVytbQ27AmnfR3QeIGhUH9mO9JqljK7eq38z
 xkCwOjp7kFzLNVnRaR+i5H1FnvFqfZk49Muo8FTmrCW1JdiAzltK3+tnZHEdrUH40nMjBVauaKG
 uPJnIrvuO0sOdfZc2nvHxbougn5fd8HKCr/zyCXCs5WBC7T5ixq17R037hpl+IlE/73m7pTyddA
 7g=
X-Received: by 2002:a05:6808:1b8d:b0:4d6:90f3:74b1 with SMTP id
 5614622812f47-57fc634a3bdmr1005344b6e.49.1796944154247; 
 Thu, 10 Dec 2026 15:09:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:04 -0700
Subject: [PATCH v2 02/29] mtd: rawnand: sunxi: describe tADL and tWHR
 delays
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-2-d1da81f81c67@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A NAND delay longer than the largest field value at the selected clock
makes timing setup fail even when a slower clock would work.

Describe tADL and tWHR as lookup tables. On A10 the old shift selected
fields 0 through 3 for up to 7, 15, 23 and 31 cycles; keep those
thresholds. Use the maximum delay of each of the four fields to bound
the clock before doing the lookups.

Link: https://git.kernel.org/linus/147f2a5743f8864bfc265654b1856af11c8c0031
Reviewed-by: Michael Trimarchi <michael@amarulasolutions.com>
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

