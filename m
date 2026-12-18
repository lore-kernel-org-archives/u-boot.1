Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B135B606A33C
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Jvu5Kj5K;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=R9Vr+15e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8763B40D3C;
	Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PQClS7-2wql7; Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D952640D4C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587280;
	b=A6nmdI2EZbC+2Cqr3rbD8ZNSnShLUQGxzW/QeBvAH1/EGS33sGDphl5LbeLaHTb9FnQX
	 SOLcAIN+icJM0/0hjbTENE7MrFQjd3MTnFjLGDCLErb+3RKo7lbY6Jtxew06v+B17bIon
	 xlRpjrNnUDM5K0N5igXoO5d6zLybdMom3KtRQb9p5pOn051QyJmy/BwxhptFkxnnbBkTO
	 wXyj97v2Jcqh7xQcCjNT/IpAEXxvJP8Ys60h2U7hP3K+hmwN94WhOmbaqh+qYZpFy1c27
	 YybI5lshQuA3WHnjVGv4BOQnB0a2fsStaxtvPrKveZkQu4I9raANB6VOT8vGJJKaqLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587280;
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
	b=Vpf62Xrku2rDSGHVoo2Jwiz60p/LilnUCqyWHjvcncXagjbEawlS+JDQ6Lv6cZhhEiXY
	 aI2i5HLdC7IaPKTAZOUB2nF9YjLeeUWVbbIzvkHqvjk3wEHxT1UUiiHXKaD66plEds+sf
	 Wwb+3Ozfc/HydsTvPE1F72yqKPZWb3zPOtph6FuT6cUcO5ExCnOEul4Vo7vhzkgcHjShg
	 1zVaxmAhJP8PKBB7MxEPVQf6wQCXtFdfEBJmqHn+merGVA8UpaFfm2il0rG2AJTBzaIVN
	 UQyOV5DtHVdFac7DQ68czu7VhKXFjiWJuoX50JhlROTFYOHAm/7p93Huh/Ncjw3PQnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587280;
	bh=5RIHyF4lWcSVgP4h18HJ9mPac5eK5yqidqRNxjoEc7M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jvu5Kj5KmgHBGos9idIJCqsPwF9600YKFiApS1vgLUqkUE7q9gjoatClnsRQcaIxZ
	 eCDqCZ4KAkcKHJkRbVP0ej2iIoLwvRqfZR/cmduUILTmoj5SBFpWH6VytuFSxg2Rmk
	 FnwjFSw/YSifYawNqRRG9lWyZJqwTAWADDCcubiBrfWy0FelzGeW9V2YQ2kIzUHJAB
	 Bc5MRebeBxpD3AeyHN/736RbcEg7fO4+zSIkOqHrcijimQXMOfBNGXNL+xq+4p80sg
	 Stz24kjFXXUpFLmF3/lBBuZ/vQNR67sijAfTI5NVin25RTh3n9xP9R6m+uZhII8NvB
	 0D9CgeAEP6IJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D952640D4C;
	Fri, 18 Dec 2026 09:47:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B8C74169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA59D606ED
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IrJzYnOxATP1 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:47:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A5B9D606DA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=R9Vr+15e
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A5B9D606DA
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:54 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so3822035e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587273; x=1798192073;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5RIHyF4lWcSVgP4h18HJ9mPac5eK5yqidqRNxjoEc7M=;
 b=R9Vr+15eXiv3iAdNYu77bQVgE53nsiny+hcRgMcVNPv62K+ulNtq5dLh65ESTW/Sdr
 HGCEb4uJR37TQqPoYplHiIU6RZkjMGENIeUGL9AJN7faWggLzMvQyEbzLh07cxH/DhK1
 MZdlF/qK5THzveFnWRUYT9tG99PoTS+R/U7vkHtwxb+/wYXmlTcLhIGTrwzjXBlSucjB
 8fPqacUjtdNiSx3xNsxjTm6cNnWdgDG2WcAndu3ZP+3iaxaPpxb2AIvx8lEcBUMH/BpX
 MFueE8qscSollYTunThtkBLU9eh8IcsoHxX9EEhphXQmx2z4oLRQMjOISPeEdLHltWjO
 S/Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587273; x=1798192073;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5RIHyF4lWcSVgP4h18HJ9mPac5eK5yqidqRNxjoEc7M=;
 b=F7HqZZ7d6fkpXX3bGB/UQFJ2qc9KBhfO4Fjnq8CLk4ZuyCmbPGpY1F0v3KOJRG1YKO
 FAHxnkuCXHEJ9E01iQZP08U/BeC3nojZBinXYV/fn2m4uq0oxYnRxZuAXDjJgeyBVVIS
 4qTQHQMa/iQ0/aWUcHOizAtt1VdrFOPd6Nt8daE5UDKJkRHaf2EtkckzVW85pcVkHT0I
 CkmHgQ0i9Lex6unSrndqePNrggdz/bzjBAPcF388ne7CFxLuupQsPfse3DsTd0JisjJN
 sp10/FGi4RqXEQK3pWtf8Zhs2BQ1hS+eyEVO+Q+Ste3Of2BG0svuuxALHprit3U/Kabf
 o7uA==
X-Gm-Message-State: AB4q+uE5GpUtl3a1D4o4UfYhUcaPbSjbH431MtKlsz38tiyM10gwRldg
 w+cKvtP3lZXLSI2UCRv3Ye4j6geijoc/c2z4wekKR0o8Jzo+ACTJywZrTcXkyMrvMnA=
X-Gm-Gg: AZFdTZc0hN/+MTzQlz6C2oLh3OQ6BVPzq+A9L6FEn2GJre25leouEQbaQA4prUjVKGw
 ObllR0D08lKK1Mc7XnvCrFXfb7aa6BPYbymgjIIfXmlUzFerK7sSlxvVvB+qhuyN57ZOEdUrlEq
 NyX11jIaExWzmUKaOBzKcP1t7MaVU5Qnr9l/yWsC9zfp4fA8iARPuxLimoki3M8G4919W05AuCj
 5zkMi7vMycrLUCas+p2crra8q6PkO7rGJ6PNa+OTPJrqT1G/p4rPWM8nr4J7yS4MqCT1Py9/mG+
 kZXuBiqAPoRbg8lN1uahKfu6Nz6G7wAPORzqFzX97SoVFVVhlfSsN64q+CBmK9MkqLQNtFH79ES
 l/UYQhYex2PgNImeBA0XH+AH6oTjNVoYhl8vQ8q8cH+C9THBuphuvATdruAQQ1Gy/bC0eAYD5hE
 3yf78rzqwn4J2PGp3qtlHHwsvYQ9YF6e+n1vZ5cz7co0cIeRDiWOuzJotLA6It6jdR/AXVs4T7u
 Exy6ZxfBcMps+s6/MyWNM/Oia/I5pb7/4QXswSK3FfK0d6yBurCBc2xJOuiwEtD8u/dTPFzW4Hh
 qdp8g/5jfH2UBRxfS4mHuu2kPbwZr/ROGIXDmvkLbMGzhS41oxHR0mIC5mGJF6RKBz7BiY8RU/S
 iuA==
X-Received: by 2002:a05:600c:6215:b0:4bc:1be9:99bc with SMTP id
 5b1f17b1804b1-4bd9e11ba15mr73854375e9.12.1797587272634; 
 Fri, 18 Dec 2026 01:47:52 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm18533490f8f.32.2026.12.18.01.47.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:52 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:47:50 +0100
Subject: [PATCH v4 3/8] env: flash: Define the redundant copy pointer in
 every build
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-env-flash-erase-v4-3-65d35a7f7e67@baylibre.com>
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

