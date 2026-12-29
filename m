Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8CD606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GWBNq0TT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=N7K5KnDU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBEC740611;
	Tue, 29 Dec 2026 21:26:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KiF6Fiw2R0md; Tue, 29 Dec 2026 21:26:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 75BCF40612
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579616;
	b=AjytsTo8dOkIhlDBGcPsYuDJYNJy5iHmiSgnSTJfHAA6zKWhiHXLYNH4osr4B34hnPr2
	 oDgJEGzLiO1c+r3lmj84lGp2eLnuWWqCCHYJzHOdWdQ7faNs56bnFFoaet72rSJy2jnWR
	 yPfU9ni5A7rEGMw6ow4hhqtOMsd3hGJx1aiMlNOanuiGyvA+Wap74bkCvKLVJlIRfCFNz
	 PRgDe06A/8awDAtfLZUVeEQRWhqszcP4zRPXJRpT5cwCgccBr9PJw6AxBFJX4OUbPZ71/
	 y3D5NsJH3pzd7/dvLst7BJxxpZW/ThyLcLL/RKsXwga94nY0u9Bart/GKOfX8VG8zbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579616;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=B0eXA5vLNR2GOb70iFj0+jj1BA/R8ZQpI281MCHZ0qE=;
	b=HoWhR8qWcBIk8YKDVhGv9lJPfIJb96fYmBNJHRlnncZMLCuGJ6psmxpA86ZKCas4l+St
	 mgjtLS8VudhmwjO2nmhPTuMh7+prvx0X4pQuLoG2SufpX7MjbZHiRFQNQuoZCwtAHsJyn
	 3YYZnXCM+ng0qIhTz0Yrsoqiuh5+EBs1CHJ2fsnR852TmqGMNHxHquS/t0wHuXiGVsqO8
	 AqcFNCY3HK7ZRwj+Fb5WIlsIbi+7UxNDy7dVcqCYLO/NfSCBQEVbG7iiAqyq7dwNp1tk8
	 LKpmfsp8abHH8Ymj7o997WF3ctjV4H3HHJy6vF/aAi+mfBtMNx4gVe9rA71mZknNjbg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579616;
	bh=B0eXA5vLNR2GOb70iFj0+jj1BA/R8ZQpI281MCHZ0qE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GWBNq0TTYajVnNYDbTKCqNB9FwRtAe8X+ICbVywpjo+0ZRsaKpW8rB3VO4QZSWE+w
	 FywO4drJzd8wicJHVqB4O7gFPk5uq6EFgXkBpOudfiY1y25R0XFzo9pTeHn6n5/h3N
	 oWz1BYonG9taLd/DyaDHE04E7E8q0qQbKs92ECL2WV4jEVan8EutpXFjqYJYECJdsu
	 uyXI0FDS1mrh61JxiaLL4c1+WKFUOaPAXFSILiWVxivP/0pQa/fIOjAT7DYhKIlaQB
	 jLoBzF2fb05wFONEH5ps6rvaEemRlSX5/k866U9H+XlW0jChavUyqaU6TIujJkD2Kw
	 LprxU1vYQbW6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 75BCF40612;
	Tue, 29 Dec 2026 21:26:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 22C313E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1492940127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RKFSZsLZAcsl for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 06D5A401D4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=N7K5KnDU
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 06D5A401D4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:38 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso43099145e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579597; x=1799184397;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B0eXA5vLNR2GOb70iFj0+jj1BA/R8ZQpI281MCHZ0qE=;
 b=N7K5KnDUjLEUooO3lqyUrwBlrBWcCzRMOKD/z6BUM6CLPe2c9vO4b7uGofrFnOmZrw
 hqob+q2l/0jNIGLzLLim/Hp4Ud+Dp14T/PoHbFHzVbpGrZY1ZSwRxjGVfdV/0A0lmuWh
 Spsy5M8AKBj0gfxzTVQf3RuaJEX/Q4nhQPAwxsE90vvwqZjR6q7vEtFpuo8uMxHxJ2iX
 Y+aWowmfv3J6VD0ut0YkgySh9E6lWWHO+FaoZjBYmHqmXgZLO+LFbPwT2ZUlq8Ycyg5q
 QeICQ7qs7pH43zDuWWOwSnk+SpBAbmfu7QenpPe5NaQSrEgIwodNmYSZlFwKUtCIN/JN
 /UpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579597; x=1799184397;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B0eXA5vLNR2GOb70iFj0+jj1BA/R8ZQpI281MCHZ0qE=;
 b=ps3f+9Ry60py8+NWzXgk1FR4dxp/BbJYYenO5UjF30RxHathZ8Eq9X3Khh/+ssfaQe
 EcpSw5PVjqbWW8IwGw/nVHeDTZ4fG055Bn1Bi+NRtu11yDx0YmRyeSExVmGAp7u7oYvS
 RjFq7zwqE/1gXCkpOY8KPKDK9M+WLQ7+/3mxJSgfgVPFmJjR3pMDUdHY712BviYlTEP0
 vxlkNS5CX3eZ2WvHrptZIo5mAlHqg7TD7y495TV9Dn1CtfzG884YPgJUjcsdQ85FomrB
 gyLVfsHogQKIL+1DPRvne6zMMV+d3zITKEgur61Ek0Em8shWbB+HN2MputFGd4/KJ+LV
 /nLQ==
X-Gm-Message-State: AB4q+uH8p2bVTP8b4WAxmA91qE8TAsoYkACghPD3KWF9RZLIez7CKk+H
 87rMTY8zUg1geyKxan/0Fg2V8Jtw+k5h6I+j+Lyb/9z0CHFer+MA7uAZtk3SIvffmXA=
X-Gm-Gg: AZFdTZfCfSD4YB4PmaeAk+pYDQ8sZ7mztCRLm9FuHbsnXcCH5bwuzRclb5mKUxNd6+6
 GDTxHkCwvxW9gTPTFbJvzcuo4mBj8qJDD4kKo3Bs2glX4dM0R32/xL+sCDLpO7Ai9PDUNc487iY
 Yfxv0OX4tvfzwzi3yGaCSg/V1sKQCJDt5drmOb+9NfUR6sii8EX3DbxWlRn1ZAWOttCHeJdoAct
 96+m99GM/0KH6RBCd3vIZxgoOyZZbwLNrnsjGncJfHj0CF1tcRFXWJu0QnG1/kcmS6UlA/o9EkY
 sU1DEaho0fT3SFP15RJ/B1NCTR7p6XGGLTNE7nC7fJQA3aWMR3axDCVxjZ6kOOJSdl45I1YbKQr
 mzMtynyYcuYC7CWxbwf1R5/MCtAv29QH89FvvxaC8Xo1lNdFWMCwl26/m5er1CoWPO9QBVwBLvM
 V5MrGEP9ufm91C2hdN8Lzso5z+fFyVbMm21wMdMu746x9ATh+QUsyODYVT/XbmvLvAdGNBllgfV
 lxuik8HMr+fHnvwM9PbxUlDwhNghsvyWDGtw0RMb44oZ6KSJs6OGoaXp5Sd58TGuQ+K93x7FxqW
 tBvk5boAZnpt7YsTXwImawPwID5EcjKmgFqoPtl4A5GWpkDQC+sVjuhrMi/D5+sHl/nhuE6n5xh
 mR9bhenwwy410S1nqlUqHbb0Dp3wV8RJ0a2MobOY=
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id
 5b1f17b1804b1-4bdcf8e76fbmr380565025e9.32.1798579596833; 
 Tue, 29 Dec 2026 13:26:36 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm593344275e9.5.2026.12.29.13.26.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:36 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:33 +0100
Subject: [PATCH v5 11/14] env: flash: Factor out the sector erase and write
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-11-e055d9382a80@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding an erase operation to the flash environment driver would
duplicate the sector erase and write code of both env_flash_save()
variants.

Move it as is into env_flash_rewrite_sect().
No functional change.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 203 ++++++++++++++++++++++--------------------------------------
 1 file changed, 74 insertions(+), 129 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 8d183ec4c197..96838ca449fe 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -52,6 +52,78 @@ static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif /* ENV_IS_EMBEDDED */
 #endif
 
+#ifdef CMD_SAVEENV
+/* Erase the sector at addr and write env_new, keep the rest of the sector */
+static int env_flash_rewrite_sect(ulong addr, env_t *env_new)
+{
+	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
+	char	*saved_data = NULL;
+	int	rc;
+#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
+	ulong	up_data = 0;
+
+	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
+	debug("Data to save 0x%lx\n", up_data);
+	if (up_data) {
+		saved_data = malloc(up_data);
+		if (!saved_data) {
+			printf("Unable to save the rest of sector (%ld)\n",
+			       up_data);
+			return -ENOMEM;
+		}
+		memcpy(saved_data,
+		       (void *)(addr + CONFIG_ENV_SIZE),
+		       up_data);
+		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
+		      addr + CONFIG_ENV_SIZE,
+		      up_data, saved_data);
+	}
+#endif
+
+	debug("Protect off %08lX ... %08lX\n", addr, end);
+
+	rc = flash_sect_protect(0, addr, end);
+	if (rc)
+		goto done;
+
+	puts("Erasing Flash...");
+	debug(" %08lX ... %08lX ...", addr, end);
+
+	rc = flash_sect_erase(addr, end);
+	if (rc)
+		goto done;
+
+	puts("Writing to Flash... ");
+	debug(" %08lX ... %08lX ...", addr, addr + CONFIG_ENV_SIZE);
+	rc = flash_write((char *)env_new, addr, CONFIG_ENV_SIZE);
+	if (rc)
+		goto perror;
+
+#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
+	if (up_data) { /* restore the rest of sector */
+		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
+		      addr + CONFIG_ENV_SIZE, up_data);
+		rc = flash_write(saved_data,
+				 addr + CONFIG_ENV_SIZE,
+				 up_data);
+		if (rc)
+			goto perror;
+	}
+#endif
+	puts("done\n");
+	rc = 0;
+	goto done;
+perror:
+	flash_perror(rc);
+done:
+	free(saved_data);
+	/* try to re-protect */
+	flash_sect_protect(1, addr, end);
+
+	return rc;
+}
+#endif /* CMD_SAVEENV */
+
 #ifdef CONFIG_ENV_ADDR_REDUND
 /* CONFIG_ENV_ADDR is supposed to be on sector boundary */
 static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
@@ -140,78 +212,15 @@ done:
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
-	ulong	addr = (ulong)flash_addr_new;
-	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
-	char	*saved_data = NULL;
 	int	rc;
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	ulong	up_data = 0;
-#endif
 
 	rc = env_export(&env_new);
 	if (rc)
 		return rc;
 	env_new.flags	= ENV_REDUND_ACTIVE;
 
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
-	debug("Data to save 0x%lx\n", up_data);
-	if (up_data) {
-		saved_data = malloc(up_data);
-		if (!saved_data) {
-			printf("Unable to save the rest of sector (%ld)\n",
-			       up_data);
-			return -ENOMEM;
-		}
-		memcpy(saved_data,
-		       (void *)(addr + CONFIG_ENV_SIZE),
-		       up_data);
-		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
-		      addr + CONFIG_ENV_SIZE,
-		      up_data, saved_data);
-	}
-#endif
-
-	debug("Protect off %08lX ... %08lX\n", addr, end);
-
-	rc = flash_sect_protect(0, addr, end);
-	if (rc)
-		goto done;
-
-	puts("Erasing Flash...");
-	debug(" %08lX ... %08lX ...", addr, end);
-
-	rc = flash_sect_erase(addr, end);
-	if (rc)
-		goto done;
-
-	puts("Writing to Flash... ");
-	debug(" %08lX ... %08lX ...", addr, addr + CONFIG_ENV_SIZE);
-	rc = flash_write((char *)&env_new, addr, CONFIG_ENV_SIZE);
-	if (rc)
-		goto perror;
-
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	if (up_data) { /* restore the rest of sector */
-		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-		      addr + CONFIG_ENV_SIZE, up_data);
-		rc = flash_write(saved_data,
-				 addr + CONFIG_ENV_SIZE,
-				 up_data);
-		if (rc)
-			goto perror;
-	}
-#endif
-	puts("done\n");
-	rc = 0;
-	goto done;
-perror:
-	flash_perror(rc);
-done:
-	free(saved_data);
-	/* try to re-protect */
-	flash_sect_protect(1, addr, end);
+	rc = env_flash_rewrite_sect((ulong)flash_addr_new, &env_new);
 	if (rc)
 		return rc;
 
@@ -279,78 +288,14 @@ static int env_flash_init(void)
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
-	ulong	addr = CONFIG_ENV_ADDR;
-	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
-	char	*saved_data = NULL;
 	int	rc;
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	ulong	up_data = 0;
-#endif
 
 	rc = env_export(&env_new);
 	if (rc)
 		return rc;
 
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
-	debug("Data to save 0x%lx\n", up_data);
-	if (up_data) {
-		saved_data = malloc(up_data);
-		if (!saved_data) {
-			printf("Unable to save the rest of sector (%ld)\n",
-			       up_data);
-			return -ENOMEM;
-		}
-		memcpy(saved_data,
-		       (void *)(addr + CONFIG_ENV_SIZE),
-		       up_data);
-		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
-		      addr + CONFIG_ENV_SIZE,
-		      up_data, saved_data);
-	}
-#endif
-
-	debug("Protect off %08lX ... %08lX\n", addr, end);
-
-	rc = flash_sect_protect(0, addr, end);
-	if (rc)
-		goto done;
-
-	puts("Erasing Flash...");
-	debug(" %08lX ... %08lX ...", addr, end);
-
-	rc = flash_sect_erase(addr, end);
-	if (rc)
-		goto done;
-
-	puts("Writing to Flash... ");
-	debug(" %08lX ... %08lX ...", addr, addr + CONFIG_ENV_SIZE);
-	rc = flash_write((char *)&env_new, addr, CONFIG_ENV_SIZE);
-	if (rc)
-		goto perror;
-
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	if (up_data) { /* restore the rest of sector */
-		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-		      addr + CONFIG_ENV_SIZE, up_data);
-		rc = flash_write(saved_data,
-				 addr + CONFIG_ENV_SIZE,
-				 up_data);
-		if (rc)
-			goto perror;
-	}
-#endif
-	puts("done\n");
-	rc = 0;
-	goto done;
-perror:
-	flash_perror(rc);
-done:
-	free(saved_data);
-	/* try to re-protect */
-	flash_sect_protect(1, addr, end);
-	return rc;
+	return env_flash_rewrite_sect(CONFIG_ENV_ADDR, &env_new);
 }
 #endif /* CMD_SAVEENV */
 

-- 
2.56.1

