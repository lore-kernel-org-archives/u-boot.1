Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49457606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 06:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pYirZ1mh;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=EF9CADox
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1EB69606FD;
	Tue, 22 Dec 2026 06:17:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FNw9PNgG2SW1; Tue, 22 Dec 2026 06:17:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 61CB0607BE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797920276;
	b=Fx+wpxJPQLoz7YolQK9gKZ7DU+9BnYumLu10poRRIm5h16Lc8uuxme1TvChOTNMoYo+o
	 xuQQvtoTPM/h7eKgAnapNfFQBVkYXyaGtNAR2ziCv0+mMgBdz+U/jp9nLp5KilXAqTvem
	 FhjZVsRVgr104YGxSYykLNd6smNBzrDGelYlF6RW0SevnXz/YnkIaaE9oaE72cPfzgamK
	 E9BrzIL40pmtSWKZufhvvZiX9CCRrex1ZIrhOEU/ySX/Rn4RifEeRIybnf0J54v33KeGq
	 hknV5G4uyZeBv4b4jQv9NAgA5I/Ta/BUE0FPdJnqpMDSYy2il3MSEr/eJ7K4mz43a9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797920276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HD6bqBRZ2xwUBOorZMoVfyCPjeU0HfIqFJYtYS09L7U=;
	b=IYsicEjJ3/zpB8d2APQA0WHsK/KgdnqL7r4RGEWH6Dgmv3Kyg+VZTpJZSX8V4Nwfe6o/
	 RQWPPupUh+CoCmW14gDVyGY8ADET0wEuSWNbjfhN68CkgkTmfIFsCtlZs9+BvQX7xNVNL
	 6+tMfe2QiW2CShb3RKXFVQNRZ4wX1NKXg9XA+jN+vfC6J1dz776dWOKRG+wxmt6LCMjc6
	 DULZ0HKu75IiOCR3yldRfC5UMtqC0GZ2IHVFfNJNtwWDYFVTdr1IfPIvvRmnILHgvP1Dr
	 dVpkPDd2SZFFPz+OA8kGp1dFvabxTOqcW7W5GYp23aGZEtp/Uq4PCyoyT9dmailte3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	spf=fail smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=EF9CADox;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797920276;
	bh=HD6bqBRZ2xwUBOorZMoVfyCPjeU0HfIqFJYtYS09L7U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pYirZ1mhjwTTNP9HWFxNMwthf1P2XAbozbC6ZVxFrlQGzLxg2tq9UPEjDxD7uBPwU
	 CPkd8HTDmUPTMn375khYgSTmdUDnzKFO6Cjfu87jglg1McpsheXEnU1aBmrEYpbv0t
	 FdvzIOBn+ERrmkOVE9Cp8k3kB+fEMk7HRbqDkXEea7kcB1RI3Ns/lUM3QiWz9iJhP0
	 Bx1wLRH0z1RIYyX5EhwTqWmUoAAeM5VYCjuX5fIKZBz6GXBEa9079VseVc4tyjRdk6
	 1T3oTY4o8fmOjm039tEVD3ZhARZ78Vn+wSr9uTqhvSojE34C3wLzMIaGmWuX9cwsxS
	 Ibvsi+Z+xmrjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 61CB0607BE;
	Tue, 22 Dec 2026 06:17:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CABEF330
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:17:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BC78B607BE
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QS46yZaMwvgh for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 06:17:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 628D4606FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=william@wkennington.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp3.osuosl.org;
 spf=fail smtp.mailfrom=wkennington.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=EF9CADox
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 628D4606FD
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:17:53 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id EFBCB83EF9; Tue, 22 Dec 2026 07:17:49 +0100 (CET)
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com
 [IPv6:2607:f8b0:4864:20::102a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id CB9318056B
 for <u-boot@lists.denx.de>; Tue, 22 Dec 2026 07:17:42 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=william@wkennington.com
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so274248a91.1
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 22:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797920261; x=1798525061; darn=lists.denx.de;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HD6bqBRZ2xwUBOorZMoVfyCPjeU0HfIqFJYtYS09L7U=;
 b=EF9CADox06Ys1vKmAHaWibQtmJty/7vZv6YJdVYwp1M78EeWtg279viM8Alsf/thG3
 zh3fU41aUgm/liEqyJQV1E8MQJlA9DQ2WMTnjaoe0O+L2fwSHpqnoRJUG9u/dtmivrhc
 9bRi6SiVUlNJOFKHm5Gr6pweQZpWi91izOHnmU3YgH488RT0UPuY1EPNwI6esyh6GiLP
 PdbzF2u4th7WTd3vdYvtbsGaOVv4tP7sncL1Q/BkVjxZg7FfyLQsuLqAB5r9t2tqycLk
 evgvi/lbZ3CvV4fJ+94CbII5ZVKg6/WCsLaGxbIYebcwsGKS4hD/5zhwzVo/DG2miI5R
 iuzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797920261; x=1798525061;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HD6bqBRZ2xwUBOorZMoVfyCPjeU0HfIqFJYtYS09L7U=;
 b=CFbwj7yqAlkv7BqIiKRZsPJDL0u356Nlz6Xz4FdSKETwDIynhqblsG45QRKeqxFtuo
 xvtBzIMRs9ql00bqAarpz8TP/tdTIDrXRa7Mn5gW0t8v30h/waF2x6/aIslCb3M1qz8f
 AV+7rbA4MzSOSJUhgWjkDjXixscJYtNnbHZBKnz70MdHwNA/BqWbu3/l754JucRdOP+K
 9HRBwvb3Es+AiL6wheJydZdGhKhMS5/q1O/bcvbSlUf9YzUkF/ImpFcbRRwQtV5vL/ve
 5ov/Hw88LpSNbs1GzwLJTgJmu2LS+Q5fvNm4ELhJNqP0Fr3giMxqpTcRZym8f2NPANPb
 44kg==
X-Forwarded-Encrypted: i=1;
 AL+hErF/FBOci0ZrKoB7Qd1ob8nuJMVAHLP/JeNwJMW9UXVbw54a3DeZaF2tDUzbv2xnMZB9ILJayXo=@lists.denx.de
X-Gm-Message-State: AB4q+uExQZ6L6olRfB5WFXY9GslQ2xZqI6A79Y8cr9Kj90r1JAWhK0X1
 3aVp6LyiLVgRRHzGQYM+w+F9igkieCW42lcxIJsYluW/Q5GxL0OW9eY5MwAnaaZGeDg=
X-Gm-Gg: AZFdTZesEV371+zAVvFRXE21kDVOSEx9i3HJ708ZmoT5T/uwy8Sdiw85m4SuQOve+WR
 IRfxBhn+C7Zfl9cU5rQDMoBEhCEULBUYKkIds6kicEo/+WP6H1FNqVBTlsVuJs5KJv/EJl2b6uD
 ApUI4L/+2iZ2nX5/odS6lZ6nqrbTcfLZEj4M1KLPBW7r16MflT33d1KSHC5ltF+/PgAkj4YP2On
 EFtzsuKJhbNixFsqKFUjq53i5jABJ3qW9hn59Gn/LRA8WVGY4cenbwG5K8umST6dl/Gd4Jiro3o
 WBiyUj8QzavT57zY8VxnQJ6aan0JTQW+Z7g3nlvsDu62FEBDEV4N/oQKGJDP++G6bFkwNG4blSD
 6Mk2Qrt4mQamUq13U8IRW7Xjey1bNce+hhKQeIBhdub/905aur9JLVBrm4MqnZ3SEvQA+wU8h4N
 HZlNEQ36vfXuxAHWMH6C5ptCemSKpuNTzceRo1R0GoGYB0Xvv1xHaUMZXOfF9XXj5kL9ZiDYc1g
 O3pcpY4xJmauCrwqtw/Gl2KaBGjUhreCVElrYbKLPTtAW9fyElby/ulE7N3uvpUGdH42jwBon+E
 cb/JdXVTcGVq9MJWljN+6IDbdMoJYekEyTwTAAFgj1bM7v49tbqUduIHn4r4k24kgCfPp2vokKx
 lWkycGZgDFAsthW71I9KHt2Ptm0plqkAAaqbEIxGajaSmBUP69g/6
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id
 98e67ed59e1d1-3bbbb441d0fmr682908a91.14.1797920260970; 
 Mon, 21 Dec 2026 22:17:40 -0800 (PST)
Received: from ?IPV6:2600:1700:5ae0:228d:d8e9:144d:352d:a6b2?
 ([2600:1700:5ae0:228d:d8e9:144d:352d:a6b2])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b5c49esm15823357a91.16.2026.12.21.22.17.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 22:17:40 -0800 (PST)
Message-ID: <34e416c9-06c9-4357-abd3-3aa3aa092aee@wkennington.com>
Date: Mon, 21 Dec 2026 22:17:39 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
To: Ryan Chen <ryan_chen@aspeedtech.com>,
 ChiaWei Wang <chiawei_wang@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Z-Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 Joe Wang <joe_wang@aspeedtech.com>,
 "u-boot@lists.denx.de" <u-boot@lists.denx.de>,
 "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>
References: <20261221080011.3505787-1-william@wkennington.com>
 <PUZPR06MB787491E5C221E568AFA075FD45F258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <PUZPR06MB787491E5C221E568AFA075FD45F258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/21/26 6:32 PM, Ryan Chen wrote:
>> Subject: Plans to upstream remaining AST2600 fixes from
>> AspeedTech-BMC/u-boot?
>>
>> Hi Chia-Wei, Ryan, Joel, and Andrew,
>>
>> We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
>> v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
>> against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
>> drivers are already upstream, but a few early init and SDRAM deltas are still
>> only in the SDK tree:
>>
>> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>>     - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>>       HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>>       eMMC check before FMC50[1]).
>>     - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 0f45281acf,
>>       9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M
>> reset
>>       on AC power-on, A3 UART1 routing, debug path disable, vault key
>>       write protection, and USB port B device mode/PHY clock).
>>
>> 2. drivers/ram/aspeed/sdram_ast2600.c:
>>     - DDR4 arbitration/grant/priority register updates in ffdd5528a0
>>       (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
>>       req_high_pri_ctrl, and regs->config).
>>     - DT-based ECC configuration from e971d16ae7 and fc48a99735.
>>
>> Are there plans to upstream any of these to mainline U-Boot? If not, would you
>> be open to us helping upstream the fixes (either new patches for the
>> SCU_HWSTRAP1 bug or forwarding existing SDK commits with original
>> authorship and Signed-off-by preserved)?
> Hi William,
>
> Thanks for identifying the remaining gaps between the ASPEED SDK and mainline U-Boot.
>
> We welcome your help in upstreaming these AST2600 fixes.
> Please feel free to submit the RFC patches, preserving the original authorship and Signed-off-by where applicable.
Yeah of course, I'm reviewing a set of patches now and I'll make sure to 
cross reference your repo for existing changes.
> We can help review and clarify hardware-specific changes.

Thanks!

>
> Thanks for your contributions.
>
> Best regards,
> Ryan
>> Thanks,
>> William
