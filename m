Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928C2606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QtlkilQC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uc4Jo7zT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6BBCA610B9;
	Fri,  4 Dec 2026 18:15:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DUTIMsCOExuU; Fri,  4 Dec 2026 18:15:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B14C46115A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408124;
	b=DhZ7tAFO/TD1hzeRuquj9EmvdLHS+bZTL8DEsCyKHAphE8mEtvCy+QFyHNxLy1IRW6TR
	 rrZunvRxTMakM6+6LuGKO1bjaR3RWsiYBOMdYiJWo6NdQVCfpDWzxodkU30Wrs9zLmeeK
	 OnfS5a3yChPMSH7Ib8jkxOc+CMT8MNtE20KOIba/83Uya2lomcsFqNEjY/BqdohFjgEvC
	 Ijf3Dhmg7FrHL0Oo32fpwt/P8RB9CkRC1WkKtx0AREGklq5BKTzaTIRqOjN7TghBQExaU
	 SH11dnUwGONXLHJfQAibc9ttPstFxsv6ZzHXRQt8pX4dg8KXxoGq+RyY+TeLeLaMT7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408124;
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
	bh=dtCmxJs6MubhEHeA1BAZyjI1swQ+zPk5HoCaOEtqYRQ=;
	b=mFC2lY6tYMjEG+MXG8bqTqEE7c/MJ7fQVZ1Eb7Yc/fmbYx7EhBmgmgvwpAs3fNToFiDO
	 x0Op/63zrFkdNNfGRSvMkfjte0tyyshyz/7axm18OS7Y9HrOlpYXFnnpkHmNsWsU/xAwK
	 BqKHfLq2zmsV8R88AeAjj2jT54F3f8Ofo1NbQ8uYmbPwkAk//SqIReBI0IVILjRi7yi06
	 RPmoQwYP8MD1BfiKEQUOrfiFAmywq9e3a4ByC1xTO9XYXBIOmcraQBgikqALbgITMl8S0
	 QfaWUmgODbNuKoffID+ZbbumN6jM+4NH+ehFucjAzbQB38VeLqilHiVhDKQNdDfokTQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408124;
	bh=dtCmxJs6MubhEHeA1BAZyjI1swQ+zPk5HoCaOEtqYRQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QtlkilQC6+MhrwArEpgua/IyKGoiwEIAUNkHUc7hG3x7ILaBkpRP3S7GsIl+R1niw
	 zpVZSsHzUgtrWQAwBRNgnYbOaLbQccT/mKb1TdzXgBNgs7REwnzB+vEL8fpIEezWVS
	 9v4ki//TgAc2OyIJR1ealKvzTVModxaobSRlS2uJusAqOE5lrAiS6i7kf8gZAoMOXJ
	 rHiy3we6bcG0+cb+CzQ8lVVF3UMb9rs+Sy5u+GVvwL7E02eZiUYJJgVbw2oM5cPzRv
	 7GAoG3ZUWK51ENUGB/atopTC3+LInyeSRXhkbBpdx5vlj86x/JygAFHbgOQbvY/OBA
	 Tyt2GLIz1k8rA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B14C46115A;
	Fri,  4 Dec 2026 18:15:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 67F7A932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4E334852D3
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qON8mi1TIYKc for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:03:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58A3F85599
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Uc4Jo7zT
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 58A3F85599
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:38 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so8509985e9.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796403817; x=1797008617;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dtCmxJs6MubhEHeA1BAZyjI1swQ+zPk5HoCaOEtqYRQ=;
 b=Uc4Jo7zTCZRojMLP/DdIcdjIfq/enH6+oA4VSQ1U21qKoOEpRTB0e7gKbytj6yF+4b
 WRiAGRhZ0RLDjIBpQLbp2HZ7qhqWtTfbasFRbPTMTGEJ+uNWf4sugA+N1XVxIw5SagDX
 Lz1AlxrBQMLGm1lt3TqEaGJMJwqzj8wetjAmVDWdsj4Jq1PYbpvG20N49hUAli2LVMjA
 bUbw3U+/94sk+U5AAgILUwrUU5ldpsXMZCDncOhGkZbEEI4DMCHGVK6HmHOWgLvhD5qQ
 +gV6uymoDHyV8g0JqwmfljeHdQjCO840UMmTrTpPjB9oig93cuMrUzsnh3unEslHJY54
 FYEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796403817; x=1797008617;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dtCmxJs6MubhEHeA1BAZyjI1swQ+zPk5HoCaOEtqYRQ=;
 b=jeXmGLt6VaD9TnWtNblJZ3KUAwmsuAhIkoyybaE8WpRT6yzQ5sbU3Q15cdJdGgxLUx
 BQGXq7jG5C//xxSvSe+O9NkS1+7rX5XkkUt4xczHyXe/svQG0+iv8uFJ3+cOrAzUOtVs
 qFsARXrPOtaNL6Vwgrs7CrwNGx565D68+0mM5m1Jlx+ll3DBNlQkVREqmBrS6gZr+0Gd
 b+n2GDDRt7P8LrWRVCU5VdlveCmiO2AqTKs0libOonRv8eXCrKVYPJmjBEPJepXkNr0w
 lTkAKae+HfPBx6fKjw94Uw4erkAuXjnhbhhCcJIeNt+M1rj5y2A+xAkumqgSPdfzg+ru
 Cr5A==
X-Forwarded-Encrypted: i=1;
 AL+hErG3zb3tH9WrmNIjscrAInICENPCzQxOjW7nv+zERtBWCbWP1smJ4IGlpc3pzmW07toehtIScg4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9TDJt7Dguxlpm66Ka3zTpA6zBEiG164PXrvuQ2cC53up6oBdIn
 EkXIKs8bFgi3mDrAFIgepINm8dkQe0WfHDkKm3nLz2nDcvLmBKz83jsT
X-Gm-Gg: AZFdTZc67RHLKdLYTVbkmPoo0VfqRNsWjmnQWwp9zAngugbapllTOMQy7aZdiImDl27
 taxS3jfsjECBiROb+sZLgGA2+4v14/STX45oZtn5xURqZVtwKYbL0O8tOaQU9mu4pU9QlGWi1jm
 AqI9R3lGRXs4LAW1asBe+SLw+pk1foK+Ea5w7QmiBI9FoKcb5P1UJP+hxZzEHPNrrrtpo5WQ2PA
 01FPw0CmVI3ioWoKGWHr+5BRN4jMZntmDFUp5GqD+6MsToavA0qBS/tinRn0H2xu9wmFJ1IyVMM
 STI0DalCFSPSS2819RO0FVn0prhQ/6d5qj7X1FRXI8MNxR97LI/puVxoX4uTSVdHtasjkyH0jPC
 RXKKt2WfapZYidoeNI4+y9X1a+hiz0HcrCCVfA8dG/xRcElZX+p2qwn0cN9+7NWF5AGTgmXyrvp
 Ux/IOl8FWhbYytoX/bJe0tuEBGp2B9dANMsud73u4oO5DPcPIzA0BhwTOPZXVQoHrrnXavWLarF
 +DwDjDf7WqK5chdBQi7FifVY+0mP/qBGXUBg8hNYHWKhMzWVEUq1+1Ykb40uKG1DDGnW1mC7EwT
 chRhIROeL2YgFhC5w55eqV8P8TJ5OP3t8zB2XYzQnArWyZtc+W6+wnkgb8Y5Vf/ufBdoxM6gNQ=
 =
X-Received: by 2002:a05:600c:3114:b0:4bb:665f:7e52 with SMTP id
 5b1f17b1804b1-4bbeb8bc05dmr58204035e9.10.1796403816974; 
 Fri, 04 Dec 2026 09:03:36 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm124705105e9.1.2026.12.04.09.03.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:03:36 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:03:25 +0000
Subject: [PATCH 4/5] mtd: rawnand: sunxi: Check ECC layout bounds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sunxi-nand-fixes-v1-4-b84f63a15fb2@gmail.com>
References: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
In-Reply-To: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
To: Richard Genoud <richard.genoud@bootlin.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Hans de Goede <hdegoede@redhat.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796403805; l=2102;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=BgbHb2szbAcG06s9f0CmFz32kYTdSF0PYvphb3odAY8=;
 b=+pSCCraGB6qtmeYZdZEVoI1Zvz3Y1Ep4dcBLT6jQ2mCJIEQK6tfXPkm9TqmhNW2XFTZAfUai3
 h9t5DNGkQMCDoRPl399j1kuDt2n7ZPcz2iYVsSqYQVKa2RFw3DZyW0k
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

sunxi_nand_hw_common_ecc_ctrl_init() describes the OOB layout in a
struct nand_ecclayout: one eccpos[] entry for every ECC byte of every
ECC step, and one oobfree[] entry per step plus a trailing one. Both
arrays have a fixed size, CONFIG_SYS_NAND_MAX_ECCPOS and
CONFIG_SYS_NAND_MAX_OOBFREE, and nothing checks the layout against
them.

With 16 KiB pages and 56-bit ECC per 1 KiB, as on the NextThing Co.
CHIP, that is 16 steps of 98 ECC bytes: 1568 eccpos[] entries. With
the default CONFIG_SYS_NAND_MAX_ECCPOS of 680, the writes during probe
run past the end of eccpos[], over oobavail and oobfree[], and about
3 KiB past the end of the heap allocation that holds the layout. The
only visible symptom was 'mtd list' reporting "OOB available:
1577803256 bytes".

Refuse such a layout, with an error that names the two options to
raise, instead of corrupting the heap.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 27a67d3aa2b..063d30dcbb5 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1562,6 +1562,22 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 		goto err;
 	}
 
+	/*
+	 * The layout lists every ECC byte in eccpos[] and one free region
+	 * per ECC step plus a trailing one in oobfree[], both fixed-size
+	 * arrays (CONFIG_SYS_NAND_MAX_ECCPOS, CONFIG_SYS_NAND_MAX_OOBFREE).
+	 */
+	if (ecc->bytes * nsectors > ARRAY_SIZE(layout->eccpos) ||
+	    nsectors + 1 > ARRAY_SIZE(layout->oobfree)) {
+		dev_err(mtd->dev,
+			"ECC layout needs %d ECC bytes and %d free regions, increase CONFIG_SYS_NAND_MAX_ECCPOS (%zu) or CONFIG_SYS_NAND_MAX_OOBFREE (%zu)\n",
+			ecc->bytes * nsectors, nsectors + 1,
+			ARRAY_SIZE(layout->eccpos),
+			ARRAY_SIZE(layout->oobfree));
+		ret = -EINVAL;
+		goto err;
+	}
+
 	layout->eccbytes = (ecc->bytes * nsectors);
 
 	ecc->layout = layout;

-- 
2.56.1

