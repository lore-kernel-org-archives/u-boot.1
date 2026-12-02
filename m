Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2968F606A33B
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fwyVWDnT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LnYPZePA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A543607E2;
	Wed,  2 Dec 2026 15:38:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eJi_zUi2fdTI; Wed,  2 Dec 2026 15:38:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A86D9606F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796225894;
	b=pa6vgVA7g/J5spqbdojua+d9khFoy1ZNY77ANVNymxO0Vp0YVSFMT4O8zFP6lisfZnzt
	 fo9ADrCxMPX0DuJ1KZGPSs39SJeBhXgD6e9maEB+OaEEoSQtb7K93iU7dKVqmSqwg4l9O
	 s1pDP8d1l7XKMnhpiMI2etBKipXwt1Gndk1NwbHqjrUf4YK0sN+HxCfewkpcZb351FdhP
	 bSimuwMQayvF8QSn/9ggJ6FIcGsN6grtRolA0wajk31JrUSBkCIRGjC3u3As0DEKc3O4d
	 wJLqyn3GG/9vHAGBfQzfUqsEcx5wEdNwPmyqqa3vs2kPuI5SFEz+wVbw5jHQHzJgvvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796225894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Q68uRzlUi8zOGGb2ZNAxq6+L0sbPYzkJI5VGf9zvTX0=;
	b=Jf+ehKnyGktom/qlrZuCTUhdfdzxjnK1eE7VjqnfTUK2VPStODFPEkGgJApq8n3ubpOs
	 BlcV7aRP8wnt250OqesOT+h3ncvGdwRUFvg3tY8Ib4gInihY0QNjGRWAhZEBWG05L4PH/
	 JO7pWIlRuZkNp+/CQjijT5q5FUfutfQdJ5tiUkxxfBX/UbNvdRRQ/4zZKMm7Kr9RwXoSi
	 qRBK6X0jjgnfe37hgTOFGrc6O0dPEpDoYID6AQbclGz4K187bsTIGJ7uowopSo1j+pv0f
	 3WDzKH81NN95FJrI9IU7rBxXjBwMhW/Jt8cInbCujFjBFKANJbUKlaHwKazdaeFRXkw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796225894;
	bh=Q68uRzlUi8zOGGb2ZNAxq6+L0sbPYzkJI5VGf9zvTX0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fwyVWDnTPD0viY+h1OEB7TQS+szx48pS5dFBZX8WGZNFZ6c4bYm0lxw0sBYQh1djL
	 4VV+sx3seTsRhMzgtSIpP/MkE6jcmJSyBHoXw//KT+XXDhwVftU+CLzSFMijBdGIng
	 tGosVLUOtYkNLnr4gYc4gqY2E9kVMz5TuEXb9YdpGI+WHLlfdk7u4R3BrXI2+zXao1
	 goFHUKtDqC/JhveLDIMEZWMMfBuiNWMrqgodqP5VYjo2etKRZeDVsRJdBva/j2Exne
	 W+585hG+TKJ8NX/fM05wO/yz+AXxNczPjnj0OuIbBb6E3E0+hBHlep/5FwI4eUNijN
	 TYbQVTsks/9LA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A86D9606F0;
	Wed,  2 Dec 2026 15:38:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B1F544C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:38:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9807B40346
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:38:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mfAIhk_8FnEO for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:38:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D5A0B40248
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=LnYPZePA
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D5A0B40248
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:38:11 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-71af0656bedso8064032eaf.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 07:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796225891; x=1796830691;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Q68uRzlUi8zOGGb2ZNAxq6+L0sbPYzkJI5VGf9zvTX0=;
 b=LnYPZePAYfRNaHXIz8lHDtY0W38/wFJiumBaPHRPURiScx+F3Vmu1vwzJKxPETAEcR
 aSjm1fO/clU3brJ17Ke5rigVF9HVrravfllUk269SthhwN5uo6lwLacBSwlxm441JsD6
 GKmtsFGN/27HSG3GoOYv9unNLd4WP1CUBrZhX8HeT2SVx5QkFR30N27Bg3+ZVPpV29hq
 nww9qmgj3WZ15/CTXBUxCuFX8PHPWNL+qg2cG4VMGqNTZ5SGrkcSnH4dIDITYhICUSJF
 39FKhLcfFjHmg5r3eYRiUWiJ9UVqJsFOZftouSyYdRG05X0fFD6i98KhXSPOTGGKyxqC
 +Xug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796225891; x=1796830691;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q68uRzlUi8zOGGb2ZNAxq6+L0sbPYzkJI5VGf9zvTX0=;
 b=sTFvvd9y7HUDvzBve9RU5+sDMU9im9kaXfT3TY8UkpmCDvBTVBqBsfjMGISBa8mekG
 FCBemXrK2nD/9fhdJ5xB1VZLiv1o+SlPVZLl2NRphShnD/QicKVU9go5+dL4NYISgwBm
 K0Z9j4/dryNnXg6vYMWnARC1oXieN9KNTTLWGGmRIe930QYLYnf6qRgPNX2Dh6VLiHqv
 GPMhJPjcligFR/yf+zCnideYkNdXRPnWV1VX3B4GDFZR3cdvaXHXmijF/RvNYm12OmFq
 Jr2KJ873NgpJgROQ7IG16dCI8ndVExgh7dWUlmrejI4kGNDtb8+EIbrefq73taIEOEa6
 Wmcg==
X-Gm-Message-State: APuU4Z/2tEKBCieImsqZDdTTg+cFhYpxYeSKJIpC38GiAvUgAwCWO9or
 CZub1QFJ7lhOMI5j4wk8d1WWAmedvRS3qSit8linB9zVWYeP0pOqJ0AO5VvW+ejadJg=
X-Gm-Gg: AZFdTZekIGiQmWu92ciAlmvmROeu8JHbv2sOg7Y3KXJprHc3xjy1fVG++hPJqEBVLRn
 kDwACG6aPunj/1yjN0NCrb25BJeh97H2ttyEOp3844DUb395aJoJ7S0y311dShQbTHtVIIGg1ZY
 V4LDD7vXJi9AHbiwBilEoJKd2SV1JVaPYabnXggzbTyR+IbnEOBxeDFgW37gtiyEnFROUj7rlfU
 dujVZnC9yy/flqpDQpId+EdB4HtStBvdlDhTdjDnhFsnJobykqONetqQMLx/qKQIcyUffiuwM24
 5WT5ug/PxnMkRtj4Z4fIWiJFJJeB5pM3+9nXql/j7hbagrcHzLJQ+JknDCY2LW31984x64YzCmC
 ocN0o9RfCdwciR+B5XLPdee4AwtaOVt/SVxIauvaGsAgkFoakB3LcPNQG/irPtDLGPWB0mzkPeF
 1kXzme7ZSJm23MyEXDhD0EJd8B5QobL8cIU2Y4L+VsIE/e9FdGUYNMeD5T0sJMLnuPuDMw9v7v6
 O6tHygG6Hye80ew1mar/2/9tMty7jmjOF7E1946FI52gPZCKjEjNvXGbr2eeKUaByKVOoTrpEj3
 rUUHS/evT93Okiyjfa7BqirJAIOcsE0hHA==
X-Received: by 2002:a05:6820:1627:b0:71b:bfbd:c632 with SMTP id
 006d021491bc7-71bbfbdc7c5mr7804489eaf.13.1796225890706; 
 Wed, 02 Dec 2026 07:38:10 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86392f8d28dsm13631044a34.12.2026.12.02.07.38.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:38:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/4] binman: pre-load: Allow signing with an OpenSSL
 engine
From: David Lechner <dlechner@baylibre.com>
To: Lorenz Kofler <lorenz@sigma-star.at>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 upstream+uboot@sigma-star.at
In-Reply-To: <20261012101054.2104707-3-lorenz@sigma-star.at>
References: <20260917065545.1989088-1-lorenz@sigma-star.at>
 <20261012101054.2104707-1-lorenz@sigma-star.at>
 <20261012101054.2104707-3-lorenz@sigma-star.at>
Date: Wed, 02 Dec 2026 09:37:51 -0600
Message-Id: <179622587133.3054856.10577356328358379699.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3552; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=zVVKKIwp8u29SEe45ZPKbdz0DreFYmeHvSus1RuUo8E=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEDtS1k12A0C2NkgbVgFw05tpyrRzM6ghBOOc1
 CX/QRg8otCJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxA7UhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/ANxwH/Ax7CG0f6lAzAGSaDBYzZJrIOJjVJYTcfYLRqZJ
 be85INMPC0K59hML/Zv2x2/ieGkBR66ZJJXmQf0eS7icMoJ00Oke4VgZlAVQxlfdxuSL0zmDHT+
 PixJtmlQXJc+SxzDDxvZa+WSMIDop1I0hFzVYntu9VhFjDoWCrxvE1Y5GJy9neJqf21k2r9PFkH
 LSLBvAwEiGLOKSWFCInUqNHoIogvgr+RxgJBodHecA3/fwwqKHSbudEnfXSeCJidwEiQe2bnHBo
 6ZFkngR8PSyDn323iffYifV29BEUJ3z/o2v9YeqoO+8QjFQ2ySrIV5t3RBuciy2S7w2vdYSJ6L5
 yjP0=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The pre-load entry type imports a private key from a file and signs with
> Cryptodome, so the key must be readable as a file. Keys held in an HSM
> or on a smart card cannot be used.
> 
> Add an optional 'engine' property. When set, sign with openssl using
> that engine and interpret 'key-name' as the engine-specific key
> identifier, instead of reading a key from 'pre-load-key-path'.
> 
> With an engine, binman never loads the key itself and so cannot check
> its size before signing. Check the length of the resulting RSA signature
> instead, which is the modulus size either way.
> 
> Behavior is otherwise unchanged when 'engine' is absent.
> 
> Signed-off-by: Lorenz Kofler <lorenz@sigma-star.at>
> ---
> Changes in v2:
> - Reject a missing engine key-name before attempting to sign.
> - Remove automatic PKCS#11 URI construction. Pass the engine key
>   identifiers unchanged.
> - Explain that, when OpenSSL is missing, _sign_engine() returns
>   exactly RSAS[sign_name] zero-filled bytes so binman can report
>   the missing tool without failing the signature-size check.
> - Move the change to the testPreLoadInvalidKey() test to patch 1.
> 
>  tools/binman/btool/openssl.py  | 28 +++++++++++
>  tools/binman/etype/pre_load.py | 88 +++++++++++++++++++++++++++++-----
>  2 files changed, 104 insertions(+), 12 deletions(-)
>
> diff --git a/tools/binman/btool/openssl.py b/tools/binman/btool/openssl.py
> index b26f087c447..20e4e16e537 100644
> --- a/tools/binman/btool/openssl.py
> +++ b/tools/binman/btool/openssl.py
> @@ -36,6 +36,34 @@ class Bintoolopenssl(bintool.Bintool):
>              name, 'openssl cryptography toolkit',
>              version_regex=r'OpenSSL (.*) \(', version_args='version')
>  
> +    def sign(self, input_fname, output_fname, key, hash_name, padding_name,
> +             engine=None):
> +        """Sign a file
> +
> +        The key is a filename, or, when an engine is used, anything the engine
> +        accepts as a key identifier, e.g. a PKCS#11 URI.
> +
> +        Args:
> +            input_fname (str): Filename holding the data to sign
> +            output_fname (str): Filename to write the signature to
> +            key (str): Key filename, or key identifier for the engine
> +            hash_name (str): Hash algorithm to use, e.g. 'sha256'
> +            padding_name (str): Padding to use, 'pkcs-1.5' or 'pss'
> +            engine (str): OpenSSL engine to use for signing, or None to sign
> +                with a local key file

I didn't see a case where we call this with engine=None since we go through a
different code path when the engine property is omitted. So I would just make
the argument required for now. Or if I missed something, please add a test to
show how it is meant to be used.

> +
> +        Returns:
> +            str: Tool output
> +        """
> +        args = ['dgst', f'-{hash_name}', '-sign', key, '-out', output_fname]
> +        if engine:
> +            args += ['-engine', engine, '-keyform', 'engine']

I expect folks will want to be able to pass a PIN via an environment variable
similar to how we already have MKIMAGE_SIGN_PIN. Can we add support for that
here?

                if 'BINMAN_SIGN_PIN' in os.environ:
                    args += ['-passin', 'env:BINMAN_SIGN_PIN']

Otherwise, people will have to manually provide the PIN through the OpenSSL
prompt or put the PIN somewhere less secure than an environment variable.

-- 
David Lechner <dlechner@baylibre.com>
