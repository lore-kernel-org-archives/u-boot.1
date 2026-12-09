Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3D6606A339
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 15:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JLp9Pf66;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CPbSGk/H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2021404F8;
	Wed,  9 Dec 2026 15:14:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0-LFPF-fanHS; Wed,  9 Dec 2026 15:14:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2E61A4054B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796829247;
	b=SedBJfFolmBS0zJuPjob5sjNnF6l68iCCdQXtNOcrXdMUcIrOkHvyPq2bc6XvS7XxCXd
	 p448vhrAqDlZ5pTtPYI8iz2u2oSJDH9IncsNE5x0tNeJPu+zwoXYUNh0h0oMpk6pjTu0x
	 yco5vKwd+59ZE7QsdOKEkaZ0zLePow1lrwbkxTU5faBodvwBU5i9OxsMHSb1Jqt48pAAu
	 SwcUcwXKe3Lc8qj0Cuc1Obym6wud5BqKCi8f53AVrfbyivM/nWCRpvO5ayM4yC5wz573y
	 NT6FURam0ZkM3aH7pDpafnSID1xE/dykSKHWY3Ef9oWyF0ghgJTByp7oqNh7tQsxN8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796829247;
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
	bh=rDR2E9bjH9WZc1Sr+eiMhf+Ow2VG3FF292qGNxFILac=;
	b=MUC6nC54/cN1BGKJoKgnIRdUJJK55YgseIyQh4Mqs8Ljz06PmynMXM7lp0jGEHRuSGmr
	 MdbddyCsglfHXegHMGamJyJ4l8rqzNB/R/wJLSUld0pOp1zyMkTFpv++/6puyk1uTCfaC
	 usroipjNyg9US7CBEgYcRjmG1tHA1dSSe6zI4TrLz/te4JZvZbpusfn+19L4/6b/QoUrH
	 NOie2WQD2y4Cpjwe0/wq44y11oVtEPq3crZTp+WYuOKmnXTRjHQvH/Q3EA9lnSVOONzYz
	 Rev8tHgzg37aZENHThIN8KLuO2UfgLG88th8x8Tx4g9jdl6PzUIyYTGBBFolRZ2f42Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796829247;
	bh=rDR2E9bjH9WZc1Sr+eiMhf+Ow2VG3FF292qGNxFILac=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JLp9Pf66OH4nZCydvjwadhPsl6yflFWA75+RYlie/btc4MxifanNaqM7cgXq0csOm
	 Moxv9VGfgmnA06rRS+rMOKHUIgKYozz94P9jweFDt8K5lMe+TpOG7tMss6KX9M1q4J
	 lrkdenbTD6ggmiASnI8Hngvt3d9jR1GzHsl/YE2QflCkgCeiLcKZteju37AcMRt9bd
	 ttY1wd9x0jF3/TLaqXTAE9R7jzmkWXYyIvLAode90fCKGtZYf+jyXrdeu2XwP5IB3p
	 e4oFxtWxRUzGrooGcWay2X6lD3jPtRQnSCwipymcI525dQ2xT4K3zOktvgAOXk2Bho
	 Nk5GfsVkyS9gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E61A4054B;
	Wed,  9 Dec 2026 15:14:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D0CBF317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:14:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C2F3C60877
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:14:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7NaGd3aLSxVI for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 15:14:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E98A6607DC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=CPbSGk/H
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E98A6607DC
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:14:04 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-71b945cc4a6so652880eaf.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 07:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796829243; x=1797434043;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rDR2E9bjH9WZc1Sr+eiMhf+Ow2VG3FF292qGNxFILac=;
 b=CPbSGk/HNT+MIkh7mryPf5Kua2jZfspLqcVw8hGMDYazR5sbyVXFftf6P2KMlWA+xq
 Fn3ryHwEvqc1B4eYl/t+H+AFLgNeCP0Vhiczo7M9i6heJdty59O8XvH09gdu1O8cb9P6
 er9rD0CMF9xkf1LlwNBbiprhpxziqXYHnm9/BtX5Oy7JyC7xzXhztj9WwcWVIFLJv8vW
 DNJjU+1KkDtxqTSjtBPcm26rQmBdU7OlQKutM2ksFguwpeWjCNbAwEHcNacmSB0120jJ
 kNboV34afEVp6TY+iPsOmV8EmsrAVMEKGBiKmxqU4lY/f565V0tkJYkpx0Izs8lZ/8pk
 I6FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796829243; x=1797434043;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rDR2E9bjH9WZc1Sr+eiMhf+Ow2VG3FF292qGNxFILac=;
 b=kButKPUX5603iLp84BMXxrX20Mzc+JRf+nQh3XDz5STWc6TvcKdFEbO+MILe+AuzpA
 4cOrVn3qQxTyuIv6d4fEfC2DVH9rju8yhUFVMrzAUegDzvNB8fXmQBAYzVIVToHI3Ic2
 GuzHPf4QD5tNvaSgE4xn5wQwP5R9JKaUrgE768f/xwqLVtbruDjPINM1umSECIMRqpT6
 OSRDyIgwk8aljX2wH4ey75PBRpx9oAX83i3JvhE27Eaa5IrRK+yIGslTGb5P/Co4FPWz
 0x0VtC61nn8y0bAtuxic3h8dYDbKRlezrIRWQJn2S7m5RrNj3Zg37ddi3GJxcxZXXaSl
 x+dw==
X-Forwarded-Encrypted: i=1;
 AL+hErE4Vgbgig2AvWq+yxpzOQ3NLaTB7mEXiHnYennW54Vct9c+VmWNnW9VQrXnMkqiKgRHMi3MADg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9ZcMDrzIOx8vlw11ZcMFFVQcQEQGGLEGphuiZGgGGsh3gpCPAL
 wQuuaH7KkRqmrD9XdZ9anjzz5YtGCauP5AqwF+qRP16/lASVKd1gbdjVStM1MhecbwR+WNDR+rR
 rWsib
X-Gm-Gg: AZFdTZfQAH+JaV449m7aKbH1jKaGMBrZHJvFvZDDT/J9loWuNvM5KK8xi9zAstoYN8L
 SL2YK0xH3+4uzS8ofUajH4RDpsEqwW8pN5rKxu0vsduugpVxX/BU9GHfTdy/7VS2eelXeOoOPxv
 7YEqi+Zkd4bHTw9krI8NydItuoeh5bjGI9oBMlQ4sFDG7pcXIMj3U4/VU3Z2t6CqIzY99PWaTC9
 wIpUAiqptNb8K8IYpvzqE9UjZrNQMCXkEWAuotwq2Zca/mTKdnEECqGKIkK/I9oQh2R2kzivd8u
 Q3z7T0f9yLII/3eKBi13Zpith+Wj8UP262xWPKfaeYa9bmJRMC+U7gDRTGh7DPDyq31hq+E7q7O
 GxnzvuZoNTgRZDlnoz3RIjydMfPaTwtRtFFs3frFCRduXcTAmMLeIstZzYEpcb1llogUDGf3NOg
 cz/nDL5i7KEbFiD3vLKGD2JgjShIOPeeWyIo69mX5EGFQpbSKO779vZVJXcjrOrIoxxiqM9Fe/i
 CxGvoYDErqWbWrpCBhxbyxm0OsJmpfX3GPR4buv8sHODc6MG8k5GNNdIYgefydUSNsMn2U8NdAh
 1ZrSJS17QP9Epdq4vvkW/fHkHK6Kze8=
X-Received: by 2002:a05:6820:1692:b0:71a:e7ba:8aef with SMTP id
 006d021491bc7-71c29653742mr2405613eaf.13.1796829243062; 
 Wed, 09 Dec 2026 07:14:03 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:da8:53d:8309:1726])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2acdb6adsm2620562eaf.13.2026.12.09.07.14.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:14:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 12/14] buildman: Cope with CPP="gcc -E"
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: David Lechner <dlechner@baylibre.com>, 
 Andrew Goodbody <andrew.goodbody@linaro.org>, 
 u-boot@lists.u-boot-project.org, Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, Marek Vasut <marex@nabladev.com>
In-Reply-To: <0302fbaa-3b32-4b74-847d-0136859a2946@cherry.de>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-12-3cdf2e164297@linaro.org>
 <179677152463.2112139.12678250920886257719.b4-review@b4>
 <0302fbaa-3b32-4b74-847d-0136859a2946@cherry.de>
Date: Wed, 09 Dec 2026 09:13:54 -0600
Message-Id: <179682923401.2112139.11743942768092116630.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3154; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=hCph6j6MntY6LU8AjzVqsnlTA+id/u5dGrLSiLDUzJc=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGXAyj3t2uclu5aKXH1Ai9sWMUu8L3+k5i2hUL
 dQxpzQltmyJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxlwMhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A8yAH/RWc2XWMQQIVx/Kr2n8rJ3TZJFTP/qcyoGrcCW9
 pwiEkrzHlZonVDVV3eSFjOXZmdIyyeMK355uO6XDKy+A6UdS/7fFU16+VIW5QrHTIp8CSVVRsu1
 /6FfoPFlA9PEDxPKcSzYKoM6cBuWdF0WvY+ic8fm7v0U+rkyoIsWzrneRnljll9EzFb33j7o+FQ
 3eSB0d9MXRyHNeJ4Ry1RhhjkF1E0qS/r/IQs3k8DQrSzLKEogCjxkgeX2B1H9IiLj1tjcop0t5F
 AwWc663r2O0Xxwv2QszxSQrSehP7ay+A2UvuqyLLHesjKKha16RMSeCfePmQp3683nn6+kTmZzA
 hqbc=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 12:01 +0100, Quentin Schulz wrote:
> Hi David,
> 
> On 12/9/26 12:12 AM, David Lechner wrote:
> >> Allow the use of "gcc -E" as an alternative to "cpp" when set in the
> >> environment as the value of CPP. Accept it as a valid command for
> >> running the preprocessor and adjust the test to not depend on a fixed
> >> number of arguments. Also split it into parts for constructing the
> >> command list so that the validation for running a command does not fail
> >> when it tries to find an executable named "gcc -E".
> >> As well as -E accept --preprocess. Also accept clang instead of gcc.
> >>
> >> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
> >> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> >> ---
> >>   tools/buildman/boards.py    |  4 ++--
> >>   tools/buildman/func_test.py | 11 +++++++++--
> >>   2 files changed, 11 insertions(+), 4 deletions(-)
> >>
> >> diff --git a/tools/buildman/boards.py b/tools/buildman/boards.py
> >> index 5d5d3a3822b..1e871c9921d 100644
> >> --- a/tools/buildman/boards.py
> >> +++ b/tools/buildman/boards.py
> >> @@ -12,6 +12,7 @@ import glob
> >>   import multiprocessing
> >>   import os
> >>   import re
> >> +import shlex
> >>   import sys
> >>   import tempfile
> >>   import time
> >> @@ -244,8 +245,7 @@ class KconfigScanner:
> >>   
> >>           temp = None
> >>           if b'#include' in tools.read_file(defconfig):
> >> -            cmd = [
> >> -                os.getenv('CPP', 'cpp'),
> >> +            cmd = shlex.split(os.getenv('CPP', 'cpp')) + [
> >>                   '-nostdinc', '-P',
> >>                   '-I', self._srctree,
> >>                   '-undef',
> >> diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
> >> index fce615ba8b8..4122e7cdc51 100644
> >> --- a/tools/buildman/func_test.py
> >> +++ b/tools/buildman/func_test.py
> >> @@ -378,7 +378,12 @@ class TestFunctional(unittest.TestCase):
> >>       def _HandleCommandCpp(self, args):
> >>           # args ['-nostdinc', '-P', '-I', '/tmp/tmp7f17xk_o/src', '-undef',
> >>           # '-x', 'assembler-with-cpp', fname]
> >> -        fname = args[7]
> >> +        # If 'gcc -E' is defined as the preprocessor then the args list will
> >> +        # have an additional item, '-E', at the beginning which changes the
> >> +        # number of items in the argument list. In order to guarantee picking
> >> +        # up the filename use -1 as the position which will always be the last
> >> +        # item
> > 
> > nit: Comment seems a bit unnecessary. If you know Python, you know that -1
> > means the last item in the list. And the existing comment above already shows
> > fname in the last position.
> > 
> 
> Maybe the last sentence, but I feel like the first is important (I 
> requested it to be added).
> 
> Cheers,
> Quentin
> 
> 

I agree that the first part that says the args list may have an additional '-E'
at the beginning is useful. I would stop there though, otherwise it gets a bit
verbose and can be easy to miss that point.

-- 
David Lechner <dlechner@baylibre.com>
