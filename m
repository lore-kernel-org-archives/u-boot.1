Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08958606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dChmWa/+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z03z2Jgr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C662081EEA;
	Thu, 10 Dec 2026 23:09:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id efugco3JnST8; Thu, 10 Dec 2026 23:09:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6675F81EBD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944165;
	b=Ur3xHkEbMqDmXsTsZq9anLYTnS9ND/LXsJx8W246EuCP7/X8yJHfQY2iaLVRDcmlwN6x
	 iYJxQOX75bFlwdIeTvGZBIePEIbjbwVZWYLdhcWTzXairOKDN3cZ1tYbFe0uXpAOZcRaM
	 Q9QA7vpQUQIJhLukhK40SLemvpTvlFfyFP4lg5WxBk/j5wnQVod2PV2lEIoTomUdbuHaW
	 F+BHkbCSTIAbYGLeW8DEodfwMsqE6DlZMDa/pH2K36Ze2QQuO6hlqY3mtbSSXdD3eqoZr
	 qtEwiqhbiivRSR5gw49t76Wc8NwS2LnYZa9iXCsrGprAs/InLclrPkqI4vVLudZzcbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VTsGaU7rTFK3pkCP04grcS/9uz4rnuMnCt/MdNIIH7E=;
	b=OuFj+AAXdFGiW0Gb0p31RmxVyX06v9BIn2xtAJxhk+sqpP7x4OB3b1OgX4SD346I3Uj0
	 kES8vQunIJlAeo34MJ/CPu39elipS7SGciZl6FmxPJKSmLKFBLZrruELGgmWBcBSJzkyl
	 Hq4bZ4eHWJlLtRrXShOKjjLkXP3GYPS8d0Toa8e8rMGuHpXvIzBmDrwepcVrBuexnS3Ku
	 VFfRzeef6jWWxpTPidm+73Ao35m8XP4mBcppYZv/OOTRnxCjqrVCpynZlS453NUsISH1g
	 sNvC6HZvmMkYo1UVzo1/epld6bf48B0+jQJ5eU5ngmNC1n9B5/IHTUEhx5RPo41CPTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944165;
	bh=VTsGaU7rTFK3pkCP04grcS/9uz4rnuMnCt/MdNIIH7E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dChmWa/+L1U7IFBat68g8wYaYaXrwxbezZydYOGwoFDpQg0y7QJbK3P+TqLKviwlU
	 0No8JTO9zYrbbGcErNlIF9J8+7m1Xc6ZbZ5J5dk6ZKM9/7kwBaMFy+ueGrny0tpeQu
	 jkfIpFEAYuI5XbL3SVhnltwq2seWGEU0MH8fhjocNn6wIJv6QL5BH18v58SXgOuSGQ
	 6fjwwJDFuIQwhiWj6eXmdpLpvtrxFCt4Y0z9AfMlSNIBHi38YdX5R2CKx5eMworOmO
	 FdAl/ZNth8WqOlTjkaIGIYBeXPrltvslfTRfDjOV32mLI64mE63YCoachaA+U6ZBFz
	 4Uu6VL8KNSptQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6675F81EBD;
	Thu, 10 Dec 2026 23:09:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6303A778
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4B2FA40658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Oo_MuD9P1mNR for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9164A40149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Z03z2Jgr
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9164A40149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:19 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-4c5d8c7f326so162352b6e.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944158; x=1797548958;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VTsGaU7rTFK3pkCP04grcS/9uz4rnuMnCt/MdNIIH7E=;
 b=Z03z2Jgrxb+cJ+ipjFmyTNVpAkSfNOekBiACrKIl+0fgK3spqAV2t2Obg8/OYkI7eu
 eOKeQVxF9AuxZ/EtqFF6pF8/QbpLp1Gd5K3Tfz0ikGt28LhUWt57MR88yUEXuUvZKpZh
 a6wkANI05DwjQXmUX1t1nULOt7+LcTxRhj2Pi++fImFFK9IupulvLFHfQKPf1smbA91f
 nGprRvkq79uAe8J6z9ZsThNImgnQpWLksQ2NLIeNu1MD3hgKJpZpkdDiiWljeGVJELdt
 dTyvglPabqitYHcT56wMcQV25J+f6Zf2Rumn+NDaNZZ3Ydwy75txajU2CMAVguJ1i3kR
 0rsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944158; x=1797548958;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VTsGaU7rTFK3pkCP04grcS/9uz4rnuMnCt/MdNIIH7E=;
 b=TuSLCbi7jBgbXfvrtTpRrz53LNLYGwyUIhb7sCHK4+DCwAY70k44DvbkTJ/llEXjEE
 Jt3c6Yseymnisdf8gpZ4Ofmcu7GRbDdaAdv0r0S5z7QBVmAFPxqyrcBIXgP6d8jlif+U
 PUHdmAT2a0+N+0lcqiHam0vkb14JxuuVIRU3mbIL9FhGDmh7/UFZXXoKUexN8zwgP4B1
 i2zzbFSFS1pqYOjVWjKh+zKvq/dqaef3A0bAPTVg62x5JmCol0gWXKQwGz6cNAlk+nRl
 a2h6sLHEAFb2e/PNX2p2riZEHIFCmx/JX8au2huX1RvZSm17bRwE6cUfMPKnwWawnrfV
 xaEg==
X-Forwarded-Encrypted: i=1;
 AL+hErEHRhiwenbj2GXqNEl3mvXqLtj31fgGox5E7mj+yE6a7qwmjHQnSGxPk4VXFosjl8KrW052NZM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9GaAqDXFcCdqPgkrwQ8iATIr8LruXINZVF3DWXndRkK0KJnsKN
 1nExl7tvPvkslu1Vgv+CfU5We60mWooJ4Wz8F//zTEgRaWk+3YQONwHy
X-Gm-Gg: AZFdTZcK30thdu65KYqBYyYktr8ESckAw+1+JXAJB5fZCfOG6qjQ3QMiEY/miyKLBNG
 L7CAG8H8FBuFZ1T8qNJsQv0IHDE0nVedTcspojdKyv76CuruEroJCf+hLD4gNGDV7Ah01O3lnIB
 cjei1kcdneIriaZWj2b5YmHNsuq9pUvu8u7OJ9965iRaUh/h8rbU8+8VWxSIiF6zo73GMJheJmj
 NIqEamy3CQFPUni90o9rlGIdNfEJ4gQMoYSqd1SgGAX+FkIoWHbqNmlgmqdgj3I/bZlgsEknau/
 6ONspD7G9uKFtjXRs/0vcrHw7jCDDKv5CQjjVa4xjk1t6DtKIZMt1SSfX+uHipuUMUqJ+v4Y1ZO
 e1d9eWkUtXfVWlC5O4K/e6nVtPb0w4cC1ayyQ08DYNHpfgsgUuSKMFE8uBBQfJBUh8MqLj25dOS
 8+NP4IUesMCdVfOViSQTztPVktLXQG1p2fJBSwJKwfSqObmjrzhlvpV6wMvJwYJ3431ANNCatW/
 EZVmTDZm5abSNzYKx5avAyNVHTRD6gDwiJxGDF3VbCBS9PJ9JeJ+yHenBtuNHE8yCdnAdCRjR5I
 L2/j1AtDPQ5px2rXrLANwNZEAhQieLUajLLDQDZCzs8St6hoGZeQZKd7OyibPynGuri37Ri2+/R
 opQ2H7hHJHk+c1w1UASqInsU7u0sGPnlyhCHNVzQyNsjInWUOWQsQQtTC7zj3jZYq50MElDwnfP
 ReQkVQQVZyqiIgRr1rSLRajy2QxLaY1Ay9GMbyxztMDYTApOuBtNPI6lZumxjfPAxcSTxulS7S2
 lI=
X-Received: by 2002:a05:6808:11c4:b0:573:30a5:f24d with SMTP id
 5614622812f47-57fc6272eb9mr978931b6e.17.1796944158367; 
 Thu, 10 Dec 2026 15:09:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:07 -0700
Subject: [PATCH v2 05/29] mtd: rawnand: account OOB bytes after each
 completed page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-5-d1da81f81c67@gmail.com>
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

When a multi-page write fails, the returned OOB length includes the
failed page and pages never attempted. On read retry the OOB pointer
also advances before the core knows whether it will retry the page.

Count write metadata only after a successful page program and publish
the actual total. Copy read metadata only after the retry decision.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 7271b6989da..2790aa10e27 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2409,16 +2409,6 @@ read_retry:
 				memcpy(buf, chip->buffers->databuf + col, bytes);
 			}
 
-			if (unlikely(oob)) {
-				int toread = min(oobreadlen, max_oobsize);
-
-				if (toread) {
-					oob = nand_transfer_oob(chip,
-						oob, ops, toread);
-					oobreadlen -= toread;
-				}
-			}
-
 			if (chip->options & NAND_NEED_READRDY) {
 				/* Apply delay or wait for ready/busy pin */
 				if (!chip->dev_ready)
@@ -2444,6 +2434,15 @@ read_retry:
 				}
 			}
 
+			if (unlikely(oob)) {
+				int toread = min(oobreadlen, max_oobsize);
+
+				if (toread) {
+					oob = nand_transfer_oob(chip, oob, ops, toread);
+					oobreadlen -= toread;
+				}
+			}
+
 			buf += bytes;
 		} else {
 			memcpy(buf, chip->buffers->databuf + col, bytes);
@@ -3249,6 +3248,7 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 
 	while (1) {
 		int bytes = mtd->writesize;
+		size_t oob_bytes = 0;
 		uint8_t *wbuf = buf;
 		int use_bufpoi;
 		int part_pagewr = (column || writelen < mtd->writesize);
@@ -3275,9 +3275,8 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 		}
 
 		if (unlikely(oob)) {
-			size_t len = min(oobwritelen, oobmaxlen);
-			oob = nand_fill_oob(mtd, oob, len, ops);
-			oobwritelen -= len;
+			oob_bytes = min(oobwritelen, oobmaxlen);
+			oob = nand_fill_oob(mtd, oob, oob_bytes, ops);
 		} else {
 			/* We still need to erase leftover OOB data */
 			memset(chip->oob_poi, 0xff, mtd->oobsize);
@@ -3288,6 +3287,7 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 		if (ret)
 			break;
 
+		oobwritelen -= oob_bytes;
 		writelen -= bytes;
 		if (!writelen)
 			break;
@@ -3307,7 +3307,7 @@ static int nand_do_write_ops(struct mtd_info *mtd, loff_t to,
 
 	ops->retlen = ops->len - writelen;
 	if (unlikely(oob))
-		ops->oobretlen = ops->ooblen;
+		ops->oobretlen = ops->ooblen - oobwritelen;
 
 err_out:
 	chip->select_chip(mtd, -1);

-- 
2.53.0

