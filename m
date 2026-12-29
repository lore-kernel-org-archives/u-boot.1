Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432CD606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZkOjdSan;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=izJ16pHj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5979840595;
	Tue, 29 Dec 2026 21:26:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D96tAT9-jAR0; Tue, 29 Dec 2026 21:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 579C440585
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579601;
	b=eEUx61SjMfIb2uVeSvMRg5HBf3YwSRAFCdQFKukl5+BA6Y/rFtcSnpb3MMNKspvuhemH
	 lQCC0hF5XK7IIvRjXxbET4jMlsdJOEylQEZ1cyVL/Nnk/mADyVcTdOwoChyrznB2bmsRV
	 9kk9fAWEE3gEXK+vnark5AG/SGoxVm5uLSgY7X/Tfl+czVpImCSWRaDGWA/Ov4Xq1/l+2
	 eEZr4jmtb15iwCVMjAyVAEyyXMKLwos51e44I2/jtsnod8DUpi0CLXuUO4tir/L9PmnI5
	 TWfvbcoXreLfjqgihl+Me3is26yv5NA0iOShG0pnknLGByV9FmNJYQrVfcIgNv4aD+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=E6STRowGpNwmTYRHfsGaYaqJ0a7ow7A+IAv+BQvbyqI=;
	b=KSDKDddsulr0CAEo7ih+JSzov3LkuVD+sOpyNkADQ7II0ngFUghYkKwv3LBRYhvig2Ig
	 m18KplbFSLh9vy4UXT2766pqeslajXcrlcctJDPsBgoODZdaXf23+FQMkJS6J2ZRTjyjq
	 vHI0/wuWhAeL0gnsNfjTOx/9hwB8QtowpXNpy41Ekm5kQckPdx9Dhf5TuoKevMBqio9dB
	 5yK2EY8qCHbUFd1bZXjlRJoPK7AI2D+tumi/OdHC48DaH/NMAq7OFdM+mrpsNFgl+A9Oo
	 FIaRF3t70fU+nb36EL1tFBsTC1pT648E5152nEFrjdCIztBQlFcUWm9e3eNQ2BX2oNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579601;
	bh=E6STRowGpNwmTYRHfsGaYaqJ0a7ow7A+IAv+BQvbyqI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZkOjdSanizmBWnOKyrXCluob7RJYjbyEFJ+2hofGFiASnV/9kJiieZnJuLpNYm9Q0
	 b74E8lmMXz8BcKy9VbpGw6MA4bFjUbzMJNWZ/X5t8tHu+SYevLKO1EKxVHAtIDc5D/
	 kdp+mdhCf3hNsVT9NiHbXJaXdKrGNmzs6Lw9vgfX/VpQFHl3Kq7WpvbVN4TFvMw8AH
	 3U+gYai0L/spbGWbcHq1P3dPOtepo3YtkTT7vaiMF8IN/nFmPsaJXJerRK/nzWaAaN
	 HsNhjmVgKc/eZ+HsfLTSDBy4kyVMoZjNgOxRD83fSqvWfWD2Flj/vVMRjb7o726kWX
	 1c07A7epDBXrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 579C440585;
	Tue, 29 Dec 2026 21:26:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3561991C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 26FF0401D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5l4LPHQQlolD for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1A4DF40127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=izJ16pHj
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1A4DF40127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:32 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so58403905e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579591; x=1799184391;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E6STRowGpNwmTYRHfsGaYaqJ0a7ow7A+IAv+BQvbyqI=;
 b=izJ16pHjdZa2RDPAyVIrQDYm1qlq9Jo1LfZ4oFkfvj7DamfHC9wuxZxxFJRxkFd+jC
 1MGIEwl2b101VzSFLfG+fm8iH/8He/B+6qV6fltXWNUQWNa3Q34dUET2gKXUKoMhf9Jx
 M2XHyPSHatLqkR/ko62i2/6E8sd3wLeew3qoukjtHxRndUOtkRk5vn0CkSSwNhpcFKUm
 F4EdJ/myl0aOCI9bR6QmjDizy5XeIS13xY7IVBN0zHDfB50eUhSOl9qdamAbFappqocN
 zf0+XzVpW5bIFIZ+sWWc0FVWu0yXpvf0P/L6ksfmLoF1yP35eqllFt6FzwVYjcn0yZOm
 +gGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579591; x=1799184391;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E6STRowGpNwmTYRHfsGaYaqJ0a7ow7A+IAv+BQvbyqI=;
 b=jUsuGHRtTGwaGYYLCsR34aB6uDnn/upghQET8bgnYOmA2VDG1fwbj5JYm+pxMFgi1i
 AnPX35fEY5A96BSev4Au2uvaCmerEZFECNqr54pF1f/MAncUUHWv6jVjDXSUm9i2rb8u
 grWQA7LXsLlGWkwiFLkdiBLXc88jc4hWwR1LXMjITQYCp3ZlR9psXFYpSjCiFfVLeX3R
 sSWirBlxFnqQQNOBmWdTeVTlLvq/UlesE8R8wEVIN408PsIVAuy16FuZOGaTUYoPhfgW
 fKUOR++UyGZqSF+a7e4QHLwWGRpSGTCCq6qCLfnreCy8zCQPvgrbhRm4aJ1mmBV+ikS7
 CiAA==
X-Gm-Message-State: AB4q+uEy8pqMTTZGrU1bx54rfqBccHQoObrmPo4I9D5fCK+ITNg3IqB/
 V9TcQKdwG/qcGni606DfYQAmocb+FaG00iIJUXIT+MckfmungBwggIxbbQdAO0tElhk=
X-Gm-Gg: AZFdTZcIF3Oo9tMe3NcBaBnPTNRNof6kYwH4tcmLPx9kqTZQoewJPznTNC/qj0ayhMK
 3PseaV8xEBX28ofykGlYzqf/B/63FJuLaHYKd6e46s2coVOmk4gvoQ/Brs5HmNmZRuxDYG1dQQ/
 QKQJNRAEpO418yvx9gM9vDqF4g7VFBSfs9Q/oA9YRiSO7mHWIBw/4rVTztIyT61G4tDYw2Qe+6B
 5KRh6z+Hmze85wmXDVfRSw7G/NH2DaHIuadCCP5WsMz/96kpwLKoqqqGegMR5E2z0BCTgI1u48Y
 qnpgM3mkS0XZpohfhZKUODmQbc7nj428OUhGTnOnUGknQ8YQh7pFg7sruY85piPAY1n5ZItUK6U
 mot+BCGNaLgqJDoBY+0r5YoSkwdi2Xu+LYijQzPjZ4G16SMLN+hGuoxcuKJoZVOahvLHmLG9OiS
 a6HSqiDZTsQcG7q25fm2+euorWdunXEvjTIjRmZpQihyS0Fv5EBjiFBNgc9fORIG/tf66fo97Jh
 CJ5MHWjnMkr4NiP+mmSxg1UbFEZlJg7xoih1ID6bUHQKXEIxS2FY4W1YXLlQBMt7NL/vCRv96nT
 OFY6rR9syDDUGBnw4s6mOrazGddKRD6fcnSdkpXxyrlvJSsiWwKyQ6tm4d+Gu+7q8utBMyPquEY
 9D7tRnrNTZ9uUul9HiiD+zdePhPukuAXK4myoahs=
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id
 5b1f17b1804b1-4bdcf8be555mr374670435e9.27.1798579590833; 
 Tue, 29 Dec 2026 13:26:30 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm826310895e9.4.2026.12.29.13.26.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:30 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:26 +0100
Subject: [PATCH v5 04/14] env: flash: Drop end_addr and end_addr_new
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-4-e055d9382a80@baylibre.com>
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

end_addr and end_addr_new hold the end of the flash_addr and
flash_addr_new sectors, and are swapped with them.

Compute the end of the sector where it is needed instead, and drop both
variables.
No functional change.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 64 +++++++++++++++++++++++++++----------------------------------
 1 file changed, 28 insertions(+), 36 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 72d4ae734763..895aa9c24d33 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -54,17 +54,11 @@ static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif
 
 #ifdef CONFIG_ENV_ADDR_REDUND
+/* CONFIG_ENV_ADDR is supposed to be on sector boundary */
 static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
-/* CONFIG_ENV_ADDR is supposed to be on sector boundary */
-static ulong __maybe_unused end_addr =
-		CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
-
-static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
-
 /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
-static ulong __maybe_unused end_addr_new =
-		CONFIG_ENV_ADDR_REDUND + CONFIG_ENV_SECT_SIZE - 1;
+static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
 
 #ifdef INITENV
 static int env_flash_init(void)
@@ -123,6 +117,10 @@ static int env_flash_init(void)
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
+	ulong	addr = (ulong)flash_addr_new;
+	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
+	ulong	old_addr = (ulong)flash_addr;
+	ulong	old_end = old_addr + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
 	char	*saved_data = NULL;
 	char	flag = ENV_REDUND_OBSOLETE, new_flag = ENV_REDUND_ACTIVE;
@@ -131,15 +129,14 @@ static int env_flash_save(void)
 	ulong	up_data = 0;
 #endif
 
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
+	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
 
-	if (flash_sect_protect(0, (ulong)flash_addr, end_addr))
+	if (flash_sect_protect(0, old_addr, old_end))
 		goto done;
 
-	debug("Protect off %08lX ... %08lX\n",
-		(ulong)flash_addr_new, end_addr_new);
+	debug("Protect off %08lX ... %08lX\n", addr, end);
 
-	if (flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new))
+	if (flash_sect_protect(0, addr, end))
 		goto done;
 
 	rc = env_export(&env_new);
@@ -148,7 +145,7 @@ static int env_flash_save(void)
 	env_new.flags	= new_flag;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	up_data = end_addr_new + 1 - ((long)flash_addr_new + CONFIG_ENV_SIZE);
+	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
 	debug("Data to save 0x%lX\n", up_data);
 	if (up_data) {
 		saved_data = malloc(up_data);
@@ -158,25 +155,24 @@ static int env_flash_save(void)
 			goto done;
 		}
 		memcpy(saved_data,
-			(void *)((long)flash_addr_new + CONFIG_ENV_SIZE),
+			(void *)(addr + CONFIG_ENV_SIZE),
 			up_data);
 		debug("Data (start 0x%lX, len 0x%lX) saved at 0x%p\n",
-			(long)flash_addr_new + CONFIG_ENV_SIZE,
+			addr + CONFIG_ENV_SIZE,
 			up_data, saved_data);
 	}
 #endif
 	puts("Erasing Flash...");
-	debug(" %08lX ... %08lX ...", (ulong)flash_addr_new, end_addr_new);
+	debug(" %08lX ... %08lX ...", addr, end);
 
-	if (flash_sect_erase((ulong)flash_addr_new, end_addr_new))
+	if (flash_sect_erase(addr, end))
 		goto done;
 
 	puts("Writing to Flash... ");
 	debug(" %08lX ... %08lX ...",
 		(ulong)&(flash_addr_new->data),
 		sizeof(env_ptr->data) + (ulong)&(flash_addr_new->data));
-	rc = flash_write((char *)&env_new, (ulong)flash_addr_new,
-			 sizeof(env_new));
+	rc = flash_write((char *)&env_new, addr, sizeof(env_new));
 	if (rc)
 		goto perror;
 
@@ -188,9 +184,9 @@ static int env_flash_save(void)
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) { /* restore the rest of sector */
 		debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
-			(long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
+			addr + CONFIG_ENV_SIZE, up_data);
 		if (flash_write(saved_data,
-				(long)flash_addr_new + CONFIG_ENV_SIZE,
+				addr + CONFIG_ENV_SIZE,
 				up_data))
 			goto perror;
 	}
@@ -199,13 +195,9 @@ static int env_flash_save(void)
 
 	{
 		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
 
 		flash_addr = flash_addr_new;
 		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
 	}
 
 	rc = 0;
@@ -215,8 +207,8 @@ perror:
 done:
 	free(saved_data);
 	/* try to re-protect */
-	flash_sect_protect(1, (ulong)flash_addr, end_addr);
-	flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
+	flash_sect_protect(1, old_addr, old_end);
+	flash_sect_protect(1, addr, end);
 
 	return rc;
 }
@@ -227,13 +219,9 @@ static int env_flash_load(void)
 {
 	if (gd->env_addr != (ulong)&flash_addr->data) {
 		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
 
 		flash_addr = flash_addr_new;
 		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
 	}
 
 	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&
@@ -241,11 +229,13 @@ static int env_flash_load(void)
 		char flag = ENV_REDUND_OBSOLETE;
 
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
+		flash_sect_protect(0, (ulong)flash_addr_new,
+				   (ulong)flash_addr_new + CONFIG_ENV_SECT_SIZE - 1);
 		flash_write(&flag,
 			    (ulong)&flash_addr_new->flags,
 			    sizeof(flash_addr_new->flags));
-		flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
+		flash_sect_protect(1, (ulong)flash_addr_new,
+				   (ulong)flash_addr_new + CONFIG_ENV_SECT_SIZE - 1);
 	}
 
 	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
@@ -253,11 +243,13 @@ static int env_flash_load(void)
 		char flag = ENV_REDUND_ACTIVE;
 
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr, end_addr);
+		flash_sect_protect(0, (ulong)flash_addr,
+				   (ulong)flash_addr + CONFIG_ENV_SECT_SIZE - 1);
 		flash_write(&flag,
 			    (ulong)&flash_addr->flags,
 			    sizeof(flash_addr->flags));
-		flash_sect_protect(1, (ulong)flash_addr, end_addr);
+		flash_sect_protect(1, (ulong)flash_addr,
+				   (ulong)flash_addr + CONFIG_ENV_SECT_SIZE - 1);
 	}
 
 	if (gd->env_valid == ENV_REDUND)

-- 
2.56.1

