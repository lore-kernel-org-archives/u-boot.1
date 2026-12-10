Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6043E606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kLbhWHMd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6huDes4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3ED3B60BA7;
	Thu, 10 Dec 2026 23:09:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 67_wxdOGOsHT; Thu, 10 Dec 2026 23:09:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 817AD60B7B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944197;
	b=YNBM7dVHEewPIfJbSILb3Fw6ubktow16/FS8Utk0st5K283CNKhcYwLIdebM+WSdR9mS
	 5dzuL1IX1NAhbY0CMeZQNKbwGcU/Hutqn5eAYJkYRbP1rE8ud7ATSXJOONU2050ONq16H
	 twKjT1rbM1goFym8HmW2ibTsrUL+7syJ/1VbEJ3WmzGjSpswFRQx2sZ+pPG1Zpysx6pGs
	 5hTweMTr5nr4aCYK79i5pRz0Wcs3hT4HKUxZVjmmNddfUjSZ9ZOwvuaQVPV6Mdu4WR6g4
	 0rWj8fPJPv5Qc1/gyTL/w7c4lpLQZjsoSm4aYQOxUXi2ZpRHT9ygNw++A1RjEg3v65A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4C35/MEOLCLvJPE9e/RXBm+q00Whl8ugK7leYIhP5FE=;
	b=OnGc1vSHmE+/5dn8hx1ZdsB9rI5xFm4981EdSdHDiqi8+59pAc9qTshqwAebS7h57bSQ
	 M9Fff8pETJHl30869DT67bh6HZ06EAZFyl7+P6UpNg7BM6WdQD8+m5KlCiq1R12nCClRW
	 kp7ZJaxADNq/BJLTuN6iKrHnlgtuoyTsyDTvj2cDQB9RoPNsgWt0a10kRmKRL9gNwZHtd
	 sVfHCxrf4gHhbY5RDRXJSKz8LIk6IgZpc3QLG5nf+6MbHFlb4mFLzbKFn5p8taVls2CMu
	 T/jdk8HYlYuu/34dQh7FQV8IRioOgWb3pp3A/bSFxLot6lbRUbB6ulTWFvKqSHo9dgA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944197;
	bh=4C35/MEOLCLvJPE9e/RXBm+q00Whl8ugK7leYIhP5FE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kLbhWHMdDPnkmW9qPahFgvzgwcPGl1kuqSpFvS+xv2IVpwYrtrNG3rOy0r+NuRxnS
	 K9kS4Vmxcv5utIThW/+Y8RdrgbrSJic42as3Rkz3SrQEzLjM42MiKk6f0Gqwf8ik0W
	 vsS7+HhX5heCJjhwwyE/Jgju5pjtSxuSVFxl+iRPWRyvA0O9lnZzLpMn1Zir9+0h1U
	 vdqKZdSu2iDurU/nCesJz3C4K7r5o0gI7bpx1NCYmVDoWV38wjWthwHkBXseGDicwG
	 n0MX+eQe3GAGmrdqisaqgjdHOFXyUwhwuASGA13jQrC0hTYyvKLObUk/sGJVhal/y6
	 7C/l+SHCfs6FA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 817AD60B7B;
	Thu, 10 Dec 2026 23:09:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B968D325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B716D40658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BP9XVpWO1tr2 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0A05340149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=G6huDes4
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0A05340149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:38 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-4adea5b7a2fso70570fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944178; x=1797548978;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4C35/MEOLCLvJPE9e/RXBm+q00Whl8ugK7leYIhP5FE=;
 b=G6huDes40b+OLrMGA0o8ReOfGAOdGl2uC61zC2IwjVafEHuSX6LDrcRGdWDfSk3yw5
 PN0MBRLdZi6rI2Mzaa20iqeOPN2qNtmwYy+n2DWAub8b7cUEglWhPjMpWk/QhXtvvyuB
 fnn2oTehuBAc35EdCmBY6B6mICFV2rvCf/cMORuPetG6Bk5eSFLZheYzHGHGz0NwblKn
 rRFyMUVuqvz22tdHqOfqlb0hIRQGhanJQ8RCz876GzGKb+vZTYCt1Qu9MdUWatK8LNqe
 xEay2f+PAldr/eFsOSDtT29NqxsR2MP5h5BK4lcB/j0Z8VBpqVPlhaERQccnavBGvzjb
 ztjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944178; x=1797548978;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4C35/MEOLCLvJPE9e/RXBm+q00Whl8ugK7leYIhP5FE=;
 b=jrteUc0ESPAmgJH4sTNmX0nRRVc/b758swjRFklE59Rb3o4mibT1ay5ZOLXmPm4WKl
 wUTCj1nWsJPJ/BJHGYntKRdB7B/cK5uQfWfVkVMkSbTnIaIW1y5dnqWZgh4XoIj5KXvJ
 +7ygs1pLnjalTipd+Q+3tvhsmeFner5+cN/KkNlBjlENcctRXw5hSEElWe3oRKrohZmS
 95cjDNho3ZbBZdFbc1PskZdCkynzY2oNcFsKcJXoWQ6TsXiYkH+I+aY/vDS+gl2+j+3L
 lzU04VT/rXQKrr8xrxAMTOuSY77KdU55SbKjwDlpgY0WM3az1AM5lWeIlMoGeQz7iyUC
 TGig==
X-Forwarded-Encrypted: i=1;
 AL+hErHGl31v2DxJC+2VuiVi4o9Ugsvthq/JvDYUFtdogYgL1lg9SNPKLCTakMbRqwkg0QMhv/+TFgM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+UB36/7pszWYicCRISmXHRrPNwvItP6HnwEp1P5eZAqNBPdQs3
 VpCga8uEyn0jcRXURFrOGHkt9sFA64WcKyvkspz8VH2dJ8BA/4H//kiz
X-Gm-Gg: AZFdTZef215XakLTM55rUQ18tXGLWMMfwdBmYZRD7NSbAzXBu6ASvwcTBbzpyvHi/yx
 0D9l9Cmgthhs0sOKV8iZzJjbjXFYtBh0UZHMC+9dj1nC+A7gKw+ZmjnRHXzkg2dLhhBsb2u43pi
 vKqhxe9kZ1lx1s9yP9ywdcYpWtqnA1/ITH7d+VeRBJgGPitxYht/jBo+NE9EECVW9N5Iu+lwikw
 OQi36dkl8UDGBbsbpm6hGEl43vmAg5VqItSYiLGhHkpqQuJQh3GBNDpKFefmqKPEGk/vih+tQAH
 jjiGT+6cZdb2i2vcGAyWryKK86nmmnaKNaUiMJt/ZJaNcKybd/ukisiWQV3RZ6NBfl0r+Vwo/QZ
 wdS9cT8dXmNndSKHlhuYVmGgYNUpTNMUD7ZrrW4ORYOT96/4q7CfVVoynYkKpEbP7GvatkBMLTy
 Kat4SC9zhV9Vuyoiu+dU6/qUXe5ZWkpW+mnvt0d1jVB+fISPn4HIUvudUDcKlzq8YpMaB3e7SuX
 IvYVOA0RkpvZdLPzYgqkgg91uPBdXck09BuYUlDvdQaSXxMQdF2XadATMSnaS2Q+xgd8H/5IzcM
 vXAsb8Ife9idfACSnIXlB9hCe5ORk2/cwoCtDSPa19R4mN07fUnz3x9AO+zT4EczZfyqRJ0EwCe
 tVBdWsvadxFzA6rKPPXwSbZCZcrVn2sy8cwyvPv+RxVcxXQ8GKe+vyExaqQqOS54bVCZa1qnaKk
 1hGI4aacaGkIG9gS58zuohI9ALgyT7qU7+jJYqZllfSbE/9r2jfR6tkI6GBc55KbRqXlKctcL80
 DU=
X-Received: by 2002:a05:6808:1a16:b0:57e:99f8:c5b with SMTP id
 5614622812f47-57fc6385594mr828429b6e.56.1796944177801; 
 Thu, 10 Dec 2026 15:09:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:21 -0700
Subject: [PATCH v2 19/29] mtd: nand: publish a device only after MTD
 registration succeeds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-19-d1da81f81c67@gmail.com>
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

When the MTD core cannot register a NAND device, the NAND command can
still select it and the probing driver sees success. Register with MTD
before publishing the device or counting its capacity. Restore the
original name on failure. Keep the NAND command usable in builds
without the MTD core.

Fixes: dbe29e36a4c2 ("mtd: nand/onenand: Register mtd device upon device scanning")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand.c b/drivers/mtd/nand/raw/nand.c
index 36054492e18..327dd7d4859 100644
--- a/drivers/mtd/nand/raw/nand.c
+++ b/drivers/mtd/nand/raw/nand.c
@@ -55,11 +55,12 @@ int nand_mtd_to_devnum(struct mtd_info *mtd)
 /* Register an initialized NAND mtd device with the U-Boot NAND command. */
 int nand_register(int devnum, struct mtd_info *mtd)
 {
-	if (!mtd || devnum >= CONFIG_SYS_MAX_NAND_DEVICE)
-		return -EINVAL;
+	char *name;
 
-	nand_info[devnum] = mtd;
+	if (!mtd || devnum < 0 || devnum >= CONFIG_SYS_MAX_NAND_DEVICE)
+		return -EINVAL;
 
+	name = mtd->name;
 	sprintf(dev_name[devnum], "nand%d", devnum);
 	mtd->name = dev_name[devnum];
 
@@ -67,8 +68,12 @@ int nand_register(int devnum, struct mtd_info *mtd)
 	 * Add MTD device so that we can reference it later
 	 * via the mtdcore infrastructure (e.g. ubi).
 	 */
-	add_mtd_device(mtd);
+	if (CONFIG_IS_ENABLED(MTD) && add_mtd_device(mtd)) {
+		mtd->name = name;
+		return -ENODEV;
+	}
 
+	nand_info[devnum] = mtd;
 	total_nand_size += mtd->size / 1024;
 
 	if (nand_curr_device == -1)

-- 
2.53.0

