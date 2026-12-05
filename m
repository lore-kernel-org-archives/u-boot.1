Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF44606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xQ5mKTlX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvI7Ox3m
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5AEC681E9E;
	Sat,  5 Dec 2026 15:58:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EOQuww5AN5Gn; Sat,  5 Dec 2026 15:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E392810A6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486313;
	b=nIgcaleA8m8JGslcBVsOCbBgyOOI83xQpnGE3OeM81E4Sb9Q+p7AIozSHbPQg/f4VCwk
	 6XSCLIJCK/Ij5Voq3HGapiyaq1eJguL9vAhM0Xb06HFc+townENGmtX+6poWqxpfVQgKa
	 z+ycKsab+sW3sthBgfcpio2+pjkbF8f4stQAEiNI0U9UCpvjoVwQTHexwtpBxMHamg2xM
	 /Y4fUDQkCKMCiHUtuRODrGRux2bGaPfBj33uW8VYNxw//QCEea8j7vI4bVrdwu23KlTr5
	 uxu8Ed1yu67c02R8sxBsmuvemZfZJSCLJXqCuFJ+Ejp9EOJdtD134ZBSZFa3PUczsIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486313;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=r3jaLkH+Lz4G5VdCUccnP+CGKh/QIKKOFlDXKObFyEM=;
	b=mVbeoXdl9PszwNmVP5xmLZxSNtzqFu8ZcJEqEXnf8320bLTuUI67ZtwsdUDb8uYESHe1
	 nXAwG5QvUNPiBDUpHGPSHgSrSYd2jY6wYKC9TI/nGG0AanpQVP3gAaF4yFB5d1KkD0QeJ
	 FVk9bNBSBp2Is3FodXA63z3NzZNSB/3VGe5+KWKrZKzXl/qGNRMrJ/PJsglZUd++C+CGz
	 npkwl+5le/i2NesQcVGG1xNQnuPFAbj49znp70w1yB9tKU2chX30CDa6ByM9w8v0112xb
	 L1NZEc6IqYCcDQWt+vk67eG95Ya3EftNfCZKR66KV5biHADYlYd9VVQJnIe8Ba5aQ7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486313;
	bh=r3jaLkH+Lz4G5VdCUccnP+CGKh/QIKKOFlDXKObFyEM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xQ5mKTlXkaESv21obwrLh+zkViZRkVLwlupcCa75zIuHL1tjxYR0A3AsTuWr/lpCV
	 86fWtQrH3mJtgJTrnKP9dUzLUEsl3mL8dVOvx9lv7B9JKc2fiBZmfX7NyUaAkk1gXn
	 SVb/IFpC/qaZbSYDYMfSUAThZRoQxNsZ4SdJrVsi4ZFayVGf/PceD/vUzePdXVWZ58
	 K8udmV+KjFrPmuHAxi7uvS31ZPTobTo1MCkRh+Q3NgR6/Sm62IGqaaboWN0fBXrNNO
	 kdNbK1auWXfPWg6uDDmLH7XvvvnMjvbTfL0wOmwa7rfrebOWz8hDf6gK2ZUc8AEpaQ
	 k8/pkwRA3AR7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E392810A6;
	Sat,  5 Dec 2026 15:58:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D3E84325
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B98D440DD6
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ddm_lskaUUYU for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9B20D40DC9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yvI7Ox3m
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9B20D40DC9
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:03 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so992428f8f.3
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465701; x=1797070501;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r3jaLkH+Lz4G5VdCUccnP+CGKh/QIKKOFlDXKObFyEM=;
 b=yvI7Ox3m7UgjGICXpQClZvm/RQweplgKHIGjk+JmNZkIXEo9axzpeFmxhjo7eKufew
 T40WXztm+kHw3ml+xWstAdtCCRNmmd0g7+vhIv+UjNm17x8IR1PlvgrkosKigK3cXxcv
 ItDo6TBXtHgFvOHmGrmTh2pdTMCS5c94C59HttmszNZBsZ5LUulVIlt1oc9KgESqeYYu
 /nA/mdc79AUqOntmwWz+vB7zC8TcI9zbh196ASZtBScpaDmYuRr97L+zFBI9zPlq561g
 MxjiF+FCTbyOpKZQFQUN23qOlkL9AVaEovRiEUxnqpbt5oYWKn4BsvWkcpDY60xnxZp/
 8tJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465701; x=1797070501;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r3jaLkH+Lz4G5VdCUccnP+CGKh/QIKKOFlDXKObFyEM=;
 b=NBz0UWrdByVx05rXq99nbMMk/kwgXQLQUIfSMkNMx4xxQ7SR+Sg5F4ubpJ1S6aeFuJ
 KafbI3L9fRcYt+baMGcGvwPgSHPNVfjEGuWtwVCayglwN/WI3o6tn0n+3zUjCXK37J5V
 0pYVUX6OMYvOCG/1aBRjjTruoZ3Qkt7tlnpF09XfbBJR8SPQP90V9YMIRI3ZjaNzyhfl
 ErbPEjrilggLrwuHav/4GGSNC1hzNrguxwXBOvezFJE7WTlFoXGE85C/4KMABW+FcLyL
 mNUuPO9Vj0mPr3yy+pE1waIZ3lPn9VdkbmH7XQ3spjNi+To7F6ovGqo8iSBVaUpAIK4r
 kl4A==
X-Gm-Message-State: AB4q+uGK79TVtXtUytZffkWKja4ZcmG2m5YCgQBPBfcYYS1O1HN3c5l/
 Z9GlYqVXLP5wVoCftHsnhdeIcO9drw61su6/HpM2n5LDWVulqP9QUllJ
X-Gm-Gg: AZFdTZfvu8S4cFJaSJ4/uln1ISXiwj12XOCTJhJUgmV5ARR9wgqxc85uEpYzHFA0EvX
 wOW/6s07r0kgoL4eQ0MU02wprIxjf8Lx0gKJhwEOFQ16g7P5UiandWJYqIuAY+R5mlTfc5TlnpS
 sHF3kNh7ktQS591k8F/aZWSUjWqN1Uk7wTzI9ULAMNt/cvgBgmCaeZVgKTXhQdDDRLgKn3zEM+Q
 m1+gjNt9GERNA3S10f5GtojB/qugG5srfoRI0k024ACg1+xwRWWtn6QZQXRn+E5cbjUaD/GiynH
 KFSKWfkke/yFbG2NIlpNf6hN6nLNwZ12PrBH6YUspQg+WpBlbyfux/rTK6FBkB8yuZS5Ck+YWRb
 3fZmDtMCXJvq7W8BD+zWylutUhZaeULNUuWPjKGP1vLDFXjWjZxGOIHxGY8tFS77Qcey/thKu9z
 WTgQHTw8kZip9zX55UIDGtsF42JHGl9B0oMRZVqDpdzhXR05bdVJV3AurHwUqDzJOAp4djsQgc5
 rtWaPVAHztwwLYrEUewmR12i2nQbh/548QmHbnXo9wnEN8BTzTMb2VMSShKyp469kleciVoa1Bh
 9faXLYTyjBz5p7ANoy361IgGHoH1vW4vrexRtQ==
X-Received: by 2002:a05:6000:3c9:b0:4b7:8178:f7ea with SMTP id
 ffacd0b85a97d-4d1eb030b9emr9527028f8f.51.1796465701144; 
 Sat, 05 Dec 2026 02:15:01 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.14.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:00 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:36 +0000
Subject: [PATCH 01/11] mtd: rawnand: sunxi: Support nand-ecc-maximize
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-1-6d7d588365af@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=6086;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=zgishEFbpZYLdwlo/o8b9N2Lb/kPVBPUpLQic/r1BXY=;
 b=/Z+mTRIUYZ1Dt8bjKr69rXz3GA4zHizmfbjMsxPO2aL3VowuHzqsTQkFfHNEkfq/M1hLNKp1W
 +b784HJAJT7C/Klo7MMK1L90ySwEUcDxth4zeHKY+sh88FeL0lGJu5D
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:28 +0000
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

The "nand-ecc-maximize" device tree property asks the NAND controller
driver to use the strongest ECC that fits in the OOB area, instead of
the strength from the chip's ID table or ONFI parameters. The NAND
core already turns it into NAND_ECC_MAXIMIZE in ecc->options, but the
sunxi driver ignores it.

That matters for MLC chips whose ID tables disagree. U-Boot's
nand_ids.c lists the Hynix NAND of the NextThing Co. CHIP (ID ad de 14
a7 42 4a) as H27QCG8T2E5R-BCF with 56-bit ECC per 1 KiB; Linux lists
the same ID as H27UCG8T2ETR-BC with 40 bits per 1 KiB, and the data
NextThing Co. wrote uses 56 bits. If U-Boot and Linux each follow
their own table, they use different ECC layouts for the same pages.
Linux's sunxi driver supports "nand-ecc-maximize", so a device tree
that sets it gets the same layout from both.

Port the computation from the Linux driver as of Linux 7.3, with 1 KiB
ECC steps. On controllers with a fixed user data length, the user data
of every step is reserved, and so are the 2 bad block marker bytes, as
Linux does with its legacy_max_strength flag to keep the layout these
controllers always had; add that flag to the A10 caps. On the H616,
whose user data lengths are programmable, only the first 4-byte word,
which holds the marker, is reserved. The rest is shared out between
the steps, rounded down to an even number of ECC bytes per step, and
the strongest supported strength that fits is used.

That gives 56 bits for the CHIP's Hynix NAND (1664 OOB bytes) and 40
bits for the Toshiba TC58TEG5DCLTA00 that other CHIPs have (1280 OOB
bytes), the same as Linux.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on a CHIP with the Hynix NAND: U-Boot reads the UBIFS that
Linux 7.3 wrote, so both picked 56 bits. The H616 branch follows
Linux 7.3 and is only compile-tested (orangepi_zero2_defconfig with
NAND_SUNXI): I have no board with that controller.
---
 drivers/mtd/nand/raw/sunxi_nand.c | 74 +++++++++++++++++++++++++++++++++++++++
 drivers/mtd/nand/raw/sunxi_nand.h |  3 ++
 2 files changed, 77 insertions(+)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 063d30dcbb5..53fd3708a1c 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1713,6 +1713,72 @@ static void sunxi_nand_ecc_cleanup(struct nand_ecc_ctrl *ecc)
 }
 #endif /* __UBOOT__ */
 
+/*
+ * "nand-ecc-maximize": use 1 KiB ECC steps and the strongest ECC whose bytes
+ * fit in the OOB area next to the user data (same computation as the Linux
+ * driver).
+ */
+static int sunxi_nand_ecc_maximize(struct mtd_info *mtd,
+				   struct nand_ecc_ctrl *ecc)
+{
+	struct nand_chip *nand = mtd_to_nand(mtd);
+	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
+	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
+	int nsectors, bytes = mtd->oobsize, strength, i;
+
+	ecc->size = 1024;
+	nsectors = mtd->writesize / ecc->size;
+	if (!nsectors)
+		return -EINVAL;
+
+	if (!nfc->caps->reg_user_data_len) {
+		/*
+		 * If there's a fixed user data length, subtract it before
+		 * computing the max ECC strength
+		 */
+		for (i = 0; i < nsectors; i++)
+			bytes -= sunxi_nfc_user_data_sz(sunxi_nand, i);
+
+		/*
+		 * The 2 BBM bytes are part of the user data, but the older
+		 * controllers subtract them too: not doing it could give a
+		 * stronger ECC, and break the compatibility.
+		 */
+		if (nfc->caps->legacy_max_strength)
+			bytes -= 2;
+	} else {
+		/*
+		 * User-data lengths are encoded in four-byte units. Reserve
+		 * the first word because it contains the two BBM bytes.
+		 */
+		bytes -= USER_DATA_SZ;
+	}
+
+	/* The rest can be used for the ECC bytes of each step */
+	bytes /= nsectors;
+
+	/* and bytes has to be even. */
+	if (bytes % 2)
+		bytes--;
+
+	strength = bytes * 8 / fls(8 * ecc->size);
+
+	for (i = 0; i < nfc->caps->nstrengths; i++) {
+		if (nfc->caps->ecc_strengths[i] > strength)
+			break;
+	}
+
+	if (!i) {
+		dev_err(mtd->dev, "no ECC strength fits in %u OOB bytes\n",
+			mtd->oobsize);
+		return -EOPNOTSUPP;
+	}
+
+	ecc->strength = nfc->caps->ecc_strengths[i - 1];
+
+	return 0;
+}
+
 static int sunxi_nand_ecc_init(struct mtd_info *mtd, struct nand_ecc_ctrl *ecc)
 {
 	struct nand_chip *nand = mtd_to_nand(mtd);
@@ -1720,6 +1786,13 @@ static int sunxi_nand_ecc_init(struct mtd_info *mtd, struct nand_ecc_ctrl *ecc)
 	struct sunxi_nfc *nfc = to_sunxi_nfc(sunxi_nand->nand.controller);
 	int ret;
 
+	if ((ecc->mode == NAND_ECC_HW || ecc->mode == NAND_ECC_HW_SYNDROME) &&
+	    (ecc->options & NAND_ECC_MAXIMIZE)) {
+		ret = sunxi_nand_ecc_maximize(mtd, ecc);
+		if (ret)
+			return ret;
+	}
+
 	if (!ecc->size) {
 		ecc->size = nand->ecc_step_ds;
 		ecc->strength = nand->ecc_strength_ds;
@@ -1993,6 +2066,7 @@ static const u8 sunxi_user_data_len_h6[] = {
 
 static const struct sunxi_nfc_caps sunxi_nfc_a10_caps = {
 	.has_ecc_block_512 = true,
+	.legacy_max_strength = true,
 	.nstrengths = ARRAY_SIZE(sunxi_ecc_strengths_a10),
 	.ecc_strengths = sunxi_ecc_strengths_a10,
 	.reg_ecc_err_cnt = NFC_REG_A10_ECC_ERR_CNT,
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index 1b2c514852d..92af5f82499 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -186,6 +186,8 @@
  * for distinction between compatible strings.
  *
  * @has_ecc_block_512:	If the ECC can handle 512B or only 1024B chuncks
+ * @legacy_max_strength:If the maximize strength function was off by 2 bytes
+ *			NB: this should not be used in new controllers
  * @nstrengths:		Number of element of ECC strengths array
  * @ecc_strengths:	available ECC strengths array
  * @reg_ecc_err_cnt:	ECC error counter register
@@ -208,6 +210,7 @@
  */
 struct sunxi_nfc_caps {
 	bool has_ecc_block_512;
+	bool legacy_max_strength;
 	unsigned int nstrengths;
 	const u8 *ecc_strengths;
 	unsigned int reg_ecc_err_cnt;

-- 
2.56.1

