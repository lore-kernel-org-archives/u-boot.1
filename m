Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E869C606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MxmmDdUc;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mbEpjbIq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C760860B0B;
	Tue,  8 Dec 2026 23:13:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pg4BFy9IyXKN; Tue,  8 Dec 2026 23:13:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F80560AFB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771598;
	b=BZr+f3QYXad6OMquLh94B8Fjj9jSYVwj9h2R5HmhgvSYrHAjQ6YWJYrdfcbIWtpaAb0+
	 p6ZqraWFB4kkgVFFrZcZw8wrc6SqADwGGSMQtfP2cqMkgNvkbir+P6rqq0FZjdHTW3I2e
	 8JJmAx1Rw3kxUFxlix0gMbxwwz6hNPZqGHwNDUNEYkldf6sTOlKzCU5dBUpply1mktEMy
	 XPgmQlxwAcA/pT09QJfjPh25WU2FOIJmFRpfxC0mDA8BE8+tA6O1V1jvC4TL6qPLnLD94
	 sFfo7qUmcmRL7plq0RjWbK+VIpfgCftTgmfi48+bZj/Y09o6N+l8XGbn+E21AiBALaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771598;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=d2b49l97UNCMKv3NUUwIIjEKFpLFFMfNzB5isDYStl8=;
	b=fkQ3P3GZs5DI9NKs7743wAsCQu3BKyI809ihn7X9nLgcsHsPvjhwXl2QlGbr1n9xJDO0
	 U2Z7V6ZoQ9AKvH8ihTCC9HPlKXC9vF9Kw4/ULBOQcxaUPxahFQrXe3f6HQ8I+TXmNDEef
	 sMqJMuNUOL9lq/uje8BJdn2BWoj6GA/VXOjv3wmjRudiwlsYgoA4lTsqnkh3QhAQxo5d6
	 t7wo1hfIkaLM/BCAuYebieQTL0yAeyKwnxMMzFj1pvfIXXiUFGaDcSRsI1LEOAfig0shp
	 8smbjur3hznxlPTRf3CZLGi1t12chwy9RPDMqpvipxEv4dfz13pO5nN3Nt5oMpM1rGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771598;
	bh=d2b49l97UNCMKv3NUUwIIjEKFpLFFMfNzB5isDYStl8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MxmmDdUcKOyfbgmHP6yCgWA7V+ooRdIMY0sglhD9kNzFqwpOj1r/wOiqNljAcfGqU
	 un7XPa7gSllESoLuODeGDscmsO2KVO9H8tnBHAUwD+3qA3pZA/WEsvkoj6xHsLjpX+
	 FzVGZz4Dd0zrtQoqgY4JU0gmeLU1zLtDVxJ1w+9clw13dyOOPpqzOXQfN78yntjXsd
	 KYWaiagsi4cR5GaQl9ktNtsRH+gYpl+Gd7VnNN4jQHM3EAmpj9Q/3706qtIoOAdz7C
	 QUBUehbIUn+v+eO4hSUWZMy9D0Hok2rbYUMZTI5T6X14Tb2WhFbbbglOJWiMpb1G9a
	 3aYd48UgpJD9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F80560AFB;
	Tue,  8 Dec 2026 23:13:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D2261BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 12DC680DEA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xQ4Sv5Ovhdg9 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6292480DE5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=mbEpjbIq
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6292480DE5
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:13 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-71ad1db7e31so1021193eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771592; x=1797376392;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=d2b49l97UNCMKv3NUUwIIjEKFpLFFMfNzB5isDYStl8=;
 b=mbEpjbIqvi8HqzI4g/TcR9MugQe5MApW9ZeUIMSfX0HMZZ8GDOrk/RS2Ph+5Ja61Lv
 5g1jMU8seTyfJ85ksjpHYGddMb772PlDRk8+weX272t8xeumowtfK30w9w2CT47mYFqe
 Ibp2c47ZK1seriJl2cvOLBodwWiiK28OuI4SCwc3MWHMRUK5FriXBdJ/xB3EhnUU5Q5R
 8J4zlBJ3q6f14ULX4I5JdDaG3lAeoTYWNGyd/G/3t9DMQa1m8mJYkjaSMok58KHaanSf
 WhdkLwK/RSxfS9wch5dYuUzuIP6rFWwwbHJAvev13Us8hHdOeILkKHYi+FliyCBV/Y7S
 HQjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771592; x=1797376392;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d2b49l97UNCMKv3NUUwIIjEKFpLFFMfNzB5isDYStl8=;
 b=PJ8McXJsB4RhxcGu6WvXTtjmSGkBva0LnUK32sI8qGCP4HfCqYnVGQsrtn7g0Xok8u
 h1DRD7dlICorSkLDbt6MhRS+k9YZfZlSwA7l2IM7m9dVFcNgS7HmjhcGSmYkWbiZMg2j
 2FaBU6ExcN0fd04fa0Jkopqb/YLHT4ezQYkmX+Lw+rljBXjwacpxsHffnlOaE3RtLp5H
 9J0Oh+Ad2GzSkiOR9744hiv1a0lq9d1HIylke2Gul0HOIWNnZWapOuzYg/1ALCMaZbxb
 EBq6+RVbbb+ya+9A9Ai4x0pnT0xbxbWsB2DsTU73eBUNTePg/nq5vqQYWSmcZYnelBrO
 egYQ==
X-Gm-Message-State: APuU4Z/1vOXb+Daq3PYvTTIZgcgOGbfv+nCvhECUA0jr+MNZbdhzkJXh
 QQvYA1YycQl4OPW497XkDY2RCM0rUc6/m4ZAHATmvMudL9qFHg4sAxWursN80PRsmLyriddHiCr
 hgJox
X-Gm-Gg: AZFdTZd5QPq7LeQTKZto6DWGFviVhyrFO3XtkSuctYYW6LhtZ+2xF/n/s09Wf6ceQZd
 rWMBhpds0e+WR6++P5G/IDDyrgTmIBRB1kjhgDNKbRt5D573KVjbLbBD0HU+rw7H1H7N72mJ2wR
 FjnKBQH2/d8958NxtRQZORxxtYAIQmDmvJOqRNPoXxcDX4oWZyM3aOgLMWQejCsu9/y2cJRtbYE
 zNtr3xK9qQ3ICTe4RGIAduWeOosfdDawXnT1PD+34cQCi2Cu72dFHejd16/e3aQhbdRnQS3nJwF
 bbbSPE4Cs3IX/UrEk9UkXNGFMvAdM7LIQFH4OUHP8s+MMC3v4o2EqsbI8wFOfu44n5SJD1yRefm
 TXdVYMvJ3GKeprfOcaUuZXX2sjP+CTTd/pA1BYJpsIRIZpUByPR4PJIwSA4PTOVVWXB5WvV0jPD
 TKITPuv1NHlaBJqdarJsK6nI3RvDkPIcO2xEqmIsFL5DgXFBJoA8t64bIIhArmVGuSBZGFDlsDu
 qaZ6m7KT+DCBoBOwuYnArUH9YAaFLQjo5IBBpUbjdqrkb7vNPM2BdWyRADap63KfnNgs7/r7wO/
 twIYU5G8eFWEI1ASFwG+R+4D4xR0lQMR+A==
X-Received: by 2002:a05:6820:c751:b0:71b:1c49:5f1f with SMTP id
 006d021491bc7-71c299c1146mr456578eaf.19.1796771592329; 
 Tue, 08 Dec 2026 15:13:12 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 06/14] buildman: Cope with empty CROSS_COMPILE in tests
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
In-Reply-To: <20261204-qcheck_fix-v4-6-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-6-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152461.2112139.15351225777220827327.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1034; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=OTtI9Z3x6WT4DsaJaZ4G/QxGiXOnHF8jm8XXRv/pPtU=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7fL8cVv42s733rUNe3xk4FX59oKWBvp25iG
 TFOLSDJQqGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO3xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AEQIH+wZ/7dTbUZj72F0+O9ebP3blSZJyIp2w22rVCh6
 uTZKpQAD7w/b2JS/4Ft7rRFF3eSNRUvC+iSnXJdA79ZBooOtIPbHYN/vUdw2XmEjkZ3BNg8nAlh
 DyNEGJZAeyYCNDvFcAbTwceIDifZkKx8JFTufLgxQT+W0tH7IvP95nSvRV7MK234DM74wUp6fHO
 s94R/MhZ8InYq26hoGTHRsQLzL42XOVc8du51MhtvXvbQtwpBMZa1ZSfjRy8jwcHC0dRcV3335F
 2vBY8DFR5A/AyI2ISmGylTJsaEQ61YpN+WwLVp0XqHvv3+ToyaIi/KGY1IQ+qmLP4dczyFrRkOW
 NQ90=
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

> When the buildman tests are run through the Makefile with eg 'make
> qcheck' the Makefile will export an empty CROSS_COMPILE variable into
> the environment. Add the code to the test that will accept this as OK.
> 
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> ---
>  tools/buildman/test.py | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/tools/buildman/test.py b/tools/buildman/test.py
> index a5566a9ab89..063bcf6ddaf 100644
> --- a/tools/buildman/test.py
> +++ b/tools/buildman/test.py
> @@ -656,7 +656,7 @@ class TestBuild(unittest.TestCase):
>  
>          tc = self.toolchains.Select('sandbox')
>          env = tc.MakeEnvironment(False)
> -        self.assertTrue(b'CROSS_COMPILE' not in env)
> +        self.assertTrue(b'CROSS_COMPILE' not in env or env[b'CROSS_COMPILE'] == b'')

Or more simply:

        self.assertFalse(env.get(b'CROSS_COMPILE'))

-- 
David Lechner <dlechner@baylibre.com>
