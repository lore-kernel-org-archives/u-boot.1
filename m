Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19888606A33B
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hz+IFhNH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/tUX57d
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E9C1660FC9;
	Thu, 17 Dec 2026 22:26:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h5paVB72ZmgD; Thu, 17 Dec 2026 22:26:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1000060F92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546362;
	b=p0nHvTMP9ANeeUSmvl0RPK6tYero2WWdunP/jgdfiszwHryx/bpBbdHdAIEoFk0ZeyS9
	 YLtFKcRsZMCE48FA035db8qssH0KMHXzoAYdh3i3v6fusml4H9eFb37Bc1YhcE/bLA3zZ
	 0oK95BZkZtWCvd6MdvjzKel9zzdzNsQdtdmrIh8HCq2TvWAYujdJRlK5S70wvS4lq7tqZ
	 kxKb4wt/0jG2rVLOWowHnGlzlN94zCHOX+Rq28WFKTGmq0oCk6Pzw7AtIl3dvdyyhydkr
	 Mw2ag/cXNcmx8CiUbXZkdPO+uz+KfdT2PBDb/nAGTHR5UPauAohio70tZv3Q5+O4+Lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546362;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zovVMwJP1pws72Z7yzY8ltJ4dozBqpQaGvitNP7Y6PQ=;
	b=pEaQSWjxrhAoTgoTO1GWYxFktOkBk1cyYl41/PDIMeoUIrL99Nd/xnXELgdBNTtee85C
	 cgbJVW+x2gbbDU5DTRSt7Bav8OPWTwgAL4PqSCVfD6jz9CkJZI0E9LWgCvy9lrp/25llU
	 aPZ+2hEUSQUe1hmEWZuWL4a22goRIDPVkkoOQHLEVXzLToNxjxGgnUsSRKC8TiGbgqeAL
	 DBl5UU4yFUcaRc7mHmubM5wAlBIx6+D55FCMNJRAuT6j/35a4A6B7egBXCD83EiHXLRX1
	 WZnKbE3xKVP4ZIz/wd5AEo9Unb3J2hvojq0KWD7NFWnBzMBsJoWCSOq9J7JijqLyA0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546362;
	bh=zovVMwJP1pws72Z7yzY8ltJ4dozBqpQaGvitNP7Y6PQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hz+IFhNHav8Fc4HD07wXNUWL6dNAcvE8MZy0ZP15BuI8qwJemRi/0k0JMKt3lpTN+
	 MKJYYGeft16cqZ70ggt9F+siS1yoTBLUCAiF+HsKv3xH+VWBAzzTfH+JvLipzTPdNM
	 LFn2CPX8SC09yFFZmrHBnoeK0sccqSt5CeYVeRA0cupwAbIniI65NBABfc03iWqbwE
	 g30eeScMrkvMgwwo4venTMznCXiKMLmgZd9yepIptui8u+Op+XlF2JwfIGAXKLl4yx
	 Echa3KXyA6Pw4KsaeyLNXsyf6V4b0LAkqimxrO07Y/H8SoH94OEmL8VLlWrGshVHpJ
	 bGKOOcAVXByeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1000060F92;
	Thu, 17 Dec 2026 22:26:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E0354D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C5C058227D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 53vqMjBb1pn7 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:25:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 110FA82253
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72f; helo=mail-qk1-x72f.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=J/tUX57d
Received: from mail-qk1-x72f.google.com (mail-qk1-x72f.google.com
 [IPv6:2607:f8b0:4864:20::72f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 110FA82253
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:58 +0000 (UTC)
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-94de109e147so4580885a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546357; x=1798151157;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zovVMwJP1pws72Z7yzY8ltJ4dozBqpQaGvitNP7Y6PQ=;
 b=J/tUX57dMFG9+DWsQFXAEJ3lbPhMiYNpGMMyd2icnVPv9qS+/Iw1Zs1dgauTyEw4Sy
 CBJUkZzjXm5m7BeEay/6RBO0LP/+yOxR9HkeiufqZthE2QLocoCkBV6q0FvmaXvCt73t
 QtqQe9ow1X19i1vPvkSZBPs9+pgI7XR/sNWRKbhg2HwaDDk09d85P/lX/XKdWlqjjTgZ
 yXWNfb7z01XSoOV9D9UH2RM6/JlJi51M0lXbR/cwSD6qD0GsrmmKt8DRdBqYdes4RgWI
 Jbll+cGb09JKay5s3jYlkDlqfTNZr5dtoevok5iQ3naBFovrv4eMG/Jmq8zH/OCDOWPD
 qTgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546357; x=1798151157;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zovVMwJP1pws72Z7yzY8ltJ4dozBqpQaGvitNP7Y6PQ=;
 b=HWLIj06F4MgsB+HNCsF7vz/oZ1qgEW4dMTyRT7lw8JeEYU3aztsyPfUJXpOBgSUW/N
 QY9kFNzn60n/q5dzBJYyzOwHhmvTpaPvmEOK+b3lMgbZJh7FT8BPpZOT80azoye+pYl2
 fr2K0i/hpF9nkuTNfTMA63HgNiZ85kMaarrMoXzsxAWvGIcq98Ys0fXi7pBOKL1fsMKg
 nZk/gEs3DwHB5tOgj0Ge+yFzxjrPf9ngf/lrr1y4b5tjybpV+vX96k+2cT8gejZMWb2a
 AbxVfGPUS2rp3AopXhA0NdI0tuxPpBK98EjY2fRh41zXMOT3cfB/JSlLW+QHI4D0B5j/
 +P8w==
X-Gm-Message-State: AB4q+uECOwkpS0sbB98P36a8QIEA/SI7YyDz2GMDhZReHi6HA8D58+3J
 JQUQqORMrLuccacubiJ5gXJKE13dzayIpHn8BRMzl7oW08aYouRLg01SOKcKew==
X-Gm-Gg: AZFdTZdnM6kT0pz86Pzk8OODwuNAfutaVm/E07qnR6wtva1mb0FKz+6w8oV8rIv9oDr
 u1MNkOSFD5MOuLLi1uJYPjOe8BesVtxp6IajRTrK9Ey+juLy/7JfrjdG+4CByhnr/tqC50PiJtQ
 xlxWBg76YwCBU1TXT7z3ILuM1uTvzc1cmxaDryNwc1TgWBpywMTncM0wFWb72V6ZxKkC8CpesN1
 c9YuJzdg/sxMiryCA9X48eUiolzvxhBeQJWEQUGFQon5ysUlVpMAWQYXOHNDLQkXHosv6PNSSXW
 Osh060CT4MUuzGX4Li6XdMnQAWL6Qt7gh90xUgc+9Oxdgj+Ss93n3YjzoeMwMBc0SBDbQREAZYD
 aStXu6olXotSv19ZhNbenNW9Yst2jL61k0GdWil0gq6IlOVRDvZQ7UZDW0QNM4F6vIydTTBcC1Y
 x6Dzdc6bAbHmjTZyp00jLuAzF4/uukjgohafqYCb2zlCtdfq7ReYvD5hOzv5t74Huvop8e3EnwO
 Rp2DkhWSx0CrpYCTUwWZg84xpn+ueFBoZO3Vv0B7H/06DylscdhJ8wq4njxlOGfQmCg/CgPdiLp
 /7WVnCH/w/c6luRucyDZFpFiPb0sFah53nBaxRoVtjjGmI/8hC4lfxmQ/4vJqAofVVwzBbI=
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id
 af79cd13be357-94e6cb8236fmr929457085a.12.1797546357420; 
 Thu, 17 Dec 2026 14:25:57 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.25.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:25:57 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 04/25] mbedtls: Provide the PSA external RNG through DM RNG
Date: Thu, 17 Dec 2026 17:24:01 -0500
Message-Id: <20261217222424.834621-5-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217222424.834621-1-raymondmaoca@gmail.com>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

TF-PSA-Crypto requests random bytes through its external RNG hook.
Use the first DM RNG device and return insufficient entropy if the
device is unavailable or the read fails. Do not require an RNG device
to initialize a hash-only configuration.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/rng.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 lib/mbedtls/rng.c

diff --git a/lib/mbedtls/rng.c b/lib/mbedtls/rng.c
new file mode 100644
index 00000000000..794180528c5
--- /dev/null
+++ b/lib/mbedtls/rng.c
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0+
+#include <dm.h>
+#include <rng.h>
+#include <psa/crypto.h>
+
+psa_status_t mbedtls_psa_external_get_random(mbedtls_psa_external_random_context_t *ctx,
+					     u8 *out, size_t size, size_t *len)
+{
+	struct udevice *dev;
+
+	*len = 0;
+	if (!CONFIG_IS_ENABLED(DM_RNG) ||
+	    uclass_get_device(UCLASS_RNG, 0, &dev) ||
+	    dm_rng_read(dev, out, size))
+		return PSA_ERROR_INSUFFICIENT_ENTROPY;
+
+	*len = size;
+	return PSA_SUCCESS;
+}
-- 
2.25.1

