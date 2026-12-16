Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F345B606A334
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a6naqV4/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IiXLiCbr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C5FE060EAE;
	Wed, 16 Dec 2026 12:31:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uSzks9a-hp4h; Wed, 16 Dec 2026 12:31:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B79FA60E2E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424268;
	b=Za//xPwg1fLOVTOavcSFZjnZm/+nlwgU5MUC26LAA1LN2n9VEDBpmWizH23mjHl4EIdw
	 9XzZpjoFRR0TqZuieiLrixuF8mPidiuFlRH/WZwtkPX9gwc+dfgocPyEctkTRbs1a7J7d
	 1ioVkefL+FiUMO6rOh6/e4M9fmdrfy9VNlK4F7/41dUFsuEG0Ox3fhjFTcwQ9I32c0cNb
	 KqDTdmiiVQUBwua8sfRjf28BJV1NXpcezrVEVGPVsT2uAvqVn+kl2YhjN/5K8zMmFy6O2
	 9vOZ1Lb2k6j6GBKXCriPWaxGVdA0BElsl6tywSp3rkBbvKplBw8TQ01dfYSYVYb4eaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=lSwApNLbQienEBCK86Dz8kbPKmDRzLXZNPWJLEQN4AU=;
	b=SJ1RJecrRwt67nJb+zIhFfT7wmxVIZGHMvv+F9BMMVCQveZFhvmZPSYRLTJgu0YMU3Lx
	 z0YJXBdNyd/uYiPusZU112X91mWMoYxuSC8+G2RrIgUOhPtwdcF7NFkHS8FUxvqJqxifi
	 fDeVxGeXw1ii3lnd0Q4/2NU2eixwTpLBiYiiBNg0oxvs0aVeVO+HpauGlYAuVrTRdv5yI
	 7AZzDiDTQ5Yj7TlRuXR2ePd7yIK6lO2PPg5tM0rlLlNi7+6z20D6hPgqxqMevalyW9CBK
	 z8NPRTnjRfFmYQq67lMzdHFF80tFDi2A6wM/YrZiPIwR0iy/uMblJR8yxKhObf3Bkow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424268;
	bh=lSwApNLbQienEBCK86Dz8kbPKmDRzLXZNPWJLEQN4AU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a6naqV4/tuXhJzwu+deGSAcNpIWyoMeyL07g6FVVclCaJa7rHXxCimwLB425Py57/
	 9bGc3ZDLglR5Nj9Y4DWP7hUy/q3ZVKLNsUDki7/JKdGgEwp4WCMImeGY9aRxkqBY1w
	 ZBzsqiM02VuO7IljnXXbo+zqE79/fRMMj1zEb83dlpV0icZX24Exgu4ZtXo26dXLvf
	 j3YI/fx3jviKEE2MH4FRsVmS4Gt39Qmby48MB8ysXe6ibLQozsA2Kg66Rs507ZHi2l
	 LZpMfQFgj+xwdQj0mZnhP8q2RD1gvBHxerJF5su73pHtLOsV0MJFRW1kH73+VjjOC5
	 NQt/AudLqqPQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B79FA60E2E;
	Wed, 16 Dec 2026 12:31:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C4E54AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F1CA940F06
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yrbhE4up2njp for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:31:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C2E2240F08
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=IiXLiCbr
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C2E2240F08
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:58 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso12171645e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424256; x=1798029056;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lSwApNLbQienEBCK86Dz8kbPKmDRzLXZNPWJLEQN4AU=;
 b=IiXLiCbrQHYG7uH1Qi/2IYZsapVP1LFIL8a9KsdSPs2+1vNyCekzH9xN2GtU7bIL87
 t/qMG4fpasPf69tDzQC77AOerGXsmpwC4sA/HaI4stCOEM5jVEiawgeMehaeG33aTrbW
 z2A66aBePllOJZl5mlZiy4APlKidJSIiCkDhTVn0SXLcELDnFVqmINaBaKWuOgEUWn6M
 aBCzSUECqIQcHuipbqcDVJECLAxsCb3R+1hUwPGYVYl2hs22v0L8qh57oA/FhrCjjyFW
 hHJF4ySpEuWloWgL3km7XmEyJAiS7a97mtZ15po3pYcRR6W2UNeHbCwWG9Jv8sLk7Fkq
 XaeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424256; x=1798029056;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lSwApNLbQienEBCK86Dz8kbPKmDRzLXZNPWJLEQN4AU=;
 b=nz828mfs7mYoNnRpidWldedq2Ygy6Z6Hht/VUPqnHGoUAPIk0pBbV5C/8p2X5mMtHG
 FsanzKBDyZwQU35a5IHZMQYWuRWuoP4Fi5aIPzc9kGTXKcBGBQ3Y2+ruDAzPtZu141y9
 lvgxnJTdhF2tmQD9GKiBkR1VuwyGnIjThn0u8iNSwAtMfu18TpBSK1IRUq0eE96KkrS6
 3QYghC3DXkWIARmoZL6VU0crW6KR89VgXJ7hYOzHAqYq1jJM2OkO+OxHNohy+XZ+i+F6
 a9QIzq87aYycqm0pjC0Q5LqK5/Br2Vp+VeVj2HxVOaki7rg8c6w8qbwqwj1cpDkRrVyP
 U+fA==
X-Gm-Message-State: AB4q+uGEJq83N/hIjHa98ZJSksXMBlKkoGssT8ErAZ6dO73JlJJTIrFx
 3ywM94Du+KdtaWos2VYTOQuoPfWMEq3A9Gtq/sQN0qUiUwZ77wbWq4dd5Ie5zCvU2qE=
X-Gm-Gg: AZFdTZcqUg6198u8DepGhbWCre8D3oaVv5667M0KGRWE1jlinpTeMZar4r/P4sbw0xj
 tYTjkFMnkRB77gRynrL3Mm+MtZbG8nZld2Ydnja9RONXUxeQDycfL9AgIdQTK+LhiKEmFmRDi4u
 RDSePiVhAepWDy9sGpESH4mFPJwJTFxwZ4t2ih0mvDxA2x1cg1IKnRYXFQPjvH70kSn7XchtWTh
 pARjNEcPpREkdMiPJUmZV3Ei9m/oFZ7U+bx8w2noxXtX/bAq81tSL8UTOAZ/ZWW4sY3YRrar1rb
 s4eYDVLsmGfImZNr1PyXwTRJBrbUGpjSCCipXeQveowvMxs4qHwXgGoZlVodZNF/Wv+fdP+ihB6
 C3nowns0wrUDQ72eW0uWlVw9oXNadFlJvcglvGQmdvKATKmhji989GuhPRknZbqzbTh22xGf/U1
 atA8QsNIwFger6BzIAVPTLZePj0Ls8iIv3/X00K+e+WbjdDppXcxAAkGar74zU2o6xs95+BzImx
 pDHNiCA9mzro/uAQCmM4SnjrdiN/Hpa1r8F7jouBLU1a9GjLd3mlguKVoqg856PChzr0sJBvkNY
 fo8OkOMvUlC2cWqv9pegh8sggjgn0NQWT5mVvfLVaed3J8utYEDN/RCS8EODfdd5p+j+CAlxeJl
 4fQ==
X-Received: by 2002:a05:600c:198a:b0:4bd:812a:56e with SMTP id
 5b1f17b1804b1-4bd92c72be7mr50878175e9.4.1797424256427; 
 Wed, 16 Dec 2026 04:30:56 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd95e5dfbesm24167515e9.8.2026.12.16.04.30.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:56 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:41 +0100
Subject: [PATCH v3 04/11] env: flash: Factor out the sector erase and write
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-4-50fb07d4d3f4@baylibre.com>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
In-Reply-To: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Bradley Morgan <bradley.morgan@linux.dev>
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

Factor it out into env_flash_rewrite_sect().
This also fixes both variants, which returned success when the sector
erase failed.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 238 +++++++++++++++++++++++++++---------------------------------
 1 file changed, 106 insertions(+), 132 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 3130b35250d0..7697afa340e5 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -67,6 +67,98 @@ static ulong __maybe_unused end_addr_new =
 static env_t __maybe_unused *flash_addr_new;
 #endif /* CONFIG_ENV_ADDR_REDUND */
 
+#ifdef CMD_SAVEENV
+/* Erase addr, then write env_new, the obsolete flag and tail_data, if set */
+static int env_flash_erase_write(ulong addr, ulong end, env_t *env_new,
+				 uchar *obsolete_flag, char *tail_data)
+{
+	int err;
+
+	puts("Erasing Flash...");
+	debug(" %08lX ... %08lX ...", addr, end);
+	if (flash_sect_erase(addr, end))
+		return -EIO;
+
+	if (env_new) {
+		ulong data = addr + offsetof(env_t, data);
+
+		puts("Writing to Flash... ");
+		debug(" %08lX ... %08lX ...", data, data + ENV_SIZE);
+		err = flash_write((char *)env_new, addr, CONFIG_ENV_SIZE);
+		if (err) {
+			flash_perror(err);
+			return -EIO;
+		}
+	}
+
+	if (obsolete_flag) {
+		char flag = ENV_REDUND_OBSOLETE;
+
+		err = flash_write(&flag, (ulong)obsolete_flag, sizeof(flag));
+		if (err) {
+			flash_perror(err);
+			return -EIO;
+		}
+	}
+
+	if (tail_data) {
+		ulong tail = CONFIG_ENV_SECT_SIZE - CONFIG_ENV_SIZE;
+
+		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
+		      addr + CONFIG_ENV_SIZE, tail);
+		err = flash_write(tail_data, addr + CONFIG_ENV_SIZE, tail);
+		if (err) {
+			flash_perror(err);
+			return -EIO;
+		}
+	}
+
+	puts("done\n");
+
+	return 0;
+}
+
+/*
+ * Erase the environment sector at addr and write env_new to it, or leave
+ * it erased when env_new is NULL. The rest of the sector is kept.
+ */
+static int env_flash_rewrite_sect(ulong addr, env_t *env_new,
+				  uchar *obsolete_flag)
+{
+	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
+	char	*tail_data = NULL;
+	int	rc;
+
+	if (CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE) {
+		ulong tail = CONFIG_ENV_SECT_SIZE - CONFIG_ENV_SIZE;
+
+		debug("Data to save 0x%lx\n", tail);
+		tail_data = malloc(tail);
+		if (!tail_data) {
+			printf("Unable to save the rest of sector (%lu)\n",
+			       tail);
+			return -ENOMEM;
+		}
+		memcpy(tail_data, (void *)(addr + CONFIG_ENV_SIZE), tail);
+		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
+		      addr + CONFIG_ENV_SIZE, tail, tail_data);
+	}
+
+	debug("Protect off %08lX ... %08lX\n", addr, end);
+	rc = flash_sect_protect(0, addr, end);
+	if (rc)
+		goto protect;
+
+	rc = env_flash_erase_write(addr, end, env_new, obsolete_flag,
+				   tail_data);
+protect:
+	flash_sect_protect(1, addr, end);
+	free(tail_data);
+
+	return rc;
+}
+#endif /* CMD_SAVEENV */
+
 #ifdef CONFIG_ENV_ADDR_REDUND
 #ifdef INITENV
 static int env_flash_init(void)
@@ -126,78 +218,24 @@ static int env_flash_init(void)
 static int env_flash_save(void)
 {
 	env_t	env_new;
-	char	*saved_data = NULL;
-	char	flag = ENV_REDUND_OBSOLETE, new_flag = ENV_REDUND_ACTIVE;
-	int	rc = 1;
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	ulong	up_data = 0;
-#endif
-
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
-
-	if (flash_sect_protect(0, (ulong)flash_addr, end_addr))
-		goto done;
-
-	debug("Protect off %08lX ... %08lX\n",
-		(ulong)flash_addr_new, end_addr_new);
-
-	if (flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new))
-		goto done;
+	int	rc;
 
 	rc = env_export(&env_new);
 	if (rc)
 		return rc;
-	env_new.flags	= new_flag;
+	env_new.flags	= ENV_REDUND_ACTIVE;
 
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	up_data = end_addr_new + 1 - ((long)flash_addr_new + CONFIG_ENV_SIZE);
-	debug("Data to save 0x%lX\n", up_data);
-	if (up_data) {
-		saved_data = malloc(up_data);
-		if (saved_data == NULL) {
-			printf("Unable to save the rest of sector (%ld)\n",
-				up_data);
-			goto done;
-		}
-		memcpy(saved_data,
-			(void *)((long)flash_addr_new + CONFIG_ENV_SIZE),
-			up_data);
-		debug("Data (start 0x%lX, len 0x%lX) saved at 0x%p\n",
-			(long)flash_addr_new + CONFIG_ENV_SIZE,
-			up_data, saved_data);
-	}
-#endif
-	puts("Erasing Flash...");
-	debug(" %08lX ... %08lX ...", (ulong)flash_addr_new, end_addr_new);
-
-	if (flash_sect_erase((ulong)flash_addr_new, end_addr_new))
+	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
+	rc = flash_sect_protect(0, (ulong)flash_addr, end_addr);
+	if (rc)
 		goto done;
 
-	puts("Writing to Flash... ");
-	debug(" %08lX ... %08lX ...",
-		(ulong)&(flash_addr_new->data),
-		sizeof(env_ptr->data) + (ulong)&(flash_addr_new->data));
-	rc = flash_write((char *)&env_new, (ulong)flash_addr_new,
-			 sizeof(env_new));
+	rc = env_flash_rewrite_sect((ulong)flash_addr_new, &env_new,
+				    &flash_addr->flags);
+done:
+	flash_sect_protect(1, (ulong)flash_addr, end_addr);
 	if (rc)
-		goto perror;
-
-	rc = flash_write(&flag, (ulong)&(flash_addr->flags),
-			 sizeof(flash_addr->flags));
-	if (rc)
-		goto perror;
-
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	if (up_data) { /* restore the rest of sector */
-		debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
-			(long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
-		if (flash_write(saved_data,
-				(long)flash_addr_new + CONFIG_ENV_SIZE,
-				up_data))
-			goto perror;
-	}
-#endif
-	puts("done\n");
+		return rc;
 
 	{
 		env_t *etmp = flash_addr;
@@ -210,17 +248,7 @@ static int env_flash_save(void)
 		end_addr_new = ltmp;
 	}
 
-	rc = 0;
-	goto done;
-perror:
-	flash_perror(rc);
-done:
-	free(saved_data);
-	/* try to re-protect */
-	flash_sect_protect(1, (ulong)flash_addr, end_addr);
-	flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
-
-	return rc;
+	return 0;
 }
 #endif /* CMD_SAVEENV */
 
@@ -244,67 +272,13 @@ static int env_flash_init(void)
 static int env_flash_save(void)
 {
 	env_t	env_new;
-	int	rc = 1;
-	char	*saved_data = NULL;
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	ulong	up_data = 0;
-
-	up_data = end_addr + 1 - ((long)flash_addr + CONFIG_ENV_SIZE);
-	debug("Data to save 0x%lx\n", up_data);
-	if (up_data) {
-		saved_data = malloc(up_data);
-		if (saved_data == NULL) {
-			printf("Unable to save the rest of sector (%ld)\n",
-				up_data);
-			goto done;
-		}
-		memcpy(saved_data,
-			(void *)((long)flash_addr + CONFIG_ENV_SIZE), up_data);
-		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%lx\n",
-			(ulong)flash_addr + CONFIG_ENV_SIZE,
-			up_data,
-			(ulong)saved_data);
-	}
-#endif	/* CONFIG_ENV_SECT_SIZE */
-
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
-
-	if (flash_sect_protect(0, (long)flash_addr, end_addr))
-		goto done;
+	int	rc;
 
 	rc = env_export(&env_new);
 	if (rc)
-		goto done;
+		return rc;
 
-	puts("Erasing Flash...");
-	if (flash_sect_erase((long)flash_addr, end_addr))
-		goto done;
-
-	puts("Writing to Flash... ");
-	rc = flash_write((char *)&env_new, (long)flash_addr, CONFIG_ENV_SIZE);
-	if (rc != 0)
-		goto perror;
-
-#if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	if (up_data) {	/* restore the rest of sector */
-		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-			(ulong)flash_addr + CONFIG_ENV_SIZE, up_data);
-		if (flash_write(saved_data,
-				(long)flash_addr + CONFIG_ENV_SIZE,
-				up_data))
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
-	flash_sect_protect(1, (long)flash_addr, end_addr);
-	return rc;
+	return env_flash_rewrite_sect((ulong)flash_addr, &env_new, NULL);
 }
 #endif /* CMD_SAVEENV */
 

-- 
2.56.1

