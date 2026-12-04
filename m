Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043CA606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q3NhfINC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaQ9k7/1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D198E40ED8;
	Fri,  4 Dec 2026 18:15:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5bH5LDlyQnuN; Fri,  4 Dec 2026 18:15:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DCCF40E5B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408123;
	b=Xxq9iy6My+/37cyccVhuxyMM2D4cMlb5DpVOF9GxLKfob8l+FtrFcxblZZBOkN6KexEd
	 kddsgwtALIoQfHSErUhvTlOXFj1ZRvzKSLN/BbRVTCXOAvBa4Ex5vjCKh7YVN8T8SL5z4
	 eRCPh4R6uffOZOQroplEy5zFcN4ki/82N0zlmiBebc8lSXrJIgxEmNT5OSKND4RaHhH/a
	 SPJucxPIoBYxEScDK7NDKfVv5Dj+RlOrBp3jaWbm81cfpLUeGovZrMYENp1vNrSyKvi3g
	 CLZDEMctzvCjmR/bK3sxPj3IwSGAwin2MlGWamBs5zxLmcVml/6XcCzjKqnzF9PDwrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408123;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NE57hZ0DgABiTnmGpYuFJZkSTrNcaKFDiWN4vEiqZ84=;
	b=c+gXlO9fuBIGkRt7+/Zgdh9JtB80vDChMCU+eKGVRklIwa8fpPoYBlpH+Qgj9JrmHwpG
	 jZzW1rYGg5HxXecymGWlvCvVVBFkJlPtSOCbuOJvoWSPa9t88hZ/8iSjIU5nR9FtDC1XR
	 xUxM5T5wGsEAImPIdNj4MEBK/vhdOZUE9xdKtC47SLdLqi5OrGMCMlbLuIycX5LbqDsvA
	 QAkDN38tmX/gomrRsp6Nk6sEezPDNUeJgJOPNSGUT42/V8lGH5xaslKEiT6Ngj9Qfe6SS
	 pBXlwsucSaMoVWg+DWUzcaOx5blpt213t7Be1KWY02t/lpOolFe6xodkhMRgRvVMN0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408123;
	bh=NE57hZ0DgABiTnmGpYuFJZkSTrNcaKFDiWN4vEiqZ84=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q3NhfINCW1U9hf0HAo1Wc4/qO9C6uy2v1886Fpb7DWWswOrKkjjm5bFCzix+hfr29
	 O1sW1wfRkQbUt7MN6deI4BQ4158dSFKjTv4+rvUd6Hmg+xsHXFhvcG+R3Vco6tHVxJ
	 0Lds/c851C347gdL2tPv4xfT+RQYCypZ3kzd7h/zgWNralZy1fhxm0PElgwfbSR1Jl
	 opg0k2Ht2ypGO91i4KtqnLGFlCE9bAIdi+4kU+3xiIPmFSvN5R6ElFL/s20kOZxfu8
	 +VfkRdPIoRXsjf9B6BohR312DEP416M4+g3EFOaGc+G8GcevtUPSrGaysudm75PeYU
	 wVfetcKZeUUoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DCCF40E5B;
	Fri,  4 Dec 2026 18:15:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8553B158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 773E061BE2
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dS86OvEuzZ8z for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:03:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8E4FC616FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=VaQ9k7/1
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8E4FC616FA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:35 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so6876605e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796403814; x=1797008614;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NE57hZ0DgABiTnmGpYuFJZkSTrNcaKFDiWN4vEiqZ84=;
 b=VaQ9k7/1ELtC7ytI7CEMe7btRMZ1Qjqoni4AmiwrCxVK1tPJjitiVR4ac8IFtuDgL1
 x1PBmbvGSbineEKotbI+Sz//w82O8ixNkbt4Vk0jVEqkmfFQnq8hzNcwCWyhzm3sUluV
 ba2YH5PuOZYzAXp1fC1G/OrMajWhldQIkmsshAjso2ZnqROs7bIEUHlT5MYqfT47MquT
 mEDo6qZsAxW51bUKUdpkrqmQYYBHTFarTOenzl4+ThwTuGP9//ydGT3bO8jRhOOJFqk4
 qtnzqEpQl/k+BI2aFaHfDlH8tbQsSlp6gBiQMjV0izU0w4L0T1hbvB3o/x+Yo+4qLYYz
 tJ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796403814; x=1797008614;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NE57hZ0DgABiTnmGpYuFJZkSTrNcaKFDiWN4vEiqZ84=;
 b=1EgISeTyjwy7O0UadSMSXx79dRlredwbPgswsPfyVCuKMsBA0CPT2mXNZ0Rh3pL5Fn
 DGPamTJlBXgOxHb6oF9ts0Ze8tsIUZe0yxAqcFyDjQwOt+8yuoGn+pk21fe5Ph1dkmZ5
 xVt9MTQlqO9gff50jwK9FytO4kJX0xL6eCg9NzYm09aUHDkYpqAv1vhslwnzDC2pL6kT
 joB2Ac8H7SgvLv9/0Cs3i43QVH2t1ZSGT0qIFatmpdZeJJ4lrRlftRMCTi3Tv05I9xX3
 x7ocK8U0INk27EqHuOSQOOGwkm46LcR/t0Q8/N/ru5mXJB48xSZa3nRxAL2hbv2e0R3Z
 U0wA==
X-Forwarded-Encrypted: i=1;
 AL+hErHEEfjWj/uxQXZuumHRCPzzf0ZUjEXhZrcYtcil1p8lv/06RtKi6nb9uo6xHtiLvEdO3FNA4o8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9FHFGz6bd8I4SnfBHWEvk5TJzI53wtc1qtgWgx5ez+vhPZTXjO
 shd91bNc1K+RIiMos89Wq17l/mpnSVu/G2muC5YZONsU1vw/hqDAHXCx
X-Gm-Gg: AZFdTZdY/yrtEBSeRxAnoDwUqKOq/WzEJl505BFGWuOflJJP9NZk+YmFnS2pplXSZya
 kV5ZjZh2fHu9dkBDoc9n9b4gzPE7INgWW6uiPJ8p+Q2NL2mPgEThieOO6M8pzgDC1vMjd9bXUCP
 zApPvARBMeMzPbghPu4/zqgGrdYKE9ttegoy/IyQVyDsEx6lPF5B7wq86UqmrGZdOS+/e3Ei/zq
 zLXl/xKED8bldDiwJKGG7znAaYvBDA3EX92FEVR7ILin+raWDHr+B3E0l7p+epycNtyDIdbs1VB
 BiuhjYv7FJ3Z6U+F1s9A7V5XudtUbnIwQxKnguzTHPyjqZt//fTdSdhzF0qzwsMs+NIm/RGXaPe
 PaBobKc0s/3My/MNnl3hNSe8Db3DuJaKPUdGxE8UI5NUcLmhAaiFvhd1RG9QrTBb1GL3rL0dT9/
 FXF+qQhH2dUd7DhgBpc+nlJVNzCUOQXCMiSUaNNAPBhi39B0GNx1ZkeVkuhd29jQl6Aas0MbSkG
 aFQ+rIsRLt7Ilz48G7jIRV+Pz6vYap7WSPruCyiBehVadLunzJVTZbdifRk8G6QJM6kQy8desL7
 KjWhd5ZjfLtzHqUSO0h7gkQHt706g/s1EcL/+x8IzGHXA+3p7qGVI6TAkDhMY8n3ZgoR2N+5Uzg
 M/Rc1SfdxzmRs
X-Received: by 2002:a05:600c:354f:b0:4bb:be79:2d with SMTP id
 5b1f17b1804b1-4bbeb8cafc3mr54635565e9.12.1796403813953; 
 Fri, 04 Dec 2026 09:03:33 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm124705105e9.1.2026.12.04.09.03.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:03:33 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:03:24 +0000
Subject: [PATCH 3/5] mtd: rawnand: sunxi: Set nsectors before use
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sunxi-nand-fixes-v1-3-b84f63a15fb2@gmail.com>
References: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
In-Reply-To: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
To: Richard Genoud <richard.genoud@bootlin.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Hans de Goede <hdegoede@redhat.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796403805; l=1482;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=rSQ5kHKOZpdWefRh9zR6tt9gSCAdcQ2MPBc0yiXKavw=;
 b=IY2Ew78t4frSZVUSPp1JttxBD3lIMvIADutRA4PRfDRv8MUviEHzp2V59uDJ/AY4mYHz2ikKa
 /2fwjeWa74+CD4dwvw7GN+w6aAy+HuuUX208h4YMfD3z0n5W5DyjbC8
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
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

sunxi_nand_hw_syndrome_ecc_ctrl_init() checks that every ECC step has
the same user data length, so that NAND_ECC_HW_SYNDROME can refuse a
variable layout. The loop runs up to nsectors, but nsectors is only
assigned further down, after the loop, so the check runs on an
uninitialized variable: it can check no steps at all, or read past the
end of sunxi_nand->user_data_bytes[].

Compute nsectors before the loop.

Fixes: dbed35acee32 ("mtd: rawnand: sunxi: introduce variable user data length")
Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 7df41812ff4..27a67d3aa2b 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1658,6 +1658,8 @@ static int sunxi_nand_hw_syndrome_ecc_ctrl_init(struct mtd_info *mtd,
 	if (ret)
 		return ret;
 
+	nsectors = mtd->writesize / ecc->size;
+
 	for (i = 0; i < nsectors; i++)
 		if (sunxi_nfc_user_data_sz(sunxi_nand, i) !=
 		    sunxi_nfc_user_data_sz(sunxi_nand, 0)) {
@@ -1669,7 +1671,6 @@ static int sunxi_nand_hw_syndrome_ecc_ctrl_init(struct mtd_info *mtd,
 	ecc->write_page = sunxi_nfc_hw_syndrome_ecc_write_page;
 
 	layout = ecc->layout;
-	nsectors = mtd->writesize / ecc->size;
 
 	for (i = 0; i < (ecc->bytes * nsectors); i++)
 		layout->eccpos[i] = i;

-- 
2.56.1

