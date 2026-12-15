Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C48606A322
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 19:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y+4y9ET8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Yd2Reqmg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D600F60B0A;
	Tue, 15 Dec 2026 19:47:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4IKu1N5OlZE9; Tue, 15 Dec 2026 19:47:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0FFE8605F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797364075;
	b=X6yNcaH0F5k0b6a2LXqQdLHHPMP24r+d0q6u1QapzuT2TZtU+8ENpD41XaWQfET9VV55
	 laVd1rtqozP1Zri0+mfX14htFOxI3miMfAz1akl8IYqz8u8j0Ibtx/SDbDq+UvDXUhIjt
	 24VFm4zMLTrmbte/hpMUgtc5fkA/heC18Dy6Q3cOdF4hvE70sJdQrJUrwCjHYHMQ4zzPP
	 C5cyjDUosodrUpcaDKR+hyzyhDqV2JX3ZFuywfGWOkcDTGlg/vuEPWJhqP4+KUgutI0fx
	 uISddYrqyiIgR2yDSvm7FWVUuMzdELFU3T1A2/SV9mOgIXFjEVTfbCryoHweRVBk4hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797364075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YtQ4taKjnKiRooFFMnO3eKoTgep7XYnkuUwxmw3nY/k=;
	b=ohg3y8uVOtVi9MfoWyhMb4UF85Xq/F/OuDQ0FGiER2ZNtStbiHu1GZVsrd3pfZ51xH0k
	 S4c/8DXC2OakKGbxdU0w6tOPiYBY1kstCO2VFN/X+b87ZO5rcU786e6Z0b5yKy8xKnx8J
	 8aBznNy28KQdcvWSeyNDfXu3ELRdXVWeFnpkBQ4SmzbiFiiUJgh2qEXatJxrKbkwBtNtQ
	 g0lfOlmVLDZ+86M4Ymv+9pASHZyLtnJUEs2sroOFuJP26juQXf27Tn7HmVK1btinKbKuJ
	 Yk2u1Rf8oT1S34de88u7TwlG2/oE09mlrHoVWHXVkv2pAL6lCulwFohicLxPED7YcEw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797364075;
	bh=YtQ4taKjnKiRooFFMnO3eKoTgep7XYnkuUwxmw3nY/k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y+4y9ET81OqKc3xlE9u2EuzAUVNliCb9mwP7pJ9eRrAv0lKd3G4pEyEAZDRJSYomz
	 zTsRCq++rhxkbSFEHT7cCE7WljIYy6COnLHbwHsBlC+8e7aopbycZX5ioG12PD78Vb
	 5AR3bLxxHjP6/s046r3uteOdYM2MWo+4A9uhVTTqm5exn6O2WqHPteAWLdsTEcq4kB
	 dTNN53FyNqyybhyB3pY7a6JdnqFZSUh+Kx3aEr446Q+s1lSrYIUMnizdjSZD1fBzfI
	 ewbA0B6jJfvqHm2G+4xppXwGA9SZtA/I9MAiaGfoP//e+sCRthpLpCIVDwHbmER8Et
	 lKE03FOjdFxPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0FFE8605F4;
	Tue, 15 Dec 2026 19:47:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D949B1BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:47:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CB3D240E28
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:47:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ecggRbMh5uDO for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 19:47:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1379340C1B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Yd2Reqmg
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1379340C1B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:47:51 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71ec031ae62so122066eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797364071; x=1797968871;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YtQ4taKjnKiRooFFMnO3eKoTgep7XYnkuUwxmw3nY/k=;
 b=Yd2Reqmgkd9xu1wVLJbm+2iUKvZ3Aon8f28CuS14GTvBmd7K2Eu9EhtvdqNDMI5hjL
 AsacKQGp4B9u1Phxe8Wg0slfdZ762AyTUIbYrg8NCMaNOcGvXtSViHAkGfcUOlG1Parr
 igR/TVC2n6Uzm+JI07tFHyMsVEv4Z6dX+z5d6MhWdCF+X4rQUdY1jlMqkTHcs+32yDIm
 J+VJScgBucX8/9bKMw19Vj/bQLfzeV/f5ODPIO33sijojaa2PIl99c7fBZvirbBVJ35C
 ezrXLU7WCRkFpZtotMM3OMaAfBtO+uP6T8oehjQ5vtS0jEuWEIV/ZrpFBpcv92YwViss
 sSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797364071; x=1797968871;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YtQ4taKjnKiRooFFMnO3eKoTgep7XYnkuUwxmw3nY/k=;
 b=SseHfiXRN7gxudgWMkjUxNM6XdPnPKVKZNaqAEem1DJAHwSrTuyUUTgZcOiAWNvWaI
 E9Nsb8OWb7wdU/z/Sw5Ofgr2yELj4BHt5yru6qEkLw7rws7KpKdiVQKR3WXksdEMDWrn
 tU5jPvFqNzb/Z05ew9CWZlsHWu3DrGxeInHTcDGJKNUOXQjm3odbXtbzRHTGs/Ba5Ws5
 +YvWO2g9AqOgEATwmXqApN9MiY4ZR4O59VT5cxIOWv2SzyU8XvKMrRvD/Mo2OeMzy4CP
 biw1kRp7JA6mb+s/9MsYEwiIX84JO+VhyJyu7Q4Ndu6T2ZUWklg4UpCPez4PBFxeCFnp
 pFng==
X-Gm-Message-State: AB4q+uHOQoqBWNXOQe3/p8YBGs5P8o03w/aWNjLAzz5EqkrJ7eUJEoZ1
 c1owvY7GXiUaDaSPU786EHA+66hh0yyc1JaGFRAG5D7qoYcnT5sTB+BUvaJvnJvy1dzYMjmzx/j
 H3yzJcSM=
X-Gm-Gg: AZFdTZcLjKE9SgkuFXNg9iz6ltO/OgS0jpRgbYKfSjbG6scyzKDExGMDToKzoDI/krg
 behyrgbL0Yx7mEq9GaU9Y8zDo1dAMs2vs7SnKtxJFj9OC7jYrnFtPKjd5vsfOaBiHCRY4WRoiNP
 i3ekYaVf8yVo5YDn1Z2nkFU7D1y1YcSn4P0AYaZSqSL7Cv/B1TNW/PFsJHrmGN+XkB5cA1aKmyM
 6/vFFYYJP6CdhQaeF9bIJ5aBot9bAyEPoZ4tXaMCnA7hY5/PRlBOjcxhuvfqeCYrahWKVMh765e
 LIFoO8xyQ8I9hjh3CJT9ye+HMJMNg9Nq2rS9elkyMPk1ARwuB/HbFa+oXaVKI0VhkaXsQCym3ej
 XG8oHvhCjktTVfQ4lIo+h1oAuKDyIRmHlr47VB04qbyMTvPjKpcoKC1MfyWv/LT+ZUqC5d6EIm1
 o8ERXs0fvkMbGsavq8IxsreOp0mEwRhF4GM1yikYf3hsGtGUGfUUsxBfKy232V9iF4IlymOpvpU
 y1kj7Td4IaYGVcPtNMjLPZwcYqgQ2NyoEzuTsb0uyP/LbPxeN5QWQhyjg6wuQ1ghIGbv1DhT/J4
 po79VmlaEIFkOvGtnKYOeqrbGxAmbtjgEmXcVOSEWO/f+CBcy9wVsZw=
X-Received: by 2002:a05:6820:4df9:b0:719:1803:3134 with SMTP id
 006d021491bc7-71f65a6f345mr168413eaf.17.1797364070843; 
 Tue, 15 Dec 2026 11:47:50 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71e01122e7bsm1665080eaf.7.2026.12.15.11.47.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:47:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] binman: btool: bootgen: support the zynq architecture
From: David Lechner <dlechner@baylibre.com>
To: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Cc: u-boot@lists.u-boot-project.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261211-zynq7000-signature-v1-2-bc41c11c41fa@bootlin.com>
References: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
 <20261211-zynq7000-signature-v1-2-bc41c11c41fa@bootlin.com>
Date: Tue, 15 Dec 2026 13:47:36 -0600
Message-Id: <179736405685.353028.17236827177305965798.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3019; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=uyuftSaIVbBIH9CppJzIGqWOMWhhjZfbny5s4WecgK8=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrIZlb9962Od5O/6hskIIATHUqPmegj/bSxVQ0j
 o0zfE8agViJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayGZWxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AwXAH/i9WTOjfnLlBmP3L7Ok7hY67n7N/ryLsXdIR9VH
 Bu8crbaHkGhfzebN0PGe5CH0jf3IPrLXi11vQAaooRO02bDFTiW6UQ7jyxOBTjcmymHUmr+HiDZ
 7xGKklhAjdOMAezPRFIV3gxmhQiDL3TO29VUMYicAzBomc0gQYCWkIH+cOa/286LWuOrujdS3tY
 aCz8EXEFDzwfjzyVmWczCUz4q3LkX1h1hTiWF5UL3DolyIivF8trJrXUhpSbzbYbt4KO8nfAmb/
 ALvCX/9iuA26lM1T4Z6lPeLxq1hHmyjVj0EtV668jkeiGDn4gjOARMOBAkj9QYHJRviqh0PP40v
 +jBE=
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

> The bootgen bintool always builds a ZynqMP BIF, hardcoding
> destination_cpu=a53-0 and a [pmufw_image] partition.
> Zynq-7000 SoC doesn't have a PMU nor an a53 core.
> 
> Create two different BIF files depending on the SoC (Zynq/ZynqMP).
> 
> Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
> ---
>  tools/binman/btool/bootgen.py | 19 +++++++++++++++----
>  1 file changed, 15 insertions(+), 4 deletions(-)
>
> diff --git a/tools/binman/btool/bootgen.py b/tools/binman/btool/bootgen.py
> index f740381b704..ffa0ccd89da 100644
> --- a/tools/binman/btool/bootgen.py
> +++ b/tools/binman/btool/bootgen.py
> @@ -48,12 +48,15 @@ class Bintoolbootgen(bintool.Bintool):
>          the same: load bitstream, bootstrap u-boot.
>  
>          Args:
> -            arch (str): Xilinx SoC architecture. Currently only 'zynqmp' is
> -                supported.
> +            arch (str): Xilinx SoC architecture. 'zynqmp' bundles the SPL
> +                together with PMU firmware into a signed boot image. 'zynq'
> +                (Zynq-7000) creates a signed FSBL/SPL boot image without any
> +                PMU firmware.
>              spl_elf_fname (str): Filename of SPL ELF file. The filename must end
>                  with '.elf' in order for bootgen to recognized it as an ELF
>                  file. Otherwise the start address field is missinterpreted.
> -            pmufw_elf_fname (str): Filename PMU ELF firmware.
> +            pmufw_elf_fname (str): Filename PMU ELF firmware. Only used for
> +                'zynqmp'; ignored for 'zynq'.

It looks like more than just this one parameter is ignored for 'zynq' (fsbl_config,
auth_params and keysrc_enc). Should we document those too? Also wondering if we
should just ignore them or have a warning or raise an exception if they are given
for 'zynq' rather than relying on someone reading the docs to find that out.

>              psk_fname (str): Filename of the primary secret key (psk). The psk
>                  is a .pem file which holds the RSA private key used for signing
>                  the secondary secret key.
> @@ -107,7 +110,15 @@ class Bintoolbootgen(bintool.Bintool):
>          _auth_params = f"[auth_params] {auth_params}" if auth_params else ""
>          _keysrc_enc  = f"[keysrc_encryption] {keysrc_enc}" if keysrc_enc else ""
>  
> -        bif_template = f"""u_boot_spl_aes_rsa: {{
> +        if arch == 'zynq':
> +            bif_template = f"""u_boot_spl_rsa: {{
> +            [pskfile] {psk_fname}
> +            [sskfile] {ssk_fname}
> +            [ bootloader,
> +              authentication = rsa] {spl_elf_fname}
> +        }}"""
> +        else:
> +            bif_template = f"""u_boot_spl_aes_rsa: {{
>              [pskfile] {psk_fname}
>              [sskfile] {ssk_fname}
>              {_keysrc_enc}

We are aiming for 100% test coverage, so we will want a test added for this new
branch.

-- 
David Lechner <dlechner@baylibre.com>
