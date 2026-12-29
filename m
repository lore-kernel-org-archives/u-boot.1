Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DAE606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dNHOV3C5;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JExns26F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A8770606DC;
	Tue, 29 Dec 2026 21:26:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PMh06atp5LAz; Tue, 29 Dec 2026 21:26:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EB6E3606BA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579607;
	b=jnZXlN2ZH4dzHiX+wPEg6+vnnKGeTsmANsCJF4jm8OwMJW+78ibG5tpB+wIkebRmCwdd
	 UWAcuNHyFCUjaFIhMFXLDe+6BdcI87y2hR0BQ1+2V8/dpF5e8SRn0vWC6VaSTAbxWTLNW
	 WUOIowZCPvY+G+O0na56wHxH6VKVAruiMUZ94kkqu5pNWuomD1N/H+Q85/Pj4yqUTBxEm
	 EHq4pWhVDZv94oyksWNYlWWNdkWmoyeArrIjHYy7hKZZidl2jXhG2Iyzu+JiJ+ge8GH+d
	 RCpWvzZG5bGgDcSzu5YVWXZ6HSi0VmEO5+J9A5mYc7k+K3LGIGnesDzqFmk5Prxohng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yIN0EgXPG/qD139dUxM0ptZomERAh8h1M/NEM66Tf+c=;
	b=TIWbJdo3jYYDTX5eEI9+OBUAB0AuN9UBmUIuj1DyCQzvpZUFSmme0NNQLBYkIS1XvGVM
	 5FHiZbqe1SKdelaD0iqIoRfsS9B4hF2Epi7R0msQQhgX3Y9j37i1J6rNXMColAC5gfSfz
	 Ej8P9VujLCXa9KuiVHJ2Urfbfibyaqa9kGpvlQAbKz8UhAPygdM6yagHmKG8iXPM8GTPv
	 vrc3geiYqyA1I0HcYJdUtsUg71VJE/M6oHdWbzOoD69hlGNKmQdOp4Oyh0lW8PaZnwOeJ
	 GP54GGq1AZ752ryQai9J2QW24G6SXGe2r8kZ/Dp9eTIcZpfLz7vceZoGY3B7bnJOogg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JExns26F;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579607;
	bh=yIN0EgXPG/qD139dUxM0ptZomERAh8h1M/NEM66Tf+c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dNHOV3C5LPeqiqUK43eet3BQ71wGipCWbo5uz3wlNTCd+p3Nw+IUaZ942nFcBkwKv
	 R+tYZsf3+dYUD04BGfihV07QvCMtb4JdkGG1QCnwYaAa2DVUCXGeLaA6ec0tGYV+X4
	 4Ggtz9qeYoe5aX8Z5CYdrczIm3/45ZlBOg3i1e09gRx4Lgj6jEeVMYrxAxGtwXQ0t9
	 u8s03APskNvE4ZO4x357QjUfU+/kkNxeN6lq9JAHhlm3rqUfrg/hXx9I4Ze2UPyhM3
	 n/Y3DmY4aMht4rYfTRJaD5lQt2gi0fC5BkZbIDFzXvMWk7AruhBPbPcIhr7Z9qsc22
	 AltBqIulBU3ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB6E3606BA;
	Tue, 29 Dec 2026 21:26:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B1673E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5BA8160687
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lY0jOQYhc0mS for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5D78C606A0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=JExns26F
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5D78C606A0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:35 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so51730545e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579593; x=1799184393;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yIN0EgXPG/qD139dUxM0ptZomERAh8h1M/NEM66Tf+c=;
 b=JExns26FMKnygQZYGjki0dzsEole3yJsq0r8d/4I18pZzZ/f0MpeReUtR3htdD8gIL
 SJcOXJuN+SBtUjYcc2vCusWFus45FFkNmmuYUmZjcIbl3iRYUgqJi6n96+t0iK41xSMA
 Htl6y0IwR/UaChkhDUZmvghHmBrak1vTsxAMrs+KwipeUazLwkmYFOhwfAO4k5C1YlHo
 d/1bHWtF7tswfaSzCLDD4erojGOZITxQ6npkVnFo/nTjBhCw93idooq7s4PQFmn2oisA
 /zkhRMawwMiKNN82EMk3rdd48uEuLbPm8/sjureBY6M9EQlPubuoRZmftkj462/czIBh
 bT/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579593; x=1799184393;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yIN0EgXPG/qD139dUxM0ptZomERAh8h1M/NEM66Tf+c=;
 b=NeGffszfCNeFcoUMbNGIk70D0DihTWEM0ho0fpR7y9lKG5AXUEN1xRsNpMhY9Y5X6Q
 Oiz/k+X+js9LMXviU0pzMFLico6YM/UL+TbceTe0g/TYbIDqhbRU2k6s099U2NHCNGhp
 tBZ9kICNIoBTQmWfaFC2IO2wtxGwlc8lYwEFGBMNDqqSxUqa3SH6bIWCPDP5GWztLpB0
 j27TM9occJN0qztexrZ3SRFjlL9n9Mn258Fu8EH32S2pDL8zi5oLaWccTkff0Nqg+iAe
 62H5YynKd5jZy5WO6pzHpQJ+Nt3E87AzaJlR4CtvfXxDf1pJ6e40fbAmc82nhiIz10Ox
 R8NA==
X-Gm-Message-State: AB4q+uEI5J+gUjebs198+eRk44Deop+VR6cdzs5q4Y/70gPFL/a32O/D
 CGpsIDJMGWeEV/OKZ8pdYUCc0sKb/rAxajDkKaYAtAvKjtyMsRXPuVsgx7t91iYlTT0=
X-Gm-Gg: AZFdTZf5BHBFoLWld9ftZLEdoWXa5J8X9jN71TBJVxc6GJFO5bzGdDTK9MkajJNGTZo
 W9FUodEhHz5ms+lzCWqbe/TbNhKLqSUkbR6yX5qyFfynRAwOPwIDSJqopNvDQfobejDXD3Cj2Rg
 kN+zs2bJzjJXQgTQByvIjlZt85EfNzwZq/yapx6kNWyCYb1abr/Q6maz/mZ8+lRV23qUXmhTiGJ
 8ksKaRNb5D8Mmgi38ItwJXukNCTEame8VlwEHIc/608Re4D603vmLWeh/MyeyMivomy2jPe6P+y
 b2u4xtDrxKS2D9tHILLy3HL/SXm6WlbwtPca2oK068MySReQ7SjVw3LGggB5MtiZaSXbSZyuHgY
 zjg5Igpix+qiuXe/xXr1E3627R+X8p/wFwb4dFfYhp/Z9I5/nFjtVyftwxVaP2Ee6cqAg3FlEsV
 2HgnqDx+f2XPmBEb9eN5aNBMNj22HuXFPuisFuvl53+wTez4amSGpeMfcJ+MwtzPN1M6DsP/AHN
 GRbtY/hBbK59DVdaXXbfF+lLHfmXqxAFIlI/nAq/wcggS5mMwGSL18/oRsw/vFNHSqeuykSO2go
 Kr2U2IiACDDFADqSYRuIe+lqq5JPIw4vIWcLXj2GUZt4xMKfQ0jqVrOIBqVmoyuuX8V6BP4vcUY
 olmwrBHf9PDFUYeA8FEavsNosBeMp1VoG1NU/Pkw=
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id
 5b1f17b1804b1-4bdcf8e8992mr405108885e9.35.1798579593147; 
 Tue, 29 Dec 2026 13:26:33 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm503179605e9.0.2026.12.29.13.26.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:32 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:29 +0100
Subject: [PATCH v5 07/14] env: flash: Factor out the flag update of
 env_flash_load()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-7-e055d9382a80@baylibre.com>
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

env_flash_load() unprotects a sector, writes one flag byte and protects
it again in two places, without checking the unprotect or the write.

Move that into env_flash_set_flag(), which returns the error.
env_flash_load() goes on when the flag update fails, as the copy it
loads is still valid.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 44 ++++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 6d037fe69bca..0501e50b280f 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -114,6 +114,30 @@ static int env_flash_init(void)
 }
 #endif
 
+#if defined(CMD_SAVEENV) || defined(LOADENV)
+static int env_flash_set_flag(env_t *env, char flag)
+{
+	ulong	addr = (ulong)env;
+	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
+	int	rc;
+
+	debug("Protect off %08lX ... %08lX\n", addr, end);
+	rc = flash_sect_protect(0, addr, end);
+	if (rc)
+		goto done;
+
+	rc = flash_write(&flag, (ulong)&env->flags, sizeof(flag));
+	if (rc)
+		flash_perror(rc);
+
+done:
+	/* try to re-protect */
+	flash_sect_protect(1, addr, end);
+
+	return rc;
+}
+#endif
+
 #ifdef CMD_SAVEENV
 static int env_flash_save(void)
 {
@@ -231,30 +255,14 @@ static int env_flash_load(void)
 
 	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&
 	    crc32(0, flash_addr_new->data, ENV_SIZE) == flash_addr_new->crc) {
-		char flag = ENV_REDUND_OBSOLETE;
-
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr_new,
-				   (ulong)flash_addr_new + CONFIG_ENV_SECT_SIZE - 1);
-		flash_write(&flag,
-			    (ulong)&flash_addr_new->flags,
-			    sizeof(flash_addr_new->flags));
-		flash_sect_protect(1, (ulong)flash_addr_new,
-				   (ulong)flash_addr_new + CONFIG_ENV_SECT_SIZE - 1);
+		env_flash_set_flag(flash_addr_new, ENV_REDUND_OBSOLETE);
 	}
 
 	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
 	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
-		char flag = ENV_REDUND_ACTIVE;
-
 		gd->env_valid = ENV_REDUND;
-		flash_sect_protect(0, (ulong)flash_addr,
-				   (ulong)flash_addr + CONFIG_ENV_SECT_SIZE - 1);
-		flash_write(&flag,
-			    (ulong)&flash_addr->flags,
-			    sizeof(flash_addr->flags));
-		flash_sect_protect(1, (ulong)flash_addr,
-				   (ulong)flash_addr + CONFIG_ENV_SECT_SIZE - 1);
+		env_flash_set_flag(flash_addr, ENV_REDUND_ACTIVE);
 	}
 
 	if (gd->env_valid == ENV_REDUND)

-- 
2.56.1

