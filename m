Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1E8606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pai5II+J;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=EvYAfJeM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1951380970;
	Mon, 14 Dec 2026 17:36:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n_TFZXpqSshP; Mon, 14 Dec 2026 17:36:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42D1680865
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797269801;
	b=RCLhMFoFrBlq+zQW89jCcXcI2guEm7gdN5ZyqyYCcUc2HqfI7twBSV0Dz2El3q7BYQIz
	 cXWSzt7ZWLHHY46oq73s9eszx3QyK3YENfyxCb+H4o9z5+F2069SQnTjqy6p5eCSlfUT2
	 e3QEcC2mtBsYYoBm/u72NAt5Cn/phcz+dt4XWSLkYcKPjnKOVtl7pd/nZrj7/pe2L25Cz
	 hpDHdaLuX7P8oz95ZG/patKXXZGqckZLZYK2wzaKV9NZvA3TPMHWYWI42QdVo2XdAD5kP
	 Nw18Ayt6giIRgfz5M7TCF3K6fZfz75hz2zOc01Gw3U587N0ZVa1lNnTiw71u5VJSoTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269801;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ThF5929OvRmhqMFEkmkYxeVV7pTGGvXbhdE9HaHhKGE=;
	b=InDssKiyhv406e27l19t3Zmbk806VX2P5WeZzMG/+ap3A1G3ETEpx1LoUtWo03cJIQGz
	 BYN12lry3tBZ8fXgV4Omox1aN9z3IxsKKZF6eJtziALSOS+tpnh/aPw2tV6AeTxPlMlF5
	 Ou5GS+39B5qhjQ8W8CcxetD4DbuuQXmVPAkAnd2sJQ2fjF4Ot2vMgnmUryBtqeYi/YxHn
	 2zYp8qC+fR2VI2BEjTKKQlY+VhmxHQZ2xz7i2/pZywd//6c37JoGZgcBKxovLFQmt1rtE
	 uk6Lb4p+TUCfwQeSMqcTzKpRz3hboxTyr6/q1+lpqKpWwYJNZcKbPZoxpMGUy0I/Wkw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797269801;
	bh=ThF5929OvRmhqMFEkmkYxeVV7pTGGvXbhdE9HaHhKGE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pai5II+Jt5XZU7J/m+OMkd+DFvsDl7Z6/EotfwQHoNGNHJtsdOeZyw4ta2zDOcBC+
	 6Km5PUiZYjK4Db2VXDwEF6vHgaqPky+3jdy76HsaypMNw/qWLw3l+9QQxGwf7AYyK7
	 cE+0AZMcvqPyZsEprvmxvd0XMTvQ5W5l1PWsWtZopUnapZAkLzwokGAu8ZsRbAyvzJ
	 R5p/WJglEFxaAKJzz0Lh7V+OvBtsnPLKfdXze+OJINBv+02eaIWa1nQI3qPY4L4Vsn
	 lWKgdkFwTAF0S4E6v1O5QdW6Sy50IKqNefPC/VAxmQo0NbKP7iMk27nFMIw0eEm/JO
	 +eYf7GV2Uh9eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42D1680865;
	Mon, 14 Dec 2026 17:36:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 894151BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:36:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7A7B7405B2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:36:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 73y6Ji_Vjcah for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:36:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 59CD0405B1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:d548::8fad"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:d548::8fad; helo=smtp-8fad.mail.infomaniak.ch;
 envelope-from=u-boot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=EvYAfJeM
Received: from smtp-8fad.mail.infomaniak.ch (smtp-8fad.mail.infomaniak.ch
 [IPv6:2001:1600:19:d548::8fad])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 59CD0405B1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:36:38 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch
 [10.4.36.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jp6mh40N4zmTT;
 Mon, 14 Dec 2026 18:36:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797269796;
 bh=ThF5929OvRmhqMFEkmkYxeVV7pTGGvXbhdE9HaHhKGE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=EvYAfJeMaKVzGJfF1jS7Y/7g0HrBKeeFhbWT0sAzHBwhBJdscrr1Hjv/lXikBTvUp
 dVAnnKCLWuI/sfnBKoTm+X4dfeZ5coxh6V5/UsMDu8kAVAo0AExWL+3PwWeL2ODtix
 U3H8AqEq7kcIzxTacN/okxPpWTtCchuGPSXnqgTREgHgAcvmY31yMOJcEMhq5x5u07
 +pvdONZLScbOlUNEAIs8ZniEcbwHimoEZBZlfTXnGhidc6ZtohVPHW14Hj2kL0vtGi
 TTke4mUwRY6TMtQU0G83ylOvT2VSBuANKINO1pU5KR06o7wHkefhlbIF6TMtLS3wW3
 SzGM0saVn26WA==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jp6mg2Mz8zJ6Z; Mon, 14 Dec 2026 18:36:35 +0100 (CET)
Message-ID: <6b4c1be8-325e-4044-9651-324b0d7074c7@0leil.net>
Date: Mon, 14 Dec 2026 18:36:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: rockchip: rk3066: set up the PLLs in U-Boot proper
 without TPL
To: =?UTF-8?B?WWFsw6fEsW4gQ2Fu?= <ylcncn@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>
References: <20261030073756.165229-1-ylcncn@gmail.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <20261030073756.165229-1-ylcncn@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yalçın,

On 10/30/26 8:37 AM, Yalçın Can wrote:
> The PLLs are set up by TPL. When U-Boot proper is started straight by the
> boot ROM after a vendor DRAM init (no TPL), GPLL is still in slow mode and
> the peripheral clocks run from the 24 MHz oscillator.
> 

question: Why and how are you skipping SPL?

If we have a TPL, we definitely are not expecting you to jump directly 
to U-Boot proper from it.

> Also run rk3066_clk_init() in U-Boot proper when GPLL is found in slow
> mode.
> 
> Tested on an MK808B (RK3066) with the vendor DRAM init and U-Boot from the
> NAND ID blocks.
> 

question: why are you using the DRAM init blob

We seem to have support for an open DRAM init in U-Boot, c.f. 
drivers/ram/rockchip/sdram_rk3066.c so why are you going through those 
hoops?

We have an mk808_defconfig, what are you trying to do or fix?

Cheers,
Quentin
