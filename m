Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC1E606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 22:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qM1QjYU8;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=FhwMUH80
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 13827606E2;
	Mon, 21 Dec 2026 22:57:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lIBH7TH9Yym3; Mon, 21 Dec 2026 22:57:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC25C605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797893864;
	b=HIGrPi9Lo9YIfhGwVTFWSHhO8z8l+3rdh4e7G80fcMQQnzumLfon1mYEkcqhMrrPOZoI
	 mp8eHxA/Hs14xbeLZZkQ+oaJ0DCmi1xQVf+0x3Gqp3gF5LxKPEvzpiCbI0oWI7zpFogj2
	 ErO+TsyAwvWDm5SLhFZaWGIKYTEq05daW8A+ypjXrApW6v+kSRrORmyzVo3QO4NcHOXWq
	 98qbwt/qh0zyXalZYVSkWXPJylTp/RVqV0TPRizl3l40HTepfRY0+5JBAPPT6Ol6W0AX1
	 smcshWXX8DysQCi4pfc0wjB4vyvwN9aQKVgGwy36R0JdrSFVyZ+tGtmqlwyLZ+bakmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797893864;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=D7xPwiNC0WARUnHg2PfPklFQer2kbLZi+XSSkCuzpBU=;
	b=sPyITnASj/ycLobg53tFGb2AMUuit3p0oYoznphSe3dhsylBDKs/jcqtIpAJw+iKvBOo
	 RSz8GuXEJhL/mb7JsgO0XeE/njgnl4HDI9fBeSnK1vBnLwJTscRrj8xo3Iq/97rosXIAF
	 /vU8/UbF1+WpXxbsS+xREjqCf4HxR4Qv7YjxG9sMFBV8bnLXUSn+G+zjNv3tf0nPOiJM6
	 tW2GN/ikaOL94h5x1ozN2IfJ/cBRnkFN5gdLz9A08Oc60eVAcKpoJ6hD4zfzVCwqrcE9F
	 1Qd7T1Nu/88BtOpho6vLgn2pG9xs3x1w5GQSGjRD/xGpSOGYuWUgNtt0YJqXFkgoosw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797893863;
	bh=D7xPwiNC0WARUnHg2PfPklFQer2kbLZi+XSSkCuzpBU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qM1QjYU8XEygOqp3losSKlMnI3lTPeYKYlo49lW1pvNt2p9rSD4K5Rob4ZtZEqpWr
	 cFB/Eb71xaqhfXDIJ39l5Dc1ns5WNYqRQ5QmblgUJ0k2Py1Qqz4rXpcM+jnR59QgfA
	 eKqo9vyyXodcD1kZ6wm+RZX1eV5VAPEMI9mmdwpZ8iHsLzVSOZj/HpCk9XRY4tVtPb
	 XawtRaFBj8HtMLqbWWyiTe7bZbps8gAO7I7alFl/rc6hywu+9kdxCyYyEaezaJtPHA
	 IgD+TXaPVt9m7Ar4oufRgDiuqt8arc0fPNkd/QJzwTEJ35o7gf2TzQKosRoxmXaoav
	 NJsG/kuO8cgrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC25C605F8;
	Mon, 21 Dec 2026 22:57:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 59306D3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:57:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 35708400D7
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:57:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kbJDXknVAKRF for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 22:57:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 63C764008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=tan.siewert@9elements.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=9elements.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=9elements.com header.i=@9elements.com
 header.a=rsa-sha256 header.s=google header.b=FhwMUH80
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 63C764008C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:57:39 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso100494f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google; t=1797893858; x=1798498658;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=D7xPwiNC0WARUnHg2PfPklFQer2kbLZi+XSSkCuzpBU=;
 b=FhwMUH80BMLk8cWV6KYdZ/XCUJrNjlUcVANrunfY1Ed3SnRH6Ec7fXrgKArNyLxn5a
 JoNU00r1+V2Jzi8m16Sya7lijzg75pNk2xU7iJ7aYqOpzSqys5dha3nImdY3EcOd7YfV
 OhakHLXo32y2Avc76DITPu/2Alzl6+8GiskJNDrgCxs3j3PeQdC0NIh0LkTMAo0ZrTR3
 /V7UApdtfQAQxMMQvGLAqnU1B3375n2k6rUGeEBj2ULfdR/MpULagCV6IXWAIhtlQFrA
 kHKfUteEAXvEyr0ry2dpMCY73Zwp0EOdAhwcO0gBNa2L29pcmCaYIUR5K7uNsS2gCJ9i
 JQVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797893858; x=1798498658;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D7xPwiNC0WARUnHg2PfPklFQer2kbLZi+XSSkCuzpBU=;
 b=kjHYE+tthUWY475dr75uoURh0YXV4LqaPchvJ+HdF3cJGdaYFeIhAZeZfUXj91KrJ9
 3SMMk20FY1EZhpjBtLKKhZ8I6X8gwaKe5e2QbIpjR4MhIoVy4KhGSTS2jGgfIeS9cSeP
 5MZL3nx1yTouC6zUM0pJx79xoLaamwyR7RtXItZNbE3HfBSL+/rkp5HJ6M1PAP9WIuTz
 IS5iiqe7DoTQXCr2TtGxU4ZaOM1Ux6f6A4KlzJAQP1TkpwB0ZUT2ZHcAGzfA+X/ueZon
 7xjD9/N6SHBrQbu/T2UYXyhSBXsSx5JqwSgP8koGg0QWH6ACfwvm13Z8FNZUAf1vE9Jf
 2HXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFIGFjfLiypfImgjqX7r1EzIKMavNO4ZGM01M5gdKJvuoX/ipnTCs8tbtqSinScmwiNfy32TeI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGNIaJfgEJHzbtA8BdwKxxXinSGdJhtwKp89A2lsEzg6KYrgpVZ
 CGQBjN1kwS80M/ab64ygWe/WZb7eKONb6YNCCKP/A/0eRouWhiJsvJ89oOsDFUHWxYE=
X-Gm-Gg: AZFdTZeoKXYT+XTUicO3+V6uo+9hhbcW5Td0KgKxSeUN+X6pjpfj86T54nRLB8bzS34
 U+MeMnNhDJsBPADWiGdmvMH/PMPmDQzzchwomafrISZ6AGS0VaIrlSyqE9rsJ2z/LJmFncMYp7o
 iSFwr+GBppVvWNhn7dMHW+81TP3+LB/zMs6qs0ykiGu/Q1yJo19+b1Fb+Cb5X8Wcs7a9dTMTEPm
 7SPl4tPVijzM1GX5mVeKqm3OiODrdS41IGiclzOovb5VYq5pCXFYpJuJT7EKR7LMkBXXJzlszER
 gmcu4YTAbYTwIgs/ZQvPObkSZVd67lPT9VeV7FgdPR6Gu8FlhOXKopCaw9MOZpy5i9n595ReLpY
 i13ZqO7EPgGHQn1GPYM0HUUvOqk6l/CIBp2rKkc5UNJcbzZqn3H2g6h0LatT4PGKF7J0+/M+363
 m2AN1xHaMaDRJWTxrAkgglwiLFA7Qz3x2491IhVrurMQMj02sUhC24b5ZL6AA8C2YvYhfpkIkMD
 qANQqZShPuDpzluDfzpg0kllVRIzdpNWtuaLiiPF0aHVjtNsf27Ipc42meQLRm0KdlXoWeMB0/s
 3STZame+eKgHbpBFLF9OxSF5A+937jP/3GmdXWdU4Z5EuIMJEdvVx7JD8ufBBA4ocfjjn6gPkzQ
 wLebxcceuDRPWC/dmJCyyiYPLYLWT
X-Received: by 2002:a05:6000:18a6:b0:4ef:f30f:28e4 with SMTP id
 ffacd0b85a97d-4f00dc00186mr214666f8f.29.1797893857535; 
 Mon, 21 Dec 2026 14:57:37 -0800 (PST)
Received: from ?IPV6:2a01:599:840:8f3d:afac:ae99:bc64:4585?
 ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedde09e1asm16810515f8f.5.2026.12.21.14.57.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 14:57:37 -0800 (PST)
Message-ID: <d076f7c8-2192-4d8d-847b-21fe070b8848@9elements.com>
Date: Mon, 21 Dec 2026 23:57:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
To: William A Kennington III <william@wkennington.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 Joe Wang <joe_wang@aspeedtech.com>, openbmc@lists.ozlabs.org,
 u-boot@lists.u-boot-project.org
References: <20261221080011.3505787-1-william@wkennington.com>
 <2a4cf99a-044f-4b2c-af35-d7747ce113a1@9elements.com>
 <e7a2a558-9dcd-4f51-948d-1fbc41c4dd9d@wkennington.com>
Content-Language: en-US
From: Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <e7a2a558-9dcd-4f51-948d-1fbc41c4dd9d@wkennington.com>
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 11:49 PM, William A Kennington III wrote:
> On 12/21/26 8:39 AM, Tan Siewert wrote:
>> On 12/21/26 9:00 AM, William A. Kennington III wrote:
>>> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>>>     - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>>>       HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>>>       eMMC check before FMC50[1]).
>>
>> I saw that myself while working on the AST2600 code. I do have a fix 
>> for it in my local branch but never pushed it. Given that there is a 
>> fix from ASPEED I'd rather like to have them to push it to u-boot.
> 
> Should I just send an RFC version of the series anyway? I'd rather this 
> just have more eyeballs looking at it now so we can get closer to 
> upstreaming all of the needed patches to run on real hardware. 
> Regardless I'll start sending patches from my end if there is anything 
> they missed.
> 
> I'd like to do whatever I can to help them get the rest of these bits 
> upstream.

Sure thing! I'd be happy to take a look on it. Just don't expect me to 
reply to it until starting next year as I'll leave for 40C3 in a few days.

> 
>>
>> (also, lol that there's an "aspeed,ast2600-sdram-edac" node but 
>> without a driver)
> There is a driver in their tree https://github.com/AspeedTech-BMC/linux/ 
> blob/25e2ef661b21360687715f5523cfe826776cde84/drivers/edac/ 
> aspeed_edac.c#L378

That's Linux ^^'

We also have an upstream driver in Linux, but not in U-Boot AFAICR.

>>
>>>
>>> Are there plans to upstream any of these to mainline U-Boot? If not,
>>> would you be open to us helping upstream the fixes (either new patches
>>> for the SCU_HWSTRAP1 bug or forwarding existing SDK commits with
>>> original authorship and Signed-off-by preserved)?
>>
>> I don't know about ASPEED's plans, but from my side my team and I were 
>> looking into reworking the AST2500 and 2600 code and upstream it.
>> I can't say much about it yet because of time constraints.
> 
> Same, I'm urgently trying to get all of our platforms off various 
> branches from 2019 / 2021 / 2023 and working on HEAD ports for all of 
> them so we can get upstreaming in order for any unique needs we have.

The more we can get away from old crusty downstream forks, the more I 
get happy :D

Tan
