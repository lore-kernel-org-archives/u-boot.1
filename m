Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0471C606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iEQxRTbB;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Uh8jLgPJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81CE980CEA;
	Mon, 21 Dec 2026 14:46:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wURun9i3mQtG; Mon, 21 Dec 2026 14:46:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A5F7C80CDC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864396;
	b=sitKxxm91P7l9kPSwNxm2xq2tDJHDQCPbp3WXAmDnzXO/UXzJb4ebeFaqjwjLEHnq0dh
	 GmEhjkyfW/C6Eb032oD1nIOVekbzBxAwV+G7VOu5s0AOTcqBwy2iqtaBquFi3QyrFZAdD
	 TgAw92ylPq0n2DzK+FBT+6zKOPk2x8FS4sWTerQJUCcPP1vV9aCUJ+ZI9FK6gMTR0jlA3
	 gyCTEEpR6no9t+c/QzxaDbRJJcm6o7Js6tx4zG2mr6VtcnMsdnP0K0UzNi0ajQ9hHdV6r
	 pKr0Kklxj1wIZvRdBGI4+a7bmt5k8/jdySHkaOWwhg2bWyC+UQxgCZOjLQ0399+Y36A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ScWA3VIvbqk2DB9P5z3TICB/e+diDJuRs8YBM2dhpR4=;
	b=malBfXwMCzS6NnQIfmPo513RSbdaTDtALA59SC8T/dbtaiLO/fyV2wBinYds/Mh0dhPk
	 /BiJK9D3VrKQ0VKK4Xsw4gHgHFLsVG72McpuwEft+k2fkrjdhGotoxcl5kJl5KFdVG+qx
	 6iingKR8/02+MhXwd9igkShI13+JciL3/zIyj7w2Mv3Ttg8aooH5BEhj5g0k/+C3esVd0
	 wRVGcRnFIkGqlZ/I4NiCbE64lbwWjD0U9u950GVt3/D9F7oXIrgbWUuX02L7pxKXycMD1
	 b6LusVze0cZMqUC7h4PPNd3kX9pjywNYx7aPAEg8kjJ4HF3W9cRkUdBDMdCNE7lA4OA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797864396;
	bh=ScWA3VIvbqk2DB9P5z3TICB/e+diDJuRs8YBM2dhpR4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iEQxRTbB251aLvHZMDwaudIU6oQvt/fNF1y1Lpe507elzgDEEj20vUHc9+e9O4ksC
	 xayYJmpILNHXYl36Zg53RJyUmlGH2dcmsYDFoRhE8/oZVk2ApN8CERsLVa3eKVVvlX
	 w9jIyH3+VHDCaOgtyVFNsx7/jpl0Uo8b+9j+tW1LW5vFxQqAi6iOJ1mjB2WI30dPZD
	 2D05qwxqZbDZl07BlK3oSh6vMacrQllTq1ixDVzxPdm6S/cJhBoWcAi23+YlmY66Au
	 GGtjwyMF1lcHC0Ht5+dBT0Vo1IS49v0/F26FQkMBUsMOjId5Dmi2K4kExgip3kVykZ
	 JyoBdHNEz6uTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A5F7C80CDC;
	Mon, 21 Dec 2026 14:46:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C24DCF3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B4971405AC
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2I5xaexIaZ27 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 14:46:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A28204058B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=Uh8jLgPJ
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A28204058B
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:32 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso37411375e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 06:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797864390; x=1798469190;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ScWA3VIvbqk2DB9P5z3TICB/e+diDJuRs8YBM2dhpR4=;
 b=Uh8jLgPJZTdQS6ckVOFoYaHFLygmG54YOQUsXdk2k8rm8szfR/2TIly8oZQwiSp6aa
 oM0R3gH704TuMBHqQDR+kI+sYa4k5BayOsm9OFitTPrm1YKXRk2Dw81oic2K9WJFPgxC
 EPlIuzMqQin8F9ZUTyitGyW704ZQLbOmXG1RDitCLqhANj4WTFSpcdecQmKg7OdH/NtQ
 Y0rF40f27VLicOBRIIuGVYU9sIm9FQiYf/S8Z2gQOlS793lqOFVEVGj5i4XQmnZVaS9P
 ViR06xuLtrAqasdIQbhTSx5amYJtg/LDXDazibR7zrtxN0ZxJJRd/V2V9VHTfjnyitMO
 asIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864390; x=1798469190;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ScWA3VIvbqk2DB9P5z3TICB/e+diDJuRs8YBM2dhpR4=;
 b=dwxdovbYomH9AxbNYc2D1A0g5/ifMRDaq+aiari8isW1vCQMta+lUrccaf9pX5hakl
 p9J6DatnZbo0VTH3JoQeSQzfbXtE7utcGRO6Kw3iB01nkDB3nRqdK2PBM0u0V4Ut0EOX
 k7knDz/P2gtS1LgocyznkzW3oyT0JMNOzu8pvbVxdRyeR1jYRFXrb/gaLsNUnK3vmhny
 M7WWg56YDRHEE+qGvsrSnfuzVTifGAhrv4xf+ntSmySGiss8zSfJyLo3jU3YOWvy6OTw
 wg6wQt7v0rjpw1p3lUhyMT4hARbiPG6DOSsgXLNQq2Ui1KoTrXeb2FQM0K5FX0A8GtQ3
 xUAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEZgdfN64do1JoJ6ygA+a2T8ROnqitw7UHhzQBQw2vVphPJvyQ+PIdLYqTkoB0nK8xVIUqdvU0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGL5UxNtlwxKweMmUqRkVZGeUfjUZcFodjHLYhgamNPhzteeCtf
 Je/wD1TUnwoxEtX5Ka1F8R1D19/wjYX2TAy6aOGzlft4f9wQZeSi/HvN7UBq1bcIv34=
X-Gm-Gg: AZFdTZdg5H1TEe8M1redtfVRTxIiF+NXbfROzboCzzKgv41HWPXq3eaHYf0UYGo8c29
 ZgVSJECpgAR74c25EJwK9+vyxpqKNCO9xiGyPDhmeLH1lJsytydQ6fnf7kG+kKv0JB+S6ZsH163
 Vj7ruscZrphfjE6xpylRMW0h80P61idUli8rRatUEonTE+f0JFPayyjKzxpumGt98/oRqdmjJ2Z
 70wb5uGdL86qQT9zIvxEoJStQeaGU8Fw/BrrD6PhipOcvjOTXZ6akKjcXKsmnrhN4ShSYAkk6a2
 wRnav7/KiUyN8oa17dFXLC+GVhPap8/8egliAOIXwC/vxQU2NQkFow16qe6YBxSh3n98DrnGDxG
 Asai/plrfzSYySx5g3y+Erz1iCuNCticC+qrFVR/3qLdDcFmkC/RIT/pK03zLF5KmIUcb+KN+NN
 9n70WEmmY4tKx9ZHVJWZypzVCCdIQE6lp5EO5slv5JM/a+7IOF65Fg3U6g0FmMMkUduaBswqLDo
 7iM1v3hNfFC7venM+leDBvAyh7feBkMjvq7tbgOiSQ92KWXEY3zKJa3LolSuLLyackLSJXxHNdK
 YtQxHQerBHUrhOKSaCA7JNn9Ou3GTICb0oWI2g5+RhPCvCmKgg7zOZHIbi6o19wuge2WwcE=
X-Received: by 2002:a05:600c:e40b:b0:4bd:af3c:990e with SMTP id
 5b1f17b1804b1-4bdb24f8266mr94789265e9.4.1797864390187; 
 Mon, 21 Dec 2026 06:46:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm259967035e9.2.2026.12.21.06.46.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:46:29 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: u-boot-amlogic@groups.io, Igor Velkov <iav@iav.lv>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261126-b4-n2-spi-nor-v1-1-4fd806d0fa00@iav.lv>
References: <20261126-b4-n2-spi-nor-v1-1-4fd806d0fa00@iav.lv>
Subject: Re: [PATCH] configs: odroid-n2: enable the SPI NOR flash
Message-Id: <179786438967.2264396.7748629259453844234.b4-ty@b4>
Date: Mon, 21 Dec 2026 15:46:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 26 Nov 2026 04:53:36 +0200, Igor Velkov wrote:
> The SPI NOR of the ODROID-N2/N2+ shares the SoC pins BOOT_3..BOOT_7
> with the eMMC data lines D3..D7, so the device tree has spifc disabled
> and the defconfig has no SPI support. Enable both, and describe how to
> write the flash in the board documentation.
> 
> Normal boot does not touch the flash: there is no SF boot target or
> bootdev, and the environment is not in SPI. The first probe of the SPI
> controller ("sf probe") muxes BOOT_4..BOOT_6 and the chip select
> (BOOT_14) to the flash, while the eMMC stays set up for eight lines, so
> the eMMC must not be accessed after that until reset. On an N2+, an
> eMMC access after "sf probe" also made the boot ROM fail to read the
> SPI NOR after the reset.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic (u-boot-amlogic-next)

[1/1] configs: odroid-n2: enable the SPI NOR flash
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-amlogic/-/commit/763a1ea194b6a721961c740e97a02e22acafeea0

-- 
Neil

