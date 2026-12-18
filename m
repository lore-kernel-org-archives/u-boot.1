Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3453606A689
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZKKU/TBw;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RGb/DGuX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64AA040B4D;
	Fri, 18 Dec 2026 09:48:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FwJlUgXQswQC; Fri, 18 Dec 2026 09:48:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EFEAF410CA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587287;
	b=Y0EOSO3LXsxABnaQ/iHkxwGfq40Y5gfmonu+jCAIFedAMNWqYbxa4r6GTETNcFDyUx3R
	 V2jb3cEIRCKhcX9gJ4G4H/PIMMW9+yuDesEKFzpqgCWPMbqziJ/30ZWyh18ybYqmPLM4h
	 In+RNQVqe/9p+x31dgzJbZ1hl6TKwPa6k9c5Uj0uusMYncjjEHcYLssnSFyjkANmDUBy0
	 F3D6hzZkFUUIJANeAKuA8utA3ksZEAPU2NzNkyTtsbEXWIlp+clWdH0jOAhbWJiuXOvNR
	 gCAE2I8X1KtTuzK1I6NJOeyLWnekNT4WbPqSSgUEmDEGXmZqFwSb9gtkTfb3LTctPFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587287;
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
	b=hsPK+Iamdln77y7yB6GL2KPf5Iwx1EhF56q0+MPBNhX2gE5YQtvQR1tHhRO5fKn89iQU
	 +5qfUsPiK8KkKceqp8luftxKg68iXqLPmgVg+8uBvbklw73w1BBSjzvBGguA0Uft4gYcK
	 GIJaaIa9XBGGxUpOoBNKFOnra/2K8hOcel6W6m+G76HhFkPXIvEq80jctijJY0clfvRLm
	 royJZxjBeRC1rDsNzwFca75ZBHQB9sOeli4JqqcTkh+G3pZd2rf1OYLOjEFc4mPHHp00c
	 ezLaWl0N1lcJDsoUNqk63sD5Msm78mXr2ifj/Df3GVUGTOwwJHTrlB8RluwwzyEKFTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587287;
	bh=7kB2ccI21RJaYdztSGJX1Fb5RXMwrZzSxQzM2e/+SGA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZKKU/TBwzw1CGHbZ1vvJQyyhYRxqnoV4WkYgrqZFtVXvcCcgjJG2oNd/vnFaU0xXa
	 vCc6lE4+0cfU6h+s1HS2OodsY766kYrDUq8C5pbyOACnBqLdG193VjWqEG5ZmOEp2d
	 UyHii+s8HRVOQ3q9GQUHaieTODJqVWx3FUXV7/UvEPHHOKo3gQAt5E2N4IoJY2x4K3
	 fRqTV1srgz5cd6olW8LfGZwGHwR6wdoThkm1voQjxEagYU0tY5vpxXJ8ehfH3cNQ16
	 4ifS2GbRpC2/k6PRYmN2V9J8WdCrFFdpew3Iqli8DprHfnI5JfS2OGqXL2IadNGODD
	 UaPLVGmprg5uA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EFEAF410CA;
	Fri, 18 Dec 2026 09:48:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 436A7D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4107A606E9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eQXFHcvG-3Ev for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:47:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15F70606DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=RGb/DGuX
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 15F70606DA
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:56 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ed8035ab61so273499f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587275; x=1798192075;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7kB2ccI21RJaYdztSGJX1Fb5RXMwrZzSxQzM2e/+SGA=;
 b=RGb/DGuXlS64wahzzo4ouq/5Gw4CHuiwkQ203w9qUThtrIdYIt0Q5Bt882aMads1j/
 D2mbEFInwqCYmiFcX0wd0v08Zv4zyEMOIdq8KhYhkH9RjXyyGziAoSHEe1rFxnseHaB2
 s4/C37CBJk7cNZ2tqro9W4IL4aDlhE/jP9y4pjVkEpgntdndVlTS1PfglUATFvquxP6k
 l0qm4DjHAXTkL9J0bDWALCt1Lvm9V1F0ozJyDwZEvQdDwP7i2W+0T22m/c6H0PH4fd1B
 wrU10HSlyABv9U2td+cq2kEYQCZ+RraTWQsbEmHFozzgzFdaSzVw+X7A7WnGlsUnRzrv
 hqqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587275; x=1798192075;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7kB2ccI21RJaYdztSGJX1Fb5RXMwrZzSxQzM2e/+SGA=;
 b=GYQoYbQzbzKsUng6rnjP/UcwDfJTbtWaCJSgk+1wPHEz7a0euGobJXmipo6Oizqtmq
 wNdkpVmrtYv45G8I6IbiFrPrRFVnJWPPWtfm6LvJpCbIx84lQtAY6/EOopXFdpJkURCf
 Xkn7DjD8/jaMetx2m589+/XSba8tTnNbbJzxtOT8k4OfcPCWG87/Bh273KPdZwheHpZd
 u+qMOtHkvlM1Gnq3pwGVr9Pl/fPVSUftlpF/AGH34vVThKOwqUVBzKSNWw4EHTD2CRcd
 CKwlSlpF5nee0vOE+8EFnDBmWwsx9gqCt1+g4vhZaoS/un11gOm6WGsPwK21bbGYu5DD
 fyCA==
X-Gm-Message-State: AB4q+uFbcuftVkyrH4vVLsUXhA/m8KIfbfjkgSbyj0yypUIt19BJBnDm
 swRZUl5SGg9t7W7ZsfWzT1KxBqjWwAt0HNOOWBRGRcrk+v7wUYtTxYVf0d9nyociV2A=
X-Gm-Gg: AZFdTZevg3A+DVc8W+ArrrNApTPxufTQ1POx4JzEIWCZb0+g2Oi+9HKv1muPJFS1gPA
 hVYau2IQZKowWIyEfX8/JVSB7D3OxM4CU//QhdzXs/JmVWupNQBsDg+GVVa2Dl6eN9EHoklKs2H
 WwgZGwt7nOKjOQq8vs/GTlL0wacrZltPR/cG+Sd4X7dcXLTxpeQmzRcIxIY1+e7W8gUm3JsuMIV
 FanrCHHUNKu6bx5Y+2IsAxcMZCs0o7GvOHiawbifQSI0LT8uiJqPGEEMjV0C9NP89VKtkgwGbsn
 IF4Zk+zmBJCmH4zBWz21l1iu0uWuNpLnUX7wqgxjsyHYJrsfAc3EfAHp13ZbA7Qzf0mE+xME0Sw
 HSdxV9XaXHo6lfCexwcBbj1A4gICGHowrdwCwk6U5zA0ePivvtbHe8wJv/cODsflPgL8ztliePU
 2TiEfHoicZ2S+KFX7ucnsvrWJ+PsZiLA597UTW5pPqkSZCoS7t55Fn5RUX3E2i+Cj2+6vg9/rZC
 fxYy6hbtcp1HCKiAI9ko+KmWrxApH0VRYd9KQ4RfaA+xzg1+uvBj2iiRdCSZ7rbyxsA3etmsAI5
 jpg1kl/WWYLxIGCSNulJI3nuooCAQBxBIvO80UNuui2FCnJu7DIFcASQcJYfYpTkjFXwOvpbta8
 Aag==
X-Received: by 2002:a05:6000:4810:b0:4e5:f447:426d with SMTP id
 ffacd0b85a97d-4eb83cab932mr10984817f8f.8.1797587274756; 
 Fri, 18 Dec 2026 01:47:54 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1df6sm9337130f8f.56.2026.12.18.01.47.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:54 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:47:52 +0100
Subject: [PATCH v4 5/8] env: flash: Add an erase operation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-env-flash-erase-v4-5-65d35a7f7e67@baylibre.com>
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

