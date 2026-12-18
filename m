Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B7A606A68C
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZkN6AHGb;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RyQIa8bH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A986410D5;
	Fri, 18 Dec 2026 09:48:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cFhTShwILT4W; Fri, 18 Dec 2026 09:48:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DED94410ED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587293;
	b=K1Evb0E9kPcnMSWgTkoHW+hozdSl4AqnuUfQwgUuq76EhrkKaCwzCFCLJkCldJQVkiX8
	 oJa0ugLon7q9ROz66zBKx0Ke5OEROm+lKIiKnhZsULsEiXzn3wLmPiAI75Arx1Drw80VA
	 iJNRuVVbCCztFqT8x1nJ5iiBRRv6E899bkaZlFiJB7B8v8dtwocZYGjavlx2Iv34D1Yt8
	 G5kfSR6gdyNbEtAE+SS2ihPUif5qEUIQCLp5mo9E3QLtP2ZTjAK7v1E3p10+VVtPrHqbc
	 bAZmfaXOCnRESo3Ez0CsDIEfbBuRVWDY1C5pkyTL+FNoECcJc8wV/c0C7V48tj+mPbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ZdgVeD0cg+CSbtYJFXFa6HuTZpw2BVmEAQvLBHgq3hA=;
	b=DFopTzSTCHNkY1OxLgBvxFBc/zPikyN/G5C0HdZ1ofcDdboBj0Fm76u4vcUt/+tBRwJW
	 f9Pw6xctKeirVZ/OgcgmABXmz+P37rt5OqFW/c6IZvECNa8To0IKi8mnm7zfnDoD51il2
	 n6de7GlEMgjiTqhRYwTvoI0LTsf+z/gu5hxJdfEcsZG9q9Bj8b/y+NZYDWJo15TR5KBKK
	 IiU8waqT0hp29BCOXWMfhcewnDyEv4aWTRkq3U2kft71BYnKWDrk3x23HVG7VqJvq8lGZ
	 owTcYuPFxmgQmitvA/FsYa6oJ2eMpkXMBdpzmIskTU5lvZ5XFMBg04QmpvhnJxVZCGw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587293;
	bh=ZdgVeD0cg+CSbtYJFXFa6HuTZpw2BVmEAQvLBHgq3hA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZkN6AHGbdA2qZYfQbbck09PRoTgaViKkvojBSxqTOZZlSW78FFmXhzd7aMjDvKg19
	 +G07VK3F4V0Y0+Jx+vI7edkp2JnQ0Xi1ghwNE0ipoeLOFbkX85HgwtqLw4qeIvrncb
	 F5Fx3k/LurXG457I/6+jPQ9W5k0GwzxU+KAXxEkNeKGCXQ9lTvbfPTa52ERpwGDXOm
	 +AEhfsk0ZQpgeMCDUKDTfDWUMlwy/NC1eaK7BNx8L3BdWuTN7C3R3D2zj1zj4xq6Qw
	 O/2cXjM0ulZ2qyNZZFb+kEaD8AjLXgURvt4eJajevlDGj+bwqyReKyMpQKqI3N3bN1
	 r8e0uJG+NEcZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DED94410ED;
	Fri, 18 Dec 2026 09:48:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 91011F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 89B71812C9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OXuYJ3l7q9zw for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A3C308222E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=RyQIa8bH
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A3C308222E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:58 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso11296725e9.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587276; x=1798192076;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZdgVeD0cg+CSbtYJFXFa6HuTZpw2BVmEAQvLBHgq3hA=;
 b=RyQIa8bHzV7fNK+zpRwpytSH4XH63fxZNEmiqt5KqQsifSvaXaHdU0crIv++KIbpoY
 QXyBDAGlz1UsAsTmwrf+rYXzk/TxzBQpEgyOLS0ifTPEqacyaSoBfzGnkkGiqu0G/RHB
 UCzSAz5B5s5TTfUR0UlvRR4tGUyiSBvlIaLF3/kzb+cRcNsF7QSa5A+FgAjsAAURi2qj
 h3ogqXcXg9a2zMDaRlzNWmjsjrdE+twg83CMkgeKNjaXN4pgEJEigRJJwIZbLXs9YXfs
 VCVdXxOmjv1/4vk2bTyY+KMhw5TrHGD2ctUMtCa4ZsbOvWkSkZETBc8GWA8LbORw+2w+
 ePJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587276; x=1798192076;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZdgVeD0cg+CSbtYJFXFa6HuTZpw2BVmEAQvLBHgq3hA=;
 b=T3AvFgmyyo15kcGbIp59PicUHI/yPtvGIksk0TSKqh+7Pb8LgGwwNEZ7WgRof6zjd6
 ZHNOgFfi5sQW+j2LwefNrGKwFYvZ85EGy5EUzi6i42oY/Nu8Qj9EoIrpzSkvtMz+gcw+
 aPmNdu8thvUnh4iD6V8MecWEpKSYVS0vCJibdQLvebnbXHNcM2t8/mfxTFUo2H1/hsJJ
 pEYoR/3VelOHIO0tP6KaBkz0qK+/9Eu9RV8TrhWFf/MPRcxJD/jdb0/6gUWHs+5UoVCN
 PRfnbkBLI48qaRbIm676EvpXOduZu/XAJ3DwpnskGYuGJRQi7V0nIimj28+/etvn1ECH
 1FTA==
X-Gm-Message-State: AB4q+uESRdhOTOmH46swN9ZmyATSn7aW9I2SXmedrbynnM8wpjz146ak
 GaiG4PYM9dHU2ZgYpOthQ30somR+hVVTIo5sc4CEmYKKexu2Ey/yELNNe+GiTGEGPUc=
X-Gm-Gg: AZFdTZfSD1C/s56M0wVFP5HCxYKrAE0j/FPxaAz077/M1/qOpH4zzY1HN2Dx5NMXn2p
 hLoieJYfUCMOZAolAw4zoLvIKT+1GTHBuQ6/60FCe69Zm/QxeEzph5EhzJoZ7CkHohexQde0GgE
 9VIEO+wDNf9oN6nRhsl4tOmada64JRB8v1KpZ+6F+LpXH/VAJI/cIUoPZldtxRJ02RP/58wujEB
 eTXSofUTJ/h+1p21U012J79WbRzn59Wmz86fgsdX5ZsNRGpwzodVQdQDcZM+rTlzV+Q2YEHD55p
 joViDXNB25zCocbAD+tslx9I2w0nbIVicrGdm8+t4QjUEEhagmnuQXDHe4/CGglGlgqXQxmwP8R
 H0SlypH+H9q74KtzLKlebHK1jEw8PtnNarSXNkZzrunUsx3XPjL4ZxE1+m6IgtAGuLPOnsm2QGd
 HeLxUiB0flItDIQwEZ9Er1n79DwVzZdbcYQ2951aXjgDwTaIWMWrmdkcgIaV4UIYjzy0uUMpf79
 uV8XIi3y67G32pWea0wiOTBK1tJUonuRnqw4Dh7XEtf8HP4+yY9laillxchQ4ZAN1trDbkcX8i2
 fl8M6dQlq+iks6W9+Kv+k6kw2gbx5f6TlsY36+zWbx7uVa2enGUxqe06RCq1yOTYBZYXUJEP3dR
 poQ==
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id
 5b1f17b1804b1-4bd9e069888mr75255885e9.4.1797587276576; 
 Fri, 18 Dec 2026 01:47:56 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e616sm19932260f8f.14.2026.12.18.01.47.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:56 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:47:54 +0100
Subject: [PATCH v4 7/8] env: flash: Drop end_addr and end_addr_new
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-env-flash-erase-v4-7-65d35a7f7e67@baylibre.com>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Fiona Klute <fiona.klute@gmx.de>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

end_addr and end_addr_new hold the end of the flash_addr and
flash_addr_new sectors, and follow them.
env_flash_rewrite_sect() and env_flash_set_flag() now compute that end
from the start of the saved environment, so nothing reads end_addr_new
any more, and only the redundant env_flash_save() still reads end_addr.

Simplify the logic by computing the end from flash_addr in
env_flash_save() as well, and drop both variables.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 2340926b07a5..cd5474acddf5 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -49,19 +49,13 @@ static __maybe_unused env_t *env_ptr = &embedded_environment;
 
 static __maybe_unused env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif /* ENV_IS_EMBEDDED */
-static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
-
 /* CONFIG_ENV_ADDR is supposed to be on sector boundary */
-static ulong __maybe_unused end_addr =
-		CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
+static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
 #ifdef CONFIG_ENV_ADDR_REDUND
 
-static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
-
 /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
-static ulong __maybe_unused end_addr_new =
-		CONFIG_ENV_ADDR_REDUND + CONFIG_ENV_SECT_SIZE - 1;
+static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
 #else /* ! CONFIG_ENV_ADDR_REDUND */
 
 static env_t __maybe_unused *flash_addr_new;
@@ -218,6 +212,7 @@ static int env_flash_init(void)
 static int env_flash_save(void)
 {
 	env_t	env_new;
+	ulong	end = (ulong)flash_addr + CONFIG_ENV_SECT_SIZE - 1;
 	int	rc;
 
 	rc = env_export(&env_new);
@@ -225,27 +220,23 @@ static int env_flash_save(void)
 		return rc;
 	env_new.flags	= ENV_REDUND_ACTIVE;
 
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
-	rc = flash_sect_protect(0, (ulong)flash_addr, end_addr);
+	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end);
+	rc = flash_sect_protect(0, (ulong)flash_addr, end);
 	if (rc)
 		goto done;
 
 	rc = env_flash_rewrite_sect((ulong)flash_addr_new, &env_new,
 				    &flash_addr->flags);
 done:
-	flash_sect_protect(1, (ulong)flash_addr, end_addr);
+	flash_sect_protect(1, (ulong)flash_addr, end);
 	if (rc)
 		return rc;
 
 	{
 		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
 
 		flash_addr = flash_addr_new;
 		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
 	}
 
 	return 0;
@@ -322,13 +313,9 @@ static int env_flash_load(void)
 #ifdef CONFIG_ENV_ADDR_REDUND
 	if (gd->env_addr != (ulong)&(flash_addr->data)) {
 		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
 
 		flash_addr = flash_addr_new;
 		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
 	}
 
 	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&

-- 
2.56.1

