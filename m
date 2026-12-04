Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B56606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TF3qHbFn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOhYfvNg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 810E9610D8;
	Fri,  4 Dec 2026 18:15:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V5Qa9iTPg-Mh; Fri,  4 Dec 2026 18:15:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BAE136116B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408134;
	b=g4dRnfbi4eIk6/LjDpkctp+cb7giDeVpksUplhO7N7RdZEmZ+IaVX/fHXw45t5b82DML
	 OYb2E9pIf0ZwSyUt+h8POX+7TAWlDk03ys+uN5+xUDNTlF+4TtqvY5LSFp4htJW4sSaLd
	 ggLzwcIopuo+RMpWDVS67RT/Kz9jU8Qvow4GfxLeCHJEmwy9FUO8BY/vAsQaWhvg7wmD+
	 R3F4P9M7G3UFhM3BPkYz9ci0ssy5P5AOU2oI0+LyrOM1QMbL/h8QpaiChKwkCBgq50MAe
	 2gytNfStxaKhvH3dpLn37niJ3tEDwJCf16LjEAThPKMD3WJuGxaWdYeKjpoC8sf9uaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408134;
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
	bh=WwauE5ZM0kisLGt9oTjAk/weInza/bEisGJQ25uq0Es=;
	b=WYYGFiO3jqDJrViJfvytDsu/JivcHEwbG9xGcN2HZBHNtwlFYEdX1kOo2HiJkBzzxbT7
	 PjTvjm1ecQWyBw3qfJQCmLYIDQ0PjEMi/6pSr6hOQydJRQ7H9Ow4NP/dHtXDWp2W2pcVQ
	 oLfjZZIJ/eB0BN5RbNNHgJLV8qEEprdSyN2mYTbyVzZ7nCoQLtb7FdFoOKjfamJqUkKxS
	 nV/GE4WHEgEvmqONREOufpmW4BPpS04uePxnOxcUNXaHmnlr2O2d/uN7IRQO4JcfYHQ7r
	 zX8gB/L1g5j87bOL4bm2fX9zTtBz4QfAMFmYSfityMq/zUUAeAUHt33mSRu48SHZKDg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOhYfvNg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408134;
	bh=WwauE5ZM0kisLGt9oTjAk/weInza/bEisGJQ25uq0Es=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TF3qHbFnbWuBQee2x1iJO6FJorU2jk5TCX2yzuxeYL8XxpY0h2yTL1LdtjB7M0vb7
	 3Is8L8HCxAo3BB7ZeeVhfTK7qQ2YE7TTG7Z3kKpYqoF4f95P48DqrzXL/V2D7aHNHW
	 xljhAFp2Pfwz6Gt+I0YkbOPqSmn141pZL3sdbkw8W4FFpvDoQUFVsEzyaChAawX4NK
	 x6/6fln1TJl3U+NDGuqLPyk60WXroLA4uxiva6ACjWHqFTIOd+QUqljKcgtUCJyIGC
	 0wz6oWq2f4VPerjOc0157STO6JdZV+4KuAOhhuyhjhoMKdpJvl0oc+IlHvjg5wyQlN
	 6qc2n3RMnr2uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BAE136116B;
	Fri,  4 Dec 2026 18:15:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 610D5158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5278F61B68
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NC_vnjI2WVdG for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:14:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5E65B605AF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EOhYfvNg
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5E65B605AF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:55 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo868063f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796404494; x=1797009294;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WwauE5ZM0kisLGt9oTjAk/weInza/bEisGJQ25uq0Es=;
 b=EOhYfvNgm7Vl/Q2r+/Zt2YBFnxRjEB+Tq0/JrVPEsed0jM2smeV0TM22eKvuIQ2mrR
 e3tzVVixTRhEfNRa0D1FIYON3V/+5STIbNI3j8JstbxNtcLhWs2kb/3EcPrkoqdJr/N/
 f7k7UlLv8qe4WFWI+2OqL3x3T13cCZRTTI5b6rfEhJPNQlcxu0EyLmbHrR2JmdHJiL5/
 S2Job9jWg7hvwIX96APdhKeXWtpzXEL29HKSyqKX01ZZ5IZZq9aesnQ4hLAVLEL2R/MK
 YAMmnb+O1lAf3juCAq5jZAkAt7sxY1UwekAKKyyHjlaYVfdxKiKPFZzXX//hVl4immBh
 ay/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404494; x=1797009294;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WwauE5ZM0kisLGt9oTjAk/weInza/bEisGJQ25uq0Es=;
 b=RK2iQdL5dVREXbD/GxNFVIiHHenXB9z8McGy33EDQTMr6FxMLOchuXUvZvUJ0amNs+
 IyqjI0MRSSl+fajgYILinIldmev1N6LzOTScobkZ2rqm3Md9tGm218gWq2SF2Y2Vhkz8
 1s/6hHFkJ/+KEhyHBKJpMI9inE9XAd1krpHueNlZw3gsVdFZG24x6MtUb9whTu+lHAd7
 q49PW/IL1AAXIyjG2ieMpNLdEW4Llk1ABk6OeebqktULEZwJUSk8Ot/iI96RFdTCGKWt
 ENs3f3LFy2eNLl8gznA0NHaeBVLihqrmSO8UltW9mNFwGswIpdRqADjIXHB/0t13gxPW
 xobw==
X-Forwarded-Encrypted: i=1;
 AL+hErGdb6bnUv3SeIHXFv50m4FXWrEIZwjtBuOKxNikkGN2PhOLPMzY0FQYmsSqpupW/UqMWpHtvO8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE1uNM7eAD2HjUlQK0HyqFmjvrdHCXW2J8u/cvnSh0kBsu8aZIH
 wbF6qUfIrX+iBsnphjV9MncJDDLvxArdmf+btwPP9qoszMHfAn2lj3Q7
X-Gm-Gg: AZFdTZeYcQammMZvFiuM//KBvR4qeamin6hJ2u+omVAw3FzZ9gv/L/ezAHMqgy4eB17
 ZTbvxOCPWYHTFY5/A32HiObi1MUMAY8HhKY1x1HFG8t4E+/9KqJtksbqcoKTrZ6aHSGbd4n2o8Q
 FKOJOHGhHzDyrzr2E3A1TFVVtxdD1DYiuoYBg7KvCQpAqzz58jeuupG72GR7V7/8G88UUPx44K3
 iUnnabtyL+1RJRklyBgonRI9rf4LbZTkERVEuTAKKAP/sT/YPjnDSQv8qpkyPzO4VvinPZGpt2y
 OiaAnY2p245bgoIubSbu18mR3nik4UQk1nlTonq3q11MCP5bAInb40YkkVYmZ3k0oPc5ip3ot6y
 LhP4dzv7gM3IJrIarM/4BkfH5uKsS7+63u2D011Y65K76c/1t2ZrJzARwWhXDNEWJDVnclDMH/s
 dcTqpNqyIpvZusgKtPZT0GyALfQ1aQ+/kCs7CgSTGaO7wHYCOZwQMsg+ccF931x0trDygAg3gMw
 MKQ8OKVAV/cF8VYVcwuj/aPw0iWmryO7QR7HSqXC0rl9AFxempiop4dRuTa8yyQTPoQbqDL2s/r
 LKyceILr5xvFnsAv+BkOCXgS6y5EMWtPIMmV+jmnqKJKoPc7IfvPRdWKp4oqkbqi20gE4K29bkO
 u2f19XXR+cgBz
X-Received: by 2002:a05:6000:29ce:b0:4c8:135e:b43c with SMTP id
 ffacd0b85a97d-4cf48b3d19bmr8569024f8f.6.1796404494063; 
 Fri, 04 Dec 2026 09:14:54 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm5869388f8f.14.2026.12.04.09.14.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:14:53 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:14:45 +0000
Subject: [PATCH 2/3] fastboot: nand: Count bad blocks in reserve()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fastboot-nand-v1-2-ca2c67e58c99@gmail.com>
References: <20261204-fastboot-nand-v1-0-ca2c67e58c99@gmail.com>
In-Reply-To: <20261204-fastboot-nand-v1-0-ca2c67e58c99@gmail.com>
To: Sean Anderson <sean.anderson@linux.dev>, 
 qianfan Zhao <qianfanguijin@163.com>, u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Steve Rae <srae@broadcom.com>, 
 Maxime Ripard <maxime.ripard@free-electrons.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404485; l=3051;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=Nu6elmjzKTLutyjrO6gobaT1m20W8tS1SNoSgsGaCIM=;
 b=1CS6Rj+QPSKJ1B1Ezh+rXdJoEz9f/4+dW3udHVVV3KbQ0WseLltMdGIuGZc1E9YcquRFe2a7x
 bwg5Zs7PBqfCXg02uXJLbnXjznN3fC4i5z6CZ9EuvFqRPhdyIYtzk5O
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

A sparse image describes skipped areas with DONT_CARE chunks, and
write_sparse_image() asks the storage's reserve() callback how many
blocks such a chunk takes, so that the next chunk lands at the right
place. On NAND, fb_nand_sparse_write() writes with
nand_write_skip_bad(), which steps over bad eraseblocks and counts
them in what it returns, but fb_nand_sparse_reserve() is still the
stub from when reserve() was added: it returns blkcnt, with a TODO to
count the bad blocks. After a DONT_CARE chunk that spans a bad
eraseblock, the next chunk is written one eraseblock earlier than it
should be, and so is everything after it.

Walk the eraseblocks of the reserved area the way nand_write_skip_bad()
does, stepping over bad ones, and return the space used, bad
eraseblocks included.

Fixes: 2c72404687f1 ("fastboot: sparse: implement reserve()")
Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

the area I flashed on the CHIP has no bad blocks, so on hardware only
the path without them ran: 46 sparse pieces of a 1.4 GB image, each
starting with a DONT_CARE chunk up to its data, all landed in place.
The bad block path follows nand_write_skip_bad() and is untested.
---
 drivers/fastboot/fb_nand.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/fastboot/fb_nand.c b/drivers/fastboot/fb_nand.c
index 1d8db1c8b11..c022e87bd86 100644
--- a/drivers/fastboot/fb_nand.c
+++ b/drivers/fastboot/fb_nand.c
@@ -130,20 +130,33 @@ static lbaint_t fb_nand_sparse_write(struct sparse_storage *info,
 static lbaint_t fb_nand_sparse_reserve(struct sparse_storage *info,
 		lbaint_t blk, lbaint_t blkcnt)
 {
-	int bad_blocks = 0;
-
-/*
- * TODO - implement a function to determine the total number
- * of blocks which must be used in order to reserve the specified
- * number ("blkcnt") of "good-blocks", starting at "blk"...
- * ( possibly something like the "check_skip_len()" function )
- */
+	struct fb_nand_sparse *sparse = info->priv;
+	struct mtd_info *mtd = sparse->mtd;
+	loff_t end = sparse->part->offset + sparse->part->size;
+	loff_t ofs = (loff_t)blk * info->blksz;
+	u64 left = (u64)blkcnt * info->blksz;
+	u64 used = 0;
 
 	/*
-	 * the return value must be 'blkcnt' ("good-blocks") plus the
-	 * number of "bad-blocks" encountered within this space...
+	 * Skip "blkcnt" good blocks' worth of space, stepping over bad
+	 * eraseblocks the way nand_write_skip_bad() does for the data, so
+	 * that the next chunk lands where it would have without the gap.
+	 * Returns the space used in blocks, bad eraseblocks included.
 	 */
-	return blkcnt + bad_blocks;
+	while (left && ofs < end) {
+		loff_t eb = ofs & ~(loff_t)(mtd->erasesize - 1);
+		u64 in_eb = mtd->erasesize - (ofs - eb);
+
+		if (!mtd_block_isbad(mtd, eb)) {
+			if (in_eb > left)
+				in_eb = left;
+			left -= in_eb;
+		}
+		used += in_eb;
+		ofs += in_eb;
+	}
+
+	return used / info->blksz;
 }
 
 /**

-- 
2.56.1

