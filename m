Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF76E606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kMGbCVRq;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gxll30wb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6807382226;
	Wed, 16 Dec 2026 12:31:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CxxhtzMUP9nd; Wed, 16 Dec 2026 12:31:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF3BA82217
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424264;
	b=HvtFgDyBSabqD0En7TQawWSmqUUFaMfzvT1lD/GdpxKA/+iUhDXkZBaIAhaRJYWHvVbz
	 qR6X5oeyjmOajvMSK5lizTmZh7smYEu69jvuK7mnay0KvNUiE0CLKuw+9KnBKbiyBl5kl
	 iKr1kGj8aIEblDAhhMTR3GA6U24HtAF4ZVfdwA9VqxKolwDSANLvzNkm7GN4WKD/Z6fc+
	 mcOwaC+MUj2V6+rrHEnBsa0qQAbEGdIgT9zkUEqm46RVaZsgCETf81UfMsit5IK9ISWkI
	 NPFx+qA8kr7hklr55rMd4B/89hiIlCjj2JLMx1Jvhk37loMaG2HveTDwK/OHOLt1Qng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424264;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5RIHyF4lWcSVgP4h18HJ9mPac5eK5yqidqRNxjoEc7M=;
	b=ZAsmgtAFEPP3tiJC3rslG4/nHCGcGs5WvahH57fWFReb5bQrtZwK6GAySI/V/lhGHUWH
	 G4/2+24EfHwl0pWguPq22bgb1t+xyyqjo0w4oLiNU891DUl6eoJsdYxZ2fBwUPh/1HNyX
	 vo9lfUmxJXJRjXEqzjxezmdwbdaJSxnuOJliZqm+ywm4f4wD4Y3DToOxABec8Mwg5FJJO
	 mu55x2ZNsJ5HX0o0JR1zYwwWXFxTA/MgsdckcH00XGB7xHjXaakXEi5izZXqxV7StK609
	 dhDfoeM3avfCiWgDSxqQ9gY0NLy5D09lwIvPjq6Vkf9lWHGKt7xLIBmT0dOzgXxujtw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424264;
	bh=5RIHyF4lWcSVgP4h18HJ9mPac5eK5yqidqRNxjoEc7M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kMGbCVRqrqg4othhK8Fb1xOWtgKmuOTDLZ2Igt+SSLldFHNMntX1l4dJWz6coe5fo
	 EITkbXWlwjXa3WK8OKXXLGgsfSZpxwCyHt39IMfwDJsnZHI59GQ2YbBzIU8LjSEnt4
	 f7EcBt4PE6hDCTf/M/qNRJ2iu0YUtc3o8TSs5Cx1XRdOe2Bosu5UmMBjnt54Q1hjN/
	 d+wTs1oY5WzLQBwjX1SbyPJ1mu0YvW61ON9rn1vcsKeIwc49avs56o+Y0YO+nAlBcd
	 TpSjcgRyhp1T0M2mBjER5vQvnG53pr/6eEMYQfKFUkjjMt0vQiPY1jCudNPff29ZZx
	 Mwjm8VUvHNl/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF3BA82217;
	Wed, 16 Dec 2026 12:31:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FD6F4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 71BD34068D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fUjDOK7TId_K for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:30:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 917264068A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=gxll30wb
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 917264068A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:57 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so1549653f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424255; x=1798029055;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5RIHyF4lWcSVgP4h18HJ9mPac5eK5yqidqRNxjoEc7M=;
 b=gxll30wb4W3/p8GvhYjc3HnHPNNkL54ESSoIcdsH/L34eZcsQwypVv6kT7U7MsJQMd
 gUsLfHIJwzhlmdJZGRBsSQB3+rwfkEIvlGVB3DEClFGCPD1gIc5I0S6GQ1difbGtvC7L
 Jj7FZWdknMkoqefUeOHGKX8+AgCgTU8bA5RNDrwnzaNv0mZyFYRLPfA2t4k/FjPABjeg
 WfLoqSx1tywBgF9iPwcYoMGtbQ2tVHP32ugKB7WGbtEPU1UUDPQGSdNzlkH4yn6kxJeA
 6uajtyt4CoH04h4ubpTlhWCxJ6nGRgApHyt7ijnAflbHlXRe0yWxKn1bsBCdcVUEbMk0
 dGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424255; x=1798029055;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5RIHyF4lWcSVgP4h18HJ9mPac5eK5yqidqRNxjoEc7M=;
 b=YFaX7pY9yWMTe2xUIKrNRB/3xTwoSTEyKWpYj1AkoSVSJmGWFkYLeo3y2lkCkSO3G/
 alUMACb+iBVPSxZiVrIvj3toe404+L7W1Y+7+ZgSeT7/Hh3dkjQqcMcl+2d/6n82S/Dq
 o1gI3bbze2SMsfEpMMimGs59Cx8bQ2Vz7UeCPPGSNXlAy/vM0fsAC90eFTXON48It8Q0
 RnRGnIvYyPYtH+8om2aall14zt2daguzLpQyTsbEJwi/kBsTsqto6yVJdvn07ONFZdJs
 5PWH+a7n4ZhOx0hp4b627WXTZGIV0wHHwW4t0s0rKiLIMMe8W0J0wrwvE3a89XMiCSd5
 WOow==
X-Gm-Message-State: AB4q+uEQ4HA3boqcD6DEtMHDPzGIPUVS4LbWmQ4nG1zv0MCAlSv/aUsL
 kAD+QwQbXLovWAKIwcwouv4p1OINURxIyC6H3FqyTPxf7GUxpU+J3WMgG7f/gY3UfK8=
X-Gm-Gg: AZFdTZeXkmW+VvyQ7IR3Lz40GIf2siI0uJkIjvAbp7T2rc7GZSZeOGMH5n/w1CoSaU6
 EhxmB9zYw6DAbNUd62lmN7s9eRI4adCSzn9yUOje4N4g5F9BkHYxKnrDDHcVVk+QGjoRDFtzh+H
 fDzIlQfzeg2zQ+R8cAtTPzV0YcKbuzX+slQMtQ65r4L3qi8m69AkAOLzgCeO6UoyVLg2epa3Prl
 zGuR1MRwwY8E0NrU4Tf6NqyObQx6+yO30br/rztwKfwUT3cplGpxhH6gWuN0CabwS0Helr/oYga
 pTtZx0YDHfJIjHx8GVTEWJNYtGOhx+Is1sBn6Fx89cqQLLSk+ZvWcxRWryrLrlPd4FBAZr7IujT
 Lu9G1CzybbQAQr4Xb7rKcsYwdoBnBPbYvlp2wdzZchbKzGCc+YtGXg7LnK5c+Y44MnOU5YeSnNS
 fG0NX7Colqy61PB9YLBY6Bj8hJqPVRpjWy50QSnCjMf7jjHEwawoutUKkdhM2+WUsuq0KQXKuCA
 LG/6xEShlVCNsn6LpkGdABZASmnWHc4lI1PeesISE2eQB05NtJ8U6plo2MY51F+M2tJxDXgNdch
 20u/GYuw0REyZIQBrM6dBw027lEpGUc+8sg/m/S6LTgirXA9HlXv2u9PFUzaKmHNHqloY8J+RyS
 SoA==
X-Received: by 2002:a5d:6e4f:0:b0:4e9:e0df:4262 with SMTP id
 ffacd0b85a97d-4ea7cffb4f4mr3301287f8f.16.1797424255319; 
 Wed, 16 Dec 2026 04:30:55 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5ccc00b5sm5677561f8f.59.2026.12.16.04.30.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:54 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:40 +0100
Subject: [PATCH v3 03/11] env: flash: Define the redundant copy pointer in
 every build
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-3-50fb07d4d3f4@baylibre.com>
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

flash_addr_new only exists with CONFIG_ENV_ADDR_REDUND, so code built
for both layouts has to test that option with #ifdef.

Also define it without a redundant copy. A static pointer with no
initializer is NULL, so such code can test the pointer instead.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/env/flash.c b/env/flash.c
index 0148ce2b835c..3130b35250d0 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -62,6 +62,9 @@ static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
 /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
 static ulong __maybe_unused end_addr_new =
 		CONFIG_ENV_ADDR_REDUND + CONFIG_ENV_SECT_SIZE - 1;
+#else /* ! CONFIG_ENV_ADDR_REDUND */
+
+static env_t __maybe_unused *flash_addr_new;
 #endif /* CONFIG_ENV_ADDR_REDUND */
 
 #ifdef CONFIG_ENV_ADDR_REDUND

-- 
2.56.1

