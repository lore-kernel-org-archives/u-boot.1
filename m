Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF140606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NgEJggNj;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H+2jfuCA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07CB6405AB;
	Tue,  8 Dec 2026 21:26:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Op9U7kfQvhMb; Tue,  8 Dec 2026 21:26:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D59144051F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796765175;
	b=hU32MLgLarV59xHzBNh83ljwJpn01DB3kG+lMMN2jI5GbNAQ8Yj67JTc/gdKDD/IFyy0
	 F6/mU+LDqnMo7AUaDj+0sgcj5V8l6IqXITlOHmYvkAgPLh9WJ027E2YWkEDdcBBv+mJYj
	 zHfIUpW3rAsDElaQi6ztkds1ZxwarcqTpnccDMQo2TBCURfELodSWjuNrVsM0wALT82xp
	 vaf8fvkezw8kvaZWmIkkmsu0vq19B/QHc5LVDqSC06Gt7GB33lQ7UnSR/q25ni38gfYyF
	 MboKHmcTSzkp0oEGIQHCUFth9bVSLe+8+CCv06f8rHesXq/f4buWNVX+E0ZTjrgQg3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796765175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pPY9qsOPK0f8nruWwPrsQqsDyyGMhiDSF7Fz7lFEPiE=;
	b=a9zAyoY3Ppj88vdhm1vAovu1umcFTxAygS/ZkneLEtAk3dVVtuTJ4z08OeH8BP4Mvcdr
	 +cNaYvCDVxJJnNiMJjy/h9GlepJVTz0CmT7sW7q9+Zz8R+wkN+jefC5TZLqRvi8eWgusm
	 aWEKWnUw8O9/6cuPLZ3GUuJz8fs428jJaBAjw75Bi9p2vUSi8U0TMOKaLPjxXMWMNCX8/
	 4uxkzysf/g1dKgiaXO2u5fjPZg2vumyzyTieImPX/PGUVLQhkeCMeuYkAfZvfcv3/qhkf
	 BDAoV8mXmdMlE7whnr8sO+mt5X3UCArblCpekU7sHZjVnD9hZibe2Ckm3YhF5Wzc3zA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796765175;
	bh=pPY9qsOPK0f8nruWwPrsQqsDyyGMhiDSF7Fz7lFEPiE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NgEJggNjyRsX/3zonxPaCgCMgELLYWPb+nVCvw3/4ylrD2zfwNcPtl48KOg4hVakz
	 4PplmVle3N9ca3fnNAuHQceRhu1up7HQWRTUqm0PBj/B6gipmAzwmjDCfLC/tpgIxt
	 69zlDc1Z3RVcDAyTFtCCbgaeNeVuFlXdk3EfMm0y6+r8UnbnNwL3P2uNq+dsVTiQAs
	 5cH7IIDoJEDIdDEX9l7HHo45FqDfWK4WwzDq6pBmmJfvDVGxGbj3BwWZvoQlA734lr
	 3CVyziEetxE/ew5qdx2nR5Deu0pJ7/OZMWVZLQzsqptQTKA7BrCxp1RW4q9J0MUxLl
	 L0sETWpxKjHqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D59144051F;
	Tue,  8 Dec 2026 21:26:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 16B1B317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:26:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 058EB400E7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:26:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eM0eie2MNb07 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:26:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3BFE3400DB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=H+2jfuCA
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3BFE3400DB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:26:11 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-71b0d330acfso181671eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796765171; x=1797369971;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pPY9qsOPK0f8nruWwPrsQqsDyyGMhiDSF7Fz7lFEPiE=;
 b=H+2jfuCAIiNakioMnCaATQeKNs6jTGurlTOplrUMoy9RofVFrk4uzotx/9EgDx/8A2
 P4n9Sk70TP2QeY66DLXtNgMJnOlt6cU8bgb6hfb6sWdqW9rqGGu/FW14qyi62IX/BRbm
 Zuqk6VcTK9jy71a31vYi8K7MLL0K7Q4UzSLBos9lT8SDCT82wigi4GrqdKSQgkQVD8EM
 my13Pqx1pUKv/tnaq6iLAukPeRd9qLw8XS1sl213bnDCDNi9NvQOP9l8Gov7bgLrL/Tj
 Di7lfZtNi+uGsRiJODzvn+CeK4n4RF2XLqpdFmwzhWnXjPo3eiMxduDfJNJWmLYmIVJe
 6uwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796765171; x=1797369971;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pPY9qsOPK0f8nruWwPrsQqsDyyGMhiDSF7Fz7lFEPiE=;
 b=fdu9kY8nCSWSxUSX1Br7P8AMBtx4mC83BH56YZpQqS9dt0XOBk/PjmW+fuMRbBKHpn
 ihlfvwPUpd6LoHGreV9bwGc2rbgDOJoWaw2qgBZpsrKv6BeeE4FZiIjiclsKpMKXGeSh
 +CCR2mjy1zleCszyK6+Qryn2Z/bLp0DfwfM7S651tdwBoRbY+qz9X2UTO96V14egmyhQ
 qJN0ML+6cA5xi/t51Q83fretbr5nySdv843lmHUb48uMsFqSUUObH3EH9CU81+G6y9Or
 V4MstSCtVBuKMmZJaqjAFA1S5H4wngT96SB7dVibKA/XL6NwInqsDYmEUpEVr+AhsZtQ
 NWBg==
X-Forwarded-Encrypted: i=1;
 AL+hErGo1FJgfdNjz/49Xav11n+MCT4U4VdOR5mCD0sIl7V8823nUzQN74DuykxDAlka7aANBzCFU70=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z886Ke//kkEhHYuuNmuBAJivoQNdqvITuOyXsE9qcxhdBS9ZIFB
 n9gYQKakvEbp9uQasJ+uRoyVmYTgrS+c3/zUIe8zp8I0A63165hVP0u5iaG/fG7xyYY=
X-Gm-Gg: AZFdTZdM1/mMDgGPYM88PNkPV2d4eO/lz+oi1iS/Mlfq0YEauS1xD0bMPuktYjo8bZ9
 PN9OEgxebeUUfDo9pv95IcMrQkLH88L1rrT1BmND3NzSsaLsFaqu9QHhLFxc1x31fyx2U7F+o2z
 0oQzAbrcSRndWpk5g1Du8onCbulJ1qmxbVnsDtXreFsfmTbhZRXi6Ra8uhyjsxVUKKkZqM17giN
 NnHdCZrn3n3hjKOhs5A4Y3RGWylq+hI4Szqo251Q8QMcEd10rH5VgdJtXHKyWsq8RXrfaJ1l0CS
 yjrj8YmlBMOFesMwmDtfqOiLMY/tcW12ilZ69r7A8UQz2Urusihn2765opDSG9LGR6gmMAfd53h
 cexRMI89d5lPkqQZwE54bCOGINn3rReF5OmPJhs4I5UXV4KbShrT64zDzuvb46XPJ38XSgSBZId
 lOcLdby9Tc/je6UYiokYg+qLK0il60rWjgq9Voa3dmZEqDJVGtJLCjhIu0/LtNH9DSxUYz46rLD
 t6rcahkz5rZf8jmOz17qLWqTxxXv6MA/KjMQxWDdHiZaP6yUX08oYey5QWc141w5pIGZ53LxpEA
 Fix2UtdHSQWaFVd76GB3dk8JzZB1yWmX7qu/aRlRfhH4A9DhSJ9TGGjwj3/Yju44naZxBgfa/bE
 EQw==
X-Received: by 2002:a05:6820:2d0a:b0:71a:ed81:a2da with SMTP id
 006d021491bc7-71c1b030232mr2759229eaf.37.1796765170808; 
 Tue, 08 Dec 2026 13:26:10 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a?
 ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8643d98851csm291268a34.23.2026.12.08.13.26.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 13:26:10 -0800 (PST)
Message-ID: <b5960651-9ade-487f-9269-b05d65484ec3@baylibre.com>
Date: Tue, 8 Dec 2026 15:26:09 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/10] binman: test: verify FIT signature with local keys
To: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, =?UTF-8?Q?Konrad_Vit=C3=A9?=
 <konrad.vite@cherry.de>, Aristo Chen <aristo.chen@canonical.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
 <20261203-binman-test-misc-v1-7-eb7dcb980c12@cherry.de>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261203-binman-test-misc-v1-7-eb7dcb980c12@cherry.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 8:03 AM, Quentin Schulz wrote:
> From: Quentin Schulz <quentin.schulz@cherry.de>
> 
> When using OpenSSL engines to sign a FIT image, we not only test that a
> signature exists, but that it is actually valid. This is something we
> aren't currently doing when testing signing a FIT image with local keys,
> so let's add this additional check.
> 
> For that, we need a certificate that goes with the private key used to
> sign, it is generated with:
> 
> openssl req -new -x509 -days 36500 \
> 	-key tools/binman/test/fit/rsa2048.key -nodes \
> 	-out tools/binman/test/fit/rsa2048.crt
> 
> and when prompted, hit the Enter key.
> 
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>  tools/binman/ftest.py             | 31 +++++++++++++++++++++++++++++++
>  tools/binman/test/fit/rsa2048.crt | 21 +++++++++++++++++++++
>  2 files changed, 52 insertions(+)
> 
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index db3334de1619..985059eaad13 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -8463,6 +8463,10 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          data = tools.read_file(self.TestFile("fit/rsa2048.key"))
>          self._MakeInputFile("keys/rsa2048.key", data)
>  
> +        x509_pubkey = 'fit/rsa2048.crt'

nit: do we really need local variable if it is only used once and it is not
saving us from wrapping a line?

> +        data = tools.read_file(self.TestFile(x509_pubkey))
> +        self._MakeInputFile('rsa2048.crt', data)
> +
>          test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
>          keys_subdir = os.path.join(self._indir, "keys")
>          data = self._DoReadFileDtb(
