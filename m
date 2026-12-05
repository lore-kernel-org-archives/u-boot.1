Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E86F606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FeQkZwCl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJNA35oR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CD7F810AD;
	Sat,  5 Dec 2026 15:58:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MoRSVzWUVyox; Sat,  5 Dec 2026 15:58:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5DBB281ED7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486317;
	b=agwiuurlDOsM/TADONmD4L0I/4Vh+vs0pUP1oFl1/+a1+mkY7Z1mERKK/+HhL1p54zRy
	 lfKzaB5UGLoQuHldCoNqQwLEhxmWxIncwWpKTwVfUti1wiajWcHAydbzx6TO2zH9MEZNl
	 HB3VNyIJay3tR84GHwiwnCdMWhwPEc1xgGkVmIIbxKJJuc5GZXbTBsRcquheQjoQqDWOb
	 zlB0WNwDcNwxI0hXR2wOw5fU2mgP3dX2JxtopykZMUUu9dzgqkYBMj7hq7vp3PP3sGLoT
	 mBZMpzBX4ymWt2Ydc/cupuZmWOFhW1JflR9kX0aayaQ7FK4vj4AfKECcfepcrB63sBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486317;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LdtMZeA54NYVo6g3L+QiZCd2BL4E3e6A7dKMkyNJJwY=;
	b=JmIxOVMMhDqhwSLqfw/5sGnjJ7N+0RjLLTZ0QQahKx94xOqam182sH+h5wMO6YJeampJ
	 jemRs9OgDiMxU7W2sneh6xFAv9pzwVzEn/MgL+EVqvqLrwUCMD4Ds6+8ko7DYcgROH2ad
	 bQMf3jvnELH/vWUjCFqWYutnK7r0EDUpUsaQAlYnMBGBXv0JzaPvhySCgSfsx8FN3jNsK
	 A/7uTdX47Vzxfpa61RPATBnSFfbFCC1IZCQ0gNqz+ZmLSO6Qiou48zaORG4u+PBHEaq4T
	 Yy0Koo1H3liUitfVjvgJ7GZghbWB/eEGbutmLcqAwdg0gq1CNw7X1H9PiqNBnwNQXLw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486317;
	bh=LdtMZeA54NYVo6g3L+QiZCd2BL4E3e6A7dKMkyNJJwY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FeQkZwClkGvLikAabQx7PD9m4SeCuwXTwqD8bRzD9M2xmqDpMLoVCQ5K4lhhPWQlo
	 6/Ff5Qzp4elpjyzUmThEdkW8RiIs5cYqmEIgTdlh2NUpQ7wm/VM2l3uUobXiozMLFV
	 xBip1fAO0SZRrBx6IJ6fl1tR5b45pWbzZqP6FN8Qkl3EuQpGesG4aL4qejxULyTz1K
	 aQHWRPecs0OWT+DVSYqDNdShzDswqyIYYrxAq8i9vUhRfEkqTgdOMX9mirr4T7pzg6
	 iDTnBfX/lHVwZLkEFhVjn2m+Fm3Zt9gv2MJR6Ai/GdhwdFW6W31KhopHVgozhUHokm
	 ifHW6IXGi53cw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5DBB281ED7;
	Sat,  5 Dec 2026 15:58:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E4D2A2FF
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CAA2840098
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id taYlu3tup0fG for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BB16E40081
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dJNA35oR
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BB16E40081
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:14 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-491971ac844so1571442f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465713; x=1797070513;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LdtMZeA54NYVo6g3L+QiZCd2BL4E3e6A7dKMkyNJJwY=;
 b=dJNA35oRSH2v+hQW69Z0AvhjUqHcQf8Ji7OwEwNrcoNAGmPlAsW3rpUKYh9BZpfGVk
 VPHCFkcIjftcITkofgSljQ/A0RMBWk56e1ViIvDs0Ty2jS7k+T7syRCUzJZqOHePQJol
 Qm66ysGzIvKH26/oUzc36HV84VIFwezIc4aTu0El3n2/PLV7tSd2J4GKGQskwfsNPwpq
 tJEkgnh1vfWOq889+PsbdjZmuTiCjY1iWeH4y/uAHLH0VdLPAG/OGw9M7l4pRy04P6Ys
 dpPRFb3AOn8vL+GMZAOBgS3Lddg/oi8wXtPN5LW9SWhFu3dsnEw7eCWDdbRTpJbZUHU/
 n3Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465713; x=1797070513;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LdtMZeA54NYVo6g3L+QiZCd2BL4E3e6A7dKMkyNJJwY=;
 b=Am1UXJdWRZmvCQIj2oKJJWCkyqd6jq+EvBbvhQ/+0Umi132t+8dK2jzI4twqUm/r7f
 jJ9EeU/8D5Ya01AW6ie/Wz2M2i2n0R8wkqxwxyWsf89EGgM07rD7Z1dKfJMZD3U1cktF
 gbM6+nXU/+xyyDF9NCtnjzCVEQ+0Z0tA8iDsIKk2Zg6sJ4UT4128RpC6rdGtvSNPDMmu
 DQnVq/9tc85Dq20Bp4vFS8PaqMDvJjkkvUeNZNcTXUDMFYD42b1tq5ZY0ZldHLV57vyc
 ix6WVMyZLFqQUeDnUrmXzGm6LN1YZ+CSA4n7EUNJ/8k1s7LtnAsFDUvp4RLsuwXrmcbO
 I/Gw==
X-Gm-Message-State: AB4q+uHWyTVDo1JPCeTEqApHmjHFx2/tQox03tnYE1QNGxB3ZQn8G5ug
 WqMsQw3Yq/N0FaSqVf1W91oPMyDS0iocIKt1V3phljbmVAeiGBq+lniV
X-Gm-Gg: AZFdTZf9wZC/8PQhNk1K0OVpUvEsbnVdG6zy/LdPlKKuYFZp3u8FrMOIqiExwMhuu6G
 EobTsPm1GHjv50/AzWRyTDcfmihpNc16oMfnpREgi1vSgONV00mT/T5BsTxFfsHBPhR6OpZVX7s
 dOxi7bM/p7Sj8Kucfacf7IaNbt2iwUiMSRJX+MNkY95T3iEZss6sY1wL5LVIteLxVbGHX/ravj6
 SUP1NvS03Kl1x037mb5DolLrgfgE6XUBWEdAjaDzB641FUJlakS3GHNklNA2ZfR1oMa3YPtZ+4/
 4LNaY1KqLPMtKNoW3q7mR+2yLlDRgaEb70qfIg+RfmXfAXP56VkFShK3IOuV4Lc4NzI2WMjsnuH
 dizZJyhd5yuqIyZeECZKlEYP27ifPb7wZ5Emntd0pSIW9GmQy8rrALT/oeKy3rDKNvO7Ts/2nm2
 9E3B1Vt43Xp+xKmNvir6EhfaKu4H8IlQnEZ5sodDvMShi84Xwtv4HI3/nHiUZJFYzoqOySdCE2P
 y4TlQyAYRqQliyswArHjhe7a/ZRuEhY1LToeglxR5CCWNLfOZGZvtbbWhAOQqJlgsgXLQ6I0vBY
 0eFM658BRRVceq+jQLCUJyew97wIDsUoHGBdMQ==
X-Received: by 2002:a05:6000:4518:b0:4a9:32c9:a6c with SMTP id
 ffacd0b85a97d-4d1ec913403mr6119322f8f.50.1796465712527; 
 Sat, 05 Dec 2026 02:15:12 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:12 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:38 +0000
Subject: [PATCH 03/11] mtd: rawnand: Add the distance-3 pairing scheme
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-3-6d7d588365af@gmail.com>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=3509;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=vYJsHZMTtPnlc5bOfw8ZM8CEUiiq4aKrqd77+2cz518=;
 b=x9RIBT4T7K2QPnbsNDovrFqpTGRYcCgsrVP1tn3bKMBNvLKf6DIHSjYm9dv2CkJusqNlmi/I0
 oq+Q2UZCCScD9oQETafyJaFRzkL7Z1OmgKeMkX3pIvLt2o33cUJwXD4
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:29 +0000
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

Many MLC NANDs pair page 0 with page 2, page 1 with page 4, and page
2n - 1 with page 2n + 2 after that, up to the last pair (253, 255).
Linux calls this the "distance 3" pairing scheme and uses it for the
Hynix H27UCG8T2ETR-BC and the Toshiba TC58TEG5DCLTA00.

Port it from Linux, with the table from the Hynix datasheet in a
comment, and export it as dist3_pairing_scheme for the chip drivers.

Based on Linux commit 18729b17769c ("mtd: rawnand: Define the
"distance 3" MLC pairing scheme") by Boris Brezillon.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

the lower pages it gives for a 256-page block match the datasheet
table; that was checked on the board through the SLC partitions added
later in the series.
---
 drivers/mtd/nand/raw/nand_base.c | 63 ++++++++++++++++++++++++++++++++++++++++
 include/linux/mtd/rawnand.h      |  3 ++
 2 files changed, 66 insertions(+)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 7271b6989da..7c09ccdfba1 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -47,6 +47,69 @@
 #include <asm/io.h>
 #include <linux/errno.h>
 
+/*
+ * "dist3" pairing scheme, e.g. Hynix H27UCG8T2ETR-BC (datasheet table 3-2)
+ * on 256-page blocks:
+ *
+ *	pair	group 0	group 1
+ *	0	0	2
+ *	1	1	4
+ *	n	2n - 1	2n + 2
+ *	126	251	254
+ *	127	253	255	(last pair: distance 2 instead of 3)
+ *
+ * Lower (group 0) pages are page 0 and all odd pages but the last one.
+ */
+static int nand_pairing_dist3_get_info(struct mtd_info *mtd, int page,
+				       struct mtd_pairing_info *info)
+{
+	int lastpage = (mtd->erasesize / mtd->writesize) - 1;
+	int dist = 3;
+
+	if (page == lastpage)
+		dist = 2;
+
+	if (!page || ((page & 1) && page != lastpage)) {
+		info->group = 0;
+		info->pair = (page + 1) / 2;
+	} else {
+		info->group = 1;
+		info->pair = (page + 1 - dist) / 2;
+	}
+
+	return 0;
+}
+
+static int nand_pairing_dist3_get_wunit(struct mtd_info *mtd,
+					const struct mtd_pairing_info *info)
+{
+	int lastpair = ((mtd->erasesize / mtd->writesize) - 1) / 2;
+	int page = info->pair * 2;
+	int dist = 3;
+
+	if (!info->group && !info->pair)
+		return 0;
+
+	if (info->pair == lastpair && info->group)
+		dist = 2;
+
+	if (!info->group)
+		page--;
+	else
+		page += dist - 1;
+
+	if (page >= mtd->erasesize / mtd->writesize)
+		return -EINVAL;
+
+	return page;
+}
+
+const struct mtd_pairing_scheme dist3_pairing_scheme = {
+	.ngroups = 2,
+	.get_info = nand_pairing_dist3_get_info,
+	.get_wunit = nand_pairing_dist3_get_wunit,
+};
+
 /* Define default oob placement schemes for large and small page devices */
 #ifndef CONFIG_SYS_NAND_DRIVER_ECC_LAYOUT
 static struct nand_ecclayout nand_oob_8 = {
diff --git a/include/linux/mtd/rawnand.h b/include/linux/mtd/rawnand.h
index 3e80b134063..511648e3c12 100644
--- a/include/linux/mtd/rawnand.h
+++ b/include/linux/mtd/rawnand.h
@@ -1166,6 +1166,9 @@ extern const struct nand_manufacturer_ops micron_nand_manuf_ops;
 extern const struct nand_manufacturer_ops amd_nand_manuf_ops;
 extern const struct nand_manufacturer_ops macronix_nand_manuf_ops;
 
+/* MLC pairing schemes */
+extern const struct mtd_pairing_scheme dist3_pairing_scheme;
+
 int nand_default_bbt(struct mtd_info *mtd);
 int nand_markbad_bbt(struct mtd_info *mtd, loff_t offs);
 int nand_isreserved_bbt(struct mtd_info *mtd, loff_t offs);

-- 
2.56.1

