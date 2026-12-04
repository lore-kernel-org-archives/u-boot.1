Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CA5606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hqL7m9am;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXh8890X
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 26A4983B3C;
	Fri,  4 Dec 2026 18:15:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xa1HOMB_jk44; Fri,  4 Dec 2026 18:15:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5AE1E83A63
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408126;
	b=Z6z31FGBvLwUcebfJreI1O+IARlXG6xhkFx/a2dJwLeH/R5dnbimzKeSSDHHbGv8ER1u
	 5NwqnabYHobi9K2gv1EGInJj/48XkkTjhXkM9G7wEwucRwCHRxxliFIzTbV8wi/m9EX/n
	 5wTLKGzMUez+/NYcCIo4w6DevRvVz+44SezKowntSc2KNKp/FCcQbYd9pO/IbH2P+rA0u
	 8qfK+HbeX7Z20vbcz2NpVs8wRxBfXoxLbsro/eY5G0M3QlK9U6ulSAzCZPMqC0PUgd2Sw
	 dEcaWIoyF0rSvBguhOLhHg5nQeYTqkxfRAjbXdHDylbSt8fd3NlTzP4Wo5zk2bvZ5sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408126;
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
	bh=LHIOQNhEmm/3CYHUH7jooYhPpbcBNGQFGPjQdMB7WjU=;
	b=DiaTDr55rkqfNzJgG34PFRQ3OeCTh+MwMehe+fkjBhMtVcc5FU0HcSyntvGWsV9HmozU
	 93F+hhQF+3M6mH1MYTzRRGn4XAdXSfo4lKXkW0R9MzajqQh9eWKb5aGAxLKTq/7ndeBVX
	 pKLqi2DV2nDZUF/jd19RIcW7gsQ5Np29kUAkTBnIzt0YBEWs44TfmeNXYjiacQjrBGYsx
	 OVtPOREUUaRlNnWcZhNJXMfMd2iyjaf7WNn8zt8IP+xEiYyRIZ3M6G0iykHOFZy+9F3aM
	 fy1Bw7iBEvrXuQBYTahNPhbDflDlYZgIA46LXXFNuwYoFmfjTkwLR7SiswV/x1JryDw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXh8890X;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408126;
	bh=LHIOQNhEmm/3CYHUH7jooYhPpbcBNGQFGPjQdMB7WjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hqL7m9am7piBHu5F2vdxYa1kkI0tVIKjjy5JCojt84WvTfZvTpZGk0DN8gP30/CNc
	 Wd8ZnjZAiSvTN+pmqhvuiakULVdpOX3en22ldr/P6rrxyMkuuLrPCe9nCA/ctz2IoY
	 4upT37tfzIk3eTMMqaCGEF21yafaJF/grPQ4gxk/FObXaI5HinHXN3tQnM2hnLs4Q/
	 7iz05n50ItUqS9OQ23BvTMQoMpxFVUeMOKVLVwpEin07VObdB1M7FH6ACE5oxODhuS
	 /k+1CciVoboBWv8JDNiqXrG6M43Oby80pQ9scve//HGvXhMscbUH+mtiUMGqND+24u
	 jEs9UXFP8DG6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5AE1E83A63;
	Fri,  4 Dec 2026 18:15:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7DDC158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B9C9B84D09
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kc0lhSbSZ7Hr for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:03:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C2AFE852D3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LXh8890X
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C2AFE852D3
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:41 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so8464905e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796403820; x=1797008620;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LHIOQNhEmm/3CYHUH7jooYhPpbcBNGQFGPjQdMB7WjU=;
 b=LXh8890XpIGV9F1NKGJu8pVFyl/XHtEq3eyXOBf341FkNhmQUlAVDblKBKRyzFGHAb
 Yo1D5j9DDHY5vM8IXcAjUKoptUdpzGPJYG69CJG/6cZwE1QcvIfGWDmIisTatqohNJB3
 UnYF+RVRRCXz20pijSYnTDrFn0MqvY+u7eRvkebLWPFr6nSetzb4dyCBjGDVZyNrrEUa
 j2+i5JgB9VKqd4EkM1uCb3Ub4IJAyeycSJ1Lgiad8Tif758a+VDB4/nLJ0dVng5R7OEF
 3jsIDQQHjv5tAlr3JzSRYjYS5eSTNy2tE5759800orrv0bPelDXgJm88C1tjWwuDMAp5
 srpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796403820; x=1797008620;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LHIOQNhEmm/3CYHUH7jooYhPpbcBNGQFGPjQdMB7WjU=;
 b=bSTPUie3dLpT/FDxCO54qCSjH6urbt/MYkcYIuhRd6xTN5EMewKZbInfwqcaTuvEuh
 YRaBxZPrb8krhRGyXxN5IX58icreEyz2SKwOyxchG9ni6bbcZaMiAS6wHFyoC2oiE9Rj
 638dyptJe/F5+1a2BdanbFP8BWd1p3dfRRIjsH2KtRsMVAhylrbiU68xqT9PHzdi6i2q
 0I57hIv+GtYRdCBEA/YACBUd3EEefHoYt611KnPMOIcz1tIYbO7EqC9vkrGff7E5W4vS
 QeG9Jnuj8dsmdy46PkGvS2qGSSOUH95DBKecJKucx2CULzaQH3flbePgozK2vbwuofI0
 5iQg==
X-Forwarded-Encrypted: i=1;
 AL+hErHrBMaIb9Vvv424OQtn0lMJ3FbNjOqXVDgl6uYA6GS1jcg6kYgOkcbKDvRQxhj6d/sMRjSjJB0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9ZpdOe0tPk5/43D+IvRv4lbKRGHyQ1dJLyr3lfMnChSG6eMS9X
 ElIPhWh5Kt4cxYRH40i0LotKp6IkKHAGAcxdCltW9Ubmn2XuyI6W2wfM
X-Gm-Gg: AZFdTZf9DgOD8wjkd+iFhjvVXJLmkzDXqBKMtw7OP4xihu5JyZQMACZ+9c6fwDnsrv7
 /VsjCrB3y8N0nhPaQBlo/Kaa4Ed+EqrvWrMqj8A5NhgrofmbGDBfArZGTraeTOYDaipNIcyb39i
 5qtWWaPmUs36Xobo8PoWzqtcGgF+H9J/jlF+iPhmf0czUCCFZG3Vewr+/Nvhxpa5D93obWS54zW
 wik9y36/kksoGsGErsttd5K60a8QjVVoNFJMy1xW6SjjVpR78kqN8b/biiGZE8PJrieltvoDKe1
 q2RWDmCkCPRzQgbOqVxb9FHPlBfgDHYi9DTEet9r+7kJMsLxmgntjTB8RcI/mPFS9cNcIaT/5lB
 HkPt6X7IjicgntjoD/loqwD0hAC2xqWrzO4baAF9Fijce+Q20j08j1klTmsmRehsuL0m9MmLULx
 wVHyyNIKTnTgHFI68hGv9CNOXh8r+mvsdpwRFGIkLu39FWsV2e95GqUeoAqoWBlOjaIgjpps68D
 aZ45mUm+SW+QPzJWPPWYchbeEd2f9xqdh6Zdm5x36kZ9VhsLbcM/4Szh87rh3a6re9nSURlM8xt
 tyBshHY5IIgcN091XgXVsXiRCIQYWnd4n14XaT4hbAePJHRbu+9b7rimO+bIQaFRubZvwmDlA+C
 2crJXdNcH5FoF
X-Received: by 2002:a05:600d:650f:10b0:4bb:a5e1:720a with SMTP id
 5b1f17b1804b1-4bbeb8cf978mr35645565e9.15.1796403819504; 
 Fri, 04 Dec 2026 09:03:39 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm124705105e9.1.2026.12.04.09.03.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:03:39 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:03:26 +0000
Subject: [PATCH 5/5] mtd: rawnand: sunxi_spl: Fix max ECC strength
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sunxi-nand-fixes-v1-5-b84f63a15fb2@gmail.com>
References: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
In-Reply-To: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
To: Richard Genoud <richard.genoud@bootlin.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Hans de Goede <hdegoede@redhat.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796403805; l=3055;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=b8fxE2IrY/U5i4jcAwiQ/c29DinZHKCHezDJp4rfql4=;
 b=fCIAenDMo34lrn5fdnPvaNgBIx6wu2NyoFKWMkmlAl8+o8xHfOv0qiEHDmvJZFchwaTNlhq+S
 x34zAsfm7kcA1cDB0bUCLkIdKWbf7J5pqlSrkVeMRnnIcRnNw9esm9b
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SPL NAND driver finds the ECC configuration of a page by trying
strengths until a read decodes, and nand_max_ecc_strength() gives the
upper bound of that search. Since commit dbed35acee32 ("mtd: rawnand:
sunxi: introduce variable user data length") it compares the ECC bytes
of one sector plus the user data of all sectors against the OOB space
of one sector:

  ecc_bytes[ecc_idx] + total_user_data_sz > max_oobsize / nsectors

On a 16 KiB page with 1 KiB sectors and a 1664-byte OOB that is 16
sectors of 4 user data bytes, 64 bytes, against 104 bytes per sector,
so no strength above 16 bits passes. The NextThing Co. CHIP's U-Boot
proper is written with 56-bit ECC (and so is all of the data NextThing
Co. wrote), so the SPL can't read it any more:

  Trying to boot from NAND
  Error: -5
  SPL: failed to boot from all boot devices

Compare page totals instead: the ECC bytes of all sectors plus the
user data of all sectors against the whole OOB area. For the A10-class
controller this gives back exactly the limits from before that commit
(page size / ECC step: maximum strength before, after, with this fix):

  2K/1K 32/32/32, 2K/512 16/none/16, 4K/1K 32/24/32,
  4K/512 16/none/16, 8K/1K 40/24/40, 16K/1K 56/16/56

On the H6/H616 controllers, with variable user data lengths, it is
only more permissive, and the search still walks down until a read
decodes.

Fixes: dbed35acee32 ("mtd: rawnand: sunxi: introduce variable user data length")
Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand_spl.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand_spl.c b/drivers/mtd/nand/raw/sunxi_nand_spl.c
index cf351de4e8d..70f2192fe41 100644
--- a/drivers/mtd/nand/raw/sunxi_nand_spl.c
+++ b/drivers/mtd/nand/raw/sunxi_nand_spl.c
@@ -427,7 +427,7 @@ static int nand_maximize_user_data(struct nfc_config *conf, uint32_t oobsize,
 
 static int nand_max_ecc_strength(struct nfc_config *conf)
 {
-	int max_oobsize, max_ecc_bytes;
+	int max_oobsize;
 	int nsectors = conf->page_size / conf->ecc_size;
 	unsigned int total_user_data_sz = 0;
 	int ecc_idx, i;
@@ -453,8 +453,6 @@ static int nand_max_ecc_strength(struct nfc_config *conf)
 		return -EINVAL;
 	}
 
-	max_ecc_bytes = max_oobsize / nsectors;
-
 	/*
 	 * nand_min_user_data_sz() will return the total_user_data_sz in case
 	 * of a fixed user data length, or the minimal usable user data size
@@ -463,8 +461,13 @@ static int nand_max_ecc_strength(struct nfc_config *conf)
 	 */
 	total_user_data_sz = nand_min_user_data_sz(conf, nsectors);
 
+	/*
+	 * ecc_bytes[] is per sector and total_user_data_sz covers the whole
+	 * page, so compare page totals against the OOB size.
+	 */
 	for (ecc_idx = 0; ecc_idx < ARRAY_SIZE(ecc_bytes); ecc_idx++) {
-		if (ecc_bytes[ecc_idx] + total_user_data_sz > max_ecc_bytes)
+		if (ecc_bytes[ecc_idx] * nsectors + total_user_data_sz >
+		    max_oobsize)
 			break;
 	}
 

-- 
2.56.1

