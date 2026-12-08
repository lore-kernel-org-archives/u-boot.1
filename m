Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7A8606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Sp0oO7bO;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jon1kacf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD0C260ADE;
	Tue,  8 Dec 2026 23:13:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZT_Su4qMnKvD; Tue,  8 Dec 2026 23:13:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F21AD60AE7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771590;
	b=Lub/1NNAihMMn1pMdZ24RXns94i383RI+vqjCXORjWAGjGogC3/jqE/cWjvqZtxl2FWA
	 a0zfKWdtWt+lcYakHCXK2btf5TMo8WIF5DyXZwKgk2Luclq/BmhVCeHIGnIbwoK+U3zWl
	 WGRaJ1pzz5E5yeDMrytYdLgc0x+wKeORhkFHgDHEpVkfUww+iG4OxBckJ3mxWq5oUIAx2
	 /HhqFE2fJujBYoVT6t4Jr+nmoyiudmPN4mK0VFV88ZiXPAb8DanXG/lQXwAjc9lyFr8dA
	 vWBYz3eHnR+AuCZRYWxP+k8BIyKAAVNqXmvryOYy1+sKSdANYIgFK5J3JWYeEegBC6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771590;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lQAU6Xyoc/BXW6IB+hc9rhaOCR6jdP2xtfgnn2Ybu+8=;
	b=dplevt5wL7mKtcHrpbMqHHD1+W9Td5oL26gVwo2lJX6GPF4TJYcEwEDUDU7xH5QT/HCh
	 icFOxeTcVyg0mQUcocS8QWPGoZm3/gWK/isBgkZjvOP3fBnvE4Vt35EVt6X2hXq9LtfsA
	 LN+rZ1rTfpU7Z6nNgLESVzjXQJ57D5N/vnwnO5tLjorw3/HP0YFB8o41cRAbYNYi665OI
	 zxMijM8mWxWlxVTNGGQ80QOEKQ1HEfQmiECWu9dFQIo/vV4KVpvgPs5WvbInC9c8tsFfm
	 ygaIm7nqaCcWWqjdTCnEMuiJcgmsRsNYpINjfoIVn5AG0PHn6rSlhhOzTMpvZEqbU0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771590;
	bh=lQAU6Xyoc/BXW6IB+hc9rhaOCR6jdP2xtfgnn2Ybu+8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sp0oO7bO58+M2pjEmYTbzi75KHsraOJgHC6Qu5RoEGmMmbdJmncWFXDChp+fAoD9E
	 yG0iW800vXdveyd72z77UDpiLRU+A5bfTIQgizxNiLf5D8egdE0uMGSU836QbjLa9q
	 KQlOkOtzn0O68C6zLPWO3GKjtADiBm9uVTejsGoleBsv8jwquR47yguUn9n5G8JTDw
	 s004ZadZgNZdcy8PKw+Y+wIhcvnu/5FI/WNkdG3HV3V8EoyPnd6PQ3rS1SIRBNe5UO
	 G98bXZabw5VzkpcZZDfOG0v460N5v24SBINlg8kd4YYm8Yq6HcWCNVi3ZXmTAf589V
	 Au6fmAEyMq9DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F21AD60AE7;
	Tue,  8 Dec 2026 23:13:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 50E76317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 12E1980E03
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Or8WwG7byx7 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6333680DEA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Jon1kacf
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6333680DEA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:06 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-71b945cc4a6so187775eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771586; x=1797376386;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lQAU6Xyoc/BXW6IB+hc9rhaOCR6jdP2xtfgnn2Ybu+8=;
 b=Jon1kacf3L+DQRzb7/3L+ZdxdDtP/P7buGdx5vYVm0Ee8s0YCtjH1inRa2mQupFL+N
 nQ2TNDPDd+u+jhra7l/1JQVddjdpwi8DRZlqZoZ5EGDqDkwJNQ/cCZcWFa07C8MA+VOu
 CVpyDRzi21LeWr53Kv9yOnkVfd8ahwWTEVwit2N4aStXcFsfjeNgP0DFY2pb+dn90ang
 hab4cko8NfG8BJmOSOyWLHnOZkGS/Jrg49llzz5F1bei9aYXPJwaKAnaCKX5grZyi2Z/
 X8lpYSzF61Y438iQnSRHCTr+ausd+LxnJiPEEsohW8VwkJTyRcru5y9Rg+lUduIwOXWG
 zxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771586; x=1797376386;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lQAU6Xyoc/BXW6IB+hc9rhaOCR6jdP2xtfgnn2Ybu+8=;
 b=1xr0e+cUQByoRvJwAVG/GA2RItGFfCnHIeL7XHzRUCbUBtQPzZ3OQKuhgA2/DwD4ne
 zy95ZlVzaWR0CnZnqh5Vb5/nlpYnQfCpwZwiJVpG+rmCdneEL1c/8ZBGQWZEEdfq6l7Y
 V+Cel+Ghpp/RdvWwQcDrJe2RB9ESxCXm0RDUjh7HhrxWMzAvkxHBSUxtMeSRfNd8JzXy
 gTHYbQhOP/BuaDp4vqXlYA1oghhXOlWeAlXZZqb1s0BJa3fiLPdOI7U95Wg2dq9Gz0aO
 YJgOW0nkSF9LUeRUrN8iQ20jAuwAYlx8lRczkLSt7GvOmN1fwJgp/YHmw28fcY8ZDA9r
 WVUQ==
X-Gm-Message-State: APuU4Z+viJCr5R0N4x2plV/1NwIKZ/sJPi1xXnQenGYv+779E7DdSYxR
 Q/9DsQtqelcPTdv8RgH9oJJ9VyU3ll/UWg1nA4QihUQul+/GsLDOqz2n2OkmSA0tmJ/36Tw7zml
 rtyUL
X-Gm-Gg: AZFdTZeBF43ExoaP9IVpnOkdVZiBfQHL4ns/CpmAPZiflA/Ie+XzCiX4B5vg6sMM2d/
 M6oFIrfqN8ehSyGFEsfwqbjK2/RrZ5L/iKxt60svAdDAl+08Jc5tyl2v43jMFoh1WKT4GdO7zBl
 8afY7i7v2mxsjyxM86R6ZodOiczqqrrikWeapafdoapEMAdiHaqc4YVbjaQrv956k7UxRqsRRD7
 89vERXz++3/2h5HsH550x4i672Fm7WH4gClq0B7Qsmq1402Rqn7a4+iO8TRk+xD1/cpLxtiNIrX
 57XjSdqHpUrXBdNJJ8U/sEZi1Bcse2jgCZg87lomPZr5ChpeV07Z/wnUsyl3yoNRRlr86RIOk4h
 ds4kYRlTffQG0ldiU4XXCMfASD2UPVJh/GChtE13riwYk0tc66mfP7kaSHM6VqcvHPkTLtDw3hk
 gFyW4Emr/CU09aRBahbbZ9zSr83ZDWZhao9uaUgM1xPatSYAWE6LkwuMuR5d19l+Cemm5TUJ0Ub
 s9TIqlpf2eJDytR8aAAyswXT2+1TSju+8lDdtcQ5T0pFZ0o1lx4EFi/9syUAQYcCK35us7McWVT
 nm0reP4z73gcMhBDrB2wEOX4B0/Pt/+fEA==
X-Received: by 2002:a05:6820:81e:b0:71b:cf27:c649 with SMTP id
 006d021491bc7-71c2964d2bdmr909025eaf.8.1796771586081; 
 Tue, 08 Dec 2026 15:13:06 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 03/14] binman: btool: lzma_alone: Update version
 function
From: David Lechner <dlechner@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Simon Glass <sjg@chromium.org>, David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-qcheck_fix-v4-3-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-3-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152461.2112139.169254975171086904.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=509; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=ldnRJUAgRcU1pXIBFDLM2fmaUFVJwrQ6bLqJ4lynftU=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7RSkbu1bywQVeBuKNrpYCVEFdvcRyW8bOHf
 ehdQ9l8HkGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO0RYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A+YEH/jCFn8Zg2yR1DxTpKCwF+GSjasIUR00DIIgI6yz
 7DAINTk/HKFE5H2xK/kLhHgLI7PreDEf6LrHYl05dAS8dZH1aZSN0m6mSiShc9oVG0nKMiyc3xh
 cw0WkC+C/oxSOezSkH1Z6ZDNUbwsenRbvUOU08pBpacCD2/dlLN8cxpz0xLARdo/WdeEZOMwvCr
 Z2Riya/uRANPHRYOMEv/YVMcPh618S0Olwwjkz0YBNb9drLnz5DgC5e2CVs66LdbCmrA/ivwOA+
 O+OGDCr8EqLT0uBs/SEqigqUSWZ0zGqOe3fJa9ITLx+tayfakScKGXzdP7fviZFqKz0wc5UkvLT
 QsbE=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 18:13:38 +0000, Andrew Goodbody <andrew.goodbody@linaro.org> wrote:
> lzma_alone 24.08 now prints its version string to stdout instead of
> stderr which means the current version function will not find it as it
> only looks in stderr. Instead look in 'combined' which contains both
> stdout and stderr and so will work with older and newer versions of
> lzma_alone.
> 
> 
> [...]

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
