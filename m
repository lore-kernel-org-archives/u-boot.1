Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85C6606A330
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K9u/7hsF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfZYbkm1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B38B881E86;
	Sun,  6 Dec 2026 12:44:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UN8FnOkbT16X; Sun,  6 Dec 2026 12:44:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 734A581E64
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561040;
	b=qOlaK45g3yqQfSmp/l6w+xC75capVXOcP4YjfdWklbExCHrNt5YarR0BWv5HB/ww2hNS
	 ikUlpRPwNo0/K5BrKdwo+LvY0bu1pAA9wLk041xPXw6v1cRAfkll1ENZ6HzckZGymU7MH
	 cLYsjZplQykXbsdwpZpp0L4uCftYn9cNatCK3lvhZlmrE7WEjKUn86GUJPUGcji7ccRr8
	 EU7ngnA487DcoJXwSH1uDmKB5Ek7kGJ1/lMM0wLlnwcGgHxfHWpl4lkgMShxyJEkWwFtf
	 L9xmj+DdD5QRmEwRvnjn4Jg7JriHBv7G6Ecqm8s6U8Hvq842OiTCidd0K1LUmfhzWMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JaFrMKh4fsvh3IShGuGQ23hZyCc+bIsrPl0VhtTDNxM=;
	b=BvvM6n5IMIPU9Q93SEYwjhipmZOkO00AfiR/L6B8k6AiHjMAHQ8ixb7MmEWuErWEK6QN
	 5OC1tMjyR1vZ/bCiNgidbWSnECxN5aSAeEP+6pVSY541a1TMVSe7ip8kUsoAGCEFxQaWm
	 kES9ppq1Yi9nUucvRIhXGdf4SFrUA8nb3Bb23G5R+vLhW8i8Mm/ncP96Anjy6pkUU3MXK
	 Xj6c0VTOP9SAftJu3KQn8XJhifS6/f48wuY+YU/rezFLCHR37H6w0Dik0fJRllHVXjVf+
	 hRpxFZcdZ1gTQNO2qRsnIk+RcfnGX1LWdn8s37l1qdEZJCNVY1slyld4mbcJCWSx9Ng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561040;
	bh=JaFrMKh4fsvh3IShGuGQ23hZyCc+bIsrPl0VhtTDNxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K9u/7hsFOO+0rxzyhxj78PXqbmZ5vnvIhflCY58eGqXPmStpvSw2T+5r9qJy17GaD
	 9waZop/0isYRz6nzaojYtdEG7UvYCSPfg7pnf6PxTA5RslHhtUSYwDtTdzAMukmqqz
	 jA6QpLvOY5GTurnYdhU0MeqZT7KMe1xtaTfUti/i7BGGvQZacBF1blX3quBXcVyMSW
	 f4NK5YxFgP2VOMF/g0gTH6xLv75r/OMT2V5vya3NnyeoB9qqssbdsDQXcmGUQ1ztMV
	 dxYdEq4bk17oBOWIWEzJHbturm/NKCGFHgsnPeEPu9LKB01VmDnKJSvZYEhMLP4DS3
	 yXGLG4ZAVzk5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 734A581E64;
	Sun,  6 Dec 2026 12:44:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E38D0325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D59DC6061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EhpFYIiRqnEG for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 11E8F6061C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pfZYbkm1
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 11E8F6061C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:43 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-8633b750a12so1197001a34.2
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561022; x=1797165822;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JaFrMKh4fsvh3IShGuGQ23hZyCc+bIsrPl0VhtTDNxM=;
 b=pfZYbkm1V9zeH5pfTaqrh9djazxO61kNT988yZxuMRVt7gs6cUNqHH5LOQhM7qpvWe
 J0/1qSOot6G4vuPK2kH0yfeHSv6kRHKQC0wwvVxoAGLWUYrDcAv6UIYqfpaZUaN8bIpA
 mGxgYVBenkgp7GMN/JI0jC6xo12RBKU1PQsh8mF4B35YcFycp6u9wx2y0HdqBqffssLj
 dnU04vGHAlH5yMc3iKrFzeF1Z2zm4hOi7SaKxSJlVsWe9H9FwmgPnDi6yabWS/4ZC57H
 KkjRm8hC6CBAWIYuV9ontC+IckPbY17DAHnQSaePzljBFaDLcqcOxNBjHMldGbgc84jY
 0odw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561022; x=1797165822;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JaFrMKh4fsvh3IShGuGQ23hZyCc+bIsrPl0VhtTDNxM=;
 b=pDRPRkGGXN+CVRq+VFPbxLHwMvXt4xX/ClIvkEHW+BZSGnj7r3AjzD49/puVnqLSX7
 X3Kpmf+9xB4O2x0shG7cd5OdGrSlAuzZyfwkkhIPcSHK5I1bK9w+6E8FbtZLt46Y3QFk
 u4NlSlD0d5MATC/MRUG83ecuXSYQecrVIDdkhd4cqdzodwYO8AwyxAr0Qy+ZlcD1qfu+
 Tkkj7H3UQvWl9Gsrkt5NI3BUUP1GwKfNkU4Ji5mOihzFqn+8JVdjfxG7Rbh2FXO20wiJ
 ywtb6Ft6kR4+Fp7WuQKM4VpEUG76SRDnG0iKrDL4R7xUEAxFTKd0n4vE4VqZpzVmxc41
 NRIA==
X-Forwarded-Encrypted: i=1;
 AL+hErFCu8iEGC9NYYQrOypij5B+Mww5v+9Usk/uK0QYgSNsgLo6xL6+h78b6zsL9sj4CBYOyAf4XLw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z87i5n72XUrwjPbC7KluNbxRYxJqY8sRsLMsk5S0oGYVejKyWL1
 EDc8KuUNiWpCrFLIybLaxhpsEqud90d2yWHsqPNzP8dpEq50kAj4BwZ1
X-Gm-Gg: AZFdTZe3MVYpGNZlaQEjgcnRf+mn0Mmav+eXGhMLE7ZyvVHCe7h6oXOHYcHs9DImmBZ
 HtnWt4uZviL62rVAGxgM+06MbZb1pifB29XtUKRSwoA9PMim/+iEUIlfXWGCSp36Z3zsJz1qzVc
 WrFYV0f3L58jhrPnQ0GNZj+jvIzsl9zk+Zz+4TfqKkvUgKKmshOj8SNO+ri6CxT/tGBXGHPlrVm
 L/Mn/lLPmGkYrXCY1EXdbmyAvpSmAQjjE2qSFgE6MulykG3+kGtySJv3KwCrcQ7Br0boud+pBT8
 h2dLQWpaCz8KDCzRbWKIrXKhqJZhItvz6397D3Dn5lJQVKgF1O0tKewj1JQzy0aMpAN08HUG1P1
 Hu71c3Dw/QWLdjt7i6lC6wlb1tmmege1vkMGOj7TusNvNh+UryDKNEYQ3X0lhX1uFNhD5n81HcY
 GCSZnJYNLS41PUvniVz9c9qfptllMWoKCRv6pTo0ly2CDc/tqcIc9sMK81uBTqnuFsPocoFsvex
 +tAPjvHGgXgr/UgBytH5483S8D14pxro3WenH0ZY+eHU0VQS6SICm/P/W4cDQHGl3ilASMi0yvk
 VXxuHF0frGui+BqzQrGwwHrO6EBnw1T8ACbYpYDGdPRuA7dF4OO+ye9dJ3HA1vXc5hFGY7+Kye7
 GMgUrAlFF3CpXDmaR5JLbfDaOFxBuzth27xoZ+lKkn3y4xq1dMMgYgq/fihWMM5xfvKRHjB78xx
 5pZb+D0sCWQogJvm+lHMsjaKhJARYbyreLXnjlA3UqhvTiFjkATDVVAA==
X-Received: by 2002:a05:6820:822:b0:6d8:1b5b:3a7d with SMTP id
 006d021491bc7-71bf203a83amr5742103eaf.22.1796561022063; 
 Sun, 06 Dec 2026 04:43:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:21 -0700
Subject: [PATCH 24/29] mtd: nand: sunxi: share protected OOB register accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-24-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A PIO command handles one ECC step at a time, so the first protected
word is in hardware slot zero even for a later step in the NAND page.
The layout already supplies the number of bytes to transfer: four for
the fixed layout, and zero or more whole words for the variable layout.

Pass the hardware register index to both helpers and transfer that
many words from the same register bank, as Linux does. The bad-block
marker still gets its existing treatment before writing or after
reading the first step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 46 ++++++++-------------------------------
 1 file changed, 9 insertions(+), 37 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 1c2e5132281..dfe3616b69d 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -949,38 +949,16 @@ static u8 sunxi_nfc_user_data_sz(const struct sunxi_nand_chip *sunxi_nand, int s
 }
 
 static void sunxi_nfc_hw_ecc_get_prot_oob_bytes(struct nand_chip *nand, u8 *oob,
-						int step, bool bbm, int page,
+						unsigned int reg_index, bool bbm, int page,
 						unsigned int user_data_sz)
 {
-	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
 	u32 user_data;
+	unsigned int i;
 
-	if (!nfc->caps->reg_user_data_len) {
-		/*
-		 * For A10, the user data for step n is in the nth
-		 * REG_USER_DATA
-		 */
-		user_data = readl(nfc->regs + NFC_REG_USER_DATA(nfc, step));
-		sunxi_nfc_user_data_to_buf(user_data, oob);
-
-	} else {
-		/*
-		 * For H6 NAND controller, the user data for all steps is
-		 * contained in 32 user data registers, but not at a specific
-		 * offset for each step, they are just concatenated.
-		 */
-		unsigned int user_data_off;
-		unsigned int reg_off;
-		u8 *ptr = oob;
-		unsigned int i;
-
-		user_data_off = sunxi_nfc_user_data_before(sunxi_nand, step) / USER_DATA_SZ;
-		for (i = 0; i < user_data_sz / 4; i++, ptr += 4) {
-			reg_off = NFC_REG_USER_DATA(nfc, user_data_off + i);
-			user_data = readl(nfc->regs + reg_off);
-			sunxi_nfc_user_data_to_buf(user_data, ptr);
-		}
+	for (i = 0; i < user_data_sz / USER_DATA_SZ; i++) {
+		user_data = readl(nfc->regs + NFC_REG_USER_DATA(nfc, reg_index + i));
+		sunxi_nfc_user_data_to_buf(user_data, oob + i * USER_DATA_SZ);
 	}
 
 	/* De-randomize the Bad Block Marker. */
@@ -1168,7 +1146,7 @@ static inline u32 sunxi_nfc_buf_to_user_data(const u8 *buf)
 }
 
 static void sunxi_nfc_hw_ecc_set_prot_oob_bytes(struct nand_chip *nand,
-						const u8 *oob, int step,
+						const u8 *oob, unsigned int reg_index,
 						bool bbm, int page,
 						unsigned int user_data_sz)
 {
@@ -1186,15 +1164,9 @@ static void sunxi_nfc_hw_ecc_set_prot_oob_bytes(struct nand_chip *nand,
 		oob = user_data;
 	}
 
-	if (!nfc->caps->reg_user_data_len) {
-		writel(sunxi_nfc_buf_to_user_data(oob),
-		       nfc->regs + NFC_REG_USER_DATA(nfc, step));
-		return;
-	}
-
-	for (i = 0; i < user_data_sz / USER_DATA_SZ; i++, oob += USER_DATA_SZ)
-		writel(sunxi_nfc_buf_to_user_data(oob),
-		       nfc->regs + NFC_REG_USER_DATA(nfc, i));
+	for (i = 0; i < user_data_sz / USER_DATA_SZ; i++)
+		writel(sunxi_nfc_buf_to_user_data(oob + i * USER_DATA_SZ),
+		       nfc->regs + NFC_REG_USER_DATA(nfc, reg_index + i));
 }
 
 static int sunxi_nfc_hw_ecc_write_chunk(struct mtd_info *mtd,

-- 
2.53.0

