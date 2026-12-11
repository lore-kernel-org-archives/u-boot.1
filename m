Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE48606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 19:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dupeEuoY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+WsQ85i
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD88E40C1F;
	Fri, 11 Dec 2026 19:16:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vR2tIQObPcFa; Fri, 11 Dec 2026 19:16:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E8BF240C24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797016561;
	b=eGlxKEjFur+W4RTZJLcBVfvE6PeT9ITdU0vLh9PSvogOpXkMPisfIxbjrH401bSR2oOg
	 COel6YfTJmsfud9n4aIQeKdYrLvfyqkZBaB20eE2sf4rKUYWc0EYLwzhUsCDkHyhrt1Js
	 77IOzub3LUUHbLC0pyKQen7sIloihSTqPL0VCYL0eadvKscAYBxuqHTPgjqDL97zigova
	 Y3TE2rPWkcJQheZcnI3BG2QvrmKhlBUVEPEK9/DUdspShQYCv0Bdc+2uXRMEJK4Eqrdg+
	 EZ0/kqJdDWN37PBNeyaPKfwl9OkPfTDxJtjX6TY0UuS8IQHlwDJt4ofYJjAkFkpwC0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797016561;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SrPO6SUamqhLJmdn0i05NZJmGx3aZAEh/dd2oOJIVy4=;
	b=jM+cNc4h2I4Bpz6AxT9MJY6PvVmDcUeiTZuexQ8JS8E4iVPfjwms96VDuKJUDJCmJKsW
	 pf5hiOyJz8t7MQXgRXFnTSCk1lpaJBp1Dg7mOt0aZsftRogRsAH/K+1KU2dbxWD5fDoyV
	 1VgFL22zZTuQPKiNEMJpk5n0LphHPCvT2tXamwlhrZLE4MDU7OGo+M/imgTpA76Yflyeo
	 8PTAbQ1sMGK3LM8LfL3IsKRPa0KVDyHEkxLcT/Y18ddkHOUkpJlplyq3S0OfWxQW2ryR+
	 OxCywbqzIY5HAAhKgTT0WoWIQYaotaqhO71Q0W5P9H79xkwaz5Pb7R50tRucGtkxdmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797016561;
	bh=SrPO6SUamqhLJmdn0i05NZJmGx3aZAEh/dd2oOJIVy4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dupeEuoY8JYeQt7oZa6x2tDkZWES09BjhtB1Jez5omCogGz1fR2iJt+PrS5YAlybw
	 yreXTj65xvkjmY2xHyJHvRVGLON7PapZyhAQGIiy9VrrqalaWUkeAXHbK8z4QguYNw
	 MKeHNl1uvrG2uqcb/ZWyOLFlt1Nq+GeRorah+ErtxYrCvuqx4q8Y/D0A/QZis6hN5N
	 RbXvCZxeGZ0j0Lj685bC/98wxgzzHGqMHitWyvsXj2yBUDg+ctOdvAkWOMqsz2Rh05
	 xs5mF7VzpWJxwFMFGYr+ol3KiiUYJrjP7UKp5KVlWGUHR3dVsSF8Xgg0Y3jW4sIV/H
	 MpaTPT+71aVeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8BF240C24;
	Fri, 11 Dec 2026 19:16:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CCD30111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:15:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BE7F660AC9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:15:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2f7r2v4Cih_1 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 19:15:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D0CB60642
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=alpernebiyasak@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=F+WsQ85i
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8D0CB60642
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:15:56 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so761437f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797016555; x=1797621355;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SrPO6SUamqhLJmdn0i05NZJmGx3aZAEh/dd2oOJIVy4=;
 b=F+WsQ85imJxyShwG2rZL6UengLg9evUX/429FMaB8xE8GiFXgO8HzjsLjZzGNcafHW
 R5uQdmfQhVCwCUFfoioMgy6XE5e0P2dsHFbuYaHVFZt3lYt2QVGh0U8nRRIrluAWaCeB
 +ynZiwngxc+ES1lntebjy1QFS/DWnXqDiaoGF6xhLATPOnth+zU6FjrQhdofnDV4bzRc
 JewD3kAvr8gtCL2UYJtXVamsJtf2fAOSPFEbV/85/CXfmR16Enzt2ID5yZ0gKaXH6HH3
 UYZHR7q3sAJYNYkPEu5k6KAUQIEURLsItKn2j8C+y7HlRZnUIsElih9qQLcgglhTIGc4
 39ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016555; x=1797621355;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SrPO6SUamqhLJmdn0i05NZJmGx3aZAEh/dd2oOJIVy4=;
 b=t98FIMhgQ/9CKXIDrrEWcPswP9EB2/AHMwvNMbuyhUda3EErxP6O5RLL+9A9QHyp6F
 8vQzo1jRjDgN7czcuAJ3al52L3thFv65T6RhGqqgPZVnSyxmimcVSyesv83YC4CdytuM
 3MAqTdzoY6jDP0sZ/T30reqtV2D1pDD0wSS5VqHRVx+KQsMqcgRy6GeMyyDY2SzfRfZa
 NHq+h9MuB20RD50JhE98dGqq+x86k9dYvI0ndtgmQGf6HxRoSNMRqAb3EtIEF4yT7QTn
 z4C+BagnDR6+aAeP+HKDLQTAMnpumUc5IqwadnNMMO/yThFLKDZ6a8bLUu846Q8QS4kv
 SW4w==
X-Gm-Message-State: AB4q+uFHNtI/VepwehGmhCJ/g8rpJCLXHo9lEV0GEISNBdriEZ6uEByz
 RgC8SHcb7lxCD2zdi76bpAkB+9MBGGnZ879rd3cNnfLwqF9ak06mK4fDLSgguh9e
X-Gm-Gg: AZFdTZdpBOPZMTNenHN0ZWkK05JvO4e1pk3NDW9Hmerd2iz/OeX7xQoadmFjL3F4/Yx
 8mnYuR2uHQGU9gH2zZ4RHPMAwXWe4xkwUaOOv9luZo4br6xQCg3/Jj39/OxkOspCX68nqFcp9Y+
 hcqB7Zv6/47MiIcoeC9TR6tLARKK3drU7hcmjQNuJI4derOPchWnWSDFuh/gPDjShojmJOPZQ3B
 twYZAfYVhwgNiwC6RHee6jyv68Z2M6nJMUawEO4lFCUh9yb2fvKLYC52W2zMtcRMsZEekwIH93Y
 tBD6oULmWf9gHGU3vfF8gliYCRbhc8HqRI8EtyCMOkEOzY0pezh9btRYIg4dcDVIJ22I80ekvm/
 1XszbGb9oOoIMRHepik4xhfl8HjZwigxJkyIrWixQYIfL3WiOYAKL1bX8V8SIYCT03LAeWplDID
 RmRdPaHsyHfaJpZ131x6ombdTsRGvsVcn9FZtEtQvm/9hZXqC824iQbpXyPXSe7S7ZfJcMMFPrP
 uj0CRZ9KpXejst/vmJ3jeOEhdBmpqyC6WwiRdDvTITfqaBf4mZ6bIWE6HNZUQITnOanzbvZ3LQF
 401Z7GmQk3Urcw2ggN6tJiubVprkf9m7Yhh5aJjMNrlhlWAG68TouplKq+gc
X-Received: by 2002:a05:6000:4545:b0:48e:88e2:fe6a with SMTP id
 ffacd0b85a97d-4e34094975amr4720919f8f.49.1797016554762; 
 Fri, 11 Dec 2026 11:15:54 -0800 (PST)
Received: from [192.168.0.13] ([178.233.26.179])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34253313bsm6503876f8f.40.2026.12.11.11.15.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 11:15:53 -0800 (PST)
Message-ID: <253cf653-f2d9-42a8-b88d-57604316f9c4@gmail.com>
Date: Fri, 11 Dec 2026 22:15:52 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: List membership regularly disabled
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: u-boot@lists.u-boot-project.org
References: <mailman.102.1796864037.1488.u-boot@lists.u-boot-project.org>
 <df6941d8-3f33-4587-a010-cc3a5319d69c@gmail.com>
 <8d424ac1-8386-4793-9815-c2e17fb3efa5@cherry.de>
From: Alper Nebi Yasak <alpernebiyasak@gmail.com>
Content-Language: en-US, tr, en-GB
In-Reply-To: <8d424ac1-8386-4793-9815-c2e17fb3efa5@cherry.de>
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

On 2026-12-11 21:18 +03:00, Quentin Schulz wrote:
> Hi Alper,
> 
> On 12/11/26 6:57 PM, Alper Nebi Yasak wrote:
>> Hi,
>>
>> I'm regularly getting these e-mails about my U-Boot mailing list
>> membership being disabled, like every one or two months.
>>
>> On 2026-12-10 03:53 +03:00, u-boot-request@lists.u-boot-project.org wrote:
>>> Your membership in the mailing list U-Boot has been disabled due to
>>> excessive bounces The last bounce received from you was dated
>>> 10-Dec-2026.  You will not get any more messages from this list until
>>> you re-enable your membership.  You will receive 6 more reminders like
>>> this before your membership in the list is deleted.
>>>
>>> To re-enable your membership, you can simply respond to this message
>>> (leaving the Subject: line intact), or visit the confirmation page at
>>>
>>> [...]
>>
>> I have about ~30 such messages from the denx.de list over the last two
>> years, and this is 5th from the u-boot-project.org list. The earlier
>> ones actually led me to lose some mails when I was less available
>> because I filter list mails to directories per list (and can choose to
>> ignore them for mental health reasons), and simply didn't notice my
>> membership being dropped due to this.
>>
>> Looking at what appears to be Mailman 2.1 docs [1], I think even if
>> Gmail bounces one e-mail per day while accepting 100+ that day, the
>> bounce score would build up and cause my membership to be disabled.
>> Maybe the feature is more harmful than useful for high-volume lists like
>> this, consider disabling it? (Or try bounce_info_stale_after = 1 ?)
>>
>> I have no control over what Gmail bounces, and can't uproot my life to
>> migrate off of it yet, sorry.
>>
> 
> This is a known issue in the kernel community as well (and some (many?) 
> big name companies actually use GMail just with their own domain), and 
> Konstantin from the LF came up with https://korgalore.docs.kernel.org/. 
> To quote:
> 
> """
> Gmail is notoriously hostile to high-volume technical mailing list 
> traffic. It will routinely throttle incoming messages, mark them as 
> spam, or just drop them outright based on some unknown internal heuristic.
> """
> 
> I have not used it, and the project claims beta state, so just take this 
> as it is: me forwarding something I've stumbled upon months ago and 
> never used :)
Looks like it can download mails from lore.kernel.org, then upload them
back into Gmail or other places. Sounds very useful, thanks!
