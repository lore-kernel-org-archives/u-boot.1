Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3513606A325
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 10:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sSR7OVNZ;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=cGZX4cM1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D4B680D7A;
	Sun, 20 Dec 2026 10:47:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tDEbqeh9M0GT; Sun, 20 Dec 2026 10:46:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7178680D56
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797763619;
	b=AHRIkGhAkmYmcN215ZWbEFndTAvt8G2dH4T4Vc1TPpAgukKdSQFE/T90wQGNRxVznNph
	 0JTwa71NXgR4+jnte+32nEaYmY5yDQcoFeLXXLDLaBhCI9Ft9FEZWXLY3RGC6q4QCdRvj
	 AUCMQFQR8mPL7hwfrKFxtqZvHo8/yhBatRZUDPXtmZtMML22W8STCIhRt72GMrYLtd0GB
	 rIAbfQZW4RO1R8ojBsXxLzEVX0gBlOFKmgbdQlVwUZHiLfNjW6VKk1AoHJ+c7uFGaL1Vu
	 EddOi+5k29jSi0rN2rW5yjKORG4a8a1RMGt/vnrf+xxdii+Ahcl+Kjpa7qFsjALjRwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797763619;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bNw5Vzrx0i8lywODgunI86DCInMPuruUoPyuhRG95Q0=;
	b=tTFtuLXZf2NSW+6ZoqN/rkEYFAAD9r4j1p5F9a/wAGl0XjA3hYP4yn1ktiGycMJ5Mg6T
	 LS6D/4pIT0AjGdBXGFHDwLnJcjWZC1eYExqGx9PRoz1vJeA79oTzfK0gTFbiykVg6ktKW
	 EHYum/AuZTtBdQKNjYOeIbu6O2+2O/WpPWbPrGuxHNsXS4GppWnmhnLc8+JYS7oAuwWdg
	 GrRN/9KEVvbujDlVWo57qf0gt/K4Zji2hoNRnfv9l5od/HCsJNl1jpCq9IqVO7Or1tqDh
	 jAN7EdH1FjHNRNowWZvwFAjY0AJJh08woUVyLXck5PQj8OVPNXnkE3UHq50O/DM4mlQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797763619;
	bh=bNw5Vzrx0i8lywODgunI86DCInMPuruUoPyuhRG95Q0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sSR7OVNZjNlD8hf0zAWueUgedakVj8ZvDGngKQjl6r7t/fgfkawqh2BDzGI4YU7Gj
	 7GlWgq9TSw7cS7hvkRxkqxnIEAylTET59d/83tFcOsf2eEqqnjUQaaOK/vofwKNuuD
	 SQisjLIFhbWbEM0M2xfbR/0XDLsLetrYSuUjJ+1piFG8NHdopGAk3dw0p/5ZLioCJg
	 cLCPpC8K2HhDbhErtOCF+UPtsywKawR82pP6SaX2d4FdwGlFHOWR8s1D4htqxuntCM
	 OPtWbM40pKBM9fl14E82pqjcz+YoOIfjJa9EnO9ZffxeBn5Hse52RQUkOfzEphydYj
	 AgcNnUFUcX7MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7178680D56;
	Sun, 20 Dec 2026 10:46:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BED2636A
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A33CD60641
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DobDYdhGxo3q for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 10:46:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E2E3060611
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=cGZX4cM1
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E2E3060611
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:52 +0000 (UTC)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b95ca1837dso1532582a91.3
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 02:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797763612; x=1798368412;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bNw5Vzrx0i8lywODgunI86DCInMPuruUoPyuhRG95Q0=;
 b=cGZX4cM1as4zxukjPHARCVhPwzvtJqZN/xDRduduNHT8st1xVQ0KDean2+4bY3/fUw
 mKl7bP2894XqvWoCrqMPgvg+DsXV3hstumq28O7qvSMFdDUl1YjZnoTZqY+JyaRzR64U
 j0bkZ8JjdmJGFrUsX0AsEkm7w//K8WmydVAcg50wyfq73pH11eEpXKn7Z1jII3XVjnK0
 HFsqQse4rKGzxKXm0sSeP8zwypaRDC1LcmxCA9gJfgNKEmQu/PsYM8BubB9W7cXvb3jm
 m08hYOyTjyjTCBnVyfFE6YlhM/eBOzgH5Gshzx8epquxarfEvEpMNaxI0NeA3CCSnpuC
 T51g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797763612; x=1798368412;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bNw5Vzrx0i8lywODgunI86DCInMPuruUoPyuhRG95Q0=;
 b=NgI7clbBEhip8fPdDUdM4uJSzVurkBuF3A9BbOGUp5pHnBWRd+ssdPJWmLQIJw5MBZ
 cH7OrWRfwz6w0uprPqIwUNKev9c1PrU9TQr2b/d1hcM+mo499pA5C1LOKUm7VBTmOf0v
 jnU1ntauAT0UMsNIBtjvD17UbxtFTLhVzQPbBMVDQMZTE4ONYeU9H1iCc1o0as7OxXni
 MYpNDazJkgcV3ENZW4f/0uT1vz045V7NixPoBUFi5IL9nnKQUtiEuXpfDHHqxt6x0B2a
 bG12TSNC8cCbcbbEjy1/BWUF3NVmINVsuzuyx7yzpBy48Hjg6DjT6r5+k08m7YCiA8b2
 vqEA==
X-Forwarded-Encrypted: i=1;
 AL+hErHhbaem2RuyaTooe8wutO9CTmg+NH9KuNyw3/R0BXBFr+H6GtMs4odm3o+QV+3Ae4Ap8zBkahw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHUstTmVsp+1OGrmaL+/RiUaT27Hq4CS23DKAm/ubYazBNR5Cxu
 GkXUz/i5oTwNslTr9Gn8EkxnETnIXm3yAMhdYhAAgPu3rPwiHBvMFxrUuwb7XxOW3N4wRHkB0Ks
 QRFhLQkM=
X-Gm-Gg: AZFdTZe1S1/ZE7L0CCpzQwrq4B67jBV1ge/nzoW3w3rp14zAQzFAXYKL5h/vaKQmWg8
 JMOyPn5DaRtCjjbP1zENbDGnxnxhFeKMAixnZGJzthoEGFCSMp8dpKnGH5SNEcGAIcLfSRWq6CA
 pbVvRbR3yj5cJLznO8pPAp51BkAPIN4ZZVuZjmAqS6J/2ZKYwgUSjIQe59w9X7UY1Hi3zl3xI1s
 qyzP1YcvxdPOeyKc82dx50g86Pm19EeNaS6OXfaYLY6po6TnXqmvBBRf2haCBUHc6wa0Z+XfQjX
 dBhIDxcSV77qNWpO0SJ5k6a94QvgJ5I0Ii2Ry0k/nXxiiPQmjEBrqVGY26/yirGhjwVAZnNEFqA
 wk/bouXDDkHqY8Yp4k/UunXKsAcaBgFvZ2E2tH3/uaoiDOuN1N6aNpbaay9Bv9YIhB0LybnSKGT
 8orqyMep5eeJMkmJD+CDdXpXYDbNfgmx6JjYvJoFr1pShOHxgEMHqY1cOwvq28yxI57tJxbzM/B
 IvgOiUHA5pfvKc+ltzEt1lrJjEJhYRHLLgmskdldosCasxyBYUPc0eVYF3Sd7eMzlYQAbZOvm45
 BRI4cQlwIwtbAqmzyBJIKlnFz0R8w6PFelXZlt6Rj9oDcU1pINtVherS8eXrGtWRxX3i2HpTPKp
 I6nocB0TZiogM3EQ+011cT81pzvh0H/xOuHs=
X-Received: by 2002:a17:90b:1651:b0:3b3:c998:6d6e with SMTP id
 98e67ed59e1d1-3b9b3acb41bmr3276412a91.37.1797763611784; 
 Sun, 20 Dec 2026 02:46:51 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com.
 [34.82.163.115]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb7besm7294204a91.4.2026.12.20.02.46.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 02:46:51 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Tom Rini <trini@konsulko.com>
Cc: Stanley Chu <yschu@nuvoton.com>, Jim Liu <JJLIU0@nuvoton.com>,
 Tomer Maimon <tmaimon77@gmail.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH] misc: npcm_host_intf: fix NPCM7xx GCR MFSEL offsets and LPC
 polarity
Date: Sun, 20 Dec 2026 10:46:51 +0000
Message-ID: <20261220104651.884436-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

npcm_host_intf claims compatibility with nuvoton,npcm750-host-intf,
but hardcodes NPCM8xx GCR offsets (MFSEL1 at 0x260, MFSEL4 at 0x26c)
instead of NPCM7xx's offsets (MFSEL1 at 0x0c, MFSEL4 at 0xb0).

In addition, MFSEL1 bit 26 has opposite polarity on NPCM7xx: setting
bit 26 selects GPIO mode rather than LPC, so selecting LPC on NPCM7xx
must clear both MFSEL4 bit 8 (ESPISEL) and MFSEL1 bit 26.

Attach per-SoC match data to npcm_hostintf_ids so NPCM7xx and NPCM8xx
each write their own MFSEL1/MFSEL4 offsets and LPC bit polarity.

Fixes: 847505a3eefd ("misc: nuvoton: Add host interface configuration driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/misc/npcm_host_intf.c | 45 ++++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/npcm_host_intf.c b/drivers/misc/npcm_host_intf.c
index e3b0663625b..abc2a81e511 100644
--- a/drivers/misc/npcm_host_intf.c
+++ b/drivers/misc/npcm_host_intf.c
@@ -16,8 +16,10 @@
 
 /* GCR Register Offsets */
 #define HIFCR			0x50
-#define MFSEL1			0x260
-#define MFSEL4			0x26c
+#define NPCM7XX_MFSEL1		0x0c
+#define NPCM7XX_MFSEL4		0xb0
+#define NPCM8XX_MFSEL1		0x260
+#define NPCM8XX_MFSEL4		0x26c
 
 /* ESPI Register offsets */
 #define ESPICFG			0x4
@@ -55,8 +57,31 @@
 #define IBFIE			BIT(0)
 #define OBEIE			BIT(1)
 
+struct npcm_host_intf_data {
+	u32 mfsel1;
+	u32 mfsel4;
+	bool lpc_gpio_sel;
+	bool espi_wa;
+};
+
+static const struct npcm_host_intf_data npcm750_data = {
+	.mfsel1 = NPCM7XX_MFSEL1,
+	.mfsel4 = NPCM7XX_MFSEL4,
+	.lpc_gpio_sel = true,
+	.espi_wa = false,
+};
+
+static const struct npcm_host_intf_data npcm845_data = {
+	.mfsel1 = NPCM8XX_MFSEL1,
+	.mfsel4 = NPCM8XX_MFSEL4,
+	.lpc_gpio_sel = false,
+	.espi_wa = true,
+};
+
 static int npcm_host_intf_bind(struct udevice *dev)
 {
+	const struct npcm_host_intf_data *data =
+		(const struct npcm_host_intf_data *)dev_get_driver_data(dev);
 	struct regmap *syscon;
 	void __iomem *base, *kcs_base;
 	u32 ch_supp, val;
@@ -88,8 +113,9 @@ static int npcm_host_intf_bind(struct udevice *dev)
 			return ret;
 
 		/* Select eSPI pins function */
-		regmap_update_bits(syscon, MFSEL1, MFSEL1_LPCSEL, 0);
-		regmap_update_bits(syscon, MFSEL4, MFSEL4_ESPISEL, MFSEL4_ESPISEL);
+		regmap_update_bits(syscon, data->mfsel1, MFSEL1_LPCSEL, 0);
+		regmap_update_bits(syscon, data->mfsel4, MFSEL4_ESPISEL,
+				   MFSEL4_ESPISEL);
 
 		val = AUTO_SBLD | AUTO_HS1 | AUTO_HS2 | AUTO_HS3 | ch_supp;
 		writel(val, base + ESPIHINDP);
@@ -99,7 +125,7 @@ static int npcm_host_intf_bind(struct udevice *dev)
 		val |= IOMODE_SDQ | MAXFREQ_33MHZ | FIELD_PREP(CHSUPP_MASK, ch_supp);
 		writel(val, base + ESPICFG);
 
-		if (device_is_compatible(dev, "nuvoton,npcm845-host-intf")) {
+		if (data->espi_wa) {
 			/* Workaround: avoid eSPI module getting into wrong state */
 			writeb(ESPI_TEN_ENABLE, base + ESPI_TEN);
 			writeb(BIT(6), base + ESPI_ENG);
@@ -107,8 +133,9 @@ static int npcm_host_intf_bind(struct udevice *dev)
 		}
 	} else if (!strcmp(type, "lpc")) {
 		/* Select LPC pin function */
-		regmap_update_bits(syscon, MFSEL4, MFSEL4_ESPISEL, 0);
-		regmap_update_bits(syscon, MFSEL1, MFSEL1_LPCSEL, MFSEL1_LPCSEL);
+		regmap_update_bits(syscon, data->mfsel4, MFSEL4_ESPISEL, 0);
+		regmap_update_bits(syscon, data->mfsel1, MFSEL1_LPCSEL,
+				   data->lpc_gpio_sel ? 0 : MFSEL1_LPCSEL);
 	}
 
 	/* Release host wait */
@@ -127,8 +154,8 @@ static int npcm_host_intf_bind(struct udevice *dev)
 }
 
 static const struct udevice_id npcm_hostintf_ids[] = {
-	{ .compatible = "nuvoton,npcm750-host-intf" },
-	{ .compatible = "nuvoton,npcm845-host-intf" },
+	{ .compatible = "nuvoton,npcm750-host-intf", .data = (ulong)&npcm750_data },
+	{ .compatible = "nuvoton,npcm845-host-intf", .data = (ulong)&npcm845_data },
 	{ }
 };
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

