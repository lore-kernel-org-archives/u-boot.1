Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D92C606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=otoJAteE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaOYniS6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 046C38469A;
	Fri,  4 Dec 2026 13:03:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vzkJTsKIm7XO; Fri,  4 Dec 2026 13:03:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4027484716
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389401;
	b=O9Ozy7N/Mu+MBTAzYi5mO3BZEsVb4TuaYlQygoaAsfApmQZ97XRlSPurSitljJCzT6kC
	 dVzWkA5/nag+Rm8Au91Hi9GbNcHsqJusZ3zY5Ij+g+ukEpFrZLIXNpMT6uLyTzONvM879
	 +G9YvQD/S0SI5PWdP0uSvRQJCExLDGNnfrVQqXE7FyYygk/GrqYo7unOHMFuDA+Lb3uQl
	 bj/LIxACS3EaMEQW2vjHhE9kCChQBr88ISNqIjF6bSpev+NMCtJDo2ukgNabm3B+0C7uk
	 NaiTVXC5868yG+NG+yF0uJsvpcW0b2UEIfdCjB88Ny0OYeRpmh4DCl8dQS+8kdOKuyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389401;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cH9YWdPJozc6CoDHCGUFurytus+Ux2FMGreXkXY+CjQ=;
	b=FvcfXHm9OSSWcBSksYKMGrXZHDwfg2R4HGaxrZi/BqhJsK6bSkXL0D17d3KftW58fbM4
	 EGVjRG7ZCpNFvri27hx5odosS4KqY+g7AqDKSHW0G3kYjeyA2fcEtQboY2XAcidAhioBQ
	 DCxUAHC5k3i15ErtBnEf2IxWWgE0KbuyKHVC70dletZl0HUyTEKBPgVvX5/7CyOphv2+H
	 k9tCJZiN+GWgQLASiNuUQtINu/iunVEj6xhpZIrTi7vUiVcQjBE+/qkfZ9rIwhPQ3sjzF
	 aSGTR5iGOBnuLKhuW9v4GxzTuc/j7TajblUhzxALmbQPeisdwcabtLSaAZxMv92Zn/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796389401;
	bh=cH9YWdPJozc6CoDHCGUFurytus+Ux2FMGreXkXY+CjQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=otoJAteElPRdViO+dUnhKvP0cZcAxAWhWHlQQ+87DA1GqYI2b1EQ0yPIEuS3TsZ5o
	 Uqaquex/+xYt3GgpnM3FszF0xNyl5WtsVzGj0cML5aCJJtbxI5m4ZcNusjNSpZUUXx
	 zGcwdD2SnmCa1umNd8pVGwqvEopuiolYR4jv92AtSJ5Cw0tXegxKCQu5W0eJ9g/xTs
	 aVWQaKRDjUKu3Azj/4tzvJzQ1iRrUJFNeiZ7RCUeA/CnD5hkCdHXrW26IC+WS1WXCo
	 u7B6JCR/ONtzUAA6WnwUM+wfuynEPRz19K1ntwnpDgo5eEuabtl0NT/zx3K/dyjAnW
	 lI0D2jVW4EuAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4027484716;
	Fri,  4 Dec 2026 13:03:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D8C8E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 13:03:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7380D40A30
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 13:03:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cq4ABThfZtqx for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 13:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 76794400A7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=alpernebiyasak@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kaOYniS6
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 76794400A7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 13:03:17 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso870465f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 05:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796389396; x=1796994196;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cH9YWdPJozc6CoDHCGUFurytus+Ux2FMGreXkXY+CjQ=;
 b=kaOYniS6793zvQZwkSS8Os7NBRM7SCuJ5Sr/ZR2G8xTsmshK+9pcwAMZIo8m6VTzJI
 OXhAOh8ab0BTj5+FwO98hh4TK88cbNQ1dom1CF+c2JlZpzFiWYm3v3fDK/IXnr7dErbb
 Y4f3LZm42eop/VumGyLBwdc4bxRLgA57DtzWl1pnPzwd2yxd0JUme9kzvAXY3varqezF
 CJa8CIWBQFfUwf9Tk7BsJ3BIVu+Q4EO1kY+St0rf2CulyV7wjmELZ6798m3z+z69SvXQ
 pdRiaHhU0hX1aJbsixZ9XB6LpuaRmBV3XVHYbAVm7PTCtBPOBpgvIDKbPXgyjS4pTPxp
 tM+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389396; x=1796994196;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cH9YWdPJozc6CoDHCGUFurytus+Ux2FMGreXkXY+CjQ=;
 b=MSsJhuatk7kmAl5C6+0ulKINN3EndSqN+P6sxVZcM4PH8ccp6xeJVPKCg/axypZLL5
 krLsRJ3Ii9UC0LmRapjSgabNEX4lIkWzJOzIjk4R2kbxi3KaqQZyYao4bkwrPZDd+nGi
 soy/x5alte7R3PNtEPHeBNQ86JgYVPmDBD8nAGzYXNz5MMA5v2aGos2dxQer6bhJ/YNm
 jfUGIsYLWadmI+g5TqfKhW0LWDTiJuaSB3MlWkF5Nz+c/LrxJmRvB+E5Jv9EUXB0GjYZ
 zhL8uQMBJzup80GKt6UAxhmqYgVFWegr8xupq9XLbKh0BMMc9Weeu/9lXZYRdf3xrbO6
 XQLg==
X-Forwarded-Encrypted: i=1;
 AL+hErH9muR0SJMcQIQc6Lqjqr2A09oUI5s55LiyQ0FCFJ5slyjPsNBzI2pUxsvkrOgrSzY1rB7n930=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z84OOOdT2sBa4EPHFoYkS6+Tko3sLTJA2JjkqPE5Dkpav8C9lme
 l/4HEiQoopIP6Nt0bopHW0AF01QUB2VviHJ2SA5OnQEXRX3+marfVD5s
X-Gm-Gg: AZFdTZcGKPYDNSjcYcabVLNXJUQ/2J6U9Z9qLcgGnRLRwnMc1jBF6GelSC+4Sg9HBYa
 vlTPl5xzk25BYBilplMqKbE0mG+uhBoyIa/PwOrjMtwLrzo+Yzxq6gDYvD4EcEVAQbU+OmUQT5Y
 3c27ckLcCPvWw450jzVLhsQik05JQGEsg9Sy2nc0iz7Pm/VFuHJjqRPqKhQJQFLrVCEM6zSE+q0
 ANr11o9OwMxhYauED1lyburjAskflAPGM4ayW/QdHdzB2rC9CUqqQ3SpvZKHm0C4G+N/zJxk2oR
 2Lk5CoDvdMJoBJL9qmU8/wXdH+vsmRor+KnZKBVvaymsF0OxN2iloNYs8OTBhyG7Fqri73Iz5sD
 Kntt3yKaY1zpvYsjQzvtwzcPQWhlrfLMIdRiw3vGMNyI7rsn9glqTlO63A/2kKw051ibDU31e21
 HX6B7rtkNPnI7d0Kf23hGa8+/s6ySIjrZ00cGXNbk8fWDYSoh05FbOZF0+Da8zNQdQDts35TemI
 QwcrXOKTJ/8s6YZ/3w7xNYqWHEJJlyshrPTGq6rFO9q6SVIdr2TMY0ERsAEbmvWRGentKHzZNS8
 4fjSl9gUNw8ofsaBly90K1KyfhpykrfwHwI/UA==
X-Received: by 2002:a05:6000:24c3:b0:4aa:d196:f325 with SMTP id
 ffacd0b85a97d-4d1eae454b4mr3689597f8f.40.1796389395924; 
 Fri, 04 Dec 2026 05:03:15 -0800 (PST)
Received: from [192.168.0.13] ([178.233.26.179])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e29b89dsm6035061f8f.8.2026.12.04.05.03.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 05:03:14 -0800 (PST)
Message-ID: <e5a42724-1306-4640-becc-25d0c29faaa2@gmail.com>
Date: Fri, 4 Dec 2026 16:03:12 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/10] binman: support separate binman devicetree from
 control devicetree
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: David Lechner <dlechner@baylibre.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
References: <20261112-mtk-genio-binman-dtb-v1-0-65cfc9329c50@baylibre.com>
 <20261113174852.GN554944@bill-the-cat>
 <d9ca273d-7e2c-4c77-9b98-1e877ad5e147@gmail.com>
 <8bc1e86b-7a42-40ca-8439-c134b991acf6@cherry.de>
From: Alper Nebi Yasak <alpernebiyasak@gmail.com>
Content-Language: en-US, tr, en-GB
In-Reply-To: <8bc1e86b-7a42-40ca-8439-c134b991acf6@cherry.de>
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

(Trimming the CC list because it's kind of off-topic, and a bit late)

On 2026-11-18 17:28 +03:00, Quentin Schulz wrote:
> Hi Alper,
> 
> On 11/18/26 2:21 PM, Alper Nebi Yasak wrote:
>> [...]
>> 
>> Sorry for my absence here. I've been burnt out for a long time, then had
>> a lot of IRL problems, I am slowly getting productive again. Currently
>> busy with backlog in another project I have, but after that I want to
>> continue my firmware work on the many Chromebooks and other boards I
>> have, including more binman work (assuming it survives a bit more here)
>> because the general "how to format and parse data in arbitrary shapes"
>> problem it tries to solve is bugging me in other contexts as well.
>>
>> OTOH, I don't think I've ever been as productive as an ordinary person,
>> and the reasons for that are still unresolved, so it's really not right
>> for me to promise anything.
> 
> It's good to read you again, I hope you can recover as much as possible. 
> When I sprinkled your name here and there, it was not to try to shame 
> you on being unresponsive, just that the fact there are multiple names 
> in the MAINTAINERS entry can give a false sense of "one fewer maintainer 
> won't hurt too much".

I took no offence, my shame/regret/upset is fully internally-generated
because I consider free software work as my primary competence, and
being unable to do anything for even just for a few months kind of means
I cannot realistically turn these skills into a sustainable source of
income when I will need to... Luckily, I can still live with my family
somewhat comfortably even without being employed, except for the mental
cost.

I'd also agree MAINTAINERS should be up-to-date about who is active, so
it's clear when things might be falling behind maintenance.

> It's well known in the Open Source circles that contributors and 
> maintainers come and go, sometimes out of the blue. Taking 
> maintainership however long is appreciated and you don't owe the project 
> or any of its contributors anything. If we cannot go on without your 
> presence, then the project failed to find a stable and reliable 
> structure (I wager most Open Source projects fail at that). You didn't 
> fail the project. It's easier said than believed, I know.
> 
> Please don't burn yourself out (again). If there's no time for U-Boot, 
> then so be it. If that time is years from now and sporadically, then 
> that's that.
> 
> Wishing you all the best.
> Quentin

Sustainable maintenance is a hard problem...

Thanks for your kind words!
