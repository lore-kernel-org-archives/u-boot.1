Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A5B606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FQOsSak8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dpua4kGR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F27A4405D2;
	Tue, 29 Dec 2026 21:26:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kl9w_yVHEM1s; Tue, 29 Dec 2026 21:26:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DF1EB405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579611;
	b=XxZJBfb9RyCvg6uvX47pusKPPqDbfxybmFdGu0BjAZhKKqvu6aXCgJ908jJ6wf5WtrDe
	 kturX+jgP+vFSQtCExm8JyyyXC1VzmbKlkEtqa10uUNsnE7DtiZZb2KnfCQcCeyOQnruH
	 O1EHkDjBqngQBKUnFjIOlL6nJoIKdMbkh2M1iFKs/L1S/pUxZdQT5TWvttR8Wg2caDuwA
	 qhHlnY1ZvFtyGYvFgyaGqrKFr9D7ULjiqR9YIIRupUJlKAKeZeMcNw74QAQFkHwRtGr9L
	 Eusut5aXCXCW4+SoFDUNj/w0cYlVdAzWtUFBBqApyY7TEQORbwzuFXbGGDckYAaG9VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579611;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=XonVrc5TCGadFkVYDpu1SIKuxpTsubuXudyacERlk1I=;
	b=dMZO5PsgWu101i7jdDKgsqSfxxmkAvcXDeji6j6LZD9Yi7c4LW1rdLONuyCW74ZShAw9
	 Gg87X5dmZgGJUpfSt40vW2PaDueRdXNA1vXGHHgvM5z1VmX4LRyyE0Yjy2oxpbQvVzVZy
	 4jjI7QRme5sVYmG4OobJ1CuiMSHcHTPNvTnbg6632+JQRt+pXHKtJsgLI6fX4OaL1Ja6b
	 GgaCZjuY+Sj0fLbvm7E5My/i91rnLVQI4BvHt7+3sAIc/7NJX1D+XLEjj9+lzFCCiKyWI
	 MyJd9/DMQnpZyjJI27GEqWBiKXfMTC/033LHBx2/UVcCVTQ6NX+sNKHeWRffO2LQs1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579611;
	bh=XonVrc5TCGadFkVYDpu1SIKuxpTsubuXudyacERlk1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FQOsSak8VIDiDL9ew1J7gKWN/NOGZbWzQiCQGp74++l7gs77sVvA0/8ocqAoGxKBN
	 sKxESQpiy5vhLK6DMVzM7vVQ+K/65nmkxOa7itj4ZIyMGi14ciW6kruL0D3y5OUdIc
	 BgKFa63Wr4icr6cnxjFQEvnJIXyeUMqLzUEFSAPYj6bq8zlEVgyPP3Teps//4GTHis
	 Xc5LsEMt02RUkQHGc0mR4EmYf/h4WFpWlM5EMDkisdwlH6v8oueeBgc53A/JHz6Ymw
	 BSCwR5xf8txEdc62RGD3XvOnaam3mIL0C5CV0Rtyq6V2ZLyhTb1TKwtKGQWe249jhd
	 AC6ez8oBq8/sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF1EB405D7;
	Tue, 29 Dec 2026 21:26:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2431A91C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 148F6606A0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DosBfkEYtS-b for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0111960687
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Dpua4kGR
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0111960687
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:37 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so45755005e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579596; x=1799184396;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XonVrc5TCGadFkVYDpu1SIKuxpTsubuXudyacERlk1I=;
 b=Dpua4kGRp+Rr37mVCi6VToRlF8qPfSpS3Q4LAEsZq8088iK2HL5oT33s6/y8jV6sk6
 RHSNBas25O2GI2WyAPA1YGnGmFLruY+HNHsEkTtnpM0DR/zV3sEcVGN0OlIBz5teMTyq
 SmdzqnDbWlEvsa1Zyn/62stllg9tYNOMa+WMMmZC5onMqVxTtYrsksjbQBobOC5ILfZF
 Z5YDMxCb52gLfQFI58bva/NOol3ncPEWj2UGfAphlGTuENo4uwOhRMSOihUdas4WSP3e
 tOZsqhj/jY+KFWDtzMsbo8fBQwBd4Mbsy1TlhGM8sIfCEt81d2QFHqXkdHB6WcU/S7qf
 SahA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579596; x=1799184396;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XonVrc5TCGadFkVYDpu1SIKuxpTsubuXudyacERlk1I=;
 b=0Ekeu0KYuhdWCZEsPqQbu30dohJilzhZ8egTaggw0DMsTzXJdB8LDVr5lsPre9r7ER
 i4IyS6G5kR7vH5eNyrKN5dJa7WSKs7yXzUUhxEADIqfaBthI/6zAxtSxe4t5AfcIS5TM
 tqNO9Bx8uJHkQFvjgYIDgAX82Cb6PORS8Nc9wNgyje8AevX1ELv6FGqBNAH+vRBhuTtF
 MOoAEaosDgQ8z6WVdKr73yl6zTa09f5hfHfFzAW31rw0Gq7Up1i6OgaTsyUlsy6U/EdF
 OAZpPXg6HvPY24cITvwnZuDwUum+WmFdmfU5zsbpes0i6PLScFPQ/Ph/J4sG5hCMkxR2
 lRBQ==
X-Gm-Message-State: AB4q+uFTC8113ttLTLjG2vKciAPB2gESzMO0POFy37twXiBVAayCpVs7
 OVE3ohg9yxBOmDLXBmtNHIakQVcPdbAr3ggG85BcvjJWrQIEvdRfccz025i59GFlcIU=
X-Gm-Gg: AZFdTZcEGJ09p/wxtkFU7BBqhUycASm/eyMy82WSMfGJQljCQ5n92Iioxc1RWv4bLEv
 Nv2sWg3o3mZ5nj6fUxbg8r0btTwtnsT9F2LAe0IvZ/TNi+060DxNhBvzoKXr0M8BUlfF3+zgEOe
 xul3cKW+OjH96sEjt+d3rlCxM7TOe24tXpwquZUPy7819tHAG+gqxyVxX/AcpHf/fzsHwdDSCGA
 6BMsCfEGrDbs6feTwoECvHx8vrs8MwSiyfGv4j7zfC7QhoeYr7BNUJqwJDgbrS2gfsw38D9NGyc
 PU2UdL6KHcxVoJxV9wFEo2gpxmvPGzfeCdS1N4ID3APOFWGuGentC+FFSa8Y9WSxeLarqkT9zPr
 93DQ25dcxPM7B1UWtXZ2l/+XEB+lBdwif/4WmZDvwwjQC7lfp5srZ1miyobnbzoHmiTswUhe6un
 XNolsKyXQW48ZKghj+c7Um3Q9ayGOOhck7twZwIFJGWmZ+ZddQNN9LiCMYTya2EmvFNE+jLiJA/
 jFO6Rwl7e6ywZui0f2O8EM8+IMG+hn24EcSWOvrofc4ejKU10vmHxu8sK1s3k0/0w1YaO6A8wzo
 Z5HLVXFRJBP85yiaPoOhvFWIRrx66Hc+XlfocliZZx1TRBFCT0GW/2eWBwXWR1CgedfrYhAKoPo
 c0hW+FlIflAkDcHhV/O5aYH7+1Pn1fimTLEG+NTQ=
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id
 5b1f17b1804b1-4bdcf8d9d75mr413979005e9.26.1798579595720; 
 Tue, 29 Dec 2026 13:26:35 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm42969514f8f.11.2026.12.29.13.26.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:35 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:32 +0100
Subject: [PATCH v5 10/14] env: flash: Use the same code in both
 env_flash_save() variants
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-10-e055d9382a80@baylibre.com>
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

From the copy of the rest of the sector to the final protect, both
env_flash_save() variants do the same work on one sector. They only
differ in their debug messages, in white space, in a comment, in the order
of two declarations and in the name of the environment size.

Make that part identical, so that it can move to a common function.
Also fix the coding style that checkpatch.pl reports there.
No functional change besides the debug messages.

Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 47 +++++++++++++++++++++++++----------------------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 66adf47f9439..8d183ec4c197 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -156,20 +156,20 @@ static int env_flash_save(void)
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	up_data = end + 1 - (addr + CONFIG_ENV_SIZE);
-	debug("Data to save 0x%lX\n", up_data);
+	debug("Data to save 0x%lx\n", up_data);
 	if (up_data) {
 		saved_data = malloc(up_data);
-		if (saved_data == NULL) {
+		if (!saved_data) {
 			printf("Unable to save the rest of sector (%ld)\n",
-				up_data);
+			       up_data);
 			return -ENOMEM;
 		}
 		memcpy(saved_data,
-			(void *)(addr + CONFIG_ENV_SIZE),
-			up_data);
-		debug("Data (start 0x%lX, len 0x%lX) saved at 0x%p\n",
-			addr + CONFIG_ENV_SIZE,
-			up_data, saved_data);
+		       (void *)(addr + CONFIG_ENV_SIZE),
+		       up_data);
+		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
+		      addr + CONFIG_ENV_SIZE,
+		      up_data, saved_data);
 	}
 #endif
 
@@ -188,14 +188,14 @@ static int env_flash_save(void)
 
 	puts("Writing to Flash... ");
 	debug(" %08lX ... %08lX ...", addr, addr + CONFIG_ENV_SIZE);
-	rc = flash_write((char *)&env_new, addr, sizeof(env_new));
+	rc = flash_write((char *)&env_new, addr, CONFIG_ENV_SIZE);
 	if (rc)
 		goto perror;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	if (up_data) { /* restore the rest of sector */
-		debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
-			addr + CONFIG_ENV_SIZE, up_data);
+		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
+		      addr + CONFIG_ENV_SIZE, up_data);
 		rc = flash_write(saved_data,
 				 addr + CONFIG_ENV_SIZE,
 				 up_data);
@@ -282,8 +282,8 @@ static int env_flash_save(void)
 	ulong	addr = CONFIG_ENV_ADDR;
 	ulong	end = addr + CONFIG_ENV_SECT_SIZE - 1;
 	env_t	env_new;
-	int	rc;
 	char	*saved_data = NULL;
+	int	rc;
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
 	ulong	up_data = 0;
 #endif
@@ -297,19 +297,19 @@ static int env_flash_save(void)
 	debug("Data to save 0x%lx\n", up_data);
 	if (up_data) {
 		saved_data = malloc(up_data);
-		if (saved_data == NULL) {
+		if (!saved_data) {
 			printf("Unable to save the rest of sector (%ld)\n",
-				up_data);
+			       up_data);
 			return -ENOMEM;
 		}
 		memcpy(saved_data,
-			(void *)(addr + CONFIG_ENV_SIZE), up_data);
-		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%lx\n",
-			addr + CONFIG_ENV_SIZE,
-			up_data,
-			(ulong)saved_data);
+		       (void *)(addr + CONFIG_ENV_SIZE),
+		       up_data);
+		debug("Data (start 0x%lx, len 0x%lx) saved at 0x%p\n",
+		      addr + CONFIG_ENV_SIZE,
+		      up_data, saved_data);
 	}
-#endif	/* CONFIG_ENV_SECT_SIZE */
+#endif
 
 	debug("Protect off %08lX ... %08lX\n", addr, end);
 
@@ -318,19 +318,22 @@ static int env_flash_save(void)
 		goto done;
 
 	puts("Erasing Flash...");
+	debug(" %08lX ... %08lX ...", addr, end);
+
 	rc = flash_sect_erase(addr, end);
 	if (rc)
 		goto done;
 
 	puts("Writing to Flash... ");
+	debug(" %08lX ... %08lX ...", addr, addr + CONFIG_ENV_SIZE);
 	rc = flash_write((char *)&env_new, addr, CONFIG_ENV_SIZE);
 	if (rc)
 		goto perror;
 
 #if CONFIG_ENV_SECT_SIZE > CONFIG_ENV_SIZE
-	if (up_data) {	/* restore the rest of sector */
+	if (up_data) { /* restore the rest of sector */
 		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
-			addr + CONFIG_ENV_SIZE, up_data);
+		      addr + CONFIG_ENV_SIZE, up_data);
 		rc = flash_write(saved_data,
 				 addr + CONFIG_ENV_SIZE,
 				 up_data);

-- 
2.56.1

