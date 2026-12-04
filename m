Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DED8606A333
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=okeQhLUM;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eJEipSTu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 822EF61CB3;
	Fri,  4 Dec 2026 14:31:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VEI1AGN8iEWj; Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B64161C5F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394694;
	b=csBvoJlLdpp/WVbIk6wUio6vJHywBCQ5gX9ws5ND4RdS1NolAP6Z0CnsnHAVHjJbDltm
	 HXrgyGarz+3BhmPxRfFMtdzzDiAK62Sc36brnZBsc8RZ+qO/ry6zhJWc9sJ0la/lP68PB
	 Lyd7VCbGTGzNxxOKB0tOXh9RVCQspfaIc4QF3N8OV3Ij2T6lERqtYYq2oVuda7OH+RAba
	 jXOfw7RkAHm95ATz0xdfnBlIbZWDy1PB7cCNtroVktniNJI4ShUebCagmSE+gGZ7RAylR
	 os7PsghlAqjuxWJ2qdQWLMd5hyEFl83N95knGQVP3ur+aOZPasy49k2FxY6xW+TGV6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394694;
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
	bh=vZjsCQ0yRW8zr0K8trUXn2lPpH05T5Gtk8O2DDb7Akc=;
	b=sWr9hYeuzFikrDWs1Dnq62UN3ivDYm6JDNFyDYD+uxzM+sLja7km4hawmHfUVRIPC/oU
	 KT+oWpVK0gfqocScSfo0a4UGnIKNnQwaTp2jWqnXqs5WXicpg2b1jYDAnilm4Mnm9rJnj
	 zC9QPZXp2KCuj2ljTZWJIURB9DywjfImStFXVWbcJ5Q31mtrvDaMvEx8x89TDV8kP8ckQ
	 PZfd1lV7lwHPJGirdSZE9ehD2Uagti9Blfr6KDNEpKobPPkbiynXq0KmpX+NeHPdTDUH4
	 GiEfZx9jMtsyAezVZE015sY1BMIwRJOZr5LBKQHG1m3yPQfLY2mcSv8FNgztYMyFHJA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394694;
	bh=vZjsCQ0yRW8zr0K8trUXn2lPpH05T5Gtk8O2DDb7Akc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=okeQhLUM55SstdjBUV3HDowN4/Psn63qeyeOmMRBZR0UIaVi63hQcvXiO4cjiRfvg
	 teYqCN9HTov4fYg+iUGXpXxWdc3kBocZErcJp5TM6W394uE/hdSY+/itSIqX+6XvaB
	 zA1/k0OLkx/InhXifF9J5518lsiOxoCQZYY3yO68IbFV9KgNsq6bQXs0MaOJjeYNT7
	 Y6QWOA3gNq6aT2/Kq4/R3Mmy9baHOPzzhIj35gjMRGfmfWDMujDl/cSKivDiwys3Eh
	 6EFyrdK3iM6NwHdvXopKzO/GUl0fkrrpk/5GJag36T0LSgxEKerJ/57giaIasftyLg
	 fhQTLZSz4F2yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B64161C5F;
	Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A7238932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9901685F40
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UuL3EXql54D8 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 93846846AC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=eJEipSTu
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 93846846AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:28 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso10043405e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394686; x=1796999486;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vZjsCQ0yRW8zr0K8trUXn2lPpH05T5Gtk8O2DDb7Akc=;
 b=eJEipSTu4oX1pvFk31l3lGlprX1PpYCibysMbymHu87HScu7OTBoEXouUTTZA5Sz92
 mmADyzz1iYKxR4WjrPPaZHwOLv6hZLa4V8EqsRO/17aFyE2dGn1B+XlVfxKdXxBbC+c8
 bG05QKUTptgXSnMVuub5fPvukZyS1F41YHsPa7zkKXCU2Km7T/ad8eRWiTQqTBdq4jCg
 YPa1aj6HeoanhWmpCAp43jCjWpr6eHtCFfVJd/zQwUt0nAIgsKsbfutexusxvbKsY3S2
 vVdxjBdKWU8geuDQtQZdBpr62aNwm54bW0OUJ4cVc5auH9c3AjACQb481VnKYAUVjhsn
 hncA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394686; x=1796999486;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vZjsCQ0yRW8zr0K8trUXn2lPpH05T5Gtk8O2DDb7Akc=;
 b=GGiMADVXFhKmDaTwprZI8otR2WA9PLco23/vwG7nDdcDAX3W6hq6h1jMbWN/+lHnSf
 CCHujElc6EDe1cn64VpuuRdsaPcX3CqBjSWki4x58Xwdwmj/P+d0XtVxbrgWFPymKYtI
 TVKvrKzjtJICTFl7NtNfm1RaYR5eRxRoG90GR7HlGQ5sNWhdiBeccbMWAxw/Ihpj+yH+
 VnXeo6ZseXD+SIeLAY4Q2c1ipEfKL3nPBxFJl6i/eDy3ICOY5Z6N4yaQqBE3QK7w25eb
 +bfQFXuSHLVfKTHx/ms84O0W+5C0J4O5CTRCb8+H8WiMbhnBHhzgKolg/d7bv+EYi2Vm
 eKvg==
X-Forwarded-Encrypted: i=1;
 AL+hErEVnc7gjNle6eG5VXzEhMwhdSDKurHD/B0Y9CZ2BXeYIUm08TCt31DyVieQNTCZPnYmk4NFkoQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+JiWwDRTJXGKfmPE+7QKGqGlsL+oznoQe0JwiVZSOYFXndZqt1
 BIxESl633J6tncyGvcGi2flHGiQFWbFTMMgnVcyb3bES7ePDFOYNtINOEJgqkd7fq6k=
X-Gm-Gg: AZFdTZd7VX7qwm6URqjKSsBkptVKjbcC9TPGCxpsDPHUKVlgWrBs/ycR2chVdxsIQsb
 lxO/ICw1ll+tmeufDQi668h+1AwGFjACS4TfuzhekSPbpn1IbGzfFJYJNNfcqFgviJunP/P0P+3
 eMUcQkEPLPSp9nttyp01U/2ZP6COLIbhFrqS0Qik6jrcHgI1844DbeLUeRRdffl3S5CztFA/p63
 jrOGJ9PK2ZPqohy3QYYwAUeaXW3WpRqGKDhux8VJYCvOTXMFWJ9hdFOG8XtS0pZfbfNu9tp34c9
 qkGGXXgZt7xSn6F2uMFPArMZWcVQ8m5VlAKHwG1STxi3QBhMEuRGplIOTab637QW1XbJ8hivnYN
 Zme2MddFLaAkP3h3rw0kHwIBJytMaaDF+KmVYYw6OFz9eJ+Ec6F5QvnZvTOIIC5Qmf82AHnfNHj
 IgAIZZDwd/BOvOcD/MJwo7MDgeIb+SI2hitpd//aRBp+IDBsBumngtk+v4fteU5+d9/7IP6FL8+
 oMYeI7Mu4nsk897lSWMapcqy02Ey+0Znc6u4mxtQh90k4HHUTanMrp4a7YMZrcWUMiLWGftT7hh
 1Y1RZ6L9YYobgGk0tWQpY6+3CN4XPwgMvBr6xIe1Sxj49L3KlPw=
X-Received: by 2002:a05:600c:3b8a:b0:4a2:1a:a129 with SMTP id
 5b1f17b1804b1-4bbeb8de4c3mr44016645e9.35.1796394686529; 
 Fri, 04 Dec 2026 06:31:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 03/11] net: fastboot: preserve UDP reply cache
 across Query
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-3-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-3-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467889.4144025.13882464555268905650.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=553;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=4fNeJYGkJcQi063IsFBIlWtr9rwpsiP5M9VW0hNkM+s=;
 b=hFx6eb7ObY4yBFrzThgdjGRRhxmsMshhufnXYCi5ULpy14F/val982bPwiAKtuqlQWb1ftSZr
 RkxK6kKrfYWDamjPgqcn+GQ9A3T+mU6PMk7vcZ5e/NCpHLei1qQdkF1
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

On Tue, 01 Dec 2026 14:32:44 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> A Query can resynchronize the host with the next expected sequence
> number. If its reply replaces the saved Fastboot response, retransmitting
> the preceding request receives the Query packet instead of the cached
> response.
> 
> Build the Query reply separately and keep the last sequenced response
> available for retransmission.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
