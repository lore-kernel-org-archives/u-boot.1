Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE40606A68B
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=095IOMbF;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CYD1bHFk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 587A24104B;
	Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C9QNxI7kLj13; Fri, 18 Dec 2026 09:48:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 49A9B41014
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587281;
	b=qAFwTFc8aLk69fA5LIuq92By5eJhpLIRBzA2WULce5R0YZQjBpDjCfyYkBTURfq3pXsS
	 eyK8cwnbfU5GnPzLdMMzFDVHZAZ+LxwLCZ809MA+NeQcHk9xEMOvWyKekTjiEqHsixVoz
	 x2HdSgBza2sfOF7YtzgzOO2VypeiFB1k2FEptOslUqGUbI7sb1oFeJo6zktHLOtaVeBDo
	 XHF7Q9apKQDF5fWohgNoWfi9s/80o2/Z9nWPWb+oEpjO4ei3xJcD7xGM0imi/9k1f1A44
	 bY4KB87Idk+FiYwhRB4MqjJJYe0SvRnoR+VQacS27FoszLITpyfaAawEI5EzPcAfQ/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587281;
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
	b=CaIvzTy1iBh64Jcp7MgNDOEJMgnf8RceJgqe87PYhh1cQ75BWabYyk7xrfZ/dxfeLrG+
	 AM4cin7lLNfPAcLrxObx4DETobfcnfqV/p82uheGavF/C8ftgaA+0Kauof4cRP4Up5S06
	 ffrdBECiQGAS+cmmDglMvm6aO8gNN1GvIyLB3hT9bkMEUFrTT7A3RtKY+RgOLBt+PRtFc
	 IlfdB8AxcP3cKYnpG9z5rQ2AGkUsLhn9G9+mntPD26tj+ttJzyG6fWw71vee9ltmfnqwf
	 UWsuDDV6qfc7Og6FN03cZwbl8dKQCD9m96kbAscB5afqTKmMDRYgWlg6zhQvQc2rwjw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CYD1bHFk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587281;
	bh=JFuSi+LyUj4v8yHLPN285Vqc3LdPEjQJ23SrwN6tcu8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=095IOMbFcqsOTSIBLF//rZIPwNtsjQf4zH83jk1BG/jn72SmcNVZeibIXwjbDK7YQ
	 Mfur9fbktZGI436km9ayug1PuLHz2Ry3C7go1jXu/Lvz+4bjamserAVy99NxdWJODS
	 iL6GkczZbKsGXdSD6N+u4n9Dfn742lcu6QSsqHTIU/kITXKM8bAkeOa3G8X86nm06y
	 +uDt6eEISpwrFNj+VDYXQlgykxjsAqj5sQ0LMWFKK7mjCVgrWajq449oE6nshJsO4L
	 HER5rzg8+SOo+OSXlGRP7ZoUEOAZRDnxewt8LZS/ors8APqNzkjAUNKMAegyhPTmCM
	 puQ5853sNCWZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49A9B41014;
	Fri, 18 Dec 2026 09:48:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BFB3D475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AE0AE40D3C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qt2UUPwrZvjW for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A421640D4C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=CYD1bHFk
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A421640D4C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:53 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso1069941f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587272; x=1798192072;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JFuSi+LyUj4v8yHLPN285Vqc3LdPEjQJ23SrwN6tcu8=;
 b=CYD1bHFkKkQ1OL+/ZmuT/9sC0iKeN/rhUj5mce2X6G3EpkgwSnXmhoew75GThL+WKu
 Xv3NROd1lAFtr+GDKm3y4RUvDuiwCy61lVgZjcBtNkSNcw3aRuPlIQreyvwV7QxQucTM
 KZge0MAG66j3ltB6cxJ1zDKCp/2ORcrSOBQBP8P+hA8KvjGrHW4TX4+mGKqe1uK55VAz
 YgpBzZNO3jJ8Im1IizChTv7gB7DYDBDDrrBiro/sRrWO2DEHdbcgsTVoXAO8qhn8p6pH
 6wINP6lhEZylDQhTDnNQbbUQyY0AJfE4f8b0bc0wtGk8bnopoLGAPytw2oFGGAVegh0c
 eS4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587272; x=1798192072;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JFuSi+LyUj4v8yHLPN285Vqc3LdPEjQJ23SrwN6tcu8=;
 b=iCJAQXM4g9lgIXvmJxAOLN4YaLoYlXJ8QAkMLgHNoArXZRE5/hahnlT6Er3sbVdxRO
 BAIFf42PGV99YhvbRX5R/h5aECtsbJHvTjYFcPLgnScA6Y1FDvYWpZoW7WeB1dK664VR
 KQ1e4YcTawJ/BsRZxufC2ohgcsijaKMQbJ9XHgtMQmQmWBrmjT1th2JK6xXwrL/MRwiQ
 IKKTe3ZcFqNIczO3cMDTQh1t54XgaYCm6tZeKdjUipn5Ei/pmsjFE0DTGU1ZUwhbdBDh
 jX1PZpmZKtFaqxhQiA2UiwWlE/6HwiiIoMc+jHfyHx/bKg54IA2K+dumkfXQob1okGx/
 jxRA==
X-Gm-Message-State: AB4q+uE0VNerZQyiiw0lSQRXg+1voXmXo6rd7GOVC8UKVwgp/UWcO0Pt
 J51borLNjJQOBvXfgklDTu9lFSAnQU+MhF/WQa2+d3h2E7QRpYY5xqdBkjqeDLWXDOM=
X-Gm-Gg: AZFdTZe5TJ2gBApWXyhun0ot6QZ7qrQ3mbrD1v66lC3zSuWUT1gtaFxcNHJJ1kNnb8+
 jZmyo5q5Pt2nAx7F7QMS7IVgKhcHxdu2+UCGJ5PvxN4xnWSkkwgg81OoVf1PefC6a2m/jtRSziV
 z/4h1EF77YtbNkje/R1zXaYmuExvuIlLRGhzN/1cOaJqKtHTuCbTihkgSHp5uijTWC9tijJfNMz
 jlh5QY0iI6VO0c0SOb0D6Kt+Z83dgFCVNJbxujUybmTXxu/FpNWLWxf4w2F/2lqt2XYV24AGj2B
 thAHAneoxW7yOnWj1gnaCVV0J/+C86VglJtSKL64k2Msc8mgJOUMyFIxphjLX2veKBkp/KNV5VR
 rO4vaIDAolw/tXd+hi1ewoNF9C9AgTamrFkYztRcGnRxgYAJDCPPItY+MYhXTOaW4ASnpTLNmlz
 LX0/QimTyKto/pgRbiaNcoHg9XNtwbU5LlN07bBXnXa0rIQDR+33VRcjpMLx9bSNPq86AJKS3Sh
 OAwC8Z0xt4cgyHRJFWWcY5Vysd3POmGk3j84z9YAjVtf0i2IKK2q8f2TIX3WUIM/P6mTM3VsUad
 mvP4xa9ltc8HX1oBBIs7HV/bMcVCWfMcwdpv6JixX08Izn0sR4NOj+zotjDloTyWjf6QAmsVhQZ
 ulQ==
X-Received: by 2002:a05:6000:480f:b0:4b7:760c:70db with SMTP id
 ffacd0b85a97d-4ed6d4d2359mr2705835f8f.4.1797587271724; 
 Fri, 18 Dec 2026 01:47:51 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e6c73sm19717097f8f.53.2026.12.18.01.47.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:51 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:47:49 +0100
Subject: [PATCH v4 2/8] env: flash: Define env_ptr in every build
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-env-flash-erase-v4-2-65d35a7f7e67@baylibre.com>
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

