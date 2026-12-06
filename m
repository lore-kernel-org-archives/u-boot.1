Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7F9606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=scWKhewt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeX0XyH9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC0B481280;
	Sun,  6 Dec 2026 12:43:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R1GSYjtyV5iC; Sun,  6 Dec 2026 12:43:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A6A68122D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561027;
	b=prvax3QitR8MM8+QIyrG1Mmvn8H0pek/YMjn2JE153+NYUOKt4kmcSoq/+PPfjczomIk
	 TqnGBLANyk0Akwkzsie/+YNrcl98I/uz+hwDl0lZPZlf9gYwliuidbw0kdKHj38kzxACy
	 XN+ggSqrNB7zpOBUGIUmw6HMCsBqM136q7QezVGztg0ICE5Ly0ErJRfsFRcCB0VvU9m/C
	 8oVzFNMC76RSOmzNnPaQYp52IHvVur+QsEmCD61QUv5xVaZL/lW/r5HiyDSN7n6NvGuzL
	 9ZChQqeI8//CexxtD2iYZ2d5xDtW/rB4epAnSw7D/AERrfebO7CCWyf+86yIO1wvTlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ge5CEWBfjtW2pGQyE0KyyFbzxmQZiUiXrQufg/gMg2g=;
	b=QiAtWIjIee4MsN6z6HlUvdnFMSkG/OIVmxRfar9FpUGSYsV/1jOS6M9nGuoAK91xZ7DB
	 ugu/h9sMTk1jEYxfRVdpB4z13ETLqt9kl5g3RQLMxsVHIuKzIfgUTkH1pbY0nz+09MAsi
	 TS5XE7XR8ZrMq6/94PWRKiPefMVv4Kbw/YlL0awEYyqUCuoSP472gtkHwjVHpiaElNkX1
	 iRmwFTLHzO+WSPSFm9KIkzMasjbWmu1WiysVNzPmXWq0E+4ny04e6sUxmLjJI53wI2xoq
	 xL6Zh5EVBf445g/ljTVboVl514nshVtGFrPDBCPoNJRM2z8lQ08bea3J1Si83r6IhEQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeX0XyH9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561027;
	bh=Ge5CEWBfjtW2pGQyE0KyyFbzxmQZiUiXrQufg/gMg2g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=scWKhewtIlbsW/D8AvesH7+lsWb5VQxjK69SouDDmtcRCFhd+XiifZoNSTU118ubv
	 sVuuwI48w/GSW2b21321+ocScXc9130qUdUgUx47GJnilwQ0J6nqSFqHq0uTqD7rXi
	 ktUkCmjHW6iEYDOrOwehlsFL/uBZMwt8ieHjbhgh/F37Vd7lI+GK3lenpi2K+ZM5zC
	 Vf30qfGX7Q99bvwP+P/zZKrKm3+l27fhVOgYdJjgDRddJGEIcC4I11LGyxfxY/2+ig
	 T82EWx//K7kPedwReAKBM4TjEEv8N+qepsgc4ksfIVVcbu7cgDAhumD3UXiBYi8/CE
	 ezeH1QlVGo2VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A6A68122D;
	Sun,  6 Dec 2026 12:43:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7538A2FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6D82A810CF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gDjJdw1GC3xV for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9C8D480E7F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jeX0XyH9
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9C8D480E7F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:30 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71ad5f20016so1460009eaf.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561009; x=1797165809;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ge5CEWBfjtW2pGQyE0KyyFbzxmQZiUiXrQufg/gMg2g=;
 b=jeX0XyH9IqYSvfV05XKYxax4IQm4lSlpTPRMfuKKTETqP8ZyfuO91Nr4uN3PG4l29G
 pHB1sInlqiG49ilbxuG6n4SvHw2g042gwvNmbVW2iYrAZxYkoJK0HrEeMoQEfx+qsAzS
 ag7ZUio80lvuDjaZkUZgxPCQNvWJgTi+NTRnw+4gkQMqxvDOVuc8BiGXOZvbJiT51NjE
 phieEvepzuJZAm3Dh9uOyt5SdlNZE0MzBhzYbKhIBnI2OIOn6bjQp6TJOtMrDaUsxApP
 g93MaTr/8CctJ3JdiOvbdJpAVWOXsoKMZM/TrB4oc1Avl2JNHWu2YfMNTixafn3G2Vky
 k7OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561009; x=1797165809;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ge5CEWBfjtW2pGQyE0KyyFbzxmQZiUiXrQufg/gMg2g=;
 b=XQbRrFzekIAVrzzlcwgw7/01zGCJDf4Y6MqjH1hRCq3WfqGg5bNtfPApcoY3tJKAEt
 ZGN+EB7uxLhVtD2xyr0uwzJhfhh+23nWQlxC1D5BtLOtWEUfH4vl2FSjjUNinEMODjLX
 7ipc+YQNUYABp/+HsljVobrR9p0YH05uZteEKhuxkV3QHtgSd7DtMX3RDuRdLtSexI1L
 iJEZjyVpOw7M6uHgw17bHMj5LhwuZa2zOPjLuy02y973Gw6eJ/6DnZvbau/7UeZcy0dS
 woHWu/XsWwWSmSHbjwJghYp1QtJtZWU1+gKV/CcWH4eXlCl6W5Kjrrbn/mayHxQrZEM+
 Lx7g==
X-Forwarded-Encrypted: i=1;
 AL+hErGN5E6vz70d7+5xCKP356OWz/KiixeShSak8pkAOYnM99pivFoOPAMoXpmW98OynlzT2MM/txE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8Mz4XbS3sXr0Ar9YScW3+h3pThmCEmlDzByp4JlHvwVIE4UZyD
 nR/yNAqjbyKF0YHFHHod8xcVAyXYO0H8Xx4gr3u4y59cFeu7l7EGyXbc
X-Gm-Gg: AZFdTZerQue4WNjrKB2RgboZceK+FEqRNmK5h562RaMlwaIBb7k8RWvUFTEA+LGESw0
 M9bRL+1pprYJd7rNOXXGtNjVVY6vBrPsyHvXTTu8VXXys1WolFxzlQ34vRE06MIueRnLlcbRdnw
 e5X+DtGrl2dKXib+vyML2fcAaDt1mHSzoW0FOGnCYXjThCck2C4bQji/t6/qwOk8WML9uWsCTb4
 3uWMf/aEBQKv2EbAoK/u47id/27CLwMUfd+YabjlN8Onj7wkADSJ94P9V5VVDtI1JrsA3F9K1Zm
 mMzMOwPXDgKbHZ+iKyojUe3aGMY9gfEmkUt4+fhMcy4Kvt7U8s8aazqfATz12psP6yV10+4FuQG
 i8xWtc9CcpQCsQjLN1aYZroefaXPLsy6GkFNGBg24egewQVjIY52PrBW4tpREs2X6hswt3H6gg+
 oOlUyjCLtd2ccrSTavt+0Y4u+iSVMYxVcN5BPIY5V5fYKzHyBRjvhRvg+FUHfun1p5gEteSwJeA
 V/jVxSPegDwPauLDeePqF2cyXq9E0HIKCPD9h1ooq5KCatfI/8PdB2IpheEtQftwx/UZGbAWV3D
 NvTNstst/Fu63Npk0zEqnD964y9kei1BKa8rZQvYCMga911bwhGKkHbKoght7qKmFTSyuaaSuwJ
 5ANKo9X1S4r6lXWDgaach4ZXDBJ2sb+176Xy938BiOCoUo2lmQTnUfI/2w6WNz6SCTlH3fqofRh
 6VY2yIEnaBbqh4mNv2hJ5RGKcAPsGbrg88YJUbb0sfou3UQtheKCdNDoY+3nGHE2SpkTAYhDQ4F
 /I=
X-Received: by 2002:a05:6820:f02b:b0:71a:f4ed:7027 with SMTP id
 006d021491bc7-71bf1acf84amr6885132eaf.2.1796561009470; 
 Sun, 06 Dec 2026 04:43:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:12 -0700
Subject: [PATCH 15/29] mtd: nand: sunxi: reserve the terminator in the free
 OOB layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-15-0b50b0d379ec@gmail.com>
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

The legacy NAND core looks for an entry with length zero after the last
free section. Counting ECC steps instead of actual sections can leave no
terminating entry when there is a free tail, or reject a valid layout
when several steps carry no user data.

Count the sections the selected layout will publish and reserve space
for the terminator before filling the table.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index fdaa3408252..b6d6ded5ae3 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1767,6 +1767,7 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	struct nand_ecclayout *layout;
 	const u8 *strengths = nfc->caps->ecc_strengths;
 	unsigned int total_user_data_sz = 0;
+	unsigned int nfree = 0;
 	int nsectors;
 	int ret;
 	int i;
@@ -1866,17 +1867,28 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	}
 
 	total_user_data_sz = 0;
-	for (i = 0; i < nsectors; i++)
-		total_user_data_sz += sunxi_nfc_user_data_sz(sunxi_nand, i);
+	for (i = 0; i < nsectors; i++) {
+		unsigned int len = sunxi_nfc_user_data_sz(sunxi_nand, i);
+
+		total_user_data_sz += len;
+		if (len > (i ? 0 : SUNXI_NFC_BBM_SIZE))
+			nfree++;
+	}
 
 	if (mtd->oobsize < ecc->bytes * nsectors + total_user_data_sz) {
 		ret = -EINVAL;
 		goto err;
 	}
 
-	layout->eccbytes = (ecc->bytes * nsectors);
+	layout->eccbytes = ecc->bytes * nsectors;
+	if (ecc->mode == NAND_ECC_HW_SYNDROME)
+		nfree = mtd->oobsize > layout->eccbytes;
+	else if (mtd->oobsize > layout->eccbytes + total_user_data_sz)
+		nfree++;
+
+	/* nand_scan_tail() also needs a zero-length terminating section. */
 	if (layout->eccbytes > ARRAY_SIZE(layout->eccpos) ||
-	    nsectors + 1 > ARRAY_SIZE(layout->oobfree)) {
+	    nfree >= ARRAY_SIZE(layout->oobfree)) {
 		ret = -EINVAL;
 		goto err;
 	}

-- 
2.53.0

