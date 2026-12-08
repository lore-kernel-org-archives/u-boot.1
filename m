Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83401606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S2KwXRLu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fiGkg/iF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60BB960B25;
	Tue,  8 Dec 2026 23:13:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QeuQGaDQ3GSq; Tue,  8 Dec 2026 23:13:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9DF9660B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771604;
	b=iOfOUkg6LqhJ7+trQ0V7C+yXjguA7DnjCPfHrrP1hZaloeBipEL8wF5yH1fsmEeQA+Oh
	 Jr74NISO8OIlNLKyYQvUEE12m5Mqrvkuo9loaiQt6Ns7UINJNnNx2kbEnqwQzeg2m6KyG
	 QxohHoPrzcWcSfgi6loSgU5vlTUlVJaVLBx7WD5yFIbVudi/PAwn5sOruMbU95ATOTEzt
	 BSV/6TDHtgDeetwxAOg+P83kYka7D+brWTVnLgSX6MuVS6E/ZIz8mYngP80EtCniLXhqk
	 /Bk66ZqB8XL0U8tq8ayamJUuxGxshBHWF5vvTEWXWdoUcAJSkhpHy/HGLoRaPNsRRvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BKSBE/aUCutalkJ44/fibzP5BzQwYCgXt+mdnmN7dwg=;
	b=pQHJ3OMsoRPasq5Y5VeVhfF4RAnLRL/LI5caEey/6G22dv7yrCjQwluP9LXHT7q9bWWP
	 cOURrds+8q22hpHVVEdmDmThfBmdR/pP91hfyZtbaX5zlfcaoMss0NENqaVTPoXCjdsBS
	 dgbqSq/eL/ca30jJFtd1DBgF8K68u3ZaBVKk3aIN1ecaurZjpE87S8j6YrgG5llZUeMnq
	 Qr2sug/A1+oY+kEq9XU3FjJT3eQj3j6XTKk/29AwjPtqObBRWopqKvobB7uM3xK+dqlkY
	 eW0tEb4dCmixnHfXUJRv2cBldjNMXsMXBBfTbPGT22SnGot2oRGbg26bycJDP2Z+b2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771604;
	bh=BKSBE/aUCutalkJ44/fibzP5BzQwYCgXt+mdnmN7dwg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S2KwXRLunanG0yzH4+Uxon9zVFN/pMSBds3rPtB+wJn3u5dhXAm+u/eXl8UcnFPo2
	 MyLUttuKdLEThfhiVNlU1cpYxAOnEZqgqEWd7IxC8q7/I2Ji2+Qv7w761e2Cv+WDAz
	 DtGFfXVgRZ1Z7IscbvM15tI0jnwcWeXUYsHgIllGFRVZdAZdY+rKJ0VD0ri87fpOlN
	 E+iJJjtrChCYbXxq8ZEcktcK89BzemFUrt7Mcjrg6UDHwBUJqDxXAfgzpizG81qiDP
	 X0wLTXxqiN/AbG0Da8rD7A591D2bAW1wSmZnML90pmfwj+sk1d7NTdkF8TrAQ8Lt4d
	 /fARcva2BGrCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9DF9660B02;
	Tue,  8 Dec 2026 23:13:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B5B07AA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E6026400F2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jelEedeCXBr6 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 218D74005E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=fiGkg/iF
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 218D74005E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:21 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71bf012f440so283880eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771601; x=1797376401;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BKSBE/aUCutalkJ44/fibzP5BzQwYCgXt+mdnmN7dwg=;
 b=fiGkg/iFNUv/8Sf3UBfT1ema6kt6MTqMMem+IM59Kedkclzz2BwwAjhMynJRerTy+1
 wJIKKa+MhCggyZfDazQyVNQMq+/nTmeVNWzgE4jWZO6cqRh/iUZismmyvADL3UZvqzqX
 dx45UmyD7Egl6ol+Zo+Knq+mPAtuConcT7m4ixSUGqTDrgcexbwnMEofM2ggryr5Bs4+
 6s6QQE4zSi6fZ/a6kt4XMB88+YSnuf+rwO6vZQ9c7IRiRhAksQOqTdCGBQK3FVtmHUo6
 fQY+vBWDilL3xcWiu86LQ2D8PYrbK7UOAfOqdVCpKjMEznVtLlc+Qy/Cv1rmShnrQJki
 ELxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771601; x=1797376401;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BKSBE/aUCutalkJ44/fibzP5BzQwYCgXt+mdnmN7dwg=;
 b=t19bNqVoZAtzGEaB4ZXmH+2NGvh0ja1hN9uuIPoCYTYH0cupz/drkWVIRuRCHJ0yZ3
 nHRWFzBh5a0Lmvb+NOYB5o6vLdO9/CPiQfOHtMI41eKMr7yx83jhBAMdYGmm+aMdr0qX
 w8QA/RtzG7UcmgL7fEQmMR0jh4v+8HLHuPxTx/BD5GTdKUN2fJkaMNBm41E6hC1ioLrb
 /MVgw70Iu9qMYA1cBH6EuFEVWa7yESJfFCNv8mx8+fyHH6jcS76j72sFipNpWh9JECI2
 vdAwxKT33aCbn2mcPMdt3ZxJXSqJ0uKNq3wVi5sCtpsYvyw8Qq6rNtVgTc75peNOUMvI
 Wt6Q==
X-Gm-Message-State: APuU4Z8WUgUrlwSb42ReY0UaRg2IuHplQ+QkHH7XgxSAfsKlB1tc11Kg
 YNiFKH/nQxsw64N2cV67ii3/vmIi16YxZknFMQvLZJS/A8mCnG+XPYLwktd+7Yq526Tw1GEG/rN
 bzMyw
X-Gm-Gg: AZFdTZdzr96OKNSHRR4/lQtt23lB/1qqPqCiVh2kQbC/Mo7Aw58Y4z9JBgxM0JoU61r
 LqQZc0KY4xkeApqyXvNOFv+YM2Wnu9Q+Ms2Si2s1IrRxZrGG+IVGDTkGtMuvOMgJqsWkCd4ITWI
 rPSENV7PH3O8cglFMtqVm3W7kkiWB7/levPeoR9AQMdaiGmBMP5fJgdSQ757FhDHM2SCWuLmE88
 JQLzjYh808WIXTDC/udgrZxwJdCzDERRd0Qd69GEON368Bj2l1Bjzo6Sg327Qs4jUGnOavjSaxQ
 ZTHNq+twmoIDiPnHYQtZrth1LVBlT6CYi+C3KOzZa/sOtW4l43THsIl+rLsXpW7+5DaosN6pPxB
 HsqHWLlhxwaQYCseoIArItTEDxwbs+ew5Wewa/AeMcYIuTPIvsKcQwgTK0YP+VqIYLn0iz4qqHC
 lklaXhQqJ94wW5GYtxXsoCFH3Stkg9iIelj5yZkCpExE1mbPaV1Ty33b056oA1Lbf9H6CmeS+qa
 EA8DABwKhOnutR0qrQJDpSZWObcU0DKMk8wcG5qZyU2KyHQ/9+OMkDhiQcp79+LbIwIBx/ZkefR
 w+0a4V9BJ4MwdpQODizk/u+HUmDZdsxDQXw=
X-Received: by 2002:a05:6820:f00b:b0:71b:cd75:e9f9 with SMTP id
 006d021491bc7-71c29b6f880mr831108eaf.23.1796771600676; 
 Tue, 08 Dec 2026 15:13:20 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 12/14] buildman: Cope with CPP="gcc -E"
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
In-Reply-To: <20261204-qcheck_fix-v4-12-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-12-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152463.2112139.12678250920886257719.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3164; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=GZi47YR+QZaYGfXRZswQnyiiNHuRb/x8+ZLnr8E5puQ=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7smwldaKl5JS8ti1zMXDLJ5sIRmoQy3wrPn
 K/6SfhhZOaJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO7BYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AJtIH/izB6CVxpKGBrm1HCRKu+WGPZ0gCMB0f2Qf5FX2
 zBpQmZPHwp/hwjqDbSMZ3l2gMgtfJubO+Ffuq3/G5BJ3s2bB8g7mlucDd6yf/pHwOt5ysU8eNAs
 hHowubw5HghxB4Rdu5zt8FZm0YiBpSKmCW3hgmG4JLbUQW2ACHT8/zqk14RQJUGXhYSZBDEN4w+
 JHvMHsE6qrgHRkImH9Q4Ur7Fvl2qXzR+D8nutKTUKq7oCupn2Tx4U0RXPBxQAcQbPFFGbpIuXFv
 sxXHx3OxpGFobvPfjB/8YzA09vJEBFLtq8/17T5Or8wLfDWDlVBkfxw3NDSraQ35tbCgkFNRTlB
 N6ZY=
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

> Allow the use of "gcc -E" as an alternative to "cpp" when set in the
> environment as the value of CPP. Accept it as a valid command for
> running the preprocessor and adjust the test to not depend on a fixed
> number of arguments. Also split it into parts for constructing the
> command list so that the validation for running a command does not fail
> when it tries to find an executable named "gcc -E".
> As well as -E accept --preprocess. Also accept clang instead of gcc.
> 
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> ---
>  tools/buildman/boards.py    |  4 ++--
>  tools/buildman/func_test.py | 11 +++++++++--
>  2 files changed, 11 insertions(+), 4 deletions(-)
>
> diff --git a/tools/buildman/boards.py b/tools/buildman/boards.py
> index 5d5d3a3822b..1e871c9921d 100644
> --- a/tools/buildman/boards.py
> +++ b/tools/buildman/boards.py
> @@ -12,6 +12,7 @@ import glob
>  import multiprocessing
>  import os
>  import re
> +import shlex
>  import sys
>  import tempfile
>  import time
> @@ -244,8 +245,7 @@ class KconfigScanner:
>  
>          temp = None
>          if b'#include' in tools.read_file(defconfig):
> -            cmd = [
> -                os.getenv('CPP', 'cpp'),
> +            cmd = shlex.split(os.getenv('CPP', 'cpp')) + [
>                  '-nostdinc', '-P',
>                  '-I', self._srctree,
>                  '-undef',
> diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
> index fce615ba8b8..4122e7cdc51 100644
> --- a/tools/buildman/func_test.py
> +++ b/tools/buildman/func_test.py
> @@ -378,7 +378,12 @@ class TestFunctional(unittest.TestCase):
>      def _HandleCommandCpp(self, args):
>          # args ['-nostdinc', '-P', '-I', '/tmp/tmp7f17xk_o/src', '-undef',
>          # '-x', 'assembler-with-cpp', fname]
> -        fname = args[7]
> +        # If 'gcc -E' is defined as the preprocessor then the args list will
> +        # have an additional item, '-E', at the beginning which changes the
> +        # number of items in the argument list. In order to guarantee picking
> +        # up the filename use -1 as the position which will always be the last
> +        # item

nit: Comment seems a bit unnecessary. If you know Python, you know that -1
means the last item in the list. And the existing comment above already shows
fname in the last position.

> +        fname = args[-1]
>          buf = io.StringIO()
>          for line in tools.read_file(fname, False).splitlines():
>              if line.startswith('#include'):
> @@ -424,7 +429,9 @@ class TestFunctional(unittest.TestCase):
>              return self._HandleCommandObjcopy(args)
>          elif cmd.endswith( 'size'):
>              return self._HandleCommandSize(args)
> -        elif cmd.endswith( 'cpp'):
> +        elif cmd.endswith('cpp') \
> +                or ((cmd.endswith(('gcc', 'clang'))) \

nit: Don't need 2nd \ because of unclosed parenthesis. And can put parentheses
around the whole condition to avoid the first \.

-- 
David Lechner <dlechner@baylibre.com>
