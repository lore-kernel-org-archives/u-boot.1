Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02F5606A329
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 17:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FY+NedL5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmmvvW2S
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 488D940C1D;
	Fri, 11 Dec 2026 17:57:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MI9NurK_cwUJ; Fri, 11 Dec 2026 17:57:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 54D5740C13
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797011859;
	b=UQcmZf1gAt8BbB7JFwNZLzl5ddkNFVjN7iAozZbir1AWqA0Ij5YRpyCkNg+4Z+hug2/U
	 3QR1CfCQCZBUqlTHVCDGnIUSSdLuuo2TtjfZpT+kRrTOz7GGs/ITo2NEW9BaRAZhGPp5a
	 dFpjE7mAp3LvfK4OmioAerddaB0ZEDk3Ij/uc+SUof5ae5z3PQFUHV3thQ3FX7T6Gr3tD
	 N5WrzlI6oAUt5jZHVU6+2QMUoI+TRBXz6aCn1hpT2e96tnAwMAPF6mQ2JX8BMF1pUeZxs
	 G3OJ1JUXm6rea/LLcG9HqjlWHRdaIWHljZ5Rd6Afz0sv1BX0Forpz8H6d2AnVPxJgCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011859;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:From:Content-Language:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Zq27blMa9ygzyjcK6iWu8CV3wUmFaO0lO6dGhYb5LUQ=;
	b=KteMlu83g8Zuzt8SYPwKinzh/UTdDkcMVnfyedGUi7qSfCQ1WsgbiCfyclTMI1WFQT0O
	 P3FRAnh+kBgfj5lLGN9BRBm+UWetg8Godcu4iu3vUcah0QKXj3mUrBHlaLZmtPf65gxUA
	 sHn73bdmoweyREbItZEEgLBPRB2V2RmQckjZ1fm/WM6YUcoHv3Kfqq8YAWsLMz4Sxh+yF
	 v+nbKuip+4RmP8ix3CPzSTxZAeSP04ieBJTIHvkt1D+7AQKPw3IdQJuyvYEpWRoRc/ZiJ
	 PfnkszLEbQKf5zkuKQIuaHVZ4DALh1PcGb0KChk3DMFfL+anniANN7NFYz+GJ6ZbEXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797011859;
	bh=Zq27blMa9ygzyjcK6iWu8CV3wUmFaO0lO6dGhYb5LUQ=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FY+NedL5TPYP7rLo0N8lVfw3C6OYfJXr/ZR7VBsjjdiFEv3zgvWbLOuSuGo7expA7
	 3Z7uq49JqVXi4o59n94YA+ZPVEzXZAs6v0vRxxhwgS78cVJ2YTP+n5ms4weEYre3Y/
	 TgaJw6v3DhV1micZTi3Y8yVl+uGq2Hb7TCqSoeoNQDQKwc046IR4Av/zF9Uu6APz9g
	 mqYL+k12FvD+ub7BbLRnbp84UlqGUgIbZqLkypERLB0tJKKnnoTw8P76+Iyb8AQ/Nj
	 PubxujPEYJ/mj3btH4uNoeu672g3DK/WpJGtJznc33uHJih4kEiHdl9snXcxvrOwzm
	 ZXKt1aI1MZysw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54D5740C13;
	Fri, 11 Dec 2026 17:57:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F3E18372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:57:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E58EF406CA
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:57:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n20uhR-kXtp8 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 17:57:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C7E2D4005F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=alpernebiyasak@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZmmvvW2S
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C7E2D4005F
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:57:35 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so13876145e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 09:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797011853; x=1797616653;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:cc
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Zq27blMa9ygzyjcK6iWu8CV3wUmFaO0lO6dGhYb5LUQ=;
 b=ZmmvvW2SydNIAvuGfd5FW8zI5fSgw5i8g1mbjs+bZNLZqZ4bqA0zygjROVr80ENu2d
 +ahP0ztLcxvEmsfxNbPJXcpifBLDHoMmjzcDzGZzGFhmOfyjfNJchwcFUzdiIEhB6Sr/
 hYHyQOcWLzHyEc+ZkxHBJ5HLVEqTqwgJSY8f5/zOCVWRDfRf/JTPaeXv0/EYttgYkGcJ
 U2SOVCpfulBNRL3zp3vw+QJ+hdRq6rwPei5suvRjVKMNPEeS8Yi4fr/WMYxqXWbVPpX4
 jgPjeuWPGzpJBnN4qzo4g7Z2I783Bi2XzzQTESF6DCDM9GG9qrWyK5RiItE3qBKaDwUL
 YAsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797011853; x=1797616653;
 h=content-transfer-encoding:content-type:in-reply-to:cc
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zq27blMa9ygzyjcK6iWu8CV3wUmFaO0lO6dGhYb5LUQ=;
 b=rIR9U/GD11JqwSegxSHB/4c1o26xJ5Wz594LBjbiQAyojv2U+kcnA0RiLIP0HJrUU4
 ndMehacbnruCZnPtJKcnuKpJCc+onZzWEgl/Ma1+YsdduMTQ0asrJW1eV/6uoAaYEgJj
 686c5Bq2Q43GZvatXGe1dCsywdhS++TUK16Yq1PlFGAkKJjzWK11zztSluPdpm6FzS6a
 21Lmi78c42jEQgYAZ7KLVN0L8+RlyD4TsN65BxuQaJVhjZbo+/gJJNklBGEmjYsEnyhv
 F3Ac/3xuH92c2BHfdA9qw6iy+l0SB+7bTaZcPlqVF4lsc1jlRf8A+AtHocqoCZ+ICFs1
 +UKw==
X-Gm-Message-State: APuU4Z+qonkRICrW5Mw6K6ERbGjetHbB16iWcP6A5dSNbbAHKQP4jmkK
 u7oM7iPU2KUY4oik+iSRPxavSVFC5dt1dcqJysqvq+bjTiOY1Pk07xyRyoFVDix/
X-Gm-Gg: AZFdTZcBSLd2FZXYhypVpw9phKOmtZ9NFDyIrKpYQ+hL11uqgdSsW8H2cJKZeFbx+BH
 bCycRxOoYXS+X60masx38QMIBXqUncmYrOxCIQmm2gZxd/EjdU06+xjjD+man1u3IEwLMI4CQwb
 t7whROJINAyYV72vimzXWP/htk8IKPLqneLZt65Rs8kLEsW+ziexrPzByYEsxXw0jtBlZRruqM0
 EvFdJlbmMUrjw5HerK+lPe5yoOFjyyeah//oznVMpoeJIZ+AXZkm/IjEhfLazU8sLKNE+5sQdhw
 e0CsUlLmkng/OzxOOBZeWAMh0UO38i33QSfTp4woowtaVPMcnyjvDfTZ/ZMMSsC+1LdZ9fYincA
 cc4Dy+xvoeKxYavWzkYYkZVURsFL2HPZ0rqAT4SfDNQ9ohawZwH4eb71CVDOS5zI4NULqKKcVgb
 LIQHYcs7Nlz9eG/qlo1igwWUINLckA77Tsu2VIgqflLbTqqzfi1VVpcZJDvgzEvnbJNxcSxuoqp
 SSwl+k8FK9pLKtiABNC7REXwEMjJM+Y3nD8CeIu82VhGPtjSjXnny3g5+5s6NgR1lkwohqD92P2
 RhJXuV5f4bk6FgO7scvNiAKAJa740u68q32BBqpfGaENJjbnopWQ0wXcYbsq
X-Received: by 2002:a05:600c:6386:b0:4bb:a5e1:8288 with SMTP id
 5b1f17b1804b1-4bc279faa7cmr67518305e9.6.1797011853142; 
 Fri, 11 Dec 2026 09:57:33 -0800 (PST)
Received: from [192.168.0.13] ([178.233.26.179])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aebf83sm69015885e9.4.2026.12.11.09.57.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:57:31 -0800 (PST)
Message-ID: <df6941d8-3f33-4587-a010-cc3a5319d69c@gmail.com>
Date: Fri, 11 Dec 2026 20:57:30 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: List membership regularly disabled
To: u-boot-owner@lists.u-boot-project.org
References: <mailman.102.1796864037.1488.u-boot@lists.u-boot-project.org>
From: Alper Nebi Yasak <alpernebiyasak@gmail.com>
Content-Language: en-US, tr, en-GB
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <mailman.102.1796864037.1488.u-boot@lists.u-boot-project.org>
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

Hi,

I'm regularly getting these e-mails about my U-Boot mailing list
membership being disabled, like every one or two months.

On 2026-12-10 03:53 +03:00, u-boot-request@lists.u-boot-project.org wrote:
> Your membership in the mailing list U-Boot has been disabled due to
> excessive bounces The last bounce received from you was dated
> 10-Dec-2026.  You will not get any more messages from this list until
> you re-enable your membership.  You will receive 6 more reminders like
> this before your membership in the list is deleted.
> 
> To re-enable your membership, you can simply respond to this message
> (leaving the Subject: line intact), or visit the confirmation page at
> 
> [...]

I have about ~30 such messages from the denx.de list over the last two
years, and this is 5th from the u-boot-project.org list. The earlier
ones actually led me to lose some mails when I was less available
because I filter list mails to directories per list (and can choose to
ignore them for mental health reasons), and simply didn't notice my
membership being dropped due to this.

Looking at what appears to be Mailman 2.1 docs [1], I think even if
Gmail bounces one e-mail per day while accepting 100+ that day, the
bounce score would build up and cause my membership to be disabled.
Maybe the feature is more harmful than useful for high-volume lists like
this, consider disabling it? (Or try bounce_info_stale_after = 1 ?)

I have no control over what Gmail bounces, and can't uproot my life to
migrate off of it yet, sorry.

[1]
https://wiki.list.org/DOC/Mailman%202.1%20List%20Administrators%20Manual#Bounce_processing
