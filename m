Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F88606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 00:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X4S/b+6g;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=pxeXW+FT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47A31404F4;
	Sun, 29 Nov 2026 00:20:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wpETx1sLuPbO; Sun, 29 Nov 2026 00:20:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 767EE40612
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795911624;
	b=fPat0FPCY34I+O+M955oPySEKXgE812IexMYeSXBh0isnzsAi9t7gSzDS49WhbJ9f/Gv
	 4qNeJJtqw//gH1RM1BTHnLrzr/bxPwzyb6Dk09VqsBJGbs3TnulTtpSzV3uNOQx8opaux
	 7MvzTr4egCBqs0cIlhQq/GCInp+VXePj1vOx+6G248gfuxMB2FFADOaXRDSpFlMc3O7An
	 xeS0Q+K/U3F2NKLsdDc6pVAU1YNm7Msj6pxq/9XrCtGMrM3pxn+5nDvKA703+/C5eiq+3
	 AmDki8hS5l7gn5qOhxgPPytFIhUWmMJyCKv8hnUYKBjtviWjIS+BnD/Uw/tdR7fuxNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795911624;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=US5vu8D8A5rwWs6VLO4y/HDQFEJb/aO4VkVdYCaylEk=;
	b=ouPny3zOENKTpIS1xhOegP/jRPTrYNKX5rjDAfgRRBCJCmGH1poPTnlHJ1Ayw5Xd2NTc
	 7hRUA+6vX3jfGMjjhevQApzN/NIfYoipkGejIuquy/HmQ5W0GDvAWqZvOQZ93zcGXy0W3
	 dv+kSNlrGJZkoovY1ywnrpMOBkDY7WQ4xPf42PB4KTP7GR28K3IHuLDZ7uMC1tKfhFTUM
	 7yHF8ASCm4NJ7qKc2eYbgCWPbSk9iCySu6PHTB9iXbu3EEXbt5YFKPnU7ogo0Cxfl6t6v
	 uStr7P/rGr7zWN2t/qmwhLbt7YCbqima3KpWEnU3QkeWMTsUvYW0O1hFTCGpVKrM6fw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795911624;
	bh=US5vu8D8A5rwWs6VLO4y/HDQFEJb/aO4VkVdYCaylEk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X4S/b+6g8FI7NNE8mvqJjvEhTmeGK/vFTcxlWkoXyOtFbggtWVJhrOdYgYfWlXWip
	 cVFu37UclAdfw0KE69tIycE6dHKBdRkrCSeaWoRVXf7KiRglOyjrk/hqZ+GLOOyyDb
	 KRThONWVgFUYWLiZADpoKUU5V2UfWrMe0XJsY8VcENNF3+WCP3V5k7yUux0ykvja9n
	 zbqOg0y+8PsA2TCUDJMkx0sSL/iFHnaHKLDWYBp8WC2x5HtYJfAVksn8jZbOtDQWas
	 Ww3i8pG98ky0IOFUm5TrV7XFZAf+6IH/JqL3gVl2byI/PWVJOOi+6+61/9Q7Jxe3Pd
	 7HhqotHpbrBHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 767EE40612;
	Sun, 29 Nov 2026 00:20:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A7FE949D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 00:20:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8E2B14005B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 00:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SFN6uoqWvd0L for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 00:20:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 57F574007A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=pxeXW+FT
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 57F574007A
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 00:20:18 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jcSTq05xZzMlF4;
 Sun, 29 Nov 2026 01:20:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1795911615;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=US5vu8D8A5rwWs6VLO4y/HDQFEJb/aO4VkVdYCaylEk=;
 b=pxeXW+FTGqyU/8GLh9ty5JSWytS8FJFmApf4kF39C5JbF8jXhSW3B9MNHT0nKLdF456TH7
 2qPRCMVhsx4crkMucphmjllrl7Kb2sWkUBZeK6Yd2nJ/gCepOlJq6R5wzMb8IC0Zb8LnFz
 VsZ8bA0r2lKSxtECw2sKkJ8ApY2ZcINuZyjQ5pQfq6VJh9We8QQobsEOR1wmSYtHUo1gcJ
 wPu4e3XaB/ECuWI5KlpKtdMExtrlRKzb3q1yOCG2rRu0LbQVckEJudPE23E+cvKWVYi0L0
 tw9dXXqcSMo/y77jFMlrD+2Rf+h6OyZX4/zxWwJHUvZieNuxZ0RWyFM0x4Bd3Q==
Message-ID: <967eabd9-038d-43b0-8e98-87a741cc1d97@mailbox.org>
Date: Sat, 28 Nov 2026 10:31:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/8] usb: ehci-vf: enable the PHY clock through the clock
 driver
To: Mehmet Fide <mehmet.fide@gmail.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
References: <20261128072549.44595-1-mehmet.fide@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261128072549.44595-1-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 745256c64563cf8ca80
X-MBO-RS-META: ck3tc3efdbjesw6ncznoacfhu4t7pbss
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 8:25 AM, Mehmet Fide wrote:

Hello Mehmet,

>>> +	ret = clk_get_by_index_nodev(phy.node, 0, &priv->phy_clk);
>> Can we avoid the _nodev function here ?
> 
> Only by giving the PHY a driver of its own. The clock is in the PHY
> node (clocks = <&clks VF610_CLK_USBPHY0>), and no U-Boot driver binds
> to fsl,vf610-usbphy, so there is no device to take it from. ehci-vf
> already reads the PHY registers from that node directly, and
> sun8i_emac takes the clock of its PHY the same way.
> 
> The alternative is a UCLASS_PHY driver for fsl,vf610-usbphy that owns
> the PHY registers and clock, which ehci-vf would get through the
> fsl,usbphy phandle. I can add that in v2 if you prefer it; otherwise I
> would keep _nodev here.
Keep _nodev, but please document it.

Also, I take it that these patches are for v2027.04, correct ?
