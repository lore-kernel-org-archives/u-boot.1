Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39976606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gDV8cGM7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FQXChjoa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DF2860E98;
	Wed, 16 Dec 2026 12:31:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V7-6KeO7wYOJ; Wed, 16 Dec 2026 12:31:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D32B60E2E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424262;
	b=WP0P405Ai8SScGzS0nIpBaSvS+GRtq5F94klujOBdL7FcKMJ3zEHu8kYvSO5MY4DQahY
	 SwolBMS9L6iBYkt8VEfyq0JQdB22uUPy4SHyWo1Jt+zAGA2CAA3zq9+l4G+EW4KVRHCNs
	 M3DNfViJq49WJNqCHw4+jcccGSjWB+Au23zQAAELKOJUMlpcCOLREVeCk6pWiYju8r19K
	 vjgf9SDIEdYVt7RqAAqyp36lnw1XM9MiRyZmEoSGtJMbtO66Ry9w92KuYkuUWARW6hO6U
	 T3Hoh7hYWGxgMOT6wfJLG05843pS2679k14DtwXTLYusYqh0gYBa0bk3L28146GdJJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424262;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=JFuSi+LyUj4v8yHLPN285Vqc3LdPEjQJ23SrwN6tcu8=;
	b=eBZQj33rxVH4CUI3mDGABP5wzz2RWbuqKDdoTdaC6p46auRYH5fiDsXGKQbA1y9p8IXb
	 RqOseQktsJ6Uu7/u6kBS7cHQgz2Ud63bpJvt3/K0V74al0dpfa9s62b4z11T/mZueLTz8
	 OLNOLlIBV4j02HTmiLvskR8Faf1opAy8dlipM9ynkD9TLbcEtYvCWrDB066lPuuqJfDwR
	 4fOlBuDuDCFXdoTONovY/JZK3++FhDOIXisZ48N+Q0m7Nzh7dgP1ZF7iVweY3zp2LXGwz
	 dtqyG9aLm/N+S2LutASTVWOJ+22Ik3YH5jPFs7v0ckKEZdpTte4sL9VTHX8jUiOs0Jg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424262;
	bh=JFuSi+LyUj4v8yHLPN285Vqc3LdPEjQJ23SrwN6tcu8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gDV8cGM7rxgeaAeSPqu0BJJ77kT6RxJcG5b/jTVVfUS3n1sJGo+BNrtHV9orP8BgH
	 G/orZyyj3ktFNhfRo+VTuxZ9iHp9mwjnnupzkOvEon3dE/ntP1MJ/q5N6a7Y5v/WO+
	 XRZsTOlOTQsjSSUuRs8W9dyz2DuVUOT0xe0B7jt3O+m5Ywa68aJ2nrthcrCQSKxpI/
	 DOcg42qvoJBZp6zErVYKU9irhYz0Kqm96YFUx/X7CUfE9KJqWIgzhl5ShYDMdopWlg
	 iYErgKFGjU4cHnRbbit/+A92mDmuzpfnok+BXLXWKEUxx97m6DXGIgUoKozM7vYKq2
	 rHbRIM0yxE3dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D32B60E2E;
	Wed, 16 Dec 2026 12:31:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 07ED2372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E27E540BFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lci3TtdCf7kB for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 03D864068D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=FQXChjoa
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 03D864068D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:56 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1182928f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424254; x=1798029054;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JFuSi+LyUj4v8yHLPN285Vqc3LdPEjQJ23SrwN6tcu8=;
 b=FQXChjoazOHmzzzBywC/9BlIMLY3dL724KAG/GgDYKLG6i07KM69kq8D/hyZ7gOLGR
 ZDCMvLz2DwNG/uJdNmpIo6NYDsPhog26BVYcgxwuaTfFXcDr87lwYnk1P+BS771/CcCt
 5rh5axhrNzEmnwnXvvqsC85bsh40H+KsKHj1Va4gtQTlEZpvLdc5Zzt7vvkhayScXGkj
 Fu2K81chIWdj34rFLa/V/8bWdsgy/l+aRvO5jguc4PmT/pXDlwbE/26SIMdgYXfnbyP8
 fYDQSobN0zIhCF/7oHXJiY4u5Fqe7lhjDsHfWGlwTlmiImrMDAX+CXd3uTGlRtRiAKBS
 3B1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424254; x=1798029054;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JFuSi+LyUj4v8yHLPN285Vqc3LdPEjQJ23SrwN6tcu8=;
 b=BYVtYG+TQrMQ6O2oSXK0Gz6IriR8z0FkbOwTynaUXDHV165+Z4xY+PtJ5fsS4lUIrY
 T9nOuiGzU7m+NeFjCrJnj7uBKaPpGrZ1zTqRED1VYrIn8je2nWn1eS9HZ1EMauEmBodd
 LF7w3kd4rVJdZLkGGxCCnLuKwSe+DdNVXeWR6nhduOoH96mHW2buNIvmWVNwrY7Y16hN
 ukbz6P+UBZazA/CkClnlBnXh1lZ2zAX/0lddUBZPie8CMw0EPsOPHk5sdbqYLr6DbMxv
 DHThjuwwVtmEGsrru7Jgqj2jWzEsNsUpFuPsmZYAhagynEOjmkNKpxv2NN4kJuQaJ0+P
 ygeg==
X-Gm-Message-State: AB4q+uHxFXkrMpvCb+Yi3E1elnzIuYdZJsHM4h0us6CRBF4BxZ0JySrG
 FEMsP3vLuHntKNsAD6at9eYDHGxSPrGZuwzLRenXHCZKuW9IHYQw7lOpEFPeSZ6Mde8=
X-Gm-Gg: AZFdTZeIt8qV/p1PYfB1bLb5E7ZrzfXo/2oQUY/FX3MYLxIpMm/51C3Gw07aqGuzLM9
 h8k6XSQjSFn3aqzvWKmEITtuRpP0otHhs4pLLvilwFff3YOXkPlNsqjIVItUDVviFYo3TCMi4NB
 m5tfN2hS9Nk3rXAfEAGIPk7pb2redbNBBOZ8+GvrCzzf0TJaz2CSdbcVU2Pj1ubWR/lD5ppiTvJ
 Maj/3mE7CLnPFOBzrajCKQaZc/XD948JVg8979cYZcVuu9GZ0+ZuXnVF4iVyx6b/CsAM8T6BOkJ
 KIHLMwDYKI4XSiBuOcpP6wBWkm/0OsyYLfOO9JiwCGobd9RWxGK3C1sxU0HW6NuefT8DzDP3fKw
 gtF2pxUGA4pOWWAQXHFaB5n/WhzpJ3s8PLCiE9E5CGOS7I9SNLwV2zssgXR0eQgk9HKfoQefj40
 eSm6hxaLe+yBqWoCzGNaua5r2mUQW+YfwoyZ0gZvwKAdjvfeFaRn2pdQPX0ZZk7dVHGiKY+WrdB
 FsWjtEL114A8i/+2yIN+I/3+vpj/L5DuDOyJ5S1RyAUTkv/hJzB4NGadqZDA87gCbEssNbyu7v3
 ceh8VJpAYsTxik0IsejSDeVluOceo6+A2VyHHvBmZS7O/RD4adueiPXhNtp9Y4AnwPYI9OP8vub
 cgw==
X-Received: by 2002:a05:6000:184a:b0:4c1:62a7:175d with SMTP id
 ffacd0b85a97d-4ea5c41eaadmr4935942f8f.40.1797424254156; 
 Wed, 16 Dec 2026 04:30:54 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm5244348f8f.28.2026.12.16.04.30.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:53 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:39 +0100
Subject: [PATCH v3 02/11] env: flash: Define env_ptr in every build
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-2-50fb07d4d3f4@baylibre.com>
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

env_ptr is defined under an #if that lists its users.
The redundant save stops using it once it moves to a shared helper, which
would change that condition again.

Define env_ptr in every build and mark it __maybe_unused, like flash_addr
next to it.

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 31dd1656e721..0148ce2b835c 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -43,15 +43,12 @@ DECLARE_GLOBAL_DATA_PTR;
 #define INITENV
 #endif
 
-#if defined(CONFIG_ENV_ADDR_REDUND) && defined(CMD_SAVEENV) || \
-	!defined(CONFIG_ENV_ADDR_REDUND) && defined(INITENV)
 #ifdef ENV_IS_EMBEDDED
-static env_t *env_ptr = &embedded_environment;
+static __maybe_unused env_t *env_ptr = &embedded_environment;
 #else /* ! ENV_IS_EMBEDDED */
 
-static env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
+static __maybe_unused env_t *env_ptr = (env_t *)CONFIG_ENV_ADDR;
 #endif /* ENV_IS_EMBEDDED */
-#endif
 static __maybe_unused env_t *flash_addr = (env_t *)CONFIG_ENV_ADDR;
 
 /* CONFIG_ENV_ADDR is supposed to be on sector boundary */

-- 
2.56.1

