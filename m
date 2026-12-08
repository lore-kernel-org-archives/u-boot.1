Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1D4606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ynuhpveZ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=h2T8O0aC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C0BD60AE4;
	Tue,  8 Dec 2026 23:13:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VB0bgPXdubZX; Tue,  8 Dec 2026 23:13:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9E9BE60ADE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771585;
	b=pHPVQWN3P+9mgSEcZzaAuczXQARZtUh1rdgQ6N2cpL0TRGIEvhS1VPFVCAo3wBOb140X
	 O4osP9c9cBE/qRjqWUj5KyNrpQ3/bt7joCz1noQul4tK+nTAO2QAZTIJ8Y/rv7UdcCvbf
	 PEXtmK6qBe8vcsNUEvqw84kJ7HnlgLQ3nDr/bBz79sVn47Ywg39l8TL1z+9KrXK8wKrUi
	 ri3SYjSfzFiX3raZZXqJGQiBmNNvwYFSpe8ZudlMNe93V61pTk0pTDZw32TKjgTMvZHWz
	 CaLdFkr7jerXLICleuTVM2Fmzq2QHCtTEqRjyNbC0F+mHQ2CR8c4XgqL1N8jDwq/H+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ul8ceAAbyQZuFL0r9IppNi1rrIaU5o9Deq8lP7i/sLc=;
	b=N8q2mijQw0IP3/+I8cr77m54jb4rN1dtyxgJDVkir7hj1ufxIwwEoX14buXjVqydQ2UD
	 tP/DXGQwlGHBMNiOUKM1z2eo3gSx7SOlmluZaXPjPbsylW0ydtBZV1CHQmyMw5aDP1QEG
	 +liN5LGkFhYE/AmWAZDZOXY4n5w4XI9mopNR+BMI1m3Bul7Guc4MC5i5e4bdbR2pb20YR
	 bRgtUW4eoztBZ764F5OHaUO36DI3iqPQUcpiRQg2NkO4IG1VKp0pqXjPQCH5f8iOej6hJ
	 Ygj6NEMJZlcatwIyQIlIt8v/E3e+kK01AjoSXqlA8IwXCMl3jmnFn9wlN57zdkftppA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771585;
	bh=ul8ceAAbyQZuFL0r9IppNi1rrIaU5o9Deq8lP7i/sLc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ynuhpveZsSjNXyYF9Pmi339eY91dZQ7KGMjVXscXllDeP5mrrlcoKPBoAmg+ef7L+
	 Iv/uaoXJeZXK/fQX60JyG5fd8bBzFa/wRY+MYJMayUjnKzfTx3DuE/doCRQgL+Zgfo
	 r1sQXtPQZh8tDcB/heNR8d21SiTWbn3Rq/M0YbqL/RL8xDGwe9jTEaJtwxOWCdBdJt
	 AHkNBVwpQd2hs6zpY3IIrB8nyecJgZtbBXrGG5hrFYjMG9+fWIKQT1vfjKoqoXUHzG
	 sQm+cHCQRkOUMd5XsEJ56vfJpMMJrljT0iKYwUhKyjHGhnBm+vklTICKygiA+Xskzz
	 g7zkxd6H7OkWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9E9BE60ADE;
	Tue,  8 Dec 2026 23:13:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 901DF1BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 760AC40587
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mqVx2YVy7mR3 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CCBB240580
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=h2T8O0aC
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CCBB240580
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:01 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-70b875f6f13so285203eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771581; x=1797376381;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ul8ceAAbyQZuFL0r9IppNi1rrIaU5o9Deq8lP7i/sLc=;
 b=h2T8O0aClnnMr+78rmZ6aapvsCE0pocLMS137WghIedpCf3iiEU0lMb0YiyCd7UlPp
 7410Ex3iRwJf2VOUe5XK3hIYTiq+q3tYlUod6fbjzMoD6B7DZflgs8PPDY4Ff1L97gD/
 COzro3+J+9InXH8Y6bIEdqzJcfThTO3eKGiPGOk6AIJVaBZWVlBs2Ihyroietjj6lJQG
 ATx2K5mvQSD3mqSK51F/NySfO96lMwbghbJRtNHekocQFSXDgjnTo3i++dtgfSmcRP8e
 Q0spwyZTDdYIpOyzTW98EJRWenzDk9BEfXdY6CUI98rkfVDqImMWeOqUOETWDw90brAf
 4aOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771581; x=1797376381;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ul8ceAAbyQZuFL0r9IppNi1rrIaU5o9Deq8lP7i/sLc=;
 b=TmdAjXmKTGVDbW8EWKsY6WumU2ca0l8aQXvAmGAaobvFH92bGW6rtxkrIFcXJApkGU
 cePa6wPLdqcnwK4ANq9Wp9vRRyw3rNaV7JZS710jQHFd1gs8cd3k7XBPXDx/aBcR858l
 7ghsi+NwG3haRWxE+B8JDvXIN6Gx+20IUkWv0irWgKq2oWoyMpV7R7yh9+h8CuXZjU8D
 NXsKoC3EEAl3sCwvbu50qZESAtys3p3tPd2BX+P/nUNa/qxdV1AiYx5IuXgVzAaLeLb8
 D8SRFOi2fcKD40mkRlSKvfaNnTLZcg+9bxn0mmBYPO86+YBkHmcgkNf34Zp+DsNtPxjg
 +SAQ==
X-Gm-Message-State: APuU4Z/sghISzjXlbLcwZ9VcD+s5VNRiai6L2buixaCv6SXBAXZXEziG
 Q5Ej1gAEWF+HP00kmHCr19Oo4vCvwI9BcMrqucmDglXKsP0+Z1BO/BjBryogX2tPR87ly/86lx7
 2BL/x
X-Gm-Gg: AZFdTZdxcCUYuZ5nlUU01e7SrBP5HOt/D8UtJN3EnNDlCASrHIXHogQD+tx0tBS7Xde
 3WZnZto3JOw7MRl/lEyxJsvSw1gtwoDoAJ7mzjfM0y8kF4yfuK162pTctINlii7fuJGdNv6Wt9+
 nfYJehY/UfF+Yuw1Uza1mccmon0WOhdZ5KN02lxVNYC0R7FBASiSyZB/S6z7ho8Xqg8xhqeaMtT
 jF4H0bwrM7OqR7E9nRptCEhXYHGoYB5+6Wn2MstYjRbRPb+JkCXoeMQoJZfbcBarhxIdsol2aFq
 fFx+N65AmQAMyWJ/NNzPQQ27P4tpnMF5n6Gg6MwYQR9rA7ig5LInLQp+IsPMMt/gsw3SxmqOvAn
 CHa+hC+pqDVmwboV2T1GbCXuS7uaJtJX7PFqZfTUyU3rD4wyNy1DwK1HuybhVro/InT8t4inLR9
 KGRDMQAD7aIgFiNMfVHVUzvCuhaK9Mg/MHlHmpRyWu0+Cc7WQH54VOIoWXNA1Nk6uxIVHvnBWKZ
 4LxXNX1JTSGcwB4RZPNL+juk0y0S4iOZeVocaBmZBa4ol+/0fXEDfiiUf/fsCX92Z0dyimNEcjH
 NECvPqTe3rbzNEy4Zdtbl048DzoSc3u+N7E=
X-Received: by 2002:a05:6820:808:b0:70a:4053:52e7 with SMTP id
 006d021491bc7-71c2954d6cbmr865425eaf.8.1796771580860; 
 Tue, 08 Dec 2026 15:13:00 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.12.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:12:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 01/14] binman: btool: lz4: Update version regex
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
 Simon Glass <sjg@chromium.org>, David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-qcheck_fix-v4-1-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-1-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152459.2112139.13427398410456951958.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=782; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=AQlHGxgrDqeXg0TUuXKZQLPk5KObZlthZnilssoHOaY=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7IcCePScVRnIhCqHW2S5U/vFf1D56Wsy9s8
 8n51yH0DbaJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiOyBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/APJgIAIACEeIGBGKfcqqcMnl38naOKor9Veyae1VRoD8
 GZkHvYXWqNWTaNRIz8i5+PE7EZrxA7mM8iblwZueRL26LlUFiEXTj+aShP+6+kiAnDlt3ZvUbe5
 75Q1JbjZ8vVmyLD0mHEVQWytnE48FY6JznJ/6D1Hl6ql4blitlO5krogVxCYdsK5bHmQtZQ4CUj
 dmPLulVwq0epzwLiaXNaOjIK3CDrcfCEx78uJ6M9GC/3cDM8Ae8R/LG42xTwUBvmNwZrPrHwPVe
 r5q6/Xdb4u7DNAj8RsdUaSzv/eCT5uVFLdUT/O8cA7BASQPf7QDLWV24hQlb9mHyr3ok8m08eGj
 lFtY=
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 18:13:36 +0000, Andrew Goodbody <andrew.goodbody@linaro.org> wrote:
> With the update to lz4 v1.10.x the version string has changed format.
> Previously the string looked like
> "*** LZ4 command line interface 64-bits v1.9.2, by Yann Collet ***"
> and now it is
> "*** lz4 v1.10.0 64-bit multithread, by Yann Collet ***"
> The ',' following the version number is no longer present so remove it
> from the regex used to match the version number. The regex will now
> match the version number in both of the forms so will continue to work
> with older versions of lz4 as well as newer ones.
> 
> [...]

Reviewed-by: David Lechner <dlechner@baylibre.com>
Tested-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
