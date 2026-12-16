Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0136606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XDc3am5R;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=LcOtnObo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 791B860EB2;
	Wed, 16 Dec 2026 16:00:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dl1q6zwojUik; Wed, 16 Dec 2026 16:00:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBFF460AF5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436828;
	b=kMfq/7LCKiL9E9SHkkIJXqUsXb+cXf8sT2xYIiZ1jhlGT6/mG1jzT7VkOTkQ4A0pmjnm
	 FqOl9xP9g+5JjFONZWis394Z53FJgHkCS11gejzgtKj0lYzanX8033qi8+f4qrFXCf3Nu
	 eH10ab35ijqnhIipuhkPyPWYs4ckoy1jXES5pBIDRdwNwhoBX6Bb8tyO6EPGzuqxP/tSA
	 RuXuem8dzm/cXSNVFEqkZmT816XtwKXoEyh8syx5lHXSO4pbqsPXNR+vISQQaHwmTQSbP
	 panauCBSgC7hVdX9L01n3qqf1+3fukHq0zaqyi7jIO9KvanDtOA9MJ2OK9MxTDKU2qQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=94XjNJ1l562sYlkPB5iWvbvlI9Ls8aM9tNGg3mhJbqw=;
	b=rgh4uJbIrfBDLmfN453fqm7Qu0Jcex/N+RpV9izYey0U2lF30xC3qcMfO8V3HvqkPWQt
	 p7ZbC+RVaOlGUdhuhtnE9fizKnv946l29s1wHBej7L9yM0ZwcZ2UBinYIHA9X5CkGTMSF
	 5Ezr/DnscmU/1RazNzdrhYem4g3jmfULJKA91p3qmlmHcax5QWzuNOT3TW68ZkqGKWt1G
	 aWJZvLvLgFuwB+0brSnslrtFdOkJwrFyKZSJ90MZELig1FlwRumSFaOiBMFQj46fqU0LZ
	 TADSoxkI1cekTlIndN33gIz84FDKQv9hKBjqq2w9COz5koQoL0eHJRYJpOFCOiCOxyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436828;
	bh=94XjNJ1l562sYlkPB5iWvbvlI9Ls8aM9tNGg3mhJbqw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XDc3am5R2Qzx2BTkoHZaY4ZpyJY8E0UzCJxFYuex7pwe+gqJZRTNJjhNL8ZuPt+IM
	 NX9RS93YURc5Bz33YxTTokRyvYKSMdUfLNPdZPvIruKUO8LvvDEB9RKdmVOpZnpYrB
	 i1aC+vXr/SjeLKcx0OP0x8VgpGbaJ22Chc/SVhkNO3ibXz2QdbtmOvWE0eZSpAGHJ5
	 bCRcH2fJS4HZQdoe7HyKe+kQwRsFhNOZdL5LLkaodgs8kc21Il1broWBe/XPlSlGLg
	 ILHAD5+2yBMCtbqbC0iSroOeq0hFTQnoX53ebnWvXf9cX9Ci+HVZd1a7oZCBaVAeny
	 XkI7RRo0uRHRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBFF460AF5;
	Wed, 16 Dec 2026 16:00:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D37B372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E5884065A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DSb3uqkgNNE5 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:00:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5D5BB405F3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=LcOtnObo
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5D5BB405F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:19 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-48ed0b68895so1459036fac.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797436819; x=1798041619;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=94XjNJ1l562sYlkPB5iWvbvlI9Ls8aM9tNGg3mhJbqw=;
 b=LcOtnObo/7N6DGpSPXLo5BJEOZlLtduK292YqfAkYputdGVL1NhxLuw9WsY3fCPCte
 flEqVtddvU/1aOmP0/LIDmJWp8IeohV4H3ov3zbm1jAlLHzl+34K2wMqiU3xUletZez2
 +wRIeJB1CXRYlCjBcn3wiHqCiIIdH51mtQFTc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436819; x=1798041619;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=94XjNJ1l562sYlkPB5iWvbvlI9Ls8aM9tNGg3mhJbqw=;
 b=DbDGY3ZoV44DS1ceZcNobflbn7jkmn2oo2gKC3u938RQw01GgeEJpiSqmcNBZaWh84
 gd1IIpfQ/nfWlEtRbnD4Y7arndtrqCx4AcJCbfmA9HpHFCJdosQ9ygUZUOq0GzFmrutn
 zrkOtrGrqUGJbBH6Hy4dtWKYOtn0vtUr/raSet3je2U+VUmLEmP2DtiQZmo14+iPMgfH
 +xpxpayqJIkdoMiaPsvi2AgiRxObeeErqzMdM7UHUOAVvVmJ8AwDtsaTC6jiZmGLMEY3
 lSX2J3ygHTVN6DvJ4AnNuR7p/atsFFzd9VwsGkcpEWVXagsmTARBgLhNeL4oBg3y6g7F
 Mn+w==
X-Gm-Message-State: AB4q+uGykuu6xIjAHij0FgYz9TmmdwpJejsFddtzqWosdbJfw+jZuYWN
 okQrqD5tqnnRzTM/1r3pjUc/2PPgbyUV7tZUMDOpfCtT0i3iEMBMKAbye5BeHFTyZ7GQ0hjr3Cq
 ty1JDeAii8Ljd
X-Gm-Gg: AZFdTZdd3vWKbBuBkUXogk1vvPmlv1qDs2yVo+5SjI1aD6OWZPu8JaiaKP1g7vOvHvH
 ssm5B1uXFLo6ymDtvs894bTP7u8OvC9q3Zhe8O/iUGENe59VoWed4hMZM2HLEcw0PmUjXilHYb8
 88zqSh9ZxFbBUxn9QEeHKghLuO/7CkDzYTSbS1qSS7OssQd+qhSTDZ3O9L+XVdK+x0Au380oNYX
 LSd30EpzjrAaI9ECilQqCgxYWM4yebS6Csfcq5nBpx/kF9w22rMErfGE4J8qxA9nCkXZTiGj4Gq
 zeXsYGJnn1cL1uvaRjaZK26D8psa1TRZ+E3vmoJuvTBr67ARTibeEWg0ofnXBFbsRN8O8GNmL+J
 EqoS+RHRKA/RLguZoatBDKGsk2wH92Xg9LI6cX8Xy7QsbtvDrGQSE/MNEJdQpdWvmnIdQ6tyD/f
 WNhiOi60dkQYGStyD1sNpsPQ3yd8PprWOYHGxHKgmWHtAOzH7gHKPjZh2tdB0rVCr//tiwr2wM9
 +1Vc/53HRbFtdxriHUS8et2rzjhCSK2eyJkD9c4KJiYbB9Cf2TsyVThuYDByuxQI6oRYlqpak1C
 lYAnz2L45WsIU4hRff9JsSqsZW86OC0/95pjLZvJzp6IGkgo9wLveh00g4AUUmfVjFKdJCn0cC7
 u0ZnSwsxl7xD2GV/5kimi8FpSec2mYzVeK9iUJ3pnh9PEBLDCGictPljsS2soKt6ytxWC6Xm9w1
 Mh+rxl1zRpu4Q/xQ7/McOL23VpvCweHQvokeX0vIGgwRn0me4+w6xsya2t1zHGyXU1zUMa9GYa
X-Received: by 2002:a05:6870:a0a4:b0:464:574:5b1 with SMTP id
 586e51a60fabf-508bd77b0dcmr3294897fac.7.1797436818802; 
 Wed, 16 Dec 2026 08:00:18 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc013686sm5122133fac.11.2026.12.16.08.00.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:00:18 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Ssunk <ssunkkan@gmail.com>
Cc: vigneshr@ti.com, takahiro.kuwano@infineon.com, Jacky_guo@xmcwh.com, 
 hs@nabladev.com
In-Reply-To: <20261125112320.1912-1-ssunkkan@gmail.com>
References: <20261124114629.369-1-ssunkkan@gmail.com>
 <20261125112320.1912-1-ssunkkan@gmail.com>
Subject: Re: [PATCH v3] mtd: spi-nor: Add support for XMC XM25QU01D
Message-Id: <179743681739.849810.12466010151982538219.b4-ty@konsulko.com>
Date: Wed, 16 Dec 2026 10:00:17 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 19:23:20 +0800, Ssunk wrote:

> Add support for XMC XM25QU01D SPI NOR flash.
> 
> 

Applied to u-boot/next, thanks!

[1/1] mtd: spi-nor: Add support for XMC XM25QU01D
      commit: 090b552c02ffdfc5726cb25d402afa131a446f06
-- 
Tom


