Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE43606A335
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o5dcj6sV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBuMVli6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95F9060B91;
	Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v_LRsAkiA7KT; Thu, 10 Dec 2026 23:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32B9360B9F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944184;
	b=Q7hMmyY0JTAtcrH3AFBHZUdNfK7nC3X0ttxausmn3t3G9dVz34irtodCb9PaQm3Qg73T
	 geMdZk9vs8mkqR6EMcEmndkL3LlRHBD+7A+UyYWB1xRCTJ7Kwlt5PaFXDdP2OA+a83sQv
	 OhckG+gkTsnDYRTtjDqP1Xr0RIdBX4M9VJzbrYcwrf9YpUPDxgDnoPAWzDjvRg+4hTQQn
	 fLhV1Gn+PriOyOjPsBXhHU1rqN/DLMoxmRsioF3jsayEKeFFR43tw2uVAK2KfPHlQzPyc
	 /KqB6jJRteSP1jLvDBqQ4Ynu0JtbAvkBCCbURy+vJUhCcP8mCVD3UZWON+/aQGLL7kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944184;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yjDvyLCWj46F1GOlOcHNsj+AQr3LoZ2At77/mk3uzEs=;
	b=jJt5Liiwy9TxmXYFaL9u7dPAUDWvTmAMCx4orQAyv9GD7BiFzGMV3zoVKZhYytaUkSbE
	 7++k2J7Qq57/ItmWohBlaCTvBgcXMVydpQ7Ve6x4XYdrQQ3n5Moyr/bmWufRyrY1GNRbx
	 h6wFxsNwM9jPmZe9qZ8kN/+2sJS3d51cUAcmFcmZHmMDF6GInOtKBYS1Eq6enDRdjpGj9
	 mjPpDxBt+hj7z7HWqtoIWklDPKJmPurvucg1N3j/xO1P1IcnYnq9N4H2oIOOFtUU1Yftb
	 DSnoBNXT83Pdb8GnIaHqzKyVaYwzvCREfGRgI1y0h6NKexezCfaOUX4+2x9UikcJGiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944184;
	bh=yjDvyLCWj46F1GOlOcHNsj+AQr3LoZ2At77/mk3uzEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o5dcj6sVTiI4ZB3RWD0P4XkljuE+lSrO8qSK134IwwgbfK5Hnn4MMsCdDUQluqtM2
	 SNj68XtQ89XW+C9GseCv390zJWcbgtUbO6Bip5uHWo8UopeBbSHG7pPK+oT90a0GwK
	 zfz7sJsvDjfd+PlOYUx8p96y8YuIXXUWeK7SEToChgMjkh807wFTto8xzdIcbmMOYs
	 K0m10Q37wKIAKl/meW40oa5P1yPxyqSbpqC6X2Omjf/stRjBx05NItY6Pw8Qw/0ZwR
	 Swt5gShNJo/XCRnTflyNLdlLicSKNbXNHhHF+cQXPBGKA0JZlIaSkqzi5oGGJDKPn7
	 PQ56a0DJCiGwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32B9360B9F;
	Thu, 10 Dec 2026 23:09:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BD06317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F102181FD9
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iEpf71o58Ohx for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3026681FD5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rBuMVli6
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3026681FD5
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-4adea5b7a2fso70523fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944168; x=1797548968;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yjDvyLCWj46F1GOlOcHNsj+AQr3LoZ2At77/mk3uzEs=;
 b=rBuMVli6CCxlTJFyZINSJnAfCGIfGh+rUKQ+hWN4Ot7FtHI6oyMWafH+JQSOokRC/x
 TH2+YL/VHmwmzUpZBqktC0se3OvEF+Y10zoParhj2Xa5BlWVKfmq5N5v6yuV9+a/EAhg
 jXAfe+gI16RQB1sn4NH5BnypP931pM8MeG3KJtU7g43lilVH8+JG6BqTwgxtyqXfVSON
 nGratmXOh4FH+XzAy+1+ePLYPWwo7Pr5BjhCS3by1Y3dmZCw3D6vEwxNp2hFZ/gDddFs
 ccQwMWQN7bzbbI9fn2NzXHFgy8OK/z6vBiQG84u3GAfrsNSDATVeT75+bZVTO8zrbMHL
 D4jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944168; x=1797548968;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yjDvyLCWj46F1GOlOcHNsj+AQr3LoZ2At77/mk3uzEs=;
 b=QFsAVTQutUfob6CeXISJYeT5SxXiWyRMWfOLEw0TTndxlSjuhBPW/zUR6xjbpsMnoT
 jJCT6ELh9LF2ZoHfMMNjreeL2bz4TbSfsBs+S1W9E18dl1QiTMm58rSGGJ/4JDWvZi1C
 BejPUD9xE4DS/5yVCZdlOX3oGHChW9JRslzcN0ZBx7zCvlDVIXd+iCiWtkxt24HoB59p
 DcK/OkKLYrECmbgBDEqs+R+41X02dAoqUrrnTV4cbZEvHbLJJUVVv8h5SrY6gz26iu65
 UbQGnTeN4ichKWKQxfp8gyImE+jmjHzxDJzebkQpHAOvKbxRGbgDZfjamp/EDG456iLS
 hKEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGaWfmKmLI0jCMLmrGryv+GquFCMWvp6mTfBZTKobRUq8aa5f3lJTjaETwcSbgYdnY105ela8g=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8/qS5kVRwg/B9K+AKGTekVTpzJJR6CoqXNdxegNxh1og7/Zje2
 TjLGwjWag2LQgULZLKS8jut59JnbhNHG1LqYYY9zG+VS8UwWBvLiX/c5
X-Gm-Gg: AZFdTZda7vhZNgaXxvCN6nJZQcWdDhR//x41D181Yc4gaOl8WMav+I2eC1C8cvTbu/m
 SG0GxBoJZhbCP8b8rIqQCxheenraPJWl59FXCpHs66NOXSFRpxQxkjxUjniO50DzXkTbprEZWwu
 NeE4wYTkOjq371zyWTOGk5JD84tlT1omRF1mpYQ6W/HrO/n52iMP3iyNIZiapLrlhznfrWkXgQF
 9HKEK0labhnK+0GFYXoQfvdxXpgkNZtOmnhYls3kaR6E1wj1BVcvhfHuxF3LWvdabyukYx1gs7e
 K3tcXYiGbWAg46hGOS2CWaz/wjfNk3whLEMPCpnIj3ak7EiaBc29nS+ZtmfyDFABpdArwK6kIeY
 yuVNp7E5bQAcf6rd2n5Xd1blt7ts2jHDDf+hidjxzdE8hBr+H++TzK3Qx9QkHXZIs8wyUbAVuLM
 3tcunpQ/ovM4SqhHvQnN4quWMMGf2mj7g1RRCXja4aT83M0U6cUd2sB1/ococW7Ju0ZJGDhx9e0
 3fpwoWJG8IrTNWrH5qeV/rScHPCZI1m63WdGJVcPy1GF2M12RIyufYEsyctGjvbeDfolglUaEDY
 ieUHg78K1K7cZfCsQeFEzZhS3rzxOHzRqbZ9vNZZ11+YWmdbswMzdgCz9UNPAWbs5lTQfBysglU
 9QAbKIcSrHusiNsIT0urpQ7brAokX22e2GH3DV9syy+SwGuWGZ4Bd/fHVCdxDtPYV+cK6EvnuL2
 FG32UodYw+bpaInAQHSMycI9XIleLRREWcJMa6exVeZWA5BeVTIwmgzBcmx68N3Z2t1sFf2jfXM
 z0=
X-Received: by 2002:a05:6808:4f11:b0:573:b907:d551 with SMTP id
 5614622812f47-57fc5ec0fadmr1121648b6e.6.1796944167907; 
 Thu, 10 Dec 2026 15:09:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:14 -0700
Subject: [PATCH v2 12/29] mtd: nand: sunxi: preserve the ECC result before
 reading spare data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-12-d1da81f81c67@gmail.com>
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

Reading the spare area can overwrite the previous ECC command's status
and protected metadata. Snapshot both before issuing another command,
then return the corrected user bytes alongside the physical spare.

An uncorrectable step takes precedence over a pattern indication. Use
the physical spare for the erased-page check, and keep an all-zero step
separate from an erased step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 05ca5c1559c..356dacfe08d 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1015,6 +1015,7 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	int raw_mode = 0;
 	u32 status;
 	u32 pattern_found;
+	u8 protected_oob[SUNXI_NFC_MAX_USER_DATA_SZ];
 	bool bbm = !step;
 	int ret;
 	/* From the controller point of view, we are at step 0 */
@@ -1045,9 +1046,11 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 
 	*cur_off = oob_off + ecc->bytes + user_data_sz;
 
+	status = readl(nfc->regs + NFC_REG_ECC_ST);
 	pattern_found = readl(nfc->regs + nfc->caps->reg_pat_found);
 	pattern_found = field_get(NFC_ECC_PAT_FOUND_MSK(nfc), pattern_found);
-	if (pattern_found & NFC_ECC_PAT_FOUND(nfc_step)) {
+	if (!(status & NFC_ECC_ERR(nfc_step)) &&
+	    (pattern_found & NFC_ECC_PAT_FOUND(nfc_step))) {
 		u8 pattern = 0xff;
 
 		if (unlikely(!(readl(nfc->regs + NFC_REG_PAT_ID(nfc)) & 0x1)))
@@ -1056,30 +1059,24 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		memset(data, pattern, ecc->size);
 		memset(oob, pattern, ecc->bytes + user_data_sz);
 
-		return 1;
+		return pattern == 0xff;
 	}
 
 	ret = NFC_ECC_ERR_CNT(nfc_step, readl(nfc->regs + NFC_REG_ECC_ERR_CNT(nfc, nfc_step)));
 
 	memcpy_fromio(data, nfc->regs + NFC_RAM0_BASE, ecc->size);
 
-	nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
-	sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz, true, page);
-	if (nfc->io_error)
-		return nfc->io_error;
-
-	status = readl(nfc->regs + NFC_REG_ECC_ST);
 	if (status & NFC_ECC_ERR(nfc_step)) {
 		/*
 		 * Re-read the data with the randomizer disabled to identify
 		 * bitflips in erased pages.
 		 */
 		if (nand->options & NAND_NEED_SCRAMBLING) {
-			nand->cmdfunc(mtd, NAND_CMD_RNDOUT, data_off, -1);
+			sunxi_nfc_read_column(mtd, page, data_off);
 			nand->read_buf(mtd, data, ecc->size);
-			nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
-			nand->read_buf(mtd, oob, ecc->bytes + user_data_sz);
 		}
+		sunxi_nfc_read_column(mtd, page, oob_off);
+		nand->read_buf(mtd, oob, ecc->bytes + user_data_sz);
 		if (nfc->io_error)
 			return nfc->io_error;
 
@@ -1093,8 +1090,14 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 		 * The engine protects user_data_sz bytes of OOB data per chunk.
 		 * Retrieve the corrected OOB bytes.
 		 */
-		sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, oob, nfc_step,
+		sunxi_nfc_hw_ecc_get_prot_oob_bytes(nand, protected_oob, nfc_step,
 						    bbm, page, user_data_sz);
+		sunxi_nfc_read_column(mtd, page, oob_off);
+		sunxi_nfc_randomizer_read_buf(mtd, oob, ecc->bytes + user_data_sz,
+					      true, page);
+		if (nfc->io_error)
+			return nfc->io_error;
+		memcpy(oob, protected_oob, user_data_sz);
 	}
 
 	if (ret < 0) {

-- 
2.53.0

