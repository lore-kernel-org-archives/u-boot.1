Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF059606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mh7PhK0j;
	dkim=pass (2048-bit key, unprotected) header.d=embetrix.com header.i=@embetrix.com header.a=rsa-sha256 header.s=rsa1 header.b=kcrFmHNM;
	dkim=pass header.d=embetrix.com header.i=@embetrix.com header.a=ed25519-sha256 header.s=ed1 header.b=ABIkx6vO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 584EB40B2F;
	Fri, 11 Dec 2026 11:32:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4b85H6hgqi5O; Fri, 11 Dec 2026 11:32:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B91DA406FE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796988730;
	b=Z/cRHXFjPBWLIUFPpQU8kricISjJKsYzn5ENcK9Kiz83GXbcd6qYf4IL0nnnbqB4m7Am
	 MLufgpMNGpF1XBe0srGj9Vqmw9J4N2ZqQ9YAnFB9QJTSHylT5g2NC1hHort0pNdiJskBk
	 NMpolWK8TLHAeUG7u1wnvOH0ZG/1bP9dTTyjp99wmUVot8FcykdCKDeYAgEywAkiUmF+/
	 c/oIiuBL3P5mjiEgq2UM9lbcfTapVr8Rlcl0WlTXU3wn5C94BqG77EhT4d1invcgN2qB/
	 n/nTb5cYoVpAC+kV/dMxEEjjPhi2evzs7+eRTcseI3Jm5ckDfDVO23onKEU28FMnPPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796988730;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Fyy6X/Jevw5xuO3b9ALPKzWxUE1DlIaW8tX6nETO/wo=;
	b=CJ2GoYTFoOSQN102cZHsrd0/xHpGCoT//QIycIjgh6GPhtdoQ5qKq73Bf6jrO9gJznZE
	 X6eG3YUjhQB0Un/aK9Q5NGlUUHReN+q55SwkWQGDx35IcIUJvrFLyoLPySlzfenBxvyhF
	 hyCCa19lIq6tO3LeWG1smbiUHbssFVZ7mvo7DqQc5uwbzliLr+f6RmFQVi/x6/aWXHyNS
	 rLPV1d4vfWp2ubuWnKh8AfFv8SKlc6gnnxi7YxVvlhYuMV5SJv0EsmTTC4M4CTb7yhCgU
	 XbXNZr+v1C8lDOgf2HgtEwFa9WzgxCnEiKv/xGtTMLG+yW6wZXVebY3Yd4ppliZWKxw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796988730;
	bh=Fyy6X/Jevw5xuO3b9ALPKzWxUE1DlIaW8tX6nETO/wo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mh7PhK0jL/i1TLZBbbGDtA8UaS1mPvluVWeis5RT5/6jAvN8YN/rS8gGu8aG7rgS9
	 kYdcCXf4SP0k5RiVmgPp4skJ3cULuydZ/S2cif0/leaBRKFKf7uA8awCc8xt4cWrxc
	 p44caFrRfKZ9QUGEx+CdygFBRTMHARLDlP2Ks8mVW60uq6WcZk8o1ZdOL16ZNMXVY9
	 fkNVl1bQq8cdUtFteKzODShTjUur1+mypfpivUDS2rISXd5Gq8YtwSNXnNBMbiH5ZP
	 UEginex3KPaxhhMbK+Hv6o9WdmweVP1kGAVdLou41KEp9oy3om8Zua3nd+SO86zxEf
	 Zher65pqKwGLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B91DA406FE;
	Fri, 11 Dec 2026 11:32:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 520A6426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:32:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4FA9E80A98
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:32:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2hY4X_DA-4ai for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:32:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 894FA80A90
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a02:2350:5:505::1"
X-Greylist: delayed 65 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 11 Dec 2026 11:32:04 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=embetrix.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=embetrix.com
 header.i=@embetrix.com header.a=rsa-sha256 header.s=rsa1 header.b=kcrFmHNM; 
 dkim=pass header.d=embetrix.com header.i=@embetrix.com header.a=ed25519-sha256
 header.s=ed1 header.b=ABIkx6vO
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=2a02:2350:5:505::1;
 helo=mailrelay-egress18.pub.mailoutpod2-cph3.one.com;
 envelope-from=ayoub.zaki@embetrix.com; receiver=<UNKNOWN> 
Received: from mailrelay-egress18.pub.mailoutpod2-cph3.one.com
 (mailrelay-egress18.pub.mailoutpod2-cph3.one.com [IPv6:2a02:2350:5:505::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 894FA80A90
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796988653;
 x=1797593453; d=embetrix.com; s=rsa1;
 h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
 subject:mime-version:date:message-id:from;
 bh=Fyy6X/Jevw5xuO3b9ALPKzWxUE1DlIaW8tX6nETO/wo=;
 b=kcrFmHNMOl3sy46fI/XUwPGCBC+/QQzk6RE29cjLdZTwgwvphQy14JBkH6yLDuFJzcH3GS198vDCl
 CVrjTWV2gAOWi7fnIkF5vjs+RaYpYhjKuHMCkm93j3MkXT1n29kcsMIX6XXK9x0OYTG5nuxvRFhotx
 ullEMCHuPS4poZDTgpa8anF9o5SNrcTk/KW0jtp+E/61mkpmhgR32SdhKX44saWdm22ZfSOMYZtFJ7
 xV0Aa2EdjzZR20kYQ/lSnEYXWF9ujeS3X3b/ptM3RxKMiZAVTIYVj1t0XDAKnvEmdXbHhzNQOSqRye
 0WXu0+Fig9rUTFeq2Ahwdmg7cRdfgpg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796988653;
 x=1797593453; d=embetrix.com; s=ed1;
 h=content-transfer-encoding:content-type:in-reply-to:from:references:cc:to:
 subject:mime-version:date:message-id:from;
 bh=Fyy6X/Jevw5xuO3b9ALPKzWxUE1DlIaW8tX6nETO/wo=;
 b=ABIkx6vOVksuk+LxK7US6E7F6Yf6/XZJzc6jpRpwuj4Kr7wIp5MqUNph+lIVmid0v/FFeQbQa4NcH
 F7MrAUMDg==
X-HalOne-ID: 51aedcc2-f556-11f1-bee1-c96c54b4d3b1
Received: from [192.168.178.180] (ip-092-050-095-085.um29.pools.vodafone-ip.de
 [92.50.95.85])
 by mailrelay5.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
 id 51aedcc2-f556-11f1-bee1-c96c54b4d3b1;
 Fri, 11 Dec 2026 11:30:52 +0000 (UTC)
Message-ID: <f177504b-3838-4f79-987c-5eefe8a30abb@embetrix.com>
Date: Fri, 11 Dec 2026 12:30:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA verification
To: Ji Luo <ji.luo@nxp.com>, Tom Rini <trini@konsulko.com>
Cc: "ilias.apalodimas@linaro.org" <ilias.apalodimas@linaro.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "mkorpershoek@kernel.org" <mkorpershoek@kernel.org>,
 "sjg@chromium.org" <sjg@chromium.org>,
 "marek.vasut+renesas@mailbox.org" <marek.vasut+renesas@mailbox.org>,
 "pbrobinson@gmail.com" <pbrobinson@gmail.com>,
 "dlechner@baylibre.com" <dlechner@baylibre.com>,
 "hs@nabladev.com" <hs@nabladev.com>, "xypron.glpk@gmx.de"
 <xypron.glpk@gmx.de>, "heiko@sntech.de" <heiko@sntech.de>,
 "raymondmaoca@gmail.com" <raymondmaoca@gmail.com>,
 Xuegang Liu <xuegang.liu@nxp.com>, Ye Li <ye.li@nxp.com>,
 Elven Wang <elven.wang@nxp.com>, Maximus Sun <maximus.sun@nxp.com>
References: <GV2PR04MB584179A52FB5AB12D8BEAF4F4988562@GV2PR04MB584179.eurprd04.prod.outlook.com>
 <20261208161853.GP3176972@bill-the-cat>
 <GV2PR04MB584179B40548C200285C6001DA88532@GV2PR04MB584179.eurprd04.prod.outlook.com>
Content-Language: en-US
From: Ayoub Zaki <ayoub.zaki@embetrix.com>
In-Reply-To: <GV2PR04MB584179B40548C200285C6001DA88532@GV2PR04MB584179.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ji,

On 12/11/26 03:39, Ji Luo wrote:
> Thanks Tom!
> 
> Do you think if we can have an ETA for the target?
> 
> BRs,
> Ji Luo


I stopped following up on the RFC as soon as it was agreed to go with 
Mbed TLS. TF-PSA-Crypto already has driver-level support for ML-DSA-87 
only , but the upstream issue for exposing it through the public PSA 
Crypto API is still open.

U-Boot would also need to move the relevant FIT verification code over 
to PSA Crypto. Given those two dependencies I don’t see this landing in 
U-Boot anytime soon...

There’s also the question of the root of trust. If the ROM still 
authenticates U-Boot with a classical signature, anyone who can forge 
that signature can replace U-Boot and skip the ML-DSA check entirely.

On the i.MX95 (silicon B0 PQC), I’ve already used a different approach 
by wrapping the FIT image in an ML-DSA-signed AHAB container and used 
ELE to authenticate it.

That extends the hardware-rooted PQC boot chain through to the FIT image:

https://embetrix.com/2026/12/08/sec-boot-pqc/

U-Boot could also delegate ML-DSA verification to an OP-TEE trusted 
application for example:

https://github.com/embetrix/optee-pqc



> 
>> -----Original Message-----
>> From: Tom Rini <trini@konsulko.com>
>> Sent: Wednesday, December 9, 2026 12:19 AM
>> To: Ji Luo <ji.luo@nxp.com>
>> Cc: ayoub.zaki@embetrix.com; ilias.apalodimas@linaro.org; u-boot@lists.u-
>> boot-project.org; mkorpershoek@kernel.org; sjg@chromium.org;
>> marek.vasut+renesas@mailbox.org; pbrobinson@gmail.com;
>> dlechner@baylibre.com; hs@nabladev.com; xypron.glpk@gmx.de;
>> heiko@sntech.de; raymondmaoca@gmail.com; Xuegang Liu
>> <xuegang.liu@nxp.com>; Ye Li <ye.li@nxp.com>; Elven Wang
>> <elven.wang@nxp.com>; Maximus Sun <maximus.sun@nxp.com>
>> Subject: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA
> verification
>>
>> On Tue, Dec 08, 2026 at 02:38:44AM +0000, Ji Luo wrote:
>>
>>> Hi Ayoub,
>>>
>>> I'd like to revisit this RFC in light of recent reports of advances in
>>> AI-assisted cryptanalysis and the NSA's guidance urging U.S. National
>>> Security Systems to accelerate their transition to post-quantum
>>> cryptography:
>>> https://www.frontier-enterprise.com/nsa-advises-immediate-transition-t
>>> o-pqc/ . This seems like a good time to revisit ML-DSA implementation
>>> in U-Boot.
>>>
>>> Has there been any progress on the series, or is the plan still to
>>> wait for Mbed TLS support before deciding on the backend?
>>>
>>> Thank you!
>>>
>>> BRs,
>>> Ji Luo
>>>
>>> MPU Software Android Team
>>> NXP Semiconductor,lnc.
>>
>> The general plan is to be able to move forward with Mbed TLS (which I
> think
>> is generally viable now?), and some additional resources to help move in
> that
>> direction would be much appreciated by all.
>>
>> --
>> Tom

Mit freundlichen Grüßen / Kind regards

-- 
Ayoub Zaki
Embedded Systems Consultant

Vaihinger Straße 2/1
D-71634 Ludwigsburg

Email    : ayoub.zaki@embetrix.com
Homepage : https://embetrix.com
VAT No.  : DE313902634

