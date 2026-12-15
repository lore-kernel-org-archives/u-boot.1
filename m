Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747D6606A32C
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lXAxM3Rw;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FoFGyu1H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51AFE40BE9;
	Tue, 15 Dec 2026 15:59:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5MRmfbm78tbM; Tue, 15 Dec 2026 15:59:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DF5C40A77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350383;
	b=Nml9WfrSVr1pvxXJUFYqrZ250438968zDfxswvMlHMADm41zAzMdIe1W6BA51aJLwl3U
	 omXr1KHiljKYdohKjxr6FKPztQgWfPgC+U5WImZioaOCxTFOHmlePvcj83fb9eq6cq6Vl
	 cRn3UnbktxQV/TM58YFT27yNCxnvIP6Fx9QwdvDkhNnW6BnoKMLnTfoj22uCgQn+AEJ7r
	 Fm2sE5walYEaNyWVUFE6fVS3ue0Ze1SojqIrH7vFJW9Zk89AXZwuwsbeLdUldl/A1vGgk
	 rDCeo+LwR4c1tn7Z0cIznQTi8sK7I1CBKH3S2x9plMgLoiPXjQRdY0s4K97VCTF4pbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350383;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=xnkQHRj0KLwKQyvzqCX77d1AFKF6UICq7OcNge2bzFs=;
	b=SSg3yvvYnyan6aA1qZEoxRBUpbQwDUnoECr+WWAq7whYiL0HBfZR8au4CYvcg8qN3yMD
	 tH1klX0zuivuAzYczVCo7x9cvJmqmhhFXZS/p+vxqMuYsYjFQ9J7FT9rzvlxrWG4rHjZ2
	 yBYadiqD3c8Ye0fYYBdHRH9pH3FJBzhffLzfIvW6hulYeZXsUcaE/8kbEP7sl4qO2Irx2
	 2zUAc8oOqrf+IMFBBA9+rbs6p8bC6NX/XeEq0Tew6FpEWWuKnpWfc2QxSApDNTJmT2qad
	 QjVZGJsvE7GkxyZLvUY8gUhBL2/NxfUyMg5eRv7nQ+MAdy1j6y4wDy9qFcd8dr+MuIg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797350383;
	bh=xnkQHRj0KLwKQyvzqCX77d1AFKF6UICq7OcNge2bzFs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lXAxM3Rwa4ZpD/3Wb3stK2WNEVReuq7R6pztYh7clPY9kVzOUzRb3FgjI8eExsQuc
	 pi5RVM1ccqtcXTuIwLwMR0KK6i8ln4JWmLowGUOO3aFIpML652GflY+T0qGePzkkuk
	 qR1qmOEAcDQ6NAY/b4EArmLb4gzf1w/QJ3wvcpdrsRIkdGh9zaImhZ4ndE3ffokWzr
	 pXwSkGbu4mzEifhqW25q4z4mHBNuwh/n/65NBGUDlmtZ2ZVlXkSJ0LbkY/BjycFhj/
	 n58g2GQu0bANIOlFEgLdv9N69/oXEPo7iaAR5qcgUDvLkT7mSG9wEK3RJML6tQO0gt
	 d93cx0TL7eeRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DF5C40A77;
	Tue, 15 Dec 2026 15:59:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 34441D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 26139810A4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eIdy1sts1Tbj for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:59:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 87E1281067
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=FoFGyu1H
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 87E1281067
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:38 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-8643e92736eso546451a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797350378; x=1797955178;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xnkQHRj0KLwKQyvzqCX77d1AFKF6UICq7OcNge2bzFs=;
 b=FoFGyu1HEYOjAw25hrzF5KvLtAbZQtPMZg48aK4GT4YnQa/SRSjLbo3biluT8rC55s
 JmBaquj7hB3CUIfoMAo1IqfL96gOVRN/BEGZR/lsWV+seg72xNXIq2R+wrb8jFN4jdWg
 QtnegRM3tVYeVtLoSkbuPHh3VhOL15JNvx8MKWDNoPNjexPrADA0a5TKGeMcuO/QbqG/
 r5/wwJFLjaNhf3C5tVS7LGItWWt1Uqv0eSvMoj99lrcwB4ZgV+uJguOKQUgooVPWadT6
 cBrVrjnqfSkgTSwx0aAWiCg1Fiu8c6j6KYScPkQbNeNq1NpFx8/wyu4mD9W9bt0MQIwk
 n2bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350378; x=1797955178;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xnkQHRj0KLwKQyvzqCX77d1AFKF6UICq7OcNge2bzFs=;
 b=cVE8PyiKznfPrwwyBKkSfnNpA5pQC1LntKpHclzsh8usXX+rKbqDmIGmaDdtaXAIgW
 rwLLmoxdMNkdTOCbq/Dj02sQfqEgr5P5/bRnVTD968Ymi9N7QwUD3S3GoxtrK1baqCp3
 L+a6ALbHsuEIV89wIyRJ8gLT2r5pAcASvi0CGEaqysY6mCs3Ax3Qvy1riuS4thGjCawl
 FCH6podmu5zKZuwk9GxvkkAfbtGL3X9GCmE1aNIDG4xgungLOTKeLpAkUQ5Ww8L3Avm+
 YV+AR7ysK9KogPxguVB+jN2qP9HQsq5e/XbzWvtWe29NjnPqvTMVI2WfuG7e50T2m9MS
 eMsA==
X-Forwarded-Encrypted: i=1;
 AL+hErHdeY352DC+LEnysv4qCD4xkGln6GXx0ZW2osGbs1HSmuKyS2sMgbeLLgUFdHuCBLlPY1WKnJQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEPAPeUEXimPhdebMIUiluP/fa7VP40/tVkJZ5aMzTssXc41XvI
 slzbnINcJk3SgKJIieEzP76GdeMfM02hJ0xxfch6rGR0E863vrIR9exYf6jhlZHrbjE=
X-Gm-Gg: AZFdTZd/ylmBVcmHwtmwtjq0yBRAfpu5mMLOD8eXIVUJubbPuKs4bqRC1uPBNox21dY
 fuC2b42Za94jGCKuDiA6n1hF7EDF71rpZp+NM75s0/HoAkHh+4nK14OTX5xrcgvD1K1Ez9DIswy
 lvQsmwT+VBPm/oA3A1gkRBuKT3UNvrttb1zqzpVc5ViQcrs0gRhrp48FhCtu6GumVmRsm1BwClo
 KWpGsbFXhdK/kUIij6fLMKf6tiZWC/LShK/Mxov1sCgtcvi1BzeT7ixSyyP12UN9vjWLOz2/ofo
 4Getys5EdXhd/0oexpYjaI5MpnReOdgmP0ITmvGh0K2QjohLOuPzQEBI7/6jei1QkM5p18/VUfv
 NvcUMT0NG06BwTiKnyR31zUER/ngXPDEf56eg7uDqHO7O8kd4L8B4/+huqTW2yhDls5ib37JX5V
 hxDAxIuOIAOkPs4Bn7bqA4+eejWVjQ2YZ4NpOzRN2YQTi6ni/Ya4xdYVe9uxgiDdDtQXLGFQBru
 27BwaOAN3HAOlSwCdoCrdJyIv2djBaFuJ1neXNdPu6l/7hoNL/y/aCrBoVSUkl9UEorD0fw21/6
 UuapAXznoiRqc+rn/6iwTGz+8gnfi42kgs8w1MMD9XrZVBN9yhn3nJD2wbFshMJgruk97iLltAP
 z
X-Received: by 2002:a05:6830:b13:b0:862:ca2e:918e with SMTP id
 46e09a7af769-86574129168mr2244648a34.1.1797350378150; 
 Tue, 15 Dec 2026 07:59:38 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961dd837sm2193217a34.19.2026.12.15.07.59.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:59:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 4/5] binman: test: only run OpenSSL engine tests
 when engines are supported
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261210-openssl-no-engine-v3-4-8c7778864ed3@cherry.de>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
 <20261210-openssl-no-engine-v3-4-8c7778864ed3@cherry.de>
Date: Tue, 15 Dec 2026 09:59:15 -0600
Message-Id: <179735035580.353028.4396614953226942265.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=873; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=CvYRdqRf+YB166CD4AhNMVgL0mdBaxFbv3XAQstQKZM=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrIWPd0t2J76K4CI/JlJyw+KCQH3FnWCX1m67PL
 Oj9N9OVwYqJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayFj3RYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AWd4H/RFC1Oy1Q9GNzoBZnQ0QRLYS5GOQXhwuuxqsKcZ
 nODF1l3q9LWlH7JWb3sEserkEsjjMU4YMZiNmLXgfmW8uWTAu3agoop2at+e4OCLkwUhW+/b46L
 oY8BIXJVkQlOdNh8vlu5BWoXITSBzFqRFpEPzh/Sm/gN/19YaR30rmZvwHLeqQw8wXgOoP9OqOs
 Kv4CPpfqQ/vVupVd6hSnoep6U9/mmkac3fompzAJ72eRXKKUKfvaioQ0mleiuReJRloRfs+uwiR
 6a9bUohtcYgCftl6XPO7sJ0AFVOb5cSRW6PnbTUWf24SjW+0jhI+06p+bGX70foSb0maf5CKQLo
 nClo=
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 22:54:22 +0100, Quentin Schulz <foss+uboot@0leil.net> wrote:
> We have tests making use of OpenSSL engines, and they depend on engines
> being supported by OpenSSL at build time both for compiling our dummy
> OpenSSL engine but also for mkimage to be able to make use of engines
> (via lib/rsa/rsa-sign.c).
> 
> This is an issue because OpenSSL engine support has been deprecated in
> OpenSSL 3.x and is removed in OpenSSL 4.x. This is an even bigger issue
> because Fedora decided starting f41 it'll not ship openssl/engine.h
> anymore by default (one needs to install openssl-devel-engine) so the
> binman test suite will fail when attempting to compile our dummy engine
> or when trying to sign with a PKCS11 OpenSSL engine.
> 
> [...]

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
