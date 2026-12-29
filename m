Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F2C606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BPATuu1Z;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NDv9pHUl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 821BF4054B;
	Tue, 29 Dec 2026 21:26:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vtkFmk5PVpom; Tue, 29 Dec 2026 21:26:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 744EE40597
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579608;
	b=LRiQL4uC7wUYpEGcODDkQiO70XcJab8uemHOlysB7KkhlV1sem6QPuxYERPlpIVLY7Tl
	 FEZ4skh2Nt5Uw5GTKmutJd/QjXpxFZd+pmiRPVhpBQZNMqvc9UhCMmA4BU8hloDRqhQ6A
	 ajRgvSK3DEeooLPw7VMdtSOE8xVJM/5ujVRa58mgEFjS2OREfx69oZ9TN9q1IPE0vz0Z9
	 wj5oDCZ2iC+7hJ5L2KzwHzu2uOBWjPD46AN69oXafLoAUKhcUaCyE3zS6vIFrYrL9oPJQ
	 hCxpkAaPgdcyxwAYZAMmIPGpaqyfUsfk6a+Lfde/tUMfZ6NS0GWlrnpEgAhEyPLe25g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=VedQZlC2akXKGjinG0jn3SLWtpd2doJNgiO4d32Igt8=;
	b=MQYyFVU1z4ovtJxXOXtkyZJdIhVoHwjhhb/7eKz9qX9nH5chPqxhH5eLndOmYk7rYMEz
	 b95KiGitND750ssMpW3Qeb/PcpNjcWegj/BUz/6ucLIvEFCmBHpbk9s1RaizJ1YDGpAIx
	 puIC3iny3+LkaLSLzfVq5k13rNMa4xeWC8TKYtgJAUzkCb7hyY3PgGKxYGONn31tiUdZ1
	 Mbe01ZC6Qg1Cp5p8ccXhO0mo4w1V2bhrSaaTpDMjQc3IvqsLANZ4ggG4104cm4Q6D6Gmg
	 q2dNdzuf6RS5hwbxsg21IZNnUpGTh6Bdg0eWO8fjiFbGOF8JAgDlj+usAN1mPwJXC6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579608;
	bh=VedQZlC2akXKGjinG0jn3SLWtpd2doJNgiO4d32Igt8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BPATuu1ZJJYiHux2SpIdqsXcBI5gavNFLk19O8HLJAF8iSPOj2yv/kFxtvgsXUWE8
	 6ypuOalAs3CMs0J0S3G26O33qSgpNXAgJF1NDAmkIf31SyIwDnrKd/as9lHiJeldRn
	 GzYuA+Tk1c1aySdxdtTufv9tim6eXfk3OaEctd3f0s9MiArrscid6snNpbKlWAfwaa
	 mt+842ek+wZ7cnefO24PbZsI/7Zub7IP/8LoRUJRUWnu5P9Wj+N70IGjxoEDAyyYHJ
	 zrRkRDTXftJ+DdoC+koKWIFgAaXIO/d2/Au+cxf/j0dd0HnAblsLA7XyDwn/DTRxyV
	 WhMFLrlOT6Fcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 744EE40597;
	Tue, 29 Dec 2026 21:26:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 042423E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EA35380796
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R0yNt5EqNOw2 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1914680772
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=NDv9pHUl
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1914680772
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:36 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so53476005e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579595; x=1799184395;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VedQZlC2akXKGjinG0jn3SLWtpd2doJNgiO4d32Igt8=;
 b=NDv9pHUlJGb98YLsQUQooXhfZOGLduXAmcTekBdAUaZnVI/KpnZIAuGY5eEHgEW3ph
 uQMuLnddOYwaitJ+Q+/z8LOxitTrwmy626cWuzIg9l/gc4Ex3ceMgPTP9DyubV2p+srA
 xDBb+6Y5KHaVSIofqezmdm6ku+kmVsM36OvIL8UB85vsf/oIv+BrK60qPCbeABCYTWXT
 /YaY5u+U9CpwUKIQAf6VNhM+QjRCczy0bhU7umffUT/jCEYdBTOd7WwACSFcViVOTNDs
 jv0GcIRk+ZRlmxfRsEeOz6F7vNEuGPBZ9QKlbP9g0Ros+x9Qy3V6EQEwYW5FLlPv/NYL
 UfnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579595; x=1799184395;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VedQZlC2akXKGjinG0jn3SLWtpd2doJNgiO4d32Igt8=;
 b=TOws3zwVvOpNbUPJR9CLB7CxmgDMhiaN4UzwMhbh582XHII2OoIzFHbCY3qHm/lRQp
 L8w8Gg32yQZd+8KVCB5j4ZpZHb6kmQN9tHk7QLWxobYx/1s7KUZ6yBmLWy7AT/CdZMWu
 8K5uSzYgASPGgPBpqCVs28ywuaqQXv1xzCqKyLIJA3ylUXwXBDMJbhJg7eHHIrjmuyHw
 PWEyn8qB0Vl7uqDCBxXBViRAyL4IzA99vAqW4NlnX+6xdAlq2orghIc0kBo+ybBjnpX0
 MoUzgi3uT2YFHXow1kFo/WaII6TvVH0iIX0HuYlvopOpz7Shc2+FF9DtMdjMmB3hD82n
 raNw==
X-Gm-Message-State: AB4q+uFnY2oUFlYmkuBImMX7hPYYOGo+RDJG7iHJpzCBhm5cH3zB7QuA
 M//R365TcnKWgEFbDhl0oSZNNoop8EAVWbgbqwqsDcd6mLhTSn+2quqcJHevbIXbkz8=
X-Gm-Gg: AZFdTZcSR8rvWXVlL1gGvRgYlJgNLftoFPotVq5uJtdkx2Bqs2huPIAq1BSMmz10tVp
 btjtYJUXKtQY3aF658WTJEVjw67sq3XtnL7VoLW5BIYQvaWuDBJHiAJfDmgRcDdafF8UKEQqZuX
 BSVij/2NAejKRNzpuuKLx5OBJLaTcIjzHeVtAzS4fBjR2h6pfaeE9apOP4J4TV4RO2jvJ9tuS0r
 QFOEV9TswBTP+ni+yeQTW8AXPaXEI6O1yDiip6h2mp2LseHIGdTkgN7qeSC1BnOD5lUceApAdtd
 HkXDVcG9ywJ4Hi9bWzoEwKd4Z54OZdn+Bi56qU8NlyQiCp6mqkOzOOmGAZ07xeSFzvD21vht/As
 ALfb3UuqJvsQdbIC/skMpN7V3rPetef+oseJ5qzDyH+XMkEwXBMIjw8yZiQtrYKUjcms//BEuTH
 iMGRlTuQO9lFOe13PNsMbnHmHr6hXDYTSg3mVFzMp5ec73SXENQPnJCC/wU1fzSIPyxZFQ2wI+i
 cM8ajG/Pp0p3MGSCPx/rX6o/+B6VtckdHZMLxkgJnpidJK0C0hvAA3BHyMDY6yX8gRb6sHKJ+J5
 sinaCQTPEr27jEKKq31LoKTgEov4M9NTpKOIYprgtBw8cKO60IcAEqNP8z2tlr/UHhPkn8XFgJc
 ySopIkumiXzOlex26cwxzzzJxYf3opsjxb1GtDgiQ
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id
 5b1f17b1804b1-4bdcf8b5779mr389944265e9.20.1798579594863; 
 Tue, 29 Dec 2026 13:26:34 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm52911621f8f.47.2026.12.29.13.26.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:34 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:31 +0100
Subject: [PATCH v5 09/14] env: flash: Define env_ptr only without a
 redundant environment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-9-e055d9382a80@baylibre.com>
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

With a redundant environment, env_ptr is only used in env_flash_save(), to
compute the range printed by the debug message before the write. That range
is the environment data, while the write covers the whole environment.

Print the range which is written, and define env_ptr only without a
redundant environment.

Suggested-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 49abe3b1e6a7..66adf47f9439 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -43,8 +43,7 @@ DECLARE_GLOBAL_DATA_PTR;
 #define INITENV
 #endif
 
-#if defined(CONFIG_ENV_ADDR_REDUND) && defined(CMD_SAVEENV) || \
-	!defined(CONFIG_ENV_ADDR_REDUND) && defined(INITENV)
+#if !defined(CONFIG_ENV_ADDR_REDUND) && defined(INITENV)
 #ifdef ENV_IS_EMBEDDED
 static env_t *env_ptr = &embedded_environment;
 #else /* ! ENV_IS_EMBEDDED */
@@ -188,9 +187,7 @@ static int env_flash_save(void)
 		goto done;
 
 	puts("Writing to Flash... ");
-	debug(" %08lX ... %08lX ...",
-		(ulong)&(flash_addr_new->data),
-		sizeof(env_ptr->data) + (ulong)&(flash_addr_new->data));
+	debug(" %08lX ... %08lX ...", addr, addr + CONFIG_ENV_SIZE);
 	rc = flash_write((char *)&env_new, addr, sizeof(env_new));
 	if (rc)
 		goto perror;

-- 
2.56.1

