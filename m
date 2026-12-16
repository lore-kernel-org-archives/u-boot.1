Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F998606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vUSBC/bR;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WWdJWYV7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00DCE82240;
	Wed, 16 Dec 2026 12:31:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6KQmqwLrTLoz; Wed, 16 Dec 2026 12:31:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B8E9182246
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424272;
	b=kkdrtOu0m4mWnB7NHABJI4NlUVw32mnWhPia6VaHlgUSHOwyf2U1S07zR3DQLDhWaNxs
	 FjtAltgZL90wa3/qzNuMMPMp4LiM/L3JTNa/TREbU85f5mWzEkzP1qGFV4kqqzNlrumSK
	 IkHVr6Diy4cOxV4LgtLqPLbgcjHB8BzUbCsUNHvD4fLlFi93KoEYihLiSsfuPsBiorNY7
	 C5774Ksw4bfC6is7UpCVFMK6stBgNRIgLpIW4bCae4WvD+meFmNiAL38TtwMpaNG1fpVG
	 9O2pJLbtVyIEM3v5czAssMCvcL2Nu5Nbbl4aawZzNGFXTwIZiKQs+3sfxt/w7gvXb5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424272;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ZdgVeD0cg+CSbtYJFXFa6HuTZpw2BVmEAQvLBHgq3hA=;
	b=JTz4rIzZQ2n0N+GfvKTExDXrZxXIVUnsqQFQQgIwAtMq9CVnzXgeXppCYXs/GuYyHc1a
	 hw4reF+x3PNmj3Lpfw5bCMI2uuo1lsFjgvRfow7Km3mF+0utc4MCRU5qQHmNcX1q17uPk
	 xumseGYeB8hoZR70ZjTb7jGmoSKgHS/FImdYKx5n/YkFNTg5aPuLsEQP9NsPkBYknG1xf
	 ANQe/MwI4S3kQpQmRg9vIHdJGAM4RN6c8c9lr2qYCcvNBaQxAgVmR7qqjUHGQmR6x+9yV
	 GkGpp3YdZb/W2cE4x+/ykLgYixpTw8WuCMTlBL9CcvNFncSldaqrBKJEirrkBAKP+Lg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WWdJWYV7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424272;
	bh=ZdgVeD0cg+CSbtYJFXFa6HuTZpw2BVmEAQvLBHgq3hA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vUSBC/bR32fS41jjj5Qg2urrJW0HQiHvR1Z3USuk4p8Hi0gHRPTGDPPpkDPo3lY/n
	 OfMaMnihLOvpc+sX+HLzMrB4ArTuxy0hIc0HyuNVcxbjrL9JiyNGFEJAUMs5PM9w2O
	 lEHQ7DSchkp54IVxN5Qi7vD43H3bvMvxjyOtoeBermfSD0jO8U4ZV3g+RaNdumel4P
	 GvpiYo+AhNR2HSGHWdRodemxDQV9Vz3Qc032NvK5uAJTsCNScFFBoHmzVPN9rsVKyW
	 RtR+9MXFCWAoODPS+mZVR3swwEupzTcu9PxPtxSuNSNy7Eafb/ihizCPtWoBRMAWW5
	 zStqUu7IQ2aCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8E9182246;
	Wed, 16 Dec 2026 12:31:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 969421BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7AECB82216
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4VvbpptPFWK6 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:31:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7F71A821FB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=WWdJWYV7
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7F71A821FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:01 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so19029755e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424260; x=1798029060;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZdgVeD0cg+CSbtYJFXFa6HuTZpw2BVmEAQvLBHgq3hA=;
 b=WWdJWYV70yziLaI7RRa/XrZqxT9Zpre0TfGTylw+zpQZK4v2DhSe/A+6+6hqyX8ozX
 Ep6EJd8NyFd2vd98pYo/Nlh/9wRwYHIT18I+3Vak5HhaiRKQNrjwnqfVEWvu91K+TuvZ
 v+NQ0VnVW+n2277dGSad47zgMSlodw1S2P+l6ICOr8fDav+lWhjAOpVrfRvilDjRCYbZ
 C0kC79RQJZRf/ndxx5TjfRO88U2RhN5XNBY9WMAhcQQQnrQYkIi1NLw/XBh7ggN9092p
 T60F0Jz6wFWj4sRriYK2xCTCowc9HD/4Qpi43VwE9cncJLwDPycSlwYHza0SD2c19NNP
 YUAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424260; x=1798029060;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZdgVeD0cg+CSbtYJFXFa6HuTZpw2BVmEAQvLBHgq3hA=;
 b=K5zpIarh8rhfA6uUWsZq01i9OH3yyrObgy/vvP8xIotgBkPgzIMCOO9Rw3dh9fFsYU
 XmglLkQ6IPAmQpu6cK2+5JFmY+FHSTaZATjLIaVfWajfjr3DSqVaxgkLjLcEkxWVYmxq
 MyxaMY4ExKmC4BHWZ+vV17omLcsmzJ/tCbSIrsON21hAXpCk8+y4x0r+IAtG1xdVQ2Do
 qqfR9Ahz5ed7RnPNYpSpcQyww0GS7zLMVPscTOgWggNeydC8xuakm1M3oSr3sw/NnIs2
 a76UMykJcEerBjGmGDwZfmURcVfLecETQPPUunyrcV81YteYOhk8ZQbikCSzun0Ek0Ht
 ux0w==
X-Gm-Message-State: AB4q+uHYz/3rtkVmp6ZI0G8maU6XnxJSUU+8Ux1282eEXIYcuy7t/Fmj
 acTSn9dHxcOBnb9xkmMZ1RwpaDiwwv4JAp/v/c0wlRyJDeF7C4dU7iuHyOIh3VOYBj4=
X-Gm-Gg: AZFdTZd/2AhacZARy3pjormXNGnDp7Bx48hAzi7XZJgrOFxMeSgbgdrfwNlZBjy6PDu
 UdQJULkwc1dYJnFjtYiZAgSS1eNFrAdWKCvm8ZvZdBGTKHuDPyeTnmufoJr30Xd/AwOSxTr1ZGe
 lif+P5O/k8pXndpiGBAYGxh6y4PRPxKd3Mf1LYfWTrtaPZLk/1Ygct0UcF+D+LUSuEwbfMda9JZ
 NTZwlllZlEMw69swtho8FeEt3FMB8eIy9kP2JHCfQrolfeIujMe4GZEN4bu9qwwmPqYtTE8oHBn
 7Z8Ue2JT8LTDEgzG2oEwf39lsaf3O54yQzvLDnmsqS2FbN3+b3mxdOQAMZn1V6JCr1n1D+RaaDC
 dWJ4RRiDc8x7PD4DdMI4QQp+KmObm7EeTV1JVEh89NDb1yz+vVsbiMW6nFzwe96ygai1JD/hTvp
 lQ4t58pbGMYc4UMkVbkWB1nPUzgN3FOkFWbUURQQTkP1ACbaHj3ARVSL/iZHhoFYbFgyKBRI+5P
 IrRssTDvkhikKTwOTBNDyVQHZWl46fPHCI4fgcUBi3cUqxM3BUXWjsx3eQIdOTnj1NcwiZeNElE
 jhM9QCjugMzDtYI+lap+hivGyr8CC17YPCU3HseT5gi4LK16ZvPnZs1/WYflI3v1QIKKKxLO+oJ
 joQ==
X-Received: by 2002:a05:600c:1c27:b0:4bd:91d2:1fea with SMTP id
 5b1f17b1804b1-4bd936b4e61mr48671345e9.19.1797424260070; 
 Wed, 16 Dec 2026 04:31:00 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283edsm5034058f8f.42.2026.12.16.04.30.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:59 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:44 +0100
Subject: [PATCH v3 07/11] env: flash: Drop end_addr and end_addr_new
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-7-50fb07d4d3f4@baylibre.com>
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

end_addr and end_addr_new hold the end of the flash_addr and
flash_addr_new sectors, and follow them.
env_flash_rewrite_sect() and env_flash_set_flag() now compute that end
from the start of the saved environment, so nothing reads end_addr_new
any more, and only the redundant env_flash_save() still reads end_addr.

Simplify the logic by computing the end from flash_addr in
env_flash_save() as well, and drop both variables.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 2340926b07a5..cd5474acddf5 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -49,19 +49,13 @@ static __maybe_unused env_t *env_ptr = &embedded_environment;
 
 static __maybe_unused env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif /* ENV_IS_EMBEDDED */
-static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
-
 /* CONFIG_ENV_ADDR is supposed to be on sector boundary */
-static ulong __maybe_unused end_addr =
-		CONFIG_ENV_ADDR + CONFIG_ENV_SECT_SIZE - 1;
+static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
 #ifdef CONFIG_ENV_ADDR_REDUND
 
-static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
-
 /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
-static ulong __maybe_unused end_addr_new =
-		CONFIG_ENV_ADDR_REDUND + CONFIG_ENV_SECT_SIZE - 1;
+static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
 #else /* ! CONFIG_ENV_ADDR_REDUND */
 
 static env_t __maybe_unused *flash_addr_new;
@@ -218,6 +212,7 @@ static int env_flash_init(void)
 static int env_flash_save(void)
 {
 	env_t	env_new;
+	ulong	end = (ulong)flash_addr + CONFIG_ENV_SECT_SIZE - 1;
 	int	rc;
 
 	rc = env_export(&env_new);
@@ -225,27 +220,23 @@ static int env_flash_save(void)
 		return rc;
 	env_new.flags	= ENV_REDUND_ACTIVE;
 
-	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end_addr);
-	rc = flash_sect_protect(0, (ulong)flash_addr, end_addr);
+	debug("Protect off %08lX ... %08lX\n", (ulong)flash_addr, end);
+	rc = flash_sect_protect(0, (ulong)flash_addr, end);
 	if (rc)
 		goto done;
 
 	rc = env_flash_rewrite_sect((ulong)flash_addr_new, &env_new,
 				    &flash_addr->flags);
 done:
-	flash_sect_protect(1, (ulong)flash_addr, end_addr);
+	flash_sect_protect(1, (ulong)flash_addr, end);
 	if (rc)
 		return rc;
 
 	{
 		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
 
 		flash_addr = flash_addr_new;
 		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
 	}
 
 	return 0;
@@ -322,13 +313,9 @@ static int env_flash_load(void)
 #ifdef CONFIG_ENV_ADDR_REDUND
 	if (gd->env_addr != (ulong)&(flash_addr->data)) {
 		env_t *etmp = flash_addr;
-		ulong ltmp = end_addr;
 
 		flash_addr = flash_addr_new;
 		flash_addr_new = etmp;
-
-		end_addr = end_addr_new;
-		end_addr_new = ltmp;
 	}
 
 	if (flash_addr_new->flags != ENV_REDUND_OBSOLETE &&

-- 
2.56.1

