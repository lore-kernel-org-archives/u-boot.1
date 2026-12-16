Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61844606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KFLPeBJ2;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=apczf6tg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D335582125;
	Wed, 16 Dec 2026 12:31:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OxLI1RfPnOgh; Wed, 16 Dec 2026 12:31:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BDD388221A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424266;
	b=lGRRVrZPuO6q8iERU1I59hTZ8bxxdCyeqUZMFXswpTY1a4jvy2z+Befy7nbX3fbZFmFQ
	 TsKrCR6bo4dcpC54tJtuz1PVuD8fNmlIRE8E5PCnbIaFfIDntqs1dOHdYl4d8YkDKgIO8
	 VL3DnlmGAqz/L/MSrDj2vN88EldzOw1pqKILn1qbWP9DcaJeIoa239OFF7Rp5zf6qIB6u
	 0BFxgFgYNUyCfJRvWYvu6rGJhSwkltzCEW57rF9aGYXQC5EcWMSrVtgBMgazRBx8PrsSC
	 gFZHRLIL0YuUmwbULeRqtrOgv+jjHNrRqeq1vcPyLEB+6mgfjWma4irlEJxZ+R98RJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424266;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7kB2ccI21RJaYdztSGJX1Fb5RXMwrZzSxQzM2e/+SGA=;
	b=LYulLqO2q1eKlqllWp7BU3yx+LhbhV2Zxu2q3fwksFo9Ku2S95wevGucEbzO0Osr0EPp
	 5ovV7ar8Sahvz1zQ3OVyFyve0iLBZ6chcBmChxpaMDWVId0cfP4P/4lONHnfRw7KCIsHh
	 vRLuyRYRMF2KDVMO4ooIKSrg3AGrYNDxjRXgrt5F8KgghsNHyE++QyJiRS+ZJ2wBx7YdX
	 xEMniHmLshm08/ImyDoR2PMlsIfcMr5/rGGUa4VeH0Amt4cW/OmS5idDVWCUySQhCQpEQ
	 T8J7lGgF1XHnZrcqRGXKD8+kJcXc5iQirgpFtEnrx2A3Q8x2ZzVoDIMWhKqMfLIYcLw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424266;
	bh=7kB2ccI21RJaYdztSGJX1Fb5RXMwrZzSxQzM2e/+SGA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KFLPeBJ2mAAO4jBqVikU7sv9VskmFscuYdWFicwzxS40n+sEL6j6N7RnwgZVDAcE1
	 CL5t6r5MbWUWwpj+OcnX1omtzG0OaXuhFOtyXHSlROnl7R9rkm+BLVLzaHExzNZLy+
	 gwq4yzxTjNSd/gu6OwtWPU4K9Lcwm5gq6+2kGCbMPmypv6ctR/NbXvFdo9jclJt1Pw
	 gDN9lqMUHlWa3vz51stOYfXA5X3nxUqkPIlX+O76FziBMxsxl12MEh4z3+AS1AjLME
	 53sT05eXRNBvfzE2YTexA2dgRTldKv0UIWb8OJbB8//PRsMQRggTqWhRr9SXH7D9T/
	 WBjavdiYIhWiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDD388221A;
	Wed, 16 Dec 2026 12:31:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A7E4C1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A5BF74068D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TVispX5sh8BT for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:31:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D06ED4068A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=apczf6tg
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D06ED4068A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:59 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-48e47347279so1377709f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424257; x=1798029057;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7kB2ccI21RJaYdztSGJX1Fb5RXMwrZzSxQzM2e/+SGA=;
 b=apczf6tgWwPDGGCxXC1npETw9Rm1ANWYtzCDQhwE/4Hwyn8o0sBJ1KetOjKyguOiMv
 31b9SEeawvX3TFL8sB9bgZJZ6FU5c0UM449wgQxNFSSXprypJyv3P3MkfFXPM588j1Nk
 pTa3ByES/E+Ada8i0eLOzw7gcr5uK8k5t/+XpQnOX3/xMJJTbcga4nKvB79muxmNMomj
 HOZ/fCO+NF2L4RDc9jXLWEGmmF1urSJLXZDOl+moapxETW1zhH9+DUjYxsOoZil8ibPJ
 z9hDS7GJK3/NbeZLwZqEnGC2lG/9njObYHgYvAuBdeQSUTTyee9mdCSLKcWWbEKCP9KZ
 AbjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424257; x=1798029057;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7kB2ccI21RJaYdztSGJX1Fb5RXMwrZzSxQzM2e/+SGA=;
 b=v9D3foEk/vX57M9B+C5bt21ncg7xB3le0990Q9DJWmczTEGBcf6eDcoksQdZZni5k8
 g40dS+BNozmUvpCoxNJXahuziAG3bglLdCRrmkFDSI/YPdWe5ff+k+VUFgQ7ZVxVN91b
 YNOrBD9dF8CCcKHXSHzfj9QLWzI3uSBjyhCT7fM4PXDTYDbgIhUSyIG6BYPyFwVxsEhd
 x4t1tPSsldqbN/7DseGuTHvbqK31VSXvEOf0wzTctI8CjeTTI7E/CSNeBQpZvvZZXPdY
 Xpg2ZmplGidD+LbyhiIPjEE2c69T9s8bW7kgfxPaLHcQCe/Li12hpxg5i6Tmtu9htrUn
 7O/Q==
X-Gm-Message-State: AB4q+uGlKTLnaidcPnJ3XxI/K3k8PSJnoBNpoCT82PNhcUDKXQZfA/sV
 YInW02/zo5s/QOXTOLgDati8EO2F03FyiRHV/AAHzVrxen4Dw7d8JzQMeRxFaN0Vm+0=
X-Gm-Gg: AZFdTZd9ddcX0Wb7wpDgAnKwW/2D5xttuVW8/oMFnJHoKBtPad7beS1jdkDTynh+fPB
 b0ngyGnUDQBd+KME/qJgPXWiZtivaLAEHAkXGzZ+VrVvy2DLW4uxKSwG4UfFMSAvUWeqFi2FNR0
 QD4Jw400RMEUeSmdZbCkzEsN9OmJNX2rhTektq/YlHcGmCulb2My246XwDHYHi7fn4wiQcsA55i
 8glbDrbFcXQw32DE4e22xToW/x9237Zp76GoAr6MlLyEy05hI5AKNpOX8JxG9AosAq6LRMrYC08
 YB/CVsWqAQiCHj9vFY1ZV9vK16GOoPq/0dJEmSdVhZ9BgggN6iukWVX7LJSn6wTngTmiFU1dcvE
 VpHVQmcaw2XSE0l9rOzw26mR8aVsIDb24vS4Cq0CDEeUmg/xl6gZRDXIFtgIX5PVuzOEONHR/on
 0y7XHhY3ZQBCwYI/D8p0jQj8VzfJliZ7lNe4VyZvABie9vmfV0NNzFmm8DMfFNVFDDZd7byDFWE
 hWi/7rJ+9Hk7BBoDA5ulTv3/ugsmz/Pk0bMBcQOdeFkM3DGi++ojUQVaWyumcI16OB3O1gf+J52
 fWLfB3/Tw2u9MdZqoQdgcI9PHoFyRFseb8wvHS+K5fGtsuSTAfP7ienR54N5sbgKPXMYxwWZNUK
 1xQs=
X-Received: by 2002:a05:600c:a01:b0:4bb:d8f0:2088 with SMTP id
 5b1f17b1804b1-4bd934882a5mr42226245e9.4.1797424257509; 
 Wed, 16 Dec 2026 04:30:57 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b546fsm160886605e9.12.2026.12.16.04.30.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:57 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:42 +0100
Subject: [PATCH v3 05/11] env: flash: Add an erase operation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-5-50fb07d4d3f4@baylibre.com>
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

The flash environment driver has load, save and init but no erase.

Erase the env sector with env_flash_rewrite_sect(), and with
CONFIG_ENV_ADDR_REDUND the redundant env sector too. The driver only
builds save and erase with CMD_FLASH, so ENV_IS_IN_FLASH selects
ENV_SUPPORTS_ERASE only then.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/Kconfig |  1 +
 env/flash.c | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/env/Kconfig b/env/Kconfig
index f3a7a6578d64..0684246b24ad 100644
--- a/env/Kconfig
+++ b/env/Kconfig
@@ -158,6 +158,7 @@ config ENV_IS_IN_EXT4
 config ENV_IS_IN_FLASH
 	bool "Environment in flash memory"
 	depends on !CHAIN_OF_TRUST
+	select ENV_SUPPORTS_ERASE if CMD_FLASH
 	default y if ARCH_CINTEGRATOR
 	default y if ARCH_INTEGRATOR_CP
 	default y if M548x || M547x || M5282
diff --git a/env/flash.c b/env/flash.c
index 7697afa340e5..fbb66ac2a4e7 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -284,6 +284,21 @@ static int env_flash_save(void)
 
 #endif /* CONFIG_ENV_ADDR_REDUND */
 
+#ifdef CMD_SAVEENV
+static int env_flash_erase(void)
+{
+	int rc;
+
+	if (flash_addr_new) {
+		rc = env_flash_rewrite_sect((ulong)flash_addr_new, NULL, NULL);
+		if (rc)
+			return rc;
+	}
+
+	return env_flash_rewrite_sect((ulong)flash_addr, NULL, NULL);
+}
+#endif /* CMD_SAVEENV */
+
 #ifdef LOADENV
 static int env_flash_load(void)
 {
@@ -340,6 +355,7 @@ U_BOOT_ENV_LOCATION(flash) = {
 #endif
 #ifdef CMD_SAVEENV
 	.save		= env_save_ptr(env_flash_save),
+	.erase		= ENV_ERASE_PTR(env_flash_erase),
 #endif
 #ifdef INITENV
 	.init		= env_flash_init,

-- 
2.56.1

