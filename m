Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29EB606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kO6eop9H;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PNzjmmsf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCC14606C6;
	Tue, 29 Dec 2026 21:26:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jvDz9b83Ajea; Tue, 29 Dec 2026 21:26:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F0AF9606C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579613;
	b=OGpbq5EzRCpw7uNC8AncBAcTbC8O5u10A4VNvRyUsUWB6+/AVQKqB0Vq90e3ooRTMoOr
	 LxkoRLna0Nr4/ewQ3IwBrbY+/O3HI+V6SluJbYcrSh3pCe7CGbFVjMMEL1c+bklslrBI3
	 YDmLxd3DRPk7Whaf7qKIOTdYVFjlfCyj2IWzR6pw2+amrSr3seuchxfp8z9lg+eQXoACe
	 RFlaSi+ybS/ktp37LhY+fx/IxHClJRLmLmR3PB01XLDlTp/IY3iDKELA43OUzb7AA0cSJ
	 D3GAq+oBsAXXFO1U+VinwldXsKKFkNhPytYNnAVHrboTjPs1oMw42Wx8kNliatD+u3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=v6tNTNyf61hyIJWIgi3o7mmJpl57wtNYsSlcBL8+a2s=;
	b=NFj8u/9DLU0fy6VIiIZ8ZfKzod+L8XOCGDaxLOQTDXw+ceLb5BKBAd6w+uvRn3WoggWq
	 L1MdvS67IfK4ndTti9YTGbWqYpvijC1002+qnK6ptVgpBxrcCaa1k2wuu8AohouNw0dd7
	 /Lh6QI5oT/KiMIJ+VisshCTGN6N+QJmCEhCp2xo+GvfYEVz7HER//uVXrNj9iBmGHCuol
	 158iOOVSEoAPKjWXMpV5NiLYtwy3wRWeBkp2g72U3bNt8djiEPaS2LlctBj3iAkOOcXKN
	 e4AE7bVfn3A53oObtjhtR7RtYfW/bu5GpH1SGaF9kXVGCZXmlkV77r4j64s44/GWTSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579613;
	bh=v6tNTNyf61hyIJWIgi3o7mmJpl57wtNYsSlcBL8+a2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kO6eop9HPL33qliQBwg+82nGIMsYZkDij1VRuWovnr7YxH7HgZuvvcP4HbGjr7TAk
	 q3I53LLnaJ72DXC+YatyUFwvykDJqhPSOlREkrdcjZO0hwKjw6zOSnpDuc7lLl8jF0
	 +yJjKsCz37clQM3grA+qfW2nUMBeatqlr/gxbBDBVQWjBV+wf634onk2yVZRQo8O4f
	 Z6h0Xo5JOpOdj/pD/jAzlEFsmXLH98GFuQj00YxvYOyd16AcXX6xPMziG6Fm9ei3Ld
	 pR3eATL0AiJSycWbX2TTSwDOVD3pnqZlZfz/dG3Jgmt820hafUbYSiBwSYtkaO1mIN
	 nwsQu+k31Ca6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0AF9606C7;
	Tue, 29 Dec 2026 21:26:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 670313E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5DB6540574
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eaF4z3v_Me9n for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 628CC4054B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=PNzjmmsf
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 628CC4054B
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:35 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so39321905e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579594; x=1799184394;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v6tNTNyf61hyIJWIgi3o7mmJpl57wtNYsSlcBL8+a2s=;
 b=PNzjmmsfZ2GHxQwJNklv8jb5KPWNPCJRwp0GlsNydbV4jbt4BIk45jYkAt5IYruyGH
 ZM2U1TidOaZ/91HxqfvzVgE3AbMoSPYOFcSRrNSxG9I9WNP9i7xzsq6361P+2zXdMPsL
 1HFM1NlzoFpZI9E5VCDeT5DKq5fsW/wNedwFWmWdhGJ7D24rH/yhWrTkCqU8EigY7wWM
 q1M3c3tF1XbMFBVO1bkgApDAs+zF59EJVl7Fl04CFN18w01j4mDv2exSMiAVdUYJUX1m
 EO1SqHZ7vk5vLQkpALbGmTieZR86q+ZBe0WQAtmoFcwSwwPdzGYnzK2Qkwh+R/u32FCN
 rKPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579594; x=1799184394;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v6tNTNyf61hyIJWIgi3o7mmJpl57wtNYsSlcBL8+a2s=;
 b=f0HslHyreniI09kzpYh/w3ZXdQgR3Rsc3tBTsslo5U6ebQ0C7zIiqcSmhKs+/YFGcq
 43wls/tqypmcFAFBLkp7dcWasNsA8E0qQ9nCGAmJNILesuIptMMIDAwzy8TuVsvhvZUO
 Aj1xq7T85El6E0apUFjz3G8cifaXifkV8lOymILdBvkInPLaKI9syCyFIQeYTI64ni2o
 iM/joVCJ3T+HTYlUfjuUbQOzkRwmLlZYVEQrqA7m/TSsP+J3KqJq43pBJaM9NQ/Dx//E
 fAXkD2I1VPKf4LORmq8QLdpDElu4KJ0EU+K629AXiWLVc0rbFJlnymdFf7AvUts0TZR2
 2VCw==
X-Gm-Message-State: AB4q+uGL1C2gTycTOiDd+jUIfomz6dX/ylQW8ksej/bNGLRbwsO6mni2
 XgBEgiGZ7Yqxih6PLRVgrNOhqE0lnTpg/RFEoPfZbvXruul7mkcLG61xAK5CgAdAW2I=
X-Gm-Gg: AZFdTZd2aln16QM9GvaHhC8C7KBU07E/JAQ2v7WvOosY+FYNlinJfXc42f6nKHfD6BT
 jBGmG70jBT8uw1IW7b6TxEvtdNubsnMaamPbN4pVT1x5dusKtbFbL+d30tn9ElHwxY4GqbzrtoN
 lSYSorwJXEV+cc0uBwM/s709/11oZznN7iBU7qxPAKk2Ba8ZFQYuJUe850zDBnQWp57VEyaMXZx
 hEleeMIwzK+d3J7GZ6BShCRCHjLiWxemk76WWwMAW8OJRbBS/hDTCuprevI5b9pT8SSmLKbJBxb
 49M4QA3avDUQug+r3Z/oiQh4Nz5YtzW9qJMPOAoBZEN9r5hpF1g33/RnkeAKxNPJWAYncJstwNM
 MHXWfbrcZ2T0t4ufcc4VQgjFewmf+bk+g+vf7GYZZd4ScTyVasWU9ucXGOPoZAq35kzMNohtXAX
 1Lun+bzZiK/pbHZ7XvOCBOVssZUMNq4KezVuYtxlHUy08YOfQt2GWUGuOAJINe1EyjPPzjsD2DC
 c4WZuTSC6BsA5rpnJGTWpE9qqe6O9pFrSXIm6Vn04pzNKCu3aZHhR8U9QqXXUPNUXviXEl9Km94
 qvedqotmdT+tK3zXicHgAVr53lgyoH5cy6xjlK3X/LsMX05Z6Ni9hAUmMGUa8yJQWqts8DWc5fd
 Ryt60VVuU9GIhqswlI7XVVYWmHsIJ2v0ZPz/FNhxZiE5ZLJE9Hg2fWpGi32/H
X-Received: by 2002:a05:600c:4e88:b0:4bd:bb06:c60b with SMTP id
 5b1f17b1804b1-4bdcf8bea84mr411290005e9.8.1798579593895; 
 Tue, 29 Dec 2026 13:26:33 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm668112745e9.1.2026.12.29.13.26.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:33 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:30 +0100
Subject: [PATCH v5 08/14] env: flash: Mark the old copy obsolete with
 env_flash_set_flag()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-8-e055d9382a80@baylibre.com>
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

A redundant env_flash_save() marks the old copy obsolete between the
write of the new environment and the write of the rest of its sector.

Do it last, with env_flash_set_flag(), so that the rest of the function
works on one sector. If the save stops just before this step, both copies
are active and the next boot uses the one at CONFIG_ENV_ADDR.

Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 42 ++++++++++++++++--------------------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 0501e50b280f..49abe3b1e6a7 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -143,11 +143,8 @@ static int env_flash_save(void)
 {
 	ulong	addr = (ulong)flash_addr_new;
 	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
-	ulong	old_addr = (ulong)flash_addr;
-	ulong	old_end = old_addr + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
 	char	*saved_data = NULL;
-	char	flag = ENV_REDUND_OBSOLETE, new_flag = ENV_REDUND_ACTIVE;
 	int	rc;
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
@@ -156,7 +153,7 @@ static int env_flash_save(void)
 	rc = env_export(&env_new);
 	if (rc)
 		return rc;
-	env_new.flags	= new_flag;
+	env_new.flags	= ENV_REDUND_ACTIVE;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
@@ -177,12 +174,6 @@ static int env_flash_save(void)
 	}
 #endif
 
-	debug("Protect off %08lX ... %08lX\n", old_addr, old_end);
-
-	rc = flash_sect_protect(0, old_addr, old_end);
-	if (rc)
-		goto done;
-
 	debug("Protect off %08lX ... %08lX\n", addr, end);
 
 	rc = flash_sect_protect(0, addr, end);
@@ -204,11 +195,6 @@ static int env_flash_save(void)
 	if (rc)
 		goto perror;
 
-	rc = flash_write(&flag, (ulong)&(flash_addr->flags),
-			 sizeof(flash_addr->flags));
-	if (rc)
-		goto perror;
-
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) { /* restore the rest of sector */
 		debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
@@ -221,6 +207,20 @@ static int env_flash_save(void)
 	}
 #endif
 	puts("done\n");
+	rc = 0;
+	goto done;
+perror:
+	flash_perror(rc);
+done:
+	free(saved_data);
+	/* try to re-protect */
+	flash_sect_protect(1, addr, end);
+	if (rc)
+		return rc;
+
+	rc = env_flash_set_flag(flash_addr, ENV_REDUND_OBSOLETE);
+	if (rc)
+		return rc;
 
 	{
 		env_t *etmp = flash_addr;
@@ -229,17 +229,7 @@ static int env_flash_save(void)
 		flash_addr_new = etmp;
 	}
 
-	rc = 0;
-	goto done;
-perror:
-	flash_perror(rc);
-done:
-	free(saved_data);
-	/* try to re-protect */
-	flash_sect_protect(1, old_addr, old_end);
-	flash_sect_protect(1, addr, end);
-
-	return rc;
+	return 0;
 }
 #endif /* CMD_SAVEENV */
 

-- 
2.56.1

