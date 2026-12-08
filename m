Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE76606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 22:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F8gs1h5k;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Vu2omL9e
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8739760AC0;
	Tue,  8 Dec 2026 22:26:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rZrCu1r1vv1B; Tue,  8 Dec 2026 22:26:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B297160AFB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768780;
	b=pwksj9D+MbRxlQsjBCltKbqNR2XUwTMNmcj13yYu0Kjk97bi6LIO7Z7YkmL+yoyf6Jqq
	 v6dkzcodp5X8cTVXkebneLZzBMoj8rVkIXz4Etk/x4Csb4L+lm3qtfIim+Q6gzfifXoEV
	 W64Rp9dx6Qf+AhDJACwAQrziW3/qHTl1aRinzwF9sTbhjkv/DY1N1DES11mWpn8XrFmWl
	 RiPYtXsU0qBMw432n+ARGbFG06d2oVKVUhoBwM1En3zh97HUN0k8sOQz/vyhchRcAc2oV
	 klpAo9AjxcYc+Uo06ufcAtJ5G2TzOhMgGSqrOfkWuck9PTRk1Epn9WRzq4tnvufsmlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768780;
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
	bh=cwBjyJB9MQqhksiloqVaBMVcJzcEo4WPHddmfjgBW+Y=;
	b=FROb5uPy4Q6U5YhAfwKLN/4x1tr2Tb5IUDdDiA3fj3RzqYwBoTM+WUbYIcJBKmQUMVyJ
	 rel8yp5OUzCE2tTYDttNtgvhfYK6dFPnHyX5hWRxVyMcITBNcVy8agblvSkLKXMC/bgHK
	 GlFaMh8N0eIjjeQkn7kLeivAdJRu9TIN4cOBZUgfoFAOVNUlZUTeFDekvL4abaCSE8wDE
	 3nfwFupeawgdLFXxfd/LucUfzzgHzse8VUtN0RJOqua5WK0daDF0aXjF6n7Dn0W7t2Lmo
	 Meg18HPtT4LrpF5r9ONoglKeBBlpqECBU6le9i/rYoqEj67Cscsik6IxraIc2VsxTFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Vu2omL9e;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796768780;
	bh=cwBjyJB9MQqhksiloqVaBMVcJzcEo4WPHddmfjgBW+Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F8gs1h5kVGAHlrpzVw4b52OHunNYE285KQi/8HsJ01sNaUUy/SKsVJ/wV2AAXAZyx
	 YWnpAC6JBSCRyEl7ryMwbbkqpX/64fZB9xOg/H3HJh40qt4S8S/aDI4HmqnWkxKRYi
	 ACwYaCvfOkNGiFFLPxdsCS4dLw7KPAJaeoYTxpOZGDC45PHqESm9EN1RM0ysbmjNG0
	 MkJ4OvgYW3Mrrh0/WE/WlVigard7KMgnqneJZk7CTtvTwvRufhcwbseBvKtangrRfF
	 yOVnOwbyaNWYVX3yUql+65j2lHLz1jQ/ztUyphWJ6GiGchOsS0Njdi1ou4jVRcsWLq
	 ZjMK/MA9nG8Bg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B297160AFB;
	Tue,  8 Dec 2026 22:26:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E87FE1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CE53B60A8D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aE--G5GTjlXo for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 22:26:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 27596606EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Vu2omL9e
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 27596606EA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 22:26:15 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-71c180e6d00so159185eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 14:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796768775; x=1797373575;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cwBjyJB9MQqhksiloqVaBMVcJzcEo4WPHddmfjgBW+Y=;
 b=Vu2omL9eiOXroB0eQMwZu/UerxFRIDzbX33DeNEESrP5ESsVd73i2V9PZ3xMoSd8S5
 mNXdfTHsf7DzoXDV3zcC3kw4fLw0cEdfPjcCrUkjhmeXiYsasq5rkDJCf2q9NQQsJXTT
 mpCVJLNa9Yw2j6WmxVoC9JlSxumR0GhdIfcQM/qSBKk/jFFXwjP3/XXf5B+kA+mREncj
 5SDrI8DJcAiXo5OlO75V/JfGARAK/Q35MSEtRZnI9kljdru08mCEAuGcKP4ihlVsnK13
 /G1jBJbjosdU4KfRZ87fSxLKT+SvjZvETsTVdChbfolujzf9HHlz/3/++Q5JUUcKAGh+
 Erbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796768775; x=1797373575;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cwBjyJB9MQqhksiloqVaBMVcJzcEo4WPHddmfjgBW+Y=;
 b=0/e7K5kgJWp9/kY69N5YzodqXXsXGCW3RJsKJtD/88omQ4F8FhHUWmB9WSz40v0a7j
 nblynJSskaZlC2fROSel/lRVJ12vNLDzpsQDC4lfwquLznRfHQ6VyRQ/G/7sSVHY3lx4
 K5sWWZgWonFybj2gQp0UrQEHPFHliF05D6IxjQgyCqqHxznilOIIjTp/mKWHw76Gl2Iz
 5ZNbZgBuWn0EgZtL/iKqMzNYreOKz9zxp3inw0pRv0DqPB+kWDjptc1ot2EB3+DV7fka
 +qz5HEvgcQgLGlvFp8fVp4mA8jAwF2zCvkdpdT4dT96M1Fp9PNNANcIv9sSJlHOP04se
 CaIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGp4zi3MagGIVeib3X6EBSRVd4ybGkXx4Fk4FMa7xacVGhA1BMjgJMq5yvRSQ+sA+LIotJdNhk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9QBgHuEVa/rZxaZ8+AuIvU8sv9DVPhslBB8ti9FHfn1vND0cjS
 K99Aj4wz2dG2us0BpkWVbX1ofTPtmoL2+NNeOqMOJD08+J+GtsaPzdyDERqU2aHPbA8G3TNsXgA
 sZvrP
X-Gm-Gg: AZFdTZeLjcUJa2nCVC8v+tmcuakS10kdyYQAJH3W2XvG9K/oLhH67gbQPVJLu/s2xIb
 KeeSHXrU+jstJF71bEbNslx5jiMjZEmmpviRwFantv1gpf9sUpcSJJuMnKFoxXcEtskQTkc5pgT
 ZTChJYcn0KZuMxHYHf9kiuJ5UEqaDbhoJ1+TNLaYUTl3+D7qlQzHTeVIiV771JEJbwb+feCLXxA
 cgE3tJiSfGk8XbtgQsdZ2hCP5Vkarl7XyWCqRaQRI/cLv0mln4DnjWcMVIQVfGZ8MTxKHYWqAim
 CKB/6i7KtueLYedIGxgSsWoJ6bgmUTJLYSh161KsKEB9vWpWF7At7wgJn7mWQyUudZoxQLMpwFA
 pgo7H/mYjXTr6nBKi3TFbkEwhM6oeOBoayQBPmxmVc0JRdOtX+uYSMcaQU2PRCjZ9isbA5nL51/
 Ben8tIn2RHADqiikba9QBE8jfG7zf00Xunzy2oqoSp9/BpSlaH7RfhzaQk7PKenPZ6xaLv3HXSc
 zHOKbkFLFtd8ylBvzo5XgOmXak3rzDI6Kyfa3MDDUrQBDIAVy8wXpOLKeDKNj+WyRiVmzZapKgE
 HakEiQ/cyUryXZ6CiYGU5hgRAgtdWZ7YQzj9TgtgOEnDmig/v/cuOsg=
X-Received: by 2002:a05:6820:61e:b0:70b:af3d:2b73 with SMTP id
 006d021491bc7-71c29a4a922mr734357eaf.15.1796768774926; 
 Tue, 08 Dec 2026 14:26:14 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d952067sm381117a34.13.2026.12.08.14.26.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:26:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/5] binman: test: dummy-rsa-engine: make a stub if
 engines aren't supported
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
In-Reply-To: <20261204-openssl-no-engine-v2-3-b93d0d3f1986@cherry.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
 <20261204-openssl-no-engine-v2-3-b93d0d3f1986@cherry.de>
Date: Tue, 08 Dec 2026 16:25:50 -0600
Message-Id: <179676875092.2112139.6232235135316087288.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1197; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=syFQ2CE2/yI5hgNuxL0H155Ob9FF8MWyPbnckzTfp8o=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGIP3tQVLpCuAlT97KuFePY326iZCAS7F1GN03
 b1+VewChxaJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiD9xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AlzIH/0f2rUmE6G0bzNiZ9m4YWubFUDsJldfUWjM0AV1
 EY6Be8vMiFrlFiBt4tkEx0RVB2m0WeULVR63FdrEGKa2a2+K+xBPYny7xUMtUjcBTSGPaIKqZD4
 apOdUhtbtd7EtRmrmQDxFYu5Vz/kH0SD1ByuSDmJiS9U3tlWdyZwJrAgLH56zvtQrXgmoCm0e+H
 rs97mGl9gy4Gn8GxSISYQ8AM19Huvl3oqFFlBbDCrdKyCQB8kJyw6DHqnkJhm3Ti/Xht2dYO17G
 pwW6M96yOAsvlHLc4pNPHZVu4xQAEyJyR/yk9MmychxC90R3rC+1k+S/59QDjMtqY5KmBv2uO1F
 1J+Q=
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Engine support has been removed in OpenSSL 4.x, so this won't compile
> anymore. Just guard the whole engine code and make it a stub for OpenSSL
> versions without engine support.
> 
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>  tools/binman/test/fit/dummy-rsa-engine.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/tools/binman/test/fit/dummy-rsa-engine.c b/tools/binman/test/fit/dummy-rsa-engine.c
> index d163e917a8b..083c5e7fa5a 100644
> --- a/tools/binman/test/fit/dummy-rsa-engine.c
> +++ b/tools/binman/test/fit/dummy-rsa-engine.c
> @@ -6,9 +6,10 @@
>   * OpenSSL can call it with 'dummy-rsa'. The only supported key_id is "dev".
>   */
>  
> -#define OPENSSL_API_COMPAT 0x10101000L
> +#include "../../../../include/u-boot/openssl-engine.h"

Can we avoid the relative include and just rely on the include path?

>  
> -#include <openssl/engine.h>
> +#ifdef OSSL_ENGINE_SUPPORTED
> +#define OPENSSL_API_COMPAT 0x10101000L
>  
>  #define OPENSSL_SUPPRESS_DEPRECATED


Don't we need these defines before the openssl include in order for them to take
effect?

-- 
David Lechner <dlechner@baylibre.com>
