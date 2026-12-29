Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E4C606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D7RTHmqz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txD29UAu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EC9580DA2;
	Tue, 29 Dec 2026 14:25:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 96VqNtT8o1YQ; Tue, 29 Dec 2026 14:25:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 33A6580DA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554322;
	b=Tu/MuRFh2i6RKci7IZnk3QNAsKSOKQsWs8HqdfR/Xmo9y5MRbKEA2kJLmwai7GCKSyrf
	 WQMyViaP9+sA2bHv9GJGT3K2GWHaY5PNFq50MNlkpwTkD2HWrGPVBLKI7RNRtxV5QYfSg
	 ak1QLz1jsiFCQ+cemFazJbQ6q0QyvBrpe3p7MKIze/Fvng/mI2PV1NX2evgtlzwXCL/HX
	 5+a3cQ58B47fmu/TU89hIXatwl/SDTX5LWdTEehmqpxiFbLbwrjwSxQW9lymvha4W3Rxf
	 hXJDaw33kzp+CTNDc+2m66UiHQb6m3M7JPsefOxkeQk7ofelGEbtXFSHLoiW/p89Lig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=S/jaFjdYC7X70y5bqulHj/3VnaeLm2I6H5DcRATMjh0=;
	b=KD1iCPjMLuCXZoaxNpijzhUcyrkJ3igMA7MDhE26LTT+HWn47t6MPbUU1vh4nrliI6UY
	 H2y0vtznFNJR5mdX1oHWChXPDkAfE41QsHKaV5U3dDnifoGEpITWXb4BaS7L1GfGbHe+d
	 o4OPgnEe4SNweC6oyB2VOh3NViAMNXsvqGKuRs4bU6+DyqlOzA6wM39wFOK7sM3dZHgfb
	 01ZtIZuyYn23Uvk2NFCChJ7zmB8wgL0CtJLtnIGeNV85BqoJICQkBYOTqIaEO1OQ16kbh
	 bOgqJ2nCv2rBtAmNx2dlUmm+vYUmn0ig2SCL63ur/iX59qL64RKQHVZ2Ls580MX8Q6Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554322;
	bh=S/jaFjdYC7X70y5bqulHj/3VnaeLm2I6H5DcRATMjh0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D7RTHmqzvns/ZPVyw/5prQ1QhNUYNYQCq2m0Q3k1QkXDKBi+cnQrx/8vS0xvFCB5P
	 lCi61NXMIfNHh7y6Yn36ULTkjMLxoWWalzskOc9PxTUWNDOL7Xm6I4JfQWhnjBDXFf
	 qXt9ciWlgYZpQSDdNLEjeA3i/iw9OCJMqVvJZNHv7K+A5hKEkRxhE54+mnCqhhIigr
	 xy1X7ACuSHsmy4CkpEIPj++2g/Oqdo1Vf/jLPx0pLpUsRXajDNoopD+BRU9QNL/EXw
	 Vq2JEb08kmKG9JQnyMeIegorQuzCPRDXzlITG+ENTF73+xyVnnSLsFsChJbdKQXBBb
	 WsZioALoMhvnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33A6580DA4;
	Tue, 29 Dec 2026 14:25:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BE23E19
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 31A6A60672
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eyxtPMAv5RVa for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 08:13:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 71B0D60629
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com;
 envelope-from=linchengming884@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=txD29UAu
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 71B0D60629
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f721f49a7eso33338435ad.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 00:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532001; x=1799136801;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S/jaFjdYC7X70y5bqulHj/3VnaeLm2I6H5DcRATMjh0=;
 b=txD29UAuocxqAUpGsRSO6DIDsARMZ3jQ8bCtyXUKUAnTFFPdNBBKl2o/MnQ7+qabsr
 M2Mdt94dxPRRBzlPmRtNYiIWaTGTCWDK0BeQ/mcYczTPqXBXEM6EUji0+JTYfdUVTDMz
 G2tjY1QRNoCBsFCf+QmN+7tRLYrXZ15S2cP68C+Eaan+jjzTsKfDYb/Z1qyc4m6F5o8g
 2tv6MrdwM+FhrX7dbUnMuI86Fc5SyZ/tpI5WIZ7qy/1VL2MbRwMVw4ObrDOiD3JP5pfU
 C7130d5QVe38vAzrKIfvWbQnjUlAWC7QFtr6S4M7A8jWdQ0WYqBdEqM1wAYx/lrHcxAA
 1RJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532001; x=1799136801;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S/jaFjdYC7X70y5bqulHj/3VnaeLm2I6H5DcRATMjh0=;
 b=zSnnHdbzckoNZuEvRi++K/84cWEqJQyRpJcfVCOOIxrMNX6OTZO3mzQvq+a1DN4KBT
 fMghGxNIOAkrBj+Ee7HQ6KdacjH6bG/eNrVdP4qOO6X0h7djdwCgCAPuScL6Dl4DGDSB
 Qj0cWMLUZooNfO6o/I2M+DGjOXY6V28JdSuBD9boXBaT5u1+xF46TYmuolR9AqEEDlat
 h1zUqHV7PKgFi0YbE6lK8V8an5C4XhEL7pl6oAxAHo7SsQgGJW2b00LV02QgbuFmkRo0
 GmKZO8olfkvPrqzXesv0MDKIdxSi9hAi4m0Au48hZdnjmErRuWn7xA8GL5QZgX81s7Ji
 rqOg==
X-Forwarded-Encrypted: i=1;
 AL+hErEACqU4q0fh9MTTFIP7wXO5XXHtRxIEFvLcehZ1yqaHm+LZB46Fznj3KcHSfqQk8CBnYQKrGvg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF8MmrmXrOdRK9f2UFAmvPcPQJJX6Q/ckDfgATw/EibMc1xb2xV
 M2Psqguds22Sd4s6YEDoSVOgn7UXJyRLZwRIHwhTstd5XKNnnfPbYFa8
X-Gm-Gg: AZFdTZeum/KSx8QYtxwebyGxTVJgjONm1d12T3QHT5OnGnorsa2q0o/E8YTBvYdgoC1
 4nzlg0HvWlwLMcKSvqek7o7HX+NLign9hMd6YxFFxvTaffrtD+O9n8QC/V+eS3skh0NhAzf47qB
 eqBmbuKCTrEhWzXh2Mt9rcCjWbu+xAn/ZHueJnqkOfqmWCmFs2gAmTZNfoJuIfdd/WCQ5mGLxUC
 7/D+Y1lN05FRLoSLaNHI/CfnXn6HwdEkZeK68FsrcQPf7eWZT8xIe1puSOcw2ChogMimjzt1gB7
 MBZe89094/U+uDE7RJHa2bxA6IumW6fbHaWk6Il9cBZ52c8Nf8okqUAqyBRCOzyshVz9NqzX32C
 CnpafBiiN3J1CTEy2mHYG6CUrhYlKi34SRl9lEDaJx7ZPs3klSpMJy+3fgebk0mQKv+Mnfl/Nl1
 RqpnsbNLYOx5kbGkKWj1GAa4VkM15buL7jZph2UEX6qXaLk3BmI+Z49XquZEXqvuZSYMN9YaMd7
 8sxIBz4Ou8ZIemmTGclnYMNsK2CYAP8/lEYCEnw0roE5KD50JTZxgQPFupHvIgn9zklmmRNp9r8
 FhYwPz9tX1efTYTciAupJEq1XGWlO1+oMiciKvkPvy/k7dEusBDb33qCYGziVmHRzzf77pA=
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id
 d9443c01a7336-2f77237b45cmr175623925ad.20.1798532001142; 
 Tue, 29 Dec 2026 00:13:21 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7165f8cd7sm187791415ad.53.2026.12.29.00.13.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:13:20 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
 by twhmp6px (Postfix) with ESMTPS id 1883B4168D41;
 Tue, 29 Dec 2026 16:13:17 +0800 (CST)
To: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 =?UTF-8?q?Miqu=C3=A8l=20Raynal?= <miquel.raynal@bootlin.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>
Subject: [PATCH 5/5] mtd: spi-nor: Find the manufacturer of a generic flash
Date: Tue, 29 Dec 2026 16:12:39 +0800
Message-Id: <20261229081239.2695753-6-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
References: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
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

A generic flash has no manufacturer, so the manufacturer fixups are not
used for it. For a Macronix octal flash that is not in the ID table this
means that there is no octal_dtr_enable() hook: its SFDP tables say that
it can do 8D-8D-8D, but it is used in 1S-1S-1S as nothing can switch it.

The first byte of the JEDEC ID is still known, so use it to look up the
manufacturer.

This has little effect on other manufacturers. Only Macronix has fixups
for all its flashes, and the set_fixups() hooks look for a specific name
or ID that a generic flash does not have. The exception is Fujitsu, whose
fixups apply to all its FRAMs.

Tested with MX25UW25345G, with its ID table entry removed.

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 drivers/mtd/spi/sf_internal.h  |  1 +
 drivers/mtd/spi/spi-nor-core.c |  9 ++++++++-
 drivers/mtd/spi/spi-nor-ids.c  | 14 ++++++++++++++
 3 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi/sf_internal.h b/drivers/mtd/spi/sf_internal.h
index f14bb285f04..c32bb462fa5 100644
--- a/drivers/mtd/spi/sf_internal.h
+++ b/drivers/mtd/spi/sf_internal.h
@@ -232,5 +232,6 @@ int spi_nor_hwcaps_read2cmd(u32 hwcaps);
 int spansion_no_read_cr_quad_enable(struct spi_nor *nor);
 
 const struct flash_info *spi_nor_match_id(struct spi_nor *nor, const u8 *id);
+const struct spi_nor_manufacturer *spi_nor_match_manufacturer(u8 mfr_id);
 
 #endif /* _SF_INTERNAL_H_ */
diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index e8a61e1f68a..7110af7cc3d 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -1283,8 +1283,15 @@ static const struct flash_info *spi_nor_read_id(struct spi_nor *nor)
 	if (IS_ENABLED(CONFIG_SPI_FLASH_SFDP_SUPPORT)) {
 		struct sfdp_header header;
 
-		if (!spi_nor_get_sfdp_header(nor, &header))
+		if (!spi_nor_get_sfdp_header(nor, &header)) {
+			/*
+			 * SFDP does not tell how to do everything, e.g. how to
+			 * switch to 8D-8D-8D. Use the fixups of the flash's
+			 * manufacturer for that, if it is a known one.
+			 */
+			nor->manufacturer = spi_nor_match_manufacturer(id[0]);
 			return &spi_nor_generic_flash;
+		}
 	}
 
 	return ERR_PTR(-ENODEV);
diff --git a/drivers/mtd/spi/spi-nor-ids.c b/drivers/mtd/spi/spi-nor-ids.c
index d1b22f0e5da..37152dedde2 100644
--- a/drivers/mtd/spi/spi-nor-ids.c
+++ b/drivers/mtd/spi/spi-nor-ids.c
@@ -81,3 +81,17 @@ const struct flash_info *spi_nor_match_id(struct spi_nor *nor, const u8 *id)
 
 	return NULL;
 }
+
+const struct spi_nor_manufacturer *spi_nor_match_manufacturer(u8 mfr_id)
+{
+	unsigned int i, j;
+
+	for (i = 0; manufacturers[i]; i++) {
+		for (j = 0; j < manufacturers[i]->nparts; j++) {
+			if (JEDEC_MFR(&manufacturers[i]->parts[j]) == mfr_id)
+				return manufacturers[i];
+		}
+	}
+
+	return NULL;
+}
-- 
2.25.1

