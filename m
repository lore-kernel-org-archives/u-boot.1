Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930CA606A325
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 16:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k5xfDJfB;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nfvGnCzs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5EF11406B8;
	Wed,  2 Dec 2026 16:45:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 227yy9m7Q_p6; Wed,  2 Dec 2026 16:45:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E5F1405A2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796229906;
	b=QdwrRKBAG00t8wfJS7AJ7lddD6ejNApTHp3xwan8YJ36f7lYL9bAlG8zNv7YrXS6lEa0
	 HM1NmKgnH+tIQdR8ryQcZFRUkEzGgNAF+RvD/QXwouJ5FSY9Atkb6SJHyNMFVrb8lAvT8
	 v5DJE2tXnMEYWXvN9NE+pazKXgU2ZVGfIiW2OqLh70O7dngpn8bKLA67DW5/Imr/RdC1j
	 n7pSla44+OXndHLLsCJWtx5xBZyfx3dY5sdY3v902szFMAQT0DmWG703TGkHW1OSqoxxl
	 vjDNsx9cMu4pINg9rRHFcwpdFJS12gTW01rPG16cpQrTsJjb+jdGhmGHLQVFd9zPqtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796229906;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MIwhoTXin5Er78Ha6qn+EtrWB6xzfKO1bf7S2xMvem8=;
	b=HKdtHunBtmi5V8V+n8iNM3g2W+MWIm+6j5APTcsBXnN2ZAn+IV5ZGRU5MiRUC1vaF9Az
	 oSbSSiXq9lYNZ8/P5OTryNg6aNHNgH05NWjcH7i/bpYjgdrRN5XQseJlVRvzIiLdgoQY8
	 j9eGy/HxtO57jfH1MEjDrsoFb2XpbOU0+OXFHmvffdL4CqcdLF12zwHP3MkobfArEVzoM
	 Cv7lZqJi89DbBkMafI1XfPh3MHe79L3b2VLV343SZ5p25AzzDZWk3zXt/feAV8cwfVj9y
	 qXhOUDmivCYLm3INiDB3v40RhpWAI6zsUV+jGPpBwoRN+jtRPQcdqY5UsJLhJns4GPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796229906;
	bh=MIwhoTXin5Er78Ha6qn+EtrWB6xzfKO1bf7S2xMvem8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k5xfDJfBK7TyQT7/ANjjg1gFu1QpV1M+HGskG7sVRywbUDrlY3b1q53Pb8Enke//M
	 2aC2OSmiIWBdRSQO+SxtOj3kwz4IrKdLN7yinVKzlj7sh2LaESZeoqBArsCt1p2GWD
	 zb1JsgTVp4w6CBpQm/EMjFPJZkjlcyXS9I+TssJOHcrBh1yyjPKPLmj3KhcgjFHzlP
	 FMKRAscusmLb7MuJ5UmKPfP6tKY1qnW5NPdyNq4gOVFox3slA5+Iw2vef3OFxbpyNR
	 kPEsnd5oFnzc4F4lCscPvGMq3AKydAYSaxcKhZgd3yzJen/SjzhNqyDiONDIvfq1Wc
	 sRgonUzMPbmKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E5F1405A2;
	Wed,  2 Dec 2026 16:45:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4938C3C0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3ACD480E48
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mYqly3UjqauI for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 16:45:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A667C80A66
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=nfvGnCzs
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A667C80A66
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:45:01 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-71b47eede22so7837785eaf.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 08:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796229901; x=1796834701;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MIwhoTXin5Er78Ha6qn+EtrWB6xzfKO1bf7S2xMvem8=;
 b=nfvGnCzsjB3E67Eyk47kv8Ihm1C+Q2zfCSdNYH05X5ISGMrMJiMpKb6RsV0KqIN5Vq
 4Y9c2bTHQxULhORWsDYG2cc6IKNP+BrTP9HOOeZLL5W7Nn+ygimlRYU/hoBnGe/VhPQH
 4AgqrS5zUNL1Q6NElZBFsBWicUTXS0tRNb/ziepy4IQrDTw8enNy3+juyO02xE9iHI2d
 w+qWN3EZvfmJBCIMwQ+xzf48wPnYC6sdlMpjo/FB+Wzzp9rT10FP9BlCCusTQ3ST++TJ
 Abw+Enz7wNBY0OyNmlxuaIxcAhBLBTl/KK1KMtqWTea8eO7ucNXtxNJqH793gdO7ukrn
 OX5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796229901; x=1796834701;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MIwhoTXin5Er78Ha6qn+EtrWB6xzfKO1bf7S2xMvem8=;
 b=syVz+2bjIJxMUqC8/Bix/y/8gaV0RBrh/TGbdNCZGsMigIQxJlWZVmKD5Dq/q2ouYX
 Clqn/C2Z8Euuv8+o3kUAidbEg4tl4tDIWjfQgVp1uPsQ5+dcns96i5R0a4dSLefD9mle
 7q/5LIdh6zcHssTikXfdAQLs0iMvWnsGjJ8ypL89pUf0BJZGwB6jCrTI/9qLAoEr2Yql
 aibZ9rF7UnO0ICZvGHcVoHEzlaUBwLnqeNcEIMRCgTyLdDvoPVJhw623r1ojFf4qVIzm
 RSK5HWvL5PKvAguOdGSlshbDm8KUmXxikmn9H9bAwwII3C6K7Ay6LS4rKORV7+yS1Bqo
 BIMw==
X-Gm-Message-State: APuU4Z99iLhv+OrqvZJ6UWIxEd68zfvsY8Bgwz93fW6UXPulu6+EDJBE
 Z8bLCW8kHZ/ttlFJerQUADeSgbEn2aWJxTIQ5BFNaODzNtlS5VJvU+ioJ0AZsXgC0io=
X-Gm-Gg: AZFdTZewg3NBTgfamd/6bJY9N0mlNCECXuB7s0HG8bT2AyWkx/XFGxUWwRAlEV3fMxB
 Njafjn9/XrT6xF9Wd4c40VMp9Fy39Hc/EFq2Ts03V7IGNwAwgt8ND3KpmD6qJ0b8uM7k0qfkcky
 WF+97FR2aIaF85fDrTfk+zAQMaBU55RBkThw3Ei3Otp3JkXy1Ilr57JwwWzkRbzIesF/xYta3rX
 +8qOaqONXkBUg931tXQ2VcjtvAoV9LRQ3uRBe9c3o5kxY+kq40txClaEs3bITYuDKvWeABi8gPV
 yNLd7m7mUAAJo930H00CsO5SjGg+YleMakB98XbvM9hUtB0V5CjS0sfxrPSK7Cb/ZzmdY8BYeAf
 p3ipZn424e4TtRRPlQ8eTfNf8tvLnLSiWOjQGaaNbMqBajvG3Ou5n0I1x774KgZhmvpsfdXcepK
 LC53yS3s2hnMyMpKfGJ+INs8wN+r6dXjF4k99e6jYLLIqgQ02eLKQXoqvSoaiYWiyazUaxP3hHi
 JH5IxZPs3GyYLECVM3kUSLpGdFscah/S/q31QtT2JFIGx9gP7VNAo1+tPyd2vdFn1rLSdc9t6Qo
 4lPpo+POE8RCVDegEs0GM408z5T/OhIHpg==
X-Received: by 2002:a05:6820:4615:b0:71a:d8d7:91b1 with SMTP id
 006d021491bc7-71b391ea30fmr28388966eaf.11.1796229901029; 
 Wed, 02 Dec 2026 08:45:01 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86316910337sm28410747a34.23.2026.12.02.08.45.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 08:45:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/4] binman: pre-load: Allow signing with an OpenSSL
 engine
From: David Lechner <dlechner@baylibre.com>
To: Lorenz Kofler <lorenz@sigma-star.at>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 upstream+uboot@sigma-star.at, David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261012101054.2104707-1-lorenz@sigma-star.at>
References: <20260917065545.1989088-1-lorenz@sigma-star.at>
 <20261012101054.2104707-1-lorenz@sigma-star.at>
Date: Wed, 02 Dec 2026 10:44:52 -0600
Message-Id: <179622989251.3587699.12766789073397900647.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2181; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=AMtpcPRR+Aw3VoyUuVn8GokxlGXx7Z5jQ6G4tyxQi9Q=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEEsEdHt5KUmc+P/nqJqLyFakYbhqqQpVr3gvO
 GeL0GTQxDaJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxBLBBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AeIwH/Rl79ikIWSEed20sHPxCk5PtvZSEUtrRH31RVOy
 9X0k+cNcuRkxh6wnXkRca9Pf9iXfZwJh1bCAxBaP4h4cMuLexAbTOTws5pBf0t8iBHh4BvMFTxm
 ywW9A4YtJj6/7V/GqSa8Vxe8M2GLwGX+yjk6U7fa93tvTIzq5gWqT8OFeIIlKE3X4CbfHLwXvt/
 0tEIvVmQtfN9q3Rh/jqcRS4OGHPKw9IDnwRTC+o7Nw2bIuCavYWM+LBmL3dmypHe9qHnmOiAoQP
 FPO0AjesFBFvH/XmYEcEnONJkPjw4N8SgEJeLdsiZhdEMhOGrd3HGmT60hstNCCOiohlA+47L61
 1Hm8=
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-10-12 12:10 +0200, Lorenz Kofler wrote:
> The pre-load entry type signs with Cryptodome, which has no PKCS#11
> support, so the private key must be a file. Keys held in an HSM or on a
> smart card cannot be used.
> 
> Add an optional 'engine' property. When set, binman signs by running
> openssl with that engine and takes 'key-name' as the engine-specific key
> identifier.
> 
> Tested with SoftHSM via the new tests (both paddings) and with an RSA-2048
> key on a YubiKey PIV slot.
> 
> Simon, thank you for reviewing v1. I hope this version addresses
> your feedback.
> 
> Changes in v2:
> - Reject a missing engine key-name before attempting to sign.
> - Remove automatic PKCS#11 URI construction. Pass the engine key
>   identifiers unchanged.
> - Explain that, when OpenSSL is missing, _sign_engine() returns
>   exactly RSAS[sign_name] zero-filled bytes so binman can report
>   the missing tool without failing the signature-size check.
> - Move the change to the testPreLoadInvalidKey() test to patch 1.
> - Add a separate SoftHSM setup refactor (patch 3).
> - Use one device-tree for both paddings.
> - Add tests for a missing engine key name and an incorrect signature
>   size.
> 
> Lorenz Kofler (4):
>   binman: pre-load: Move signing into its own function
>   binman: pre-load: Allow signing with an OpenSSL engine
>   binman: tests: Share SoftHSM token setup
>   binman: pre-load: Test signing with an OpenSSL engine
> 
>  tools/binman/btool/openssl.py                 |  28 +++
>  tools/binman/etype/pre_load.py                | 131 +++++++++---
>  tools/binman/ftest.py                         | 189 +++++++++++++-----
>  .../test/security/pre_load_engine_pkcs11.dts  |  24 +++
>  4 files changed, 291 insertions(+), 81 deletions(-)
>  create mode 100644 tools/binman/test/security/pre_load_engine_pkcs11.dts
> 
> -- 
> 2.55.0
> 
> 

This needs to be rebased on the next branch as it conflicts with the pre-load
ECDSA support that was picked up in the meantime.

https://git.u-boot-project.org/u-boot/u-boot/-/commit/7f651808b40c8ab0ed568b9d2abca369130180fe

-- 
David Lechner <dlechner@baylibre.com>
