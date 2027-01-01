Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F19606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 04:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=in0yU9zb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHm2FrVu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27C3780BA9;
	Fri,  1 Jan 2027 04:20:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fXcLkTnmSLx5; Fri,  1 Jan 2027 04:20:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8342780BAA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798777247;
	b=bUBk8eeS0sL52bG7tiLsgY5LdJaJ5os6MxJwIXYWd/MGaWKuDBw2IOvGCf7Fihd+Bez6
	 ogxRGYNs+Rb2XK5R1ttWh2RsWD77QFV8985CQJXIqYkncnvewb1HyHkm+zInRJRae7dA8
	 5l6uPPBSAplL7eKHjaTG5sbf6o6Oh/29+7U1o4Nilv6ws37x0u57gKE0nvaVVDg5PAh4W
	 4WwsSJRfPNBYk3B+8tXKh3CG3BV8frHZFMFB5LMQ+OrzgNDSDAFQTiiz1UVMDB0v7bLg6
	 My9fMViM0dZ1xeFJa5E+69SXjqmbEzONAJsUjDkmqhiOSXj+bNVaRRDJlHV/6abGwZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798777247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GzeCjUs8Muxh3jlGNcEdT79i1oODELA9WK0WSne2BZU=;
	b=suim4JpRrw0GuvkuDeUnRpIdDWBSaaf+ugWsY+ovNxQut3eWbra2rjSdRjVlkkTuwAYY
	 EkOkowSowSApexMP6L4JJEPF9nT3kn6FjzgjevKl6nVMXXY4JnxMrnvGs1GT7zIyV4kgW
	 +c2YPAc6V34j2426WXZ4/WiomRpf4IgtJn9xKqGtof8vLB34YITh3ewG04yR7Xfnrz7BY
	 TLcGM7bLbxVEPAiSzCthrsjTl6juJZWHrou+UJx4iJ5FN+2YF8pp/DTGi2h9v/UvzPEKI
	 kcNrAo2eHVQpS9WiwJ3w6TVS7Uued9Sr90t5GHqszTpLmQfhiBl8s1zYulZCB3exhew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798777247;
	bh=GzeCjUs8Muxh3jlGNcEdT79i1oODELA9WK0WSne2BZU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=in0yU9zbpzwKe5BeyZtgCajTkMQS/+CxJLKGlquOeAT+QBhnqwHxLlURrUU+8WZhc
	 B6VX9AqkywoLp+IKBZNkuTbGjfo400lV8lvChkuVr486m23oWGlAREwnwH2Tu9P5RS
	 KF9n8zL5q5+PZ+gPqZnu82dYZgom3GHWnZsqJjLyW7jkd2A0Vp9DxDAJ3srHRBbF4H
	 eb5ItvIXu5JlhGbMBkvUZl91TZtRSp6MPktKpv6KW4yVsnytxjX3kc74YMS+C/3i0l
	 gQrlLtAK7C2NE4NyLLppce3KB1oaaXsbOyjBXxSjMaXYqm25jQBiui/GLASzPM3s1U
	 0rDYVgwjZ43SA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8342780BAA;
	Fri,  1 Jan 2027 04:20:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CDACD7
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 04:20:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7241A606BF
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 04:20:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bJ5PyxNg81-x for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 04:20:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 80A0D60698
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::f36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f36; helo=mail-qv1-xf36.google.com;
 envelope-from=pbrobinson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=HHm2FrVu
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com
 [IPv6:2607:f8b0:4864:20::f36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 80A0D60698
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 04:20:42 +0000 (UTC)
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-924912b2c25so74265666d6.2
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 20:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798777241; x=1799382041;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GzeCjUs8Muxh3jlGNcEdT79i1oODELA9WK0WSne2BZU=;
 b=HHm2FrVulmGahm2yshSrU8Q0UIIJUBoCT42n/6P+fij2YwXVXnXtm4AL+NTb+yku4s
 mNsbiKRQDYgBOuf1IfNM2Ke9Jltwka++2C7s8FPGnyyAro1CzTPFZbT4isrNm8H1i7v5
 UcTEPQ9uZ1Im6t7e105ePm+DHqgKqqCt8GjQjZuKtjdZE/NpH7nbFs7A2LL5dHSEWjZP
 ZYZR1NNLTIQVFAhbqjdyiGDKWDGryw6NoOOdot9SbWuVHnMJ3w080cqZ1M84PFwWjW3y
 GKTugFJZv5Wdo9HiJvSGqAoYdnqWbAnFrzdGihbPsRFZgCVil+HsXBxqtV6+rbnph6f7
 35lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798777241; x=1799382041;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GzeCjUs8Muxh3jlGNcEdT79i1oODELA9WK0WSne2BZU=;
 b=m+3YcCIzcjEc5GLrowuD1cYuy7jE2jJsy4LCTIZiDRVJTB122zClnbgaK5F44f9GZZ
 gQesi5ZMR+tLtzc0iRn44PY7aBHelEYYs5VouSUGXY8SGhJGBTbVMvM8UT+rcbYeuQz/
 ufIrpjvSscxV3aHc8wiVXh/CBWzBmUvDdTuLSfDlEL46mcvUOffHAs5NGHZmqy6VixzI
 MJXU85ceKhgYM6gcQMGQ25e7lFqyu64jIZuDXQ041tKcXz9wW1DQHaJXqo2nT8TFaNA1
 jCy8noQFuriRNAs88WGZ2RafjqavcrKodsH8g4Q34ZZV2N24EjSFX1L/4UR3HMeMqFxy
 wZHA==
X-Gm-Message-State: AB4q+uGDB3PY4AuA/n4igrk8SZo0Z/fl8Prt3OalNDWVDhv77nG4tqLX
 3T1FCrO4jLhvtaqbPbpSAq0P9GobHNppgu6RwT2UYD27rq3plSXNBuyza96z67I2F1BwVMnJr/M
 ozZ0qgTBykTdrrD1r4vohKqfhaYe4b/Q=
X-Gm-Gg: AZFdTZeGh2AW5elduUtVG7oHlb9vwI+WJ8vXP1gpCj9pidlm+MNhVYdHCNskcq9pQCX
 5DavW5ZmUAW+owdKsh+njrgxg8+4VA03qNUjLhJ/79138JSvsoNI5VuqSIpzZSiG18Xh6GHjcj/
 uWFdm9MtWLGCHUUilD52L6ur2m3s5zvV72mtYgkMsWeT7Y2OL9jMsTfXPRY8CZfikp0Ami2LdX9
 TJXy2LOmIl8XK9zLbti/xKuAtC5zP8+tzEg6f5q6y44S3yVf3NaTzriUJOoLVu6r0N6MH+WKufE
 nLzS5AdQEKiIQs9DjAHmoDtRE4MjaWa6PvxIh2U02ZlTcv/V2DS6VzcCdflwPIp+7mOicYisuLi
 bMMR6sSPytGatJsvgwb5+Or5A0JFHyItf4ao+bfTZ6fSEs1NzN6sMN96TIyg8DxRsXGbvltFWzt
 UyTuuzU1vuTGnnc3IxKq+089yVKiIRfdEYSt50lh4waT/KLloFkN/GCPPch+AJQ1NkedGU1/46/
 I2zWlCveJylxIGqlIRs2WHkoNjsRxb0T9AWGAeF4S+UnaF7lZKmggYYHHmnmlM=
X-Received: by 2002:a05:6214:4a8a:b0:921:c284:e180 with SMTP id
 6a1803df08f44-9249fcc1960mr523204636d6.36.1798777241387; Thu, 31 Dec 2026
 20:20:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
 <20261231-b4-pinephone-pro-defconfig-v3-12-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-12-6695bcd44f80@protonmail.com>
From: Peter Robinson <pbrobinson@gmail.com>
Date: Fri, 1 Jan 2027 04:20:17 +0000
X-Gm-Features: Aa3M54r4H5ywJXiHKmFbxp6DPB6S3CZtzQn14x4Xd7noDo1kzv5OrCZOeVYFmYw
Message-ID: <CALeDE9P5ZpEMkqCk+9wMLMeSj1L7OdWcFL6ivgOCNt1BL0apBA@mail.gmail.com>
Subject: Re: [PATCH v3 12/14] configs: pinephone-pro-rk3399: enable the clk
 command
To: petr.hodina@protonmail.com
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>,
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, David Heidelberg <david@ixit.cz>, 
 Rudraksha Gupta <guptarud@gmail.com>, Lukasz Majewski <lukma@nabladev.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 at 19:23, Petr Hodina via B4 Relay
<devnull+petr.hodina.protonmail.com@kernel.org> wrote:
>
> From: Petr Hodina <petr.hodina@protonmail.com>
>
> Enable the clk command, to dump the clock rates when bringing up the DSI
> and VOP display path.

Is this needed for standard operation of the phone? I suspect this is
really only used when debugging issues as a developer so likely isn't
needed in the upstream config.

> Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
> ---
>  configs/pinephone-pro-rk3399_defconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
> index 1abccc78149..880c8ac07eb 100644
> --- a/configs/pinephone-pro-rk3399_defconfig
> +++ b/configs/pinephone-pro-rk3399_defconfig
> @@ -29,6 +29,7 @@ CONFIG_SYS_SPI_U_BOOT_OFFS=0xE0000
>  CONFIG_SPL_ATF_NO_PLATFORM_PARAM=y
>  CONFIG_TPL=y
>  CONFIG_CMD_BOOTZ=y
> +CONFIG_CMD_CLK=y
>  CONFIG_CMD_DFU=y
>  CONFIG_CMD_GPIO=y
>  CONFIG_CMD_GPT=y
>
> --
> 2.56.1
>
>
