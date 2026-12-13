Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FDD606A331
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 23:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TIfKx5fk;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=A5kDsB/5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1546840B8E;
	Sun, 13 Dec 2026 23:21:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id doDY-sa2P-1A; Sun, 13 Dec 2026 23:21:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C82140B5C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797204117;
	b=dtPcrXUdRhe+0knhlsTTd08vfIA/U5MKZfp6HpgR5gr3WvMt28Iynq0/9+yuMayjTka5
	 7djGkDtKQ8gKJR/tWv69g+/GIHMkvNio4TvNao9BvmwVt+6dk9q9RQkh+MDoKUXEKBU1M
	 xKJ8bR+eXRLrEtNkbnpu05osfyiG62OceYl2Cc6AE+ipz5cSvBcdg5l3uwci2mNgFrAdv
	 5V8+7dhHb4n6S+26Ph4H9bLvKhT2o3RD8cXRDhwn5pmeARDU66hqOOFcOxzcxLUhq0BqF
	 TzJEC08C9/fAjisQ3PVQYrPIKehkkn63nnhJqfhmhHg+hLOOTKhNLeG1BL0B6v9q2eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797204117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HmUjhFQIDbOPWkVmQLUv+Y1mzi9N9dMI2dPkwYE47v0=;
	b=THGC9Y2wkaO6a/BfKf+pc75IGcAALoOf9so5kFZYfH2mwNmh9GlE9C1XO0XBQzYHj7MJ
	 OZGOC29IiMCPVwtD/S+UVMeOujB1LO4dfyX2gyiJU+GMwUur0fUTVwEE2MMQIViCu9yj0
	 XUbcQVaeDq4mfAUu0C6hJmUMTOs03odKuiYC/iYEc1sl919Nz6yX1VVEnsu3XPFDILPfg
	 f6nKAwhdq54l1j63dsFZPoWTnyfNJ6bNZqwwnlVnHlnvV9b3XAFyOiopYwnweMXE0a/2H
	 nTd17dyHlHqRknK8CkbsQ1giIvZTeFfwPGgG1oQlu+z9C1xuABwqYsulW/fuyc3KNBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797204117;
	bh=HmUjhFQIDbOPWkVmQLUv+Y1mzi9N9dMI2dPkwYE47v0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TIfKx5fki2nhDRzSXGwVpt19EqTG5g3jnu2BBgq6b525Q5pOGosIkS82faSvdPFLX
	 GF/v2BRihCraTBPW4mWyUIlQb8nhrNFQHz8iOAkYR6zD+t+co5YY6O5UK53oesJH6I
	 y+DQqec7h/cvzpJIhQgZ+wUETM9Xc4V1mTi28aVfKilBXFphQyK62YBF7mYsB6BkQc
	 x1KdZT2hOxJdyLUf9224+psVBX+w6ZgJfm1ahsfkXrJ5bQKWJWSGklqfVWsEESJ1LH
	 ++ERy88TiO/yQyTMXRDlnnMBb9XyyYOMc/iYcnLJOUgybJff8MP2AoNrDUnhR+4Mhr
	 IFD74vV852rhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C82140B5C;
	Sun, 13 Dec 2026 23:21:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A9E9364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8B1C8400B3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JJlZuD9IUrxE for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 23:21:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5137C40087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::101"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::101; helo=mout-p-101.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=A5kDsB/5
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org
 [IPv6:2001:67c:2050:0:465::101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5137C40087
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 23:21:54 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jnfTW0HrYz8t48;
 Mon, 14 Dec 2026 00:21:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797204111;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HmUjhFQIDbOPWkVmQLUv+Y1mzi9N9dMI2dPkwYE47v0=;
 b=A5kDsB/5W1uz/yaweSVjhGNeog+gkdf96cyOQnNlLxYRcg9mqqusblVd2usRubn2YIlnQy
 WYU4yvXZsBNYAyDE8Zu+kkEl/vgT9F2Os2BT0fh6bElVYAecB9xIr6Jqv1YaX5tP3EYTo8
 YKdSEWmqSiQNIFVACNI7yG56tSij+05OjJEBoRc3rwrUD1EHD8z6vz4LFFpIMz0+LFyXR4
 DxKUmuyRuoVkdVgDG/XkraUm+qK79IZbPVgmQPuDoQGuAdYQpf2ykfUfeA8H6yhejdjg17
 yd+srAbEIb5loawu4Ot8MOLnAx5nEc7nLYU1YklGJy3lGUlYX/rSHLvSGg2oCg==
Message-ID: <5d013ade-038b-4601-a0a7-20719d5e563c@mailbox.org>
Date: Sun, 13 Dec 2026 09:37:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 8/9] usb: ehci-vf: enable the controller clock
To: Mehmet Fide <mehmet.fide@gmail.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>
Cc: Fabio Estevam <festevam@gmail.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Peng Fan <peng.fan@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
 <20261207171029.3605814-9-mehmet.fide@gmail.com>
 <1e520367-7ea6-432a-8776-4adf15a040e6@mailbox.org>
 <20261213082241.3926462-1-mehmet.fide@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261213082241.3926462-1-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 83ip8aim56ue9boqhm4ami8jemwhjr56
X-MBO-RS-ID: 1e95de30873ffbb9ec4
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 9:22 AM, Mehmet Fide wrote:
> On 12/12/26 7:29 PM, Marek Vasut wrote:
>> struct clk core_clk; (or something more distinctive than plain "clk").
> 
> Will do in v4.
Thank you.
