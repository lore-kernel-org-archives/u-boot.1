Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFA0606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y6VipMcl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX7XgVcN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F4BB81FE2;
	Thu, 10 Dec 2026 23:10:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K4EqxJzNX0ul; Thu, 10 Dec 2026 23:10:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0252781E7F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944205;
	b=fJyzLuWubuUpK1BPgPeqiN3F0Dcyoh74WB5iMK5HJjcltvDiRm1rQe68uT3iIRbxlDWO
	 b+KGSVGr/7qePy02RBV6nT62i1J274bjJy5jDfgHhMSm+fhX1sItgq+p/7MRUXRn1UDkD
	 Od+SgNJMKy4EZ5uBx7/hPD4L6Ai3NGpvJ+2XGvZiL05pvEeFzmnOV3TEck3a9WtJ2KsnR
	 9H4AnDzeDhTZ/Cc7YO+pxhyiL6bUjcArB00uCHKqhtqKJDYThxSsBysf3JdAklXgmyFGh
	 saGL4lhvR/v6fwogCJjmYKrKqGJbsS/jQLsP9IMbFcOP7rBFNI6ZAR1BkY/MG1j2jCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944205;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0lYV9iOj6qUTCk8djCUWw+2NvN3ZXulYZiEh9KgCex4=;
	b=cbv0/V02gMLD0HlPKUpyZQGPG/WgvO0xL8fwGUZlZ4KU/B7mh8B7y4H7PNsuv+1lkoD3
	 mCd4hoxddNcu9px6r6C6xV6K7x7tFYGjMWDnQJRICWKStaVQ9j2TzKN2zHFZhLUEGq2EG
	 dbbbdC1eMUU7rHqnlnQlqE2wPxldwy2sULWbi6F3SvoqXWBtg/nXLKPUO/KqVjJMiuBrw
	 jXZ2HxZehC8uW04dVq4x7EkHiEFAQdVi3O4qUjnpZw3fpDWGsavnUgfX1wv2UoQWS7Jrp
	 cLpbJ3bShUOTSs7oL6wHlJeGgoJ5ncagMNu6Te7QVty8E4u4zk/Ni7xgLCypQlwHQyw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hX7XgVcN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944205;
	bh=0lYV9iOj6qUTCk8djCUWw+2NvN3ZXulYZiEh9KgCex4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y6VipMclTxIs/tNjsqx85E957O5BcUYmRfhKq75t5i0rT5Q+DjBe90k1KACoMP/Ot
	 0XFQsFcajcSSBlOKCZ+Ct46GX0TXDQIxMdKBVAE9JKaAhqI5rlknoHbH1qXscEp2Nt
	 R/0f7ZUTllsWwCZm5WJez2eVUHUK2lnLfi2pfAlnKHlR+FoRwp4BsvPHfZlC38qjYw
	 L72T2S5fT3f/Ysly2LSuGd+UQEJYedgodDoJkkgTs7WKOSoNST/DXtqOB8bFw0bFKg
	 nb+KNj24Kww6U8TRYE+HoP0BG+/nyIk4rOwnv0tmsAA/6SffqIqQav9tn7OJdMcXz7
	 vkuzq3k3DFnow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0252781E7F;
	Thu, 10 Dec 2026 23:10:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 687C9426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 564CC82046
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I74b0IPGUJqn for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3F5A82048
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2d; helo=mail-oa1-x2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hX7XgVcN
Received: from mail-oa1-x2d.google.com (mail-oa1-x2d.google.com
 [IPv6:2001:4860:4864:20::2d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C3F5A82048
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:41 +0000 (UTC)
Received: by mail-oa1-x2d.google.com with SMTP id
 586e51a60fabf-4877837890fso104069fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944180; x=1797548980;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0lYV9iOj6qUTCk8djCUWw+2NvN3ZXulYZiEh9KgCex4=;
 b=hX7XgVcN14CB5a/omBL9532n2bhPRZbVSkL9IQ0+FlTAlr1tXsFl+CMaoaiFF3Lk3E
 QP0LVIkyutbsASQq0lDNugbC40kW/3PQlGJdvbn+tgcZAWl2zyPluT1ba9bAALWw9h2A
 OMghXRHEtrd8XZdMOlItV3UA6b4O7nGmY86hLwy67GLiXHhhI1/ckiJ8LdmPOGHPoE6s
 F5IZMvjyNbyEu7PesB95gd9PFJatORMjNWNzwM2wtQVTM9zq1bOO8y8lbU5scTLEhzVP
 wMbTrtjOjtZBnILz+5vWAfZA/yC3iKlnT+r732zzOPjgQwPESPISWqUQrSIv8jKIJr4/
 YWOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944180; x=1797548980;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0lYV9iOj6qUTCk8djCUWw+2NvN3ZXulYZiEh9KgCex4=;
 b=12TXSppIvbZM/xVkyzSuuI+6U/o16qIKIzrFgCpTfphhuJY/6nXoVUiO9rXsITUHcO
 ugJ9N6CKelV62H8YGrF+i6eXKYP6/1/vKdK45DpPc4WkGXAxx3aAaJIDSJNvYZNIauvk
 oUAPZ1QGHMQYAbXJCjvBbFB7qzLcbNQsYMYNOUGaAByAz6PdC5y1lcqDOcJ5fmlH8NtB
 AFZxUdOGHU+xAWz52O8ap9BOPTmCStxD1Pfwh2ne2GblvkZnQ3wT6FFuPA9wu9O/xefX
 uhnv9I0TlD7c1Ij9la4zR90LkzePmZah3fjG5Cru5DivNiMZhl6ns4WNjcUk2XAEK/aI
 zp4g==
X-Forwarded-Encrypted: i=1;
 AL+hErEKeuk/GYoRXPbyVZHmy1q9ULzyUj93uvDgTNuSHRyOz3QuQeWMhzPWsQzHjuBQTJxtJwd3qbQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+hPU1xQztZbzqZ/07w6A9GqBjx6UkMif6m3CssdnOa6Ncn3IUA
 Ri2LoT7qPxN+YzPEl70W+I/GfAPdCXnmS/ZjJLa63aLagJuDCyEjoDuV
X-Gm-Gg: AZFdTZeacxQeJGYF/49CozBb2Nsl/pSmGch7NzdnItVOYdudFy52fuGZco4OO46DOlA
 n/vSgpyneP4lr2VFIciZDLUVnNH3yQPvzrP71FHu+5Gym++aIavSOllzuVuXUJaMdqu39w9LIJ7
 Sg3Dmsm5w8F2dRNCBs2qlACsn+jYDg26DGvnHJFkYqPqV4ts8RPfr5oKWQM8sBPdFOdxOgaBgtZ
 DcU6DfbY1zPCrfBbXc1hXM5wYSjB53mqRpH2iMxxOoUTK8SY2Nu+p2JpXwz2+Qn2+YOOolF3Dfs
 71h+zD3wYmc7pMtIdOv6k+YXoLMprWtZjXX8UiXKLncC/mtOzbBngPPI/bLoBUBsE938nfuuT8c
 ikY+Pw9rxH6fhD5EG7QXan1PcT5HLH3xr43d/8ix/sUzYcoVfJBCIS7ECA8CYYkwMzgfg1Rrznj
 FYfZrlzOP1dOg/mRK/1UHQdJUWXNQQrVkkm+k/FaytAfkGlfDjr6N1bZcgBNiREZOMvpI3Jt01A
 d28NZaOfxDvnHvvXl1u8Y9plKKFiUGnZfRzAKHgD+OO1UOecMEQjx1hbe5Y7LbA36cfajvwCPjC
 NyhYUGjMsvueU3llv6FGB84wb64qe5GwK1wScSsgD19ZI0wgPR/ve9ybKp0miI8ZObYTzTLr6SP
 RUU9ADPYVFzd9LGkSB0FSV0rQstxlKvKRMsNCRSndEov8uwEkWFppstJBJACZ99jb6PdirC4VRm
 Xhm7kwjIgJfZiv6vDWQlZzME4phiunFPErB8lzW+BCi1hBxATQih/0nFzMlcaseilY9C4/6j9Fr
 7k=
X-Received: by 2002:a05:6808:199f:b0:578:df6a:2658 with SMTP id
 5614622812f47-57fc631d5camr1152114b6e.38.1796944180501; 
 Thu, 10 Dec 2026 15:09:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:23 -0700
Subject: [PATCH v2 21/29] mtd: nand: sunxi: select the protected OOB layout
 from match data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-21-d1da81f81c67@gmail.com>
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

ECC strength selection and page setup must agree on how much spare
space the controller uses for protected data. A10 needs four bytes
per ECC step and historically reserves two more bytes when maximizing
strength. H616 reserves the first four-byte word for the bad-block
marker, then assigns the space left after parity to the ECC steps.

Select the reservation and optional setup together from controller
match data, as in Linux. Keep the selected strengths and byte positions
unchanged so existing media can be read with the same layout.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 48 ++++++++++++++++++++++++++-------------
 drivers/mtd/nand/raw/sunxi_nand.h | 11 +++++++++
 2 files changed, 43 insertions(+), 16 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 00f438a031f..420864f7f30 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1726,23 +1726,34 @@ static int sunxi_nfc_ecc_steps(struct mtd_info *mtd, unsigned int step_size)
 	return mtd->writesize / step_size;
 }
 
-static int sunxi_nfc_init_user_data(struct nand_chip *nand, u32 oobsize,
-				    int ecc_bytes, int nsectors)
+static unsigned int sunxi_nfc_fixed_min_user_data(int nsteps)
+{
+	/* Preserve the ECC strength selected with the legacy BBM allowance. */
+	return nsteps * USER_DATA_SZ + SUNXI_NFC_BBM_SIZE;
+}
+
+static unsigned int sunxi_nfc_variable_min_user_data(int nsteps)
+{
+	/* The first protected word contains the bad-block marker. */
+	return USER_DATA_SZ;
+}
+
+static int sunxi_nfc_variable_init_user_data(struct nand_chip *nand, int nsteps)
 {
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
 	const struct sunxi_nfc_caps *caps = nfc->caps;
-	int remaining_bytes = oobsize - (ecc_bytes * nsectors);
+	int remaining_bytes = nand_to_mtd(nand)->oobsize - nand->ecc.bytes * nsteps;
 	int i, step;
 
-	if (nsectors <= 0)
+	if (nsteps <= 0)
 		return -EINVAL;
 
-	sunxi_nand->user_data_bytes = kzalloc(nsectors, GFP_KERNEL);
+	sunxi_nand->user_data_bytes = kzalloc(nsteps, GFP_KERNEL);
 	if (!sunxi_nand->user_data_bytes)
 		return -ENOMEM;
 
-	for (step = 0; (step < nsectors) && (remaining_bytes > 0); step++) {
+	for (step = 0; (step < nsteps) && (remaining_bytes > 0); step++) {
 		for (i = 0; i < caps->nuser_data_tab; i++) {
 			if (caps->user_data_len_tab[i] > remaining_bytes)
 				break;
@@ -1759,12 +1770,22 @@ static int sunxi_nfc_init_user_data(struct nand_chip *nand, u32 oobsize,
 	return 0;
 }
 
+static const struct sunxi_nfc_user_data_layout sunxi_nfc_fixed_layout = {
+	.min_user_data = sunxi_nfc_fixed_min_user_data,
+};
+
+static const struct sunxi_nfc_user_data_layout sunxi_nfc_variable_layout = {
+	.min_user_data = sunxi_nfc_variable_min_user_data,
+	.init_user_data = sunxi_nfc_variable_init_user_data,
+};
+
 static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 					      struct nand_ecc_ctrl *ecc)
 {
 	struct nand_chip *nand = mtd_to_nand(mtd);
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(sunxi_nand->nand.controller);
+	const struct sunxi_nfc_user_data_layout *user_layout = nfc->caps->layout;
 	struct sunxi_nand_hw_ecc *data;
 	struct nand_ecclayout *layout;
 	const u8 *strengths = nfc->caps->ecc_strengths;
@@ -1782,13 +1803,7 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 		if (nsectors < 0)
 			return nsectors;
 
-		if (!nfc->caps->reg_user_data_len) {
-			/* Preserve the fixed layout's historical two-byte BBM allowance. */
-			bytes -= nsectors * USER_DATA_SZ + 2;
-		} else {
-			/* Reserve the complete user-data word containing the BBM. */
-			bytes -= USER_DATA_SZ;
-		}
+		bytes -= user_layout->min_user_data(nsectors);
 
 		/*
 		 * Once all user data has been subtracted, the rest can be used
@@ -1861,9 +1876,8 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 		goto err;
 	}
 
-	if (nfc->caps->reg_user_data_len) {
-		ret = sunxi_nfc_init_user_data(nand, mtd->oobsize,
-					       ecc->bytes, nsectors);
+	if (user_layout->init_user_data) {
+		ret = user_layout->init_user_data(nand, nsectors);
 		if (ret)
 			goto err;
 	}
@@ -2416,6 +2430,7 @@ static const u8 sunxi_user_data_len_h6[] = {
 
 static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 	.timings = &sun4i_a10_nfc_timings,
+	.layout = &sunxi_nfc_fixed_layout,
 	.has_ecc_block_512 = true,
 	.nstrengths = ARRAY_SIZE(sunxi_ecc_strengths_a10),
 	.ecc_strengths = sunxi_ecc_strengths_a10,
@@ -2432,6 +2447,7 @@ static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 
 static const struct sunxi_nfc_caps sunxi_nfc_h616_caps = {
 	.timings = &sun50i_h616_nfc_timings,
+	.layout = &sunxi_nfc_variable_layout,
 	.nstrengths = ARRAY_SIZE(sunxi_ecc_strengths_h6),
 	.ecc_strengths = sunxi_ecc_strengths_h6,
 	.reg_ecc_err_cnt = NFC_REG_H6_ECC_ERR_CNT,
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index 8ff111c0820..74c7282a4a8 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -184,11 +184,21 @@
 /* H6/H616 support at most 32 protected user-data bytes per ECC step. */
 #define SUNXI_NFC_MAX_USER_DATA_SZ 32
 
+struct nand_chip;
+
+struct sunxi_nfc_user_data_layout {
+	/* Space to reserve before choosing the ECC strength. */
+	unsigned int (*min_user_data)(int nsteps);
+	/* Optional setup once the parity length is known. */
+	int (*init_user_data)(struct nand_chip *nand, int nsteps);
+};
+
 /*
  * NAND Controller capabilities structure: stores NAND controller capabilities
  * for distinction between compatible strings.
  *
  * @timings:		Controller-specific timing characteristics
+ * @layout:		Protected user-data layout used by the NAND driver
  * @has_ecc_block_512:	If the ECC can handle 512B or only 1024B chuncks
  * @nstrengths:		Number of element of ECC strengths array
  * @ecc_strengths:	available ECC strengths array
@@ -212,6 +222,7 @@
  */
 struct sunxi_nfc_caps {
 	const struct sunxi_nfc_timings *timings;
+	const struct sunxi_nfc_user_data_layout *layout;
 	bool has_ecc_block_512;
 	unsigned int nstrengths;
 	const u8 *ecc_strengths;

-- 
2.53.0

