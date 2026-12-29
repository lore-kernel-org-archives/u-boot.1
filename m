Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5181606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D3kkhK7G;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=h3FW00cq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B42A6606CC;
	Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TdDC3N9mJB1i; Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C36AA606A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579599;
	b=FrL86K+gQ4451B8BHLkDVs+OUmAi1jJ+v41IFdqjWmcrPDtHzLbKmVqbVYEX0clD8ORZ
	 RFJuu+sSzYifdV31kGECIW8sxYL3yHPpnHg1dLm8dXmmP11eU6JZaFvOoonEy0ek8GCu5
	 GULL6Uz1qKkp24RmnhfybsADc6H0s4dawAg/fnF8Gpg5bMmsOmfd1+JdDzmLJwA97gBAT
	 XtZxGD2Q2097n+xxp2tZoohRgZS7e+K3kU6vinY8X+P5RqlStLq+WOaheeqAxHMVhiwfM
	 vyEzbmWoBJ97Zv3oXQoDjG1H9JrFEsHcuc2t5NaMLUKj4qYnZrA0xsEHg3sLZhdUwcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ur6j3+tjhrGDSvIZ6BGWCkLGw3JB4xR7Zf2rQWB/aCo=;
	b=Jx+/ek1oTvccQrpd5QB7H12r5ld025zkdCyNMdezVYPfAkqz9m7uxZ7Ok3Jn+5JuN8TC
	 QvZphvPWuBRsYSWNxbvVR8Cbstho8o9bf9aFq8Q0yyLta5pejUaFBh5wxRcQ64c7+gfp0
	 UJ89/7umgWARDrJ8e+KU74Xlfvi0gv2lC2rK9PcaFZ1sEj1c8Crxg/L6j4wIzzJL5kT9j
	 p/7j5b5kkKdkvN1VFxVFXLZoDBSI2pzLSC6OEZOU/6WuRWGGB7yK+9hRKK7AmAtBbSUNf
	 tTftpi7tmrg2O9ZprBzkQt5FlPWZDAnSpVhyZcUoQceYC5KK+lF6uTVOTYMgy+okx0Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579599;
	bh=ur6j3+tjhrGDSvIZ6BGWCkLGw3JB4xR7Zf2rQWB/aCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D3kkhK7GWLQ0WGW4t6kU/PiKhth7wTCc9A05HBXfvpmqxu4/mP3kqULD+NaDWMCAe
	 km5NsZZnqWdr6/AZFm3FNkpYCJ4nGBFd5qo4jbA7S7P3TiarEVvkZOm29b8nRJ1+rv
	 4Qf/gyyrn5+phz9P7ogCjGCBhJjuoiVqB3iXLbqI3s5wlEmSgQ/YHLVQV8NowIaGd4
	 rENg7hjedg3nR+5VjIl4yCnTTgDV6frx6b/qtW0V+E7P0IWOd898EbOObmm3KwW7D8
	 YSet/FcmiPQNx5Qx+EspzBn5EYr/8XxZwWsdhIINWjpkD7tHk28B9992bG/yOgBNbB
	 BGtqhlu087HZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C36AA606A0;
	Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EC7543
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E90254052C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XvH-v6Uc7pwg for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DE29240528
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=h3FW00cq
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DE29240528
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:31 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso6011004f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579590; x=1799184390;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ur6j3+tjhrGDSvIZ6BGWCkLGw3JB4xR7Zf2rQWB/aCo=;
 b=h3FW00cqskpF7D9+dFhM39gv3TyJnsPnPMdIHYdp1jrjn9mx38IvigBqILskyFk1mM
 qGwnQR7/fYl1i/ZsKElAkqc8IboLfoV46lV4owJbtgaOGFSD26A4g/LvVBhowN1tei3X
 IPA+f56f+wQbvYvUfhSTvm2Rhjmh8AXLykjodccxKEQCUB0lmOriLUtNPV2wMQ1LBqgl
 0I+s1qxqaVhVFtfKZtGjDQYKNRlufxF8x9VWEEY/y/oKlOvs/e1JVYB5qIz9UFnASNRR
 pYZ7XY8ywv7hJCxzawCrB8Ii2m2TH+ELubwFTGQVIR7TYuQEXvcnb/lb5naBgoLeGLdR
 rJMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579590; x=1799184390;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ur6j3+tjhrGDSvIZ6BGWCkLGw3JB4xR7Zf2rQWB/aCo=;
 b=y4qFy38uwOhOEFt0q+JADEBp/lRZYOqWtunM27Wq6jTqO9S21u1bWKDxki6nFqoWTE
 ySfPqjdD6o6tRgfDgaK1xo4tHKMub5OhGFMGFsOFfR5RMBNBuBHKyP5+XdpVnP8ZMAMI
 d+qV/ZMpyCzhcogHA4n2KWyIa3jlJp/K+TwCrWI0Rj4whk4MD6fu18hHcqCvYDzytVGi
 UWwyMb3gUzvZBHDTi1Ee73IQ9PAG/Q8+V6iFXR21B8mdS7gCLDAU0/G4T3KTaq+zU5Ut
 18duzFjzJdTLesWk14sy2m6MOQh2jq9SWK6TTKjuJdpBo0ZbQPuyXFccck/8GsJUjrXB
 EsXA==
X-Gm-Message-State: AB4q+uFExQe7zdeAm+O9RXJemdQTxffjGR5GfCDYpgf68QN5FMaHBI79
 v55h8IFCMb9EB3y1OHJq3lKN8fob9Un+QIfOmt774mILHaROAL/WOW/WiHemWXhmEmk=
X-Gm-Gg: AZFdTZcJ43ne8l3F7b2Q2ez0+70kKYnMB/yZFshW2tyz5wkLaacb6tceET9XIRqt1eU
 4n1iz3D7bxTxvJ97hFa3qfQWPyLd35mC4zJvlBX+PqDyCSSnFTN5jrp7/pIXJwLxS2Fj0Jvk8pz
 yPIGSQwsx1ZPyhRtzZJe/j0BpQ3WvYRbKFAv/Pv/29Qh8BlgJPwmr2e5fAKujRN2hJtH+CP8H7o
 UyLEIJCtx3mRl/Mfp2/bPJH9uJ8VQTh3J0GM3PYt2QA3KEsDcIHwviyDvEKHUvOMHfMOZC5X+DG
 e+Q3/lQRQzZWErO8NHiuNlNaWHH0gPGXa4taSPwzwEE1N3gJFTub6nzc9HChIRYKabLFZHkwb/3
 0BTw1iA71SX5NASVHT+C51K2wgdNIETfpz7kezJmiYXXkXGi09Sg6Ajg2peViylkxEUK4IkpWGc
 xLGJCSehRNwvP/zl9ACsn7gyv2DWfQLglpZ0XQBL/KQ9NqFQCj/EdOoYcMkQFn4IyLElzyqsNWY
 o43xNzLoiqc1A6cuVcfMp2p8COMbtN2y9AvZQpVUw3wYJl8HVwOmsrW031YIk5mwDm82Tc0IBXo
 NfxPVj22XUeAOKNzm/ZuRi+LNx7DvA1BQR0jxHRcCvcx4Tg5UukLrjSxANVsCIOwF5rC6PcYOgv
 GlFCXXEgwM8rGiUvGXeW+h/FrummjHhxzoIbT3Fpo+jHNbw1t/Qvxvmi0Kb8V
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id
 ffacd0b85a97d-4f00e1d6275mr39202291f8f.48.1798579589973; 
 Tue, 29 Dec 2026 13:26:29 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13c5eb94asm40085097f8f.43.2026.12.29.13.26.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:29 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:25 +0100
Subject: [PATCH v5 03/14] env: flash: Use local sector addresses without a
 redundant environment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-3-e055d9382a80@baylibre.com>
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

Without a redundant environment, flash_addr and end_addr never change.

Use CONFIG_ENV_ADDR and local variables there, and define both globals only
with a redundant environment.
No functional change.

Co-developed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 1776211cc6f7..72d4ae734763 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -52,14 +52,14 @@ static env_t *env_ptr = &embedded_environment;
 static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif /* ENV_IS_EMBEDDED */
 #endif
+
+#ifdef CONFIG_ENV_ADDR_REDUND
 static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
 /* CONFIG_ENV_ADDR is supposed to be on sector boundary */
 static ulong __maybe_unused end_addr =
 		CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
 
-#ifdef CONFIG_ENV_ADDR_REDUND
-
 static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
 
 /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
@@ -287,13 +287,15 @@ static int env_flash_init(void)
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
+	ulong	addr = CONFIG_ENV_ADDR;
+	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
 	int	rc = 1;
 	char	*saved_data = NULL;
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
 
-	up_data = end_addr + 1 - ((long)flash_addr + CONFIG_ENV_SIZE);
+	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
 	debug("Data to save 0x%lx\n", up_data);
 	if (up_data) {
 		saved_data = malloc(up_data);
@@ -303,17 +305,17 @@ static int env_flash_save(void)
 			goto done;
 		}
 		memcpy(saved_data,
-			(void *)((long)flash_addr + CONFIG_ENV_SIZE), up_data);
+			(void *)(addr + CONFIG_ENV_SIZE), up_data);
 		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%lx\n",
-			(ulong)flash_addr + CONFIG_ENV_SIZE,
+			addr + CONFIG_ENV_SIZE,
 			up_data,
 			(ulong)saved_data);
 	}
 #endif	/* CONFIG_ENV_SECT_SIZE */
 
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
+	debug("Protect off %08lX ... %08lX\n", addr, end);
 
-	if (flash_sect_protect(0, (long)flash_addr, end_addr))
+	if (flash_sect_protect(0, addr, end))
 		goto done;
 
 	rc = env_export(&env_new);
@@ -321,20 +323,20 @@ static int env_flash_save(void)
 		goto done;
 
 	puts("Erasing Flash...");
-	if (flash_sect_erase((long)flash_addr, end_addr))
+	if (flash_sect_erase(addr, end))
 		goto done;
 
 	puts("Writing to Flash... ");
-	rc = flash_write((char *)&env_new, (long)flash_addr, CONFIG_ENV_SIZE);
+	rc = flash_write((char *)&env_new, addr, CONFIG_ENV_SIZE);
 	if (rc != 0)
 		goto perror;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) {	/* restore the rest of sector */
 		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-			(ulong)flash_addr + CONFIG_ENV_SIZE, up_data);
+			addr + CONFIG_ENV_SIZE, up_data);
 		if (flash_write(saved_data,
-				(long)flash_addr + CONFIG_ENV_SIZE,
+				addr + CONFIG_ENV_SIZE,
 				up_data))
 			goto perror;
 	}
@@ -347,7 +349,7 @@ perror:
 done:
 	free(saved_data);
 	/* try to re-protect */
-	flash_sect_protect(1, (long)flash_addr, end_addr);
+	flash_sect_protect(1, addr, end);
 	return rc;
 }
 #endif /* CMD_SAVEENV */
@@ -355,7 +357,9 @@ done:
 #ifdef LOADENV
 static int env_flash_load(void)
 {
-	return env_import((char *)flash_addr, 1, H_EXTERNAL);
+	const char *flash_addr = (const char *)CONFIG_ENV_ADDR;
+
+	return env_import(flash_addr, 1, H_EXTERNAL);
 }
 #endif /* LOADENV */
 

-- 
2.56.1

