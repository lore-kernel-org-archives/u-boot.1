Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB6E606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yw0culMh;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JN9IBMSp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BEB4C40600;
	Tue, 29 Dec 2026 21:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W87K_EToueK4; Tue, 29 Dec 2026 21:27:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9738940643
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579623;
	b=fBzhQ6N9yIokxN0yoELAmNQHHv+fHEIksBv+yPTE/6pbxLkIoBtxqf8ZXQLduohTMocK
	 JikD+6PUNgGx7c1CpIY+ZeW7mtxMIo5lW2YQj33HaZrg8gmRuypAla58j+csLqPf/fgSi
	 w5Q9LrukHgtmJot2/sqUouRfe49ARfC80j8OR5GyGpp07Q8KVgFryFJpYZvRnXvN17KR9
	 kywKPC5UsBS6VLaaqMip3XpMgsECIAUTSZgBVw5hoJ2lSrnYNrUATEvbLhr351YfbFIuO
	 eSfCsIhGrp1Oo8g6n9m6/w9c5KO7MzpiLbfI7J4a6cSMtSXeahJ6DLKCJmVe0z5RNjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Ty2IkEjQUNqcKVas3lMTT1oKpSWmLy5um4p/4rNW/78=;
	b=C8mJYUz0v42xsk+aAeSIDFNOkNy0wkXWEqBjUWu7Fx8OnCwsgA37pEYGeyWWa8n6Fjp0
	 zrWH5Ts++sCJlOCCiwCU2l+qASwXLRrJ+f+Jt392Y1FwqnjDZzKGEDaiZsGOPMBIb9yb/
	 R9ry194c3h69okOSKbKR9G1RAFt52AlltfmLbV5/f9Ki/rzePGYI49BBGNOehRn5ppULJ
	 DPC85XzIZ4j1CYKicBeERF3fM1SMmVTYxwqdEgQkOkU/VgEDuKuiWsKSgAmKpS731/1eT
	 XIa6oTesc5fLGciMBuwg8aQCvLyGpaO0L9cehIsXEXIBCGmkak230l/NQl5oPMxHthQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579623;
	bh=Ty2IkEjQUNqcKVas3lMTT1oKpSWmLy5um4p/4rNW/78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yw0culMhm5CVenja35HDo4kxydpVmXzLNau7WV3ZnmPB4yb5dU/e3/eXGvGlQlSTv
	 O5GYAUoPMd79aos/JYW+MwihTDME9HEigHRJRsUVK/gN0GsUeqULd6DDR4Mu83gPWT
	 xfcOXolX6JAxMA2nm8oMqJkz/5V8QH/dYHaMq9nXxSFKDxqNxgvXQWLdCMH6iYSQs7
	 xAivya17mDQJrOP1DgxhacWdtAG13+tkWv8jNhTl+Xm6hN1oc3p1yZOCp0A8XvRAvE
	 IVLbjr8JUGIj/b9XFzsrR0tkT3+phUkRB3pbEe+5EqArhEh8Q7FdGbWvdVf2gfbpSo
	 9jPhAqIWQG7Ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9738940643;
	Tue, 29 Dec 2026 21:27:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 971B543
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7C737606E8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LfSPYt7_TD70 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 72CBC606A3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=JN9IBMSp
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 72CBC606A3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso61677315e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579599; x=1799184399;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ty2IkEjQUNqcKVas3lMTT1oKpSWmLy5um4p/4rNW/78=;
 b=JN9IBMSpCCAQm6YYQ6PDdfiXXpvoiFb+PW85mUy/EW/Y8bALbi+/NYIlvF/ZaT93ia
 Co7p2OLTkPrriWGBil1tbA69dcQvZVO4qnWU6JqXBCf7y0RjkrSIujjzP9wmYRV4kjAB
 D/hEDBIPllWUCSaONK8q1bMalMTT+uiFfP7eGu2Uev7ID8s+h5c6OlZUJIwZHioFpw+1
 Z4jeHabPNVEfpY9f/WcTw+2cCGF5ko0TTkeCPthE1vdOKAHjJRWXiNDyHgGErV/W6/sM
 wyyxFpn/rV6pbAzoW+FQsWwkWV0Klu10KASQ4iPz329LxIpGAen8iXVRQhN56olYFBzn
 24vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579599; x=1799184399;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ty2IkEjQUNqcKVas3lMTT1oKpSWmLy5um4p/4rNW/78=;
 b=DlhsOHEPJigF23cZrhIIONyBWXgz78TIG9KWoB5VoUJv7gfClOf+MD0KV+4YmThmpk
 J5ffNELI1EfVXgA4L0KxbXSRGb/X7xK8jGw1hyk26vlc7BvPgF8pE6gvm8nFNGzXBoXx
 psL/JbjCWMAH9266BrvsQcwq00DVkdY1iXXqIbxr1F40JuBNTu22JgpOIOMvzoLNyVKH
 mC/uru/O6sD+t6fR3zGyESiFxf1q3F8Plf4r1PbR4Acj8ZRxWVD6Px9Hihx/G9BqPyHx
 pPqQ9ZGefxLs+PGRXW68kjAuR68gCD2KNIKPv6i9LJYpv/hUmZM7st559MWE4fL0gFJj
 LGeg==
X-Gm-Message-State: AB4q+uFGBdg8t7jKxL1doQvJc9kyPEOlF035YkN+IQAjPwL+0NvfROf9
 kwmlySUXY0C8rJQNIEExQMvhyHLLkjQpbC5Wk8U3qI4YhrfIPwVAsDmx+571VnFazxc=
X-Gm-Gg: AZFdTZcnDy8JbbtSD2p4QYwC7iEMTPMFyhUynX86w321CSTCedDlnPbpXoKzuQJKk18
 BGoXSFcw/F3RwY8oGK2SgblB+7+JY5mNsDno6IA09eeAPRGP4fFknI2iHtu/Cum4su/YBVowGC+
 CoHHtiELFvhCXM7yExY8Eo31dq0vuFgwboX6o5IW8KTs0b49pLflcicoqPpCNahTr1r7gLcW35V
 VRfP96P+TSRejnipFtBKM1TlZDyc1K7rYYmDSJq7NeEGGUBWuM8AJhQTAYrd1kIXasYwQj6OU3P
 I/7LHPBoTVRloEoTM+amzau6oFsR6duCyQfPLkJiSQtE7AerrOsF3MuUm0mq7eb5/Diej47IoBp
 qu6wQAbNQKRwKffzUFFLIQUVcqgRkzXNM9JsQmLFGGWHPJbA4TVDCBt1DfmMO3f2dHUfpvsSiPk
 2AHHjgC3HGn2lKwYUpwp06M/CS5tdaJ93lGX8cfX9V+1xOhO47KBu0zhIEoluDbx8OkBGPUDvRg
 +rp0YZRv8jRCr4RSfbssa3k97Nu2qgdI/Owp0s/A4mquY4VNAS09DoHP5aDYJE2f2eiR6PoekKa
 s4qk8rKo3WfPwsCZcemzUTaADlAQ6oHDuwRE4QvS6Uvs1SwkA6YNhaXINZcTEdSqWe3Wq7n6NWZ
 QY7TCX/0b4f2JJ+igYUxbG+bAr9Jm/pRr5fRUtrf2WTy63J6cQCgBsftrz2Py
X-Received: by 2002:a05:600c:a00f:b0:4bf:3937:ab7 with SMTP id
 5b1f17b1804b1-4bf39370c9cmr102115785e9.1.1798579599162; 
 Tue, 29 Dec 2026 13:26:39 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm730322835e9.1.2026.12.29.13.26.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:38 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:36 +0100
Subject: [PATCH v5 14/14] env: flash: Add an erase operation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-14-e055d9382a80@baylibre.com>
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

The flash environment driver has load, save and init but no erase.

Erase the env sector with env_flash_rewrite_sect(), and the redundant
env sector too when there is one. The driver only builds save and erase
with CMD_FLASH, so ENV_IS_IN_FLASH selects ENV_SUPPORTS_ERASE only then.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/Kconfig |  1 +
 env/flash.c | 31 +++++++++++++++++++++++++------
 2 files changed, 26 insertions(+), 6 deletions(-)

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
index ad7ad8a39c1c..09b5e86c5373 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -53,7 +53,7 @@ static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif
 
 #ifdef CMD_SAVEENV
-/* Erase the sector at addr and write env_new, keep the rest of the sector */
+/* Erase the sector at addr, write env_new if set, keep the rest of it */
 static int env_flash_rewrite_sect(ulong addr, env_t *env_new)
 {
 	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
@@ -93,11 +93,13 @@ static int env_flash_rewrite_sect(ulong addr, env_t *env_new)
 	if (rc)
 		goto done;
 
-	puts("Writing to Flash... ");
-	debug(" %08lX ... %08lX ...", addr, addr + CONFIG_ENV_SIZE);
-	rc = flash_write((char *)env_new, addr, CONFIG_ENV_SIZE);
-	if (rc)
-		goto perror;
+	if (env_new) {
+		puts("Writing to Flash... ");
+		debug(" %08lX ... %08lX ...", addr, addr + CONFIG_ENV_SIZE);
+		rc = flash_write((char *)env_new, addr, CONFIG_ENV_SIZE);
+		if (rc)
+			goto perror;
+	}
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) { /* restore the rest of sector */
@@ -237,6 +239,17 @@ static int env_flash_save(void)
 
 	return 0;
 }
+
+static int env_flash_erase(void)
+{
+	int rc;
+
+	rc = env_flash_rewrite_sect((ulong)flash_addr_new, NULL);
+	if (rc)
+		return rc;
+
+	return env_flash_rewrite_sect((ulong)flash_addr, NULL);
+}
 #endif /* CMD_SAVEENV */
 
 #ifdef LOADENV
@@ -298,6 +311,11 @@ static int env_flash_save(void)
 
 	return env_flash_rewrite_sect(CONFIG_ENV_ADDR, &env_new);
 }
+
+static int env_flash_erase(void)
+{
+	return env_flash_rewrite_sect(CONFIG_ENV_ADDR, NULL);
+}
 #endif /* CMD_SAVEENV */
 
 #ifdef LOADENV
@@ -319,6 +337,7 @@ U_BOOT_ENV_LOCATION(flash) = {
 #endif
 #ifdef CMD_SAVEENV
 	.save		= env_save_ptr(env_flash_save),
+	.erase		= ENV_ERASE_PTR(env_flash_erase),
 #endif
 #ifdef INITENV
 	.init		= env_flash_init,

-- 
2.56.1

