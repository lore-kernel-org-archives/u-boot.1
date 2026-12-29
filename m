Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEFA606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hx/CnV3x;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FO9WxAWn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4ECB040535;
	Tue, 29 Dec 2026 21:26:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wzjVYy8d7RXz; Tue, 29 Dec 2026 21:26:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7F86A405F9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579614;
	b=OJ/sKl8FHumtrjLN422VidyI7j7+TixocLxlSRQWUtjMaHoemvQK3Djy9e0k5Jtn+sqW
	 YWndADGoGESRppQ4wFWFziq42mpxAWE8efPyZYgmvwEKzM8WGyQLRBYU0YW7HNCdoL2N9
	 JNRladYOb1aJr3O21MWlaLYxWURZ5Ze4doTSqOsWTZMGVlgykcKFqOvs6OcdPhxOLtv7P
	 59u98vo6yiTC1bMxPQjKOrUvI38tuxdajHMMwCeKbpymsaDy0lgtRPSRwudCo+ao7W0EO
	 uXkuatoozUsW62TVOhdvEa2ZRsPHZizEv8Fs0+tfLRFWdST28LVkeH0W50ljw7aL2KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579614;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=u3dKP+e0a7KvnEBudRfBOOpvM0FXgv35r2UPOX2JXt8=;
	b=MSa33LHYatf1rbKa4kjqpwSfeYOGowzN+cXIdmPCBZR/knmzGMIMKjjo5O6ev6LP6039
	 PFEvb0+sgqRQqy6S9xfsRkH37Ns15kfZ5QJ+N72Q13/w1zNe101inc9LdjOW5Ozah/EsD
	 KEBDaeQlyra58kHSfISSnRPeFq5pfifctGGyRZxuF1LJ9nBnSKrLVWkoO6oiBM5USkzvZ
	 TNA+zwwLLC1oSrNqw6RWDpwSI5xDuV7jlXb5FdzJ+++8++NSI9CO9m7HjwYMc45U8E2kv
	 Ehx8gUEtCtSRinj0F+8NIcYkjVQvMwoHCu3TVYEkFJEReg/d0GBhMUtF9COZdIrYuaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FO9WxAWn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579614;
	bh=u3dKP+e0a7KvnEBudRfBOOpvM0FXgv35r2UPOX2JXt8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hx/CnV3xYIESczYo/sFo73tCQ9vSrkWrq+435rTqzvOb9Td6wbF83ebZNui/A4uwv
	 LbfQElA9cNTauo3XVm0In3e9J+fCt3cI2OMY4fnXNNDh4HL5Ul64wWVUj5YEvMNWDS
	 PYyQ2QXg7BPG5HbtbWVGi4V5QrHNmV+femrzu3j8WdBJMj80ZRW0635TriAQMG8pwa
	 +nMb/Q1cmYrka+f6dGa7Eu1xyVOSkFiWf9PtuKnsnkTk16zqXALSJUmQftxF1oothD
	 NJnMV4+0bzF858RvDI6cJo1skcWqZVM6eh0qCsrVc+olIlezeEvqR3bOWjKHVJG3BO
	 IqxwvTscT4O1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F86A405F9;
	Tue, 29 Dec 2026 21:26:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C616DA6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 551FF40573
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f66B-FJ2T0b3 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3929540528
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=FO9WxAWn
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3929540528
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:34 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4f16b711e33so1517676f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579592; x=1799184392;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u3dKP+e0a7KvnEBudRfBOOpvM0FXgv35r2UPOX2JXt8=;
 b=FO9WxAWniuxiblIDgw+HTbik9Nk97cXQGEjzflb1wlFJ3w5fWeQyvWAfhmRGZYbDQo
 DWSfBSOkgU0yQKgahF7aIHqKDTza+5oFGU4STqyAO5jDGLroo1JXN7I1LvdmVaxgdA0z
 B2X45s0WuWPwVMy9PpOlXyHDNOc7uBp7+KQPC6Gu/+vgAajR5oRkUnlm5y5lM+fQMKQB
 ba+Vyw1uRSmN6vJR/LQjUmPR/q9Dn41djPIjCLCHbQQT+NVfm/mDnutD2JPT60A4oIL0
 /GlaK8Drop1PdiFJsX3NuKI0FujaSYLa00r26LJRy3y/yAfTOIU7gu+Pf+q6ND5XZ0Uf
 hwDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579592; x=1799184392;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u3dKP+e0a7KvnEBudRfBOOpvM0FXgv35r2UPOX2JXt8=;
 b=jFTiyV2j4SmOinBInVEhxzdcvB+s+XDapUpRS4l68DdkKlo1zZXdFrs0s7zuL/BkCh
 azKp9PD+cpZVR+1SKu+Dsgfw09oebjUBt36pzP0eH77H3YNPzbS7JHTtCAI9K21xWjZL
 a7UrDetux2Ybm97ht/jlxs9kq9jON60sJ/6FAF6Gtv5qxYQLik9mqQ4Y1Kk3P4FaK8NQ
 Ut8a2nxwS4BkL+Q7em13TSqMM/xe/pUUaEAxfrNYjBY/68eju2o5iSiu+suCoM+yXmfc
 9UPQhIFTyirLyFzuHlWWMZIPSGmB65ZB2KhAkDfDkT57R8dcAZC8RgQYO/QlTvSDAYSR
 vHWA==
X-Gm-Message-State: AB4q+uGfRNZsHdqE2gyGfRv7ltuKVoJLK78MFuzBFJQtt2xgL2TfEDJ+
 WIbHkL/sg3dPGSOMHFB7un2x6N9dFY8st5Un+t9Hn1j0cRvl1H/Azq45AFh4nmmqvlNT/b0zyMw
 Zq2TbgL4=
X-Gm-Gg: AZFdTZevkrbz4UjTMkUktfVFDpl3PVyFnGuFX/8NFpO2uSl+y5jdD9YEbJ2JGSqDVvb
 Br6BGkZCoh17AawJJinxi7xavFQtr8NqxIoUG/f75ixtd6PHfxgFXkmpD22SVMNYS+Fu1UQnseo
 5vjtQXJZ490HHUO5GghgxA1PPu8kQj4hAobFZ+FrXjBb0p00SpbKKFPm4XQda/BL5trUJIJzDqp
 MzjyKrgKL3ikiyQGZmF3NfzBrrqEfEtZTwHVJIGbXh8JLoe+B9Q3OhVDkYvKT3e4RLcCDEKfX07
 8XKxxWpWxHoRXiLXtbQbEx+5fOOpILtDG5xH/PEV0KGckDnC7QxkIEfRQq5jFGDwZ1kcHtxwucu
 3pSJeLkD4yxk/Vj3hsDzkxKC5tuPxrnlJkmcMRaSrr25MmkXEk2+FkKe7DFDXNJPlmR5QuvDV+F
 loIIQY+EzQ9gT3KhQ+nxOktif8PxN8mXk3m41B3YBQl6EaNkIs7z2caGG7ihAaTLL5QJopGZwKs
 2A+HUmMs/HGzoPG3y2EulIpu80iqxhk9chkQ0+XhF9QS1anZPdlbwQMvbCZIeuR5Jzb/7AhvWNo
 h/U4ihBCm5J5mlr8Sk4rq/68D7pwe837lDqDx5bD4IPV96fpSsqX/2cJs0JAE4wcg1P12iXfXNo
 PHGVGiXeYNclgw8dava9zZVQB2RFbsfUKysMaChI=
X-Received: by 2002:a05:6000:4541:b0:4f1:6fe3:2066 with SMTP id
 ffacd0b85a97d-4f16fe3220dmr5519036f8f.22.1798579592456; 
 Tue, 29 Dec 2026 13:26:32 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm66351052f8f.58.2026.12.29.13.26.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:32 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:28 +0100
Subject: [PATCH v5 06/14] env: flash: Prepare the data before unprotecting
 the flash
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-6-e055d9382a80@baylibre.com>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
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

Both env_flash_save() variants export the environment and copy the rest
of the sector, but in a different order around the flash unprotect.

Do both first in each variant, so that a failed export or malloc leaves the
flash untouched and protected, and the function can return directly.
With the same order in both variants, it is also easier to validate their
factorisation later.

Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 41 +++++++++++++++++++++--------------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index a376476a45ac..6d037fe69bca 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -129,18 +129,6 @@ static int env_flash_save(void)
 	ulong	up_data = 0;
 #endif
 
-	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
-
-	rc = flash_sect_protect(0, old_addr, old_end);
-	if (rc)
-		goto done;
-
-	debug("Protect off %08lX ... %08lX\n", addr, end);
-
-	rc = flash_sect_protect(0, addr, end);
-	if (rc)
-		goto done;
-
 	rc = env_export(&env_new);
 	if (rc)
 		return rc;
@@ -154,8 +142,7 @@ static int env_flash_save(void)
 		if (saved_data == NULL) {
 			printf("Unable to save the rest of sector (%ld)\n",
 				up_data);
-			rc = -ENOMEM;
-			goto done;
+			return -ENOMEM;
 		}
 		memcpy(saved_data,
 			(void *)(addr + CONFIG_ENV_SIZE),
@@ -165,6 +152,19 @@ static int env_flash_save(void)
 			up_data, saved_data);
 	}
 #endif
+
+	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
+
+	rc = flash_sect_protect(0, old_addr, old_end);
+	if (rc)
+		goto done;
+
+	debug("Protect off %08lX ... %08lX\n", addr, end);
+
+	rc = flash_sect_protect(0, addr, end);
+	if (rc)
+		goto done;
+
 	puts("Erasing Flash...");
 	debug(" %08lX ... %08lX ...", addr, end);
 
@@ -291,7 +291,13 @@ static int env_flash_save(void)
 	char	*saved_data = NULL;
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
+#endif
 
+	rc = env_export(&env_new);
+	if (rc)
+		return rc;
+
+#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
 	debug("Data to save 0x%lx\n", up_data);
 	if (up_data) {
@@ -299,8 +305,7 @@ static int env_flash_save(void)
 		if (saved_data == NULL) {
 			printf("Unable to save the rest of sector (%ld)\n",
 				up_data);
-			rc = -ENOMEM;
-			goto done;
+			return -ENOMEM;
 		}
 		memcpy(saved_data,
 			(void *)(addr + CONFIG_ENV_SIZE), up_data);
@@ -317,10 +322,6 @@ static int env_flash_save(void)
 	if (rc)
 		goto done;
 
-	rc = env_export(&env_new);
-	if (rc)
-		goto done;
-
 	puts("Erasing Flash...");
 	rc = flash_sect_erase(addr, end);
 	if (rc)

-- 
2.56.1

