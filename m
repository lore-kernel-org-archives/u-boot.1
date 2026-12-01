Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0BC606A322
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 20:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eQ98aj7Q;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nWh0kpOu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A59480EDC;
	Tue,  1 Dec 2026 20:58:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HgejW9fmOODr; Tue,  1 Dec 2026 20:58:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5E35E80E0E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796158700;
	b=SCse7n3JJEx4ye6H4rkoJHxijNd0BjhCx1UkBjUGT9u4qAjLGGz4W8ovQAJjlkpT1uBs
	 V+NUWKhxGOYGAqbf9tFuBVRd3qUeK+Aq+y6PLGZLWxajkeXRdbWPkyM3TMClU1lhGtchA
	 w+LIBMuPpcYZI2wWZzPp2ANYW0un3ZF0vJK9U3qvvjgGuH8knGU95kLPHIXnUI6rNhQ4B
	 Y30+52dsjbT2r5iBYhQ1307baOxRFKyNInE6DEZY7qLDSCySSEYfRmKvHVdMXTtZe6JTs
	 4AoJ+7PKu+KcVVAKQM74A79AsZPImq5c05pg6BAQDIvXF+bjggLrk2KY77nJwWiHOqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796158700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5i/nKclXxKUxyGURo9UccMuH4eMzpacjcvTww8vMWcM=;
	b=Wy/wznBYvP/q/OGIGL/0Hl0fTTIbC26e3lptG1Js/TCFrfrPSc/rfb0PuNs/qcy4KWb1
	 o2IDHHkE8fnqZOxhXLMKtasy65ydjqPtPKkvRo0JgukjgcQKnbf+OAOR+t3iz32ISxYLj
	 iQQhK55G3UFvoKgo6zcMQ4Q14RixpxCGxfaybtAMmeWVDGTy1tLWmE955KLQVWUzp8VqW
	 SY+CY3Uo+9xK5wZeKkTtv0xx8Qv36GvRF8pdzA6f6fhgtzTIBWIeaqccxGlSfaYe2GiBv
	 uHxavRx3iit7OJrxVTlapQ1Y5cxHfH2BQ6sQSb506ixtzdgtM6RxyaD8aws20yOgC7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nWh0kpOu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796158700;
	bh=5i/nKclXxKUxyGURo9UccMuH4eMzpacjcvTww8vMWcM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eQ98aj7Q7UOVYOEjDks5o7QJy+VPRdwIGgjDK6zdiOI5yVOnxAu26FdATKaC1Dyfm
	 uXbFm2vZ1ETMDFbhW7ZFbX27PNW612YyR9JWV0uLfFhmcKz6jCD5KI437sbVgPWPeB
	 SHgOFevYHwQR/egP4Y9xTwNd1Xon4M1kyoB76BEH4CdngLbs7KLkHp6SeFxW/rnex7
	 4zFm38YThCy3S69bb99qftbRvyys/aChDQv6sytVeNaszykERd1SKzbh7AOZKjnui8
	 EJV1bXpOVDjiW1Piw3pv1tRZXUMjZaJQkYO4iKtMvnTf+3hI+85gMv/YGyLhISwnfP
	 RM+tFd/P6MWNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E35E80E0E;
	Tue,  1 Dec 2026 20:58:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A5D07472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8BCFE80E16
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 20:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8HqZ3RLz4TT4 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 20:58:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8705680994
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=nWh0kpOu
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8705680994
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 20:58:15 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-862df509d48so8987237a34.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 12:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796158695; x=1796763495;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5i/nKclXxKUxyGURo9UccMuH4eMzpacjcvTww8vMWcM=;
 b=nWh0kpOuz3IAINS/lAd2d152F7vsdn2iJ8TIadRBpaRJbCT789nJx3MvB7OoM+1Z2C
 k5ECmj3/CGa2v177m6hCvxZzelH8e/QVwlvSfOtyIHCI1mX0OOl3/sSgjcgqrw25ehLs
 T4XJwi0Vf/ZAH/t4We5nDxPl8x9rSJJXcg3UmwBC5RgQAtE21VPxPSwH76UFaCYphYiE
 0TCgfw67WOO18PLvpPD0oblaGlM8tkjOIZ+b2rIpwOdoOVzbYxn3YE4xXl3tgccuRBQM
 m3Aiyia0ARWKIsT0xLYNyOzVTK9rYA4AMj8ecW18qqxIXDSEI7MatgIBUbShuTgPa4KR
 Gb/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796158695; x=1796763495;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5i/nKclXxKUxyGURo9UccMuH4eMzpacjcvTww8vMWcM=;
 b=Lu6M+9AKy9xIDWXyjJlModvHJHuNTHM5onQJM2tnNuuDP0m2zTsg2f/nTIpHfILNfM
 uF+R3xUEz3GBd0Tg1mz9mf5Qyk074hh+nB+0zzsTm6yWO3DUkUnCVHoAJAVhuu7YXtq0
 FF2wOWAmGCofr4jRjhee9oRYK69aWhR7ooBUtZjI0CEC46cBWLynO5sS4eTfOBRprz2u
 RGpMDiv/JxluxvUNwL5bKkuXADynsw0x2OT3m+hJnqSwHOATqp5Fd6LIXnKJpwYbH8KB
 Nal46vY8T8HHeJ0Yfnlefb6RabrhZgS8MkKmppbvCJWrpAvZcK/3mU/YIGZdufeahenv
 na1w==
X-Gm-Message-State: APuU4Z/zHB4/uh0Hrd12pOmw9n7sKlrNq1ifMFZ7wSSGrYmREi5x23I9
 KR18VrxbBl2vRDbeo3p5vmrHgUYpJOoRKKjv2PPbWpt6qYz9uG8omuQRMtdNDJ9QklE=
X-Gm-Gg: AZFdTZdJmpO8p32mtNf17Sdwo91D5z03LWaPzYwIkXNOzyFv6GaWdteuQ8z9gi/9Sts
 uv5yNiqTdSIXP9PjzcSOlcL/9bsHWzICtI94js6bZcigbcWw4N6lldJKgU7tEsrKrUf+G6u6e3k
 h1ekLiRSVECjqIdi+CDLmtfLaRoAXZn14O7lbsNDhOWp16VpoE4o+JvC31JJm45KEOky5HtVVzX
 GH5+9XFbzDrXncl5cOne0IbFhmpSb1e+EukiKp25se17WpPXaruBMsDDChYqKqJ6pGU8qkdS/xU
 SMbobtzVaZMWKm7EmoNTA/y2BFI/NhYc7UYbZuuGq0vnr33Gb/Lmg8yj9N74Ywv5LHEzBCG9hob
 wZ6z4hvqS7fFHqwkSHuhVVpjR8+fDLu6PoUCoWcKMorknPqUL1hCCa6L+DXd70tvI9fNNg558sB
 YRcdJpAd1MbA0921qjksT5xy21GizZxNcLlm1tBV3ZehsuzAtCSDUMaM81rAO5bumNpypIkZ7Td
 DAuakGnkRrL56SfiZoswazZg9rYsqxUCnlhsyY5OiU7hkTAP4GEIj9AgHvjN7nI3fWcdOMyOL40
 x/UTRmUlL4/Cic+s6YYkuR25v6U9R4AU
X-Received: by 2002:a05:6830:2b1f:b0:862:b733:c7a1 with SMTP id
 46e09a7af769-863091e102fmr27591104a34.14.1796158694772; 
 Tue, 01 Dec 2026 12:58:14 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168dd6besm26981603a34.11.2026.12.01.12.58.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:58:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] binman: lz4: Request independent blocks when lz4
 supports it
From: David Lechner <dlechner@baylibre.com>
To: Yann Collet <cyan@meta.com>
Cc: u-boot@lists.u-boot-project.org, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>
In-Reply-To: <20261126003214.3331492-1-cyan@meta.com>
References: <20261126003214.3331492-1-cyan@meta.com>
Date: Tue, 01 Dec 2026 14:58:02 -0600
Message-Id: <179615868268.3054856.17568431727094488611.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2642; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=mYqMvLbvwpDBlg0v8dNBTjnfs41KzJOfAWUTqeODgOA=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrDzTe3F0mAFynN/hR9Jyv/y86IMA5PI0w4hMvq
 xt5hqo9cCmJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw803hYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AMHwH/R3IZC4UMezU84cvfRSDgZw17utZ0yQW6c6N3C+
 7GtUcHpMvzbkiq8vRhBsk7vpluchCyWnlzMN+MC+G1HMtxEKLI1MrpWhwtOqgynp4xY1eReFzcG
 aqKoJLGO8aJCNEuEi9JY2YMEM1IxJrgfIiyZXsRMMPM4ZoH7XuRdLuzKu8PEwLKULs85D1jH54v
 GZz3wUlOpcMkIJMoOYyaBDpRCge+vg1c2sl91QVV1/ppd8rXqUry6BTU/xtErb3lBKClveDl8Tv
 WdnKYyOzOYetWbEBFseMmSDipVCNcHdYmOjjNUKDn0nAJmrRtB/GkRRx62aEAFoSeRAaUofT3d6
 KFlE=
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

> U-Boot's lz4 decompressor (lib/lz4_wrapper.c) rejects frames with
> linked blocks, so binman relies on independent blocks being the default
> of lz4. lz4 is considering linked blocks by default: request independent
> blocks explicitly with -BI, so that the output does not depend on that
> default.
> 
> lz4 supports -BI since v1.9.0. Older versions reject it, but produce
> independent blocks by default: only pass -BI when the version of lz4
> supports it.
> 
> Signed-off-by: Yann Collet <cyan@meta.com>
> ---
> Independent of the lz4 version regex fix in Andrew Goodbody's series
> "Fix 'make check' errors": works with the current regex and the fixed one.
> 
>  tools/binman/btool/lz4.py | 15 +++++++++++++++
>  tools/binman/ftest.py     | 12 ++++++++++++
>  2 files changed, 27 insertions(+)
>
> diff --git a/tools/binman/btool/lz4.py b/tools/binman/btool/lz4.py
> index fd520d13a56..39f0aa6d59c 100644
> --- a/tools/binman/btool/lz4.py
> +++ b/tools/binman/btool/lz4.py
> @@ -91,6 +91,10 @@ class Bintoollz4(bintool.Bintool):
>                                           dir=tools.get_output_dir()) as tmp:
>              tools.write_file(tmp.name, indata)
>              args = ['--no-frame-crc', '-B4', '-5', '-c', tmp.name]
> +            # U-Boot's lz4 decompressor requires independent blocks: request
> +            # them explicitly rather than rely on the default of lz4
> +            if self.has_block_indep():
> +                args.insert(0, '-BI')
>              return self.run_cmd(*args, binary=True)
>  
>      def decompress(self, indata):
> @@ -108,6 +112,17 @@ class Bintoollz4(bintool.Bintool):
>              args = ['-cd', inf.name]
>              return self.run_cmd(*args, binary=True)
>  

How about making this a property?

    @property
    def has_bi_flag(self):
        """Indicates if lz4 has -BI (independent blocks) command line flag,
        available since v1.9.0

> +    def has_block_indep(self):
> +        """Check whether lz4 supports -BI (independent blocks), since v1.9.0
> +
> +        Returns:
> +            bool: True if lz4 supports -BI
> +        """
> +        m_version = re.search(r'v(\d+)\.(\d+)', self.version())
> +        if not m_version:
> +            return False
> +        return (int(m_version.group(1)), int(m_version.group(2))) >= (1, 9)

I am a bit surprised that this is the first bintool that needs to do a version
check. Would be nice to make this something shared in the base class to make
it easy for the next one that comes along, but I won't insist on it.

-- 
David Lechner <dlechner@baylibre.com>
