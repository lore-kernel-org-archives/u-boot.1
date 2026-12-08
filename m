Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445FA606A32F
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yVQYVyTi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j1rEwu0L
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21FF8409A4;
	Tue,  8 Dec 2026 23:13:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id INV9Keta6S1w; Tue,  8 Dec 2026 23:13:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B22A405BA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771594;
	b=fhbya2DUoEnradPYMN86sYtuLDfN7TXuT8jCSGKaOtbq82IXZZGQSxNnCgYGbTQ08qC7
	 niK4HVPA3q7fzq4hjUjXZYLhp12vF2PfMk+rjKb0CVoJR24lX/mE/HYY37IFyjTL0lYKx
	 fWKp/dDhOh8pXgsMcoM/YpivgeBJTEC2NXHBLYSDRVI/r1pzSFNCsIhllx9YY21n1k81m
	 dvuu1d8ceKWKqFTSmPpkv5ohPcHO+oLg1poV9N8eBNFX1bs2Tfcbd+mbcCSE/xCslvqPd
	 xdruLZoSmZklWb16Bp3ggmrfcJHwJpCF/9+/sK9Ek0o6nlbyQUuqkmSVybqc63YUYgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771594;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=77XS95djUNJ5ls1eBEf9kaMoZWubCBXf1LeLr/9SVrI=;
	b=LG7Dvp8b/kDF58a3vAeltS9Le+V6EBUcZXbcx5f4dh0oLAjy7Ja4/IoRkQTqhpyQK7fA
	 e9WBwOqKcIdeRGBuPI190f+fApfNzBUG8HAkfT6ow5NcPbWvX+IR4obZjIxXEBejlIKVg
	 HkE/r3rlcZesUHn8mgYC/EYO3BchAIsf6bka7aNk1R90CD3MdI7D08RcPxXxNCwMF7mP0
	 3moFFTtbZpR4J4XOnvoijvlR33EOhdIJ5vdxJzdI6qQOzSR401iQbjno2tP7YQ2HASAaC
	 BwH5AH1L5FazeTyfIztMy1EHFUSehAWjYfYACsVJO1f7xrXGAaL2n8P9TvunMRHMzPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j1rEwu0L;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771594;
	bh=77XS95djUNJ5ls1eBEf9kaMoZWubCBXf1LeLr/9SVrI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yVQYVyTiemsjgUFBwMZ+mDBBKi3qbEOtgXH1NGt+3f7BTcLBjvDgYtsTX8HiXhWZJ
	 dThGmYz1u76a5IRiTUAlNzTuG0QuennESgkg0yR/6m3GI5W5222EjFjvn3zq5qN/AG
	 /iZNOA4uYD62Wr5KOvA2E/MhzEYXtd2csMmaZ0J/rxFCUpSAVzljU6Stz3R+/+86VX
	 JJBZEGg222wOPI4Vq0a+jzD1M2XcYWT6vLFUzHyJO2qDpPsmRJdu18jjMkXxwGC9Aj
	 K6NT0Ahe4wDW5TxOGUPSZbLC4q/U8yj6fPRe8rz10rgpgglaA6qlxIoqoWcYKlljEs
	 IGEY2UXPqOhXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B22A405BA;
	Tue,  8 Dec 2026 23:13:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 77C8E7AA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 68662408A1
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rLhk-cVYj4cZ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9FAEC40588
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=j1rEwu0L
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9FAEC40588
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:10 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-716c0217635so503051eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771589; x=1797376389;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=77XS95djUNJ5ls1eBEf9kaMoZWubCBXf1LeLr/9SVrI=;
 b=j1rEwu0Ls7V+qw73fIJ8XLUEufRaoewp5b/vpYFuuoPdC6H39JSf4xgqLMjaPJiyeI
 QrkgTLnzvAt+copkVeF69PoTXqLVttpDVRXCcg4gTsWxlh6BkuyLTUl3FOl5mAQi8fd/
 OUYEW8ylSLR68/lemTAGVXAQMAfoK6A/m4eX0j66m+YWWqMz45EF/R/sFg1+xEPkBu7G
 /5YE7b0uCivsgh8FA6iIjUJMFmsoBLdL9hmzY2SQG2A1y1o+j7lo18glWM9bOLV2Q42P
 3pcugubT9jtKfGTfuYjWrZ/wGZT5R9+P/9tDb2+y87ydqCbrg0bplcbChwaMDbo78T7H
 bmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771589; x=1797376389;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=77XS95djUNJ5ls1eBEf9kaMoZWubCBXf1LeLr/9SVrI=;
 b=uCXpCz3UsA3skbFXxnlftu2+jfekmWFcoelnpP484gvUwSIUHH7Kn11ENh6M5DLVdI
 dDmFai+11RnXqCO3gWr5JsDs5qDz4GaIGM/kg6fQHmD35D2Y0HrIDHUAZ1py3qT+3dhz
 IQahVkkRwZ5WVGQsy5UyYdFDJk80DlEmmVCA+0hMar99w9PsYX+iGKsNFSAly5F4bkYw
 F7xLMOBo188dwTGsY0e98Fm6JqETpWOZSawWHFQCwCdMGCX5sxuPmDN1k+wh9FIeKe1z
 80pBhdJziRh4jSX5vP5ukAQ3hQQLMcomknTPL10W3g8X8Sa0vQca+2P57JwiL3yKIQBT
 hEww==
X-Gm-Message-State: APuU4Z8Gik5UqlPpN0k3Sdac9JT4ActtmThYgaiU5x7lqyT1e84ezM2Y
 Yp1lAcvQsiYpXSaPxGgHpx3D3BKpbKViS7+95aZWvK/TNaYtU3tiNMttJMNXpYkldO6Lm+sBpo8
 d9Q+n
X-Gm-Gg: AZFdTZdaWIXJzFVCc/0DHQ9xT2uof7jnS39QII8eHn2gxfaPTys9TBIuhFu3InlDBVj
 gRLyxRKv2zAUGPO/WIvv2rj1kGxcLH1WKr5R03nSzHRqJ4aNRzkier+IU0hVMalIphazob+165j
 irBAZZGk67CSXryVF+ngACZh0XU86xlHmIS9hdHbUnC62K08QNSwDTLgPVkwsPvQuhg1rse4h5V
 /oOu9IXXOSv9d/LlDuuxsn2lnw2qXJ9H70KvUHnVAAs0yrN+iwZwdIlEY06XBOv/+OIELhxAvRk
 alqRbHPml4t5i/PdlrumKa39PWcsakuGNS9YMWW3hzo2cN+zdv8w3vLmXR/zMVC/SU3UPjXttrm
 2yOsJkofO21p0MOyr+07qXdBVTe9GIe1VfkjmW20GiU2edEevrqrniXYpvfCWBgCsrD3Id1LDjI
 uHM4gCK7xvWUQ1sC7XRQzztKJb54GdsBcD2OW6PPnlkoRbuw5rT2S6IzR5gHcPpVDCDcbqyd5kq
 zBdHG4sjtZF3hjoc38U2GpzYocwwdkEsGY7/0dKIuuaceWF6eUizEC3DHktHV+ar7QUY9wGAOqV
 AF78+YoDP/g4gGfslslrpYaT64sD6jh9kg==
X-Received: by 2002:a05:6820:f004:b0:6f8:2e98:cfd7 with SMTP id
 006d021491bc7-71c2977ae6fmr641904eaf.9.1796771589240; 
 Tue, 08 Dec 2026 15:13:09 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 05/14] binman: Use mock environment to ignore DTC
 variable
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
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-qcheck_fix-v4-5-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-5-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152461.2112139.6614024733589216212.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2286; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=CtS/C1NznlKMJ3tGmJovs6/2PHorb68vqHwbD4kXV1w=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7bCs2ayNRBmc50HMVpRZNbZoWIpMm7sb9uL
 Halei5/ZDKJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO2xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AQs4H/1h5o1HppAf214krJ6LsiGUmeeuP2pBfjB6BjbR
 V3XCxjjapxpu1b6QBAlUvIqQ7JfCkwDj2y5cLQ5KIEGzTB52ZRC4m3Praz3Q0DojMgyY9icr4AU
 5ZPsRAycuzBEzh63HcIEKJgf3xwo4BZHy5TRmTjFm0Uzf9dqbZD+MwaFPjjlLm4PSvSsIMvZTfD
 lqBgLAyy1bA+09xg702ScuYMJT+sh/iLOc/jk3cTdxbtuxZmij90+tur5KCXezaywqj+t+3zAj9
 7rDSoDlyQU2tmh2PJjAnLGHXOx92gpNDNM8HgrbVDrXHigjsGKuCYPzLstI78GbhYbvSafbx+ES
 vY2k=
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

> If the environment contains the DTC variable and it is set to a relative
> path this can cause the tests testFitFdtListDir and
> testFitFdtListDirDefault to fail as they change the current working
> directory so that the value of DTC no longer points to a valid dtc
> binary and so the tests fail. Instead create a mock environment that has
> the DTC variable removed from it just for the duration of the test.
> 
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> ---
>  tools/binman/ftest.py | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index 567ffa96b2b..50fb25325a2 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -7984,18 +7984,26 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>      def testFitFdtListDir(self):
>          """Test an image with an FIT with FDT images using fit,fdt-list-dir"""
>          old_dir = os.getcwd()
> +        local_env = os.environ.copy()
> +        if 'DTC' in local_env:
> +            local_env.pop('DTC')
>          try:
> -            os.chdir(self._indir)
> -            self.CheckFitFdt('fit/fdt_dir.dts', False)
> +            with unittest.mock.patch.dict('os.environ', local_env, clear=True):

This can be simplified to:

                with unittest.mock.patch.dict('os.environ'):
                    os.environ.pop('DTC', None)

Then we don't need the copy or `in` check from above.

> +                os.chdir(self._indir)
> +                self.CheckFitFdt('fit/fdt_dir.dts', False)
>          finally:
>              os.chdir(old_dir)
>  
>      def testFitFdtListDirDefault(self):
>          """Test an FIT fit,fdt-list-dir where the default DT in is a subdir"""
>          old_dir = os.getcwd()
> +        local_env = os.environ.copy()
> +        if 'DTC' in local_env:
> +            local_env.pop('DTC')
>          try:
> -            os.chdir(self._indir)
> -            self.CheckFitFdt('fit/fdt_dir.dts', False,
> +            with unittest.mock.patch.dict('os.environ', local_env, clear=True):

ditto

-- 
David Lechner <dlechner@baylibre.com>
