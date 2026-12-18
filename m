Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A0D606A699
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qT7qF9jl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RqZRC/RI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21ED741046;
	Fri, 18 Dec 2026 09:48:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MFF-CoMRtnSl; Fri, 18 Dec 2026 09:48:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8DEB410CA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587285;
	b=FNHd3CGKmvzCMG2oPVu3tKjxrj9AT/mN7gPRsghR1Lb49O4jlA/+KfoL6d4m7nJQ0qlT
	 ugRprgaa1X+YdFJL3yTOjOHr9v13jHM4ZlTNVL6YW//vam5E2BYbk7IDeRGZ8Lmd/5aDJ
	 FKdvRXqFIttWnKhSsvcDs5+5fB60VLAY69NvVVQJaqJjFPpP6Tig+zJQuzdSHtyUR6l/2
	 7DxAPMfT0RfkK5uqmn3VjsomOKTjwsTPeltn66KZsfGxOS3juMMGRpyBjMtvephVwBXtZ
	 ziRNKJiBq+S9PnYbR3LUTPt7vF2Dt/c8hNqu2MUCFBqueNZ6A8l5dXLh59MqC10k5hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587285;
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
	b=ksup5d50txUlFtJ7EAq9Jm+cAYr7OgdBt8niFPmkqHyyGdaXVAl/THxP5M28Dhglglqv
	 IiHRC3+qrYAffBy6lvsXzjtmYY5ENLIunSOlG6MFBNauNUtvPlt1ooVe4kXFIdpD2/7a0
	 Ml2Ih2nGEN7mClEN8avrhZu1h2bvJKU+UFTmaHYPD5w4JPtqdWNHI44maKur+e4/Ztgo2
	 1FBdYxb4NWuUzoyloQifbmmarrcPXaRiLL86b+Lf+/abzytzNrSJxUGlE2kX4jai/54Be
	 ocJtk5cHxUTrbGvuGxafTBovk8yHImihtAhfCiekAWB2mWYjXvuolGzTk5tllyGPD+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587285;
	bh=lSwApNLbQienEBCK86Dz8kbPKmDRzLXZNPWJLEQN4AU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qT7qF9jldGlRotkIy4RtYkHLYP1uR8WmAAPMJY3VcXbZhrh3oyYfGFoCyLjQO/wX6
	 p1MA1/0xtknlaRASQLbA7Nl147+h3LvzINYBvEkTIPPBJkafPkd/TbYigRy/1C8rvl
	 DTSFRVGlCCBN5bv4exkeD8TKk55Lm/+z9D7fnEayE/xMbgBCdT1cbcglvcsL2F0HDE
	 moSVi4RC8vQPmPY04UMVgrf1NtbV22C9ueCvlArI36sHN3pLEwwubWQroQzvTQ9J8l
	 noCvV+qgUh5XO+q/cWs0HUN9GTFUv/AQy/m9b8iGwb/rvXW570A/DIIVHR092zYXcL
	 05vFZQiWacAcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D8DEB410CA;
	Fri, 18 Dec 2026 09:48:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 115EF25C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB2FA812E4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bGrrIyZD4lbR for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B5E2E812C9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=RqZRC/RI
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B5E2E812C9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:55 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so15583665e9.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587274; x=1798192074;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lSwApNLbQienEBCK86Dz8kbPKmDRzLXZNPWJLEQN4AU=;
 b=RqZRC/RIlB6KMYkjOaVatQHA1++ZX3PxHhO9E8TEBUm1bGO2NbrbEDJEDZsW4vYi2C
 Uznm0UBjfLvNG5lKJZ4W1EoPn5WNbwMi8d5ahuYdpbBJZM/R/9H0oEFTGRg2KnTm0/O7
 TS9Z40BypKQLGDVggrZPqe5r+iwF59F9Gs00Rosy7Fppjemv628o3/GCsGgf7sQEConZ
 BD+NLOF3Ut0ZQvFUQ8AILAC8RdPhkWruioqsDt4k0pExyZMKKYqRE65/zSqaBn0cJlb5
 im2/Sz2wLHGTLeUfqGgvJn8REvpWIaRCjc/u9rPFmnIW+/5zomqu3fj2b0DtzpihrqKh
 4Cew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587274; x=1798192074;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lSwApNLbQienEBCK86Dz8kbPKmDRzLXZNPWJLEQN4AU=;
 b=NFNdAM1R6pZvRXqlMJFPLHP7qmQaHBRmRrlIp6EeDVcqhva3r2rIIlXKf0Y1iPb3Ud
 o828wmW/voAy7MG/9zhkCCzlKXWk525WWh/J6n4WcjKBgFLrr31t59wfNJCUnjgxaMiJ
 e0mzihjYwpqioLp/UECAm57uAbznZP4oiMOfUJHlYa+KAO0QXvmn9BtIO5RWvMu3QvjZ
 OCVb8b6Z3E5tG4MVQIfQx/TKEdq3UObEQLtbkyW/YpcszaNCeBgb5NI1pJ5Qlpe0928S
 +pnuJqf4V699ubXVGLLR9RZPHS0jeqdM03ffIwJuBdSUiBwRUp6DEyi04Z7KLCtB+fNw
 xYKg==
X-Gm-Message-State: AB4q+uHKX8zIbyWgFSAj+o4NXSnikno121pQWXnsRT13FJ3Zv3O215yv
 NiNUt0vKjSEmaUq2/4/LsQDseokd3fmXfZymC3QFz7N6Vm2gOyuaIcib+wBUqVkJREY=
X-Gm-Gg: AZFdTZdnHj2i3DGkWpnnFyCBQ2PSPyfXzVuPYPWLVakJ8UQseMYnzdH4iC6zcYOoP70
 l1WKIFa1O7uzDIJkpHls2mhLInjk2MifFZKIxuvA87o/E+tLJSv37A1WPgMNUFJ39/gkCuxGk9n
 5JlzW4r9XPouzpWFKxe4Or2Kz+oSII+VzEgxPuNK1r9VMgsbLBd5RwDuBeLC2GKLbN5kfxZxGyF
 e+zeVmU6MLTgoY+B8hPA03NaDYubDRjtOfUehmNLlpApsssPHJvVpW1hM/Ry1DAhDXM/LEvgCmb
 0F5pDV5mVg+OwwQeLaMHpbrQd2NU+WZ75foJci/wr6Xd4JoSwvP4BAu3a0e09f7pxI3vM925ays
 9X/qkdr2LxWCh+mot/k105JnXZuDteObFqQWyKuYZ7Mt2vyhHcLa9xR/mt4oi26Et1+eBExg7C+
 h1dMJrhz3oxLag79tF/lCT9LU01s60htWofspA4RsDYArN/D+XaKMUxkvoVhZXuYsViVNFldHrn
 SkUoeYzROjUV9294c/AAoqT4BTokSTZ2BVcDu7ZC9RAmIOJ4IWlre5ott8M3YgLXyptgllJZrsF
 kEkhwbSH0MUW1AGHlQPnJaiSvzst6sRykKapkankBaj0kQ/b44OWWpwgpIgspdglAPiFrB9Y7RM
 2dQ==
X-Received: by 2002:a05:600c:314a:b0:4bc:8888:bef8 with SMTP id
 5b1f17b1804b1-4bd9e0eef8dmr84968005e9.35.1797587273822; 
 Fri, 18 Dec 2026 01:47:53 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3a8ccb2sm33745645e9.1.2026.12.18.01.47.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:53 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:47:51 +0100
Subject: [PATCH v4 4/8] env: flash: Factor out the sector erase and write
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-env-flash-erase-v4-4-65d35a7f7e67@baylibre.com>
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

