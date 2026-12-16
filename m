Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBB6606A33B
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gokcfMcK;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZBKE32FX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E967982239;
	Wed, 16 Dec 2026 12:31:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WL73oUhE33Et; Wed, 16 Dec 2026 12:31:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 328768217A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424270;
	b=SVscrRIPXCl4VyArj32QeTxcW1rvVk38wLn+NJo+5Pp4WZxjKDffr1Ev/PggP/cCUyVg
	 j8qOwoFQzuHoBGLZZOsr5fKaOQS0zhLX2iteQgNgbrYhkgo3sblqMZA/suLi7jD84fqAm
	 e50fePkuLfuzr/BK+OwEy4opYiK4wKkoZQ1NSqN+v889QcF90Na0fMrhpOFn1avQ8wjGO
	 faNij9W72PhXfMxmJf5N4aVmgd5VOxEvpyVbimrhetJTuOiO4rWyQAdrubITszlPQqqEI
	 VgjM0uEgBpvwwuaS6wmg8N0LLilZRuTMWZBJtwds33CjsJnf5BP3DQ64u7yJV6uAYuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424270;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=qur/TR2ZVZMmhHZ8TH6reUCMvkUoe6Qnuh3gaGyzAxI=;
	b=rtZSm8DFXGG6H7W21Cphr0mSUbly0yaKhLgZZUPDr8dH0JdAVHiOMQuZVvkbRajYJhp5
	 miM4vJdGhEhLKNvuQNvWP8UTEMFNfuaKWxTFnnjL7q2U62hR01rsW0BLDD0zKBD3W4jGg
	 aA7DC9jK+b5BztOdNvZns9OsXpzmv3TQPUO5ymznUgGvFsbvdRYV7Bn5/Ru81sax4ET2d
	 ztOc6800Fwn7VLgaVVy2B3xAtKSv4xlICGF2a0E6+SwTyOX1gJ1GX4LpIzend3GG5eXAT
	 q2RlrGOYnfMXSzOP0xAAPozVpUNAVhqGA/ta9ZcrTdzXj8fGhBPaVx+l4wvwlkro7CQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424270;
	bh=qur/TR2ZVZMmhHZ8TH6reUCMvkUoe6Qnuh3gaGyzAxI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gokcfMcKOU2P+r3qsLEDOlP7hfddS3XvVFfc1aHX+x59O9cJWD4u59H+0wwMoWSpK
	 FCFObIjzkb/D2ucQlCFAFN41M7PMTedJOYf68688HQN0dJGr9UhN0fACBUA8MVwjgZ
	 R7ODdMeiTI8X44T6WyuTKKxzqkZ49I4boF60g25V9+y4S9YIk9RPW/v+XmdJgRNzed
	 9l9KZeysVoT5wTAGyUUPl9bzlbyPYyeeDsH7ELRoscW7dUDgsGiWl2/Fg9x/tdCFI/
	 kej3CdHlmABGgM7/3BhYf2bQ9bSeNV1yqN2UKds4wOq75f3aMcEclk469x3bKQRh/E
	 KNwpMo0YSxXKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 328768217A;
	Wed, 16 Dec 2026 12:31:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 40C88372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 26F684068D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 35lnidqmELx7 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:31:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 412124068A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ZBKE32FX
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 412124068A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:00 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so1895795e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424259; x=1798029059;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qur/TR2ZVZMmhHZ8TH6reUCMvkUoe6Qnuh3gaGyzAxI=;
 b=ZBKE32FXo25HNBWSjcd2p5nmuhdKMp2Y3r/LomvPtY5gT5jbvMJXOrhnAYL3x3Q7Xn
 iJXWA0oE4qqVLHG/LW+St/JVg5Zpnnd7VkRLjzn9bOWnKWq2k40COnGgF8Y6cWiR7exM
 SLunFZUB2Mh/dEJ1ciBTI1T1d1JKbTAcexiM/MwublH3csOagbau0/tQ4cEG2Y4ITphu
 59WvZKVje7Jrs0IGTHRLukaGSW1LC2tE0xFbvInC6UbTFaEy3dVtuCmuVZLTafJKwsqG
 3XLWYy9ydDy89pytgKFnrXFCVH5QJCCPeisoGUIfOO/8AISwGZHx39C/PVSS2NGTGtKj
 eDiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424259; x=1798029059;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qur/TR2ZVZMmhHZ8TH6reUCMvkUoe6Qnuh3gaGyzAxI=;
 b=mSEsKxHvvDfy3bfbyaE942oTGPMwxMPuNOAPMQgVPu9upmrhXE3infiqAWroDUA6fp
 Wx/1/bU+JlqbsEXtT5LLbv1+yd1AXTk7jsGWqyXX2TakBB9sAbCjKztzAx1Oc/LA7Hmu
 lqqpUpN+mep4vxbatxcpHAclyDmrzc5CdR1Rs7nXuEupDQReULdYOXW2M6jkHGeg35UC
 0cYNM7ZKAy/JSRj81y7BD7kba0LYfLbXGgkx8XbDoHCy8DPrfHkU2MyZm5RN2Y+Vdyvz
 HJj9+lKkshA7BB7pM6qeapd/MlKtcFUuCy84dyQ4vxi7QwK+SaDjA/WmrhpR9m3ddOhl
 CPgA==
X-Gm-Message-State: AB4q+uEM9xMEaRdD3VtM1NfwbYpQAhujNhKlzhuyji69SAw2mp89To1A
 xW/fI6nfLkFPYnrDo1BXA88slXyepdhj+zbxeWbcK/nl4jcsr2+SyNMMUXKtAKi/TdU=
X-Gm-Gg: AZFdTZdhoZNvodK1bgp8iYjLJltIgQUpxpsQ5buZ1ITViVVsCG93yIeGbM2UwwsG/PG
 atsekhTZxyQQPMFp/5FaXfLfiOsgTnjMDLmFhzj566QbY2OBuFgTaGaiFCDdRyRYJN4zkauFgyt
 3Bw538iKqYdD4SOQMGJ477EgdvH5HH8YUEp/20foehhn5x4jxIoWRK5uPnn/oSxC/CKyfKWXTrF
 Q1HQZyVtOzHUJnnEmwufQL4GeadpPdPFT8B9nf02Z/m0GJUFmCsZaqs0lHd8B0R5eDahi4dAa2y
 KyUCaLUPU3hhj8VG5dOrKPOEAwpo60v3mQ4/TapjL1LbtiyoQOvMiBazPsbypDC7Xew8kQY5m6o
 fUq0Dk9E3n0C++nZV0oB/7W8GFUF1STpGspUz51Nm3NLngBKSqWZJhlNZl73gNAhTOClU0MkSyi
 zXDsKNUgfHML3ELAYxOeiPdqXzOlUUczmrUs4Mgq0M3nGBBBjI+nleetNSa6+/STP5yCGF3ds1l
 uzh6ko0Tr3XPbtVgZMAdlV0BYCXZJTHBhiUCTwVnpu2Up3W+Sg4d3UcYpo+1eJSpWhWhq1kxUc/
 K/B2B9/HlPfI5WFxTmGnDwOF5Se7sU5iMv2U5Dz85WhHMr34OnrDkCzkmopWE90BzhWAH5Ud3JV
 YmA==
X-Received: by 2002:a05:600c:4e14:b0:4bc:316f:8cac with SMTP id
 5b1f17b1804b1-4bd92d06b46mr48323545e9.5.1797424259080; 
 Wed, 16 Dec 2026 04:30:59 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93496beasm33580385e9.5.2026.12.16.04.30.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:58 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:43 +0100
Subject: [PATCH v3 06/11] env: flash: Factor out the flag update of
 env_flash_load()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-6-50fb07d4d3f4@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

env_flash_load() unprotects a sector, writes one flag byte and protects
it again in two places, without checking the unprotect or the write.
Move that into env_flash_set_flag(), which skips the write when the
unprotect fails and prints the flash error when the write fails.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index fbb66ac2a4e7..2340926b07a5 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -252,6 +252,23 @@ done:
 }
 #endif /* CMD_SAVEENV */
 
+#ifdef LOADENV
+static void env_flash_set_flag(env_t *env, char value)
+{
+	ulong	addr = (ulong)env;
+	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
+	int	rc;
+
+	if (!flash_sect_protect(0, addr, end)) {
+		rc = flash_write(&value, (ulong)&env->flags, sizeof(value));
+		if (rc)
+			flash_perror(rc);
+	}
+
+	flash_sect_protect(1, addr, end);
+}
+#endif /* LOADENV */
+
 #else /* ! CONFIG_ENV_ADDR_REDUND */
 
 #ifdef INITENV
@@ -316,26 +333,14 @@ static int env_flash_load(void)
 
 	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&
 	    crc32(0, flash_addr_new->data, ENV_SIZE) == flash_addr_new->crc) {
-		char flag = ENV_REDUND_OBSOLETE;
-
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr_new, end_addr_new);
-		flash_write(&flag,
-			    (ulong)&(flash_addr_new->flags),
-			    sizeof(flash_addr_new->flags));
-		flash_sect_protect(1, (ulong)flash_addr_new, end_addr_new);
+		env_flash_set_flag(flash_addr_new, ENV_REDUND_OBSOLETE);
 	}
 
 	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
 	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
-		char flag = ENV_REDUND_ACTIVE;
-
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr, end_addr);
-		flash_write(&flag,
-			    (ulong)&(flash_addr->flags),
-			    sizeof(flash_addr->flags));
-		flash_sect_protect(1, (ulong)flash_addr, end_addr);
+		env_flash_set_flag(flash_addr, ENV_REDUND_ACTIVE);
 	}
 
 	if (gd->env_valid == ENV_REDUND)

-- 
2.56.1

