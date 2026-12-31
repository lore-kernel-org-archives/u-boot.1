Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B128606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 00:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JmBilupd;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=RoqG0i+D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 37E90405DD;
	Thu, 31 Dec 2026 00:28:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dEPUQx8LSsY9; Thu, 31 Dec 2026 00:28:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6BA6B40592
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798676934;
	b=g4aaBatDxk/jzCXvaHb+hrDFMrw6o4iKEx4GxO00TQ3hK41Z7YaMAWZs3NSEtgod/sYP
	 VUqpTx0bLhBr4RNl+noLcg7dkXovgV4dSZ7oZn3L7qmdnCJ/1T9c0HAWbM6LXSct0ck7k
	 uxyVEHnlSWh8TSj81Mza0deMl+NXq1MaV4WQsJi+vBvkyFtPPtobU+XnYyqo02Sl5PL4h
	 dN1/9CXAW3kjJeICxathpcE7t7FgAVOuK5s0UjHRgzgjtrOqx09+tYqXHVDeoSKEF8IwW
	 WbzSDVhPydi8qK4m6CGDNU/S7fUuT5JjNz4rXV9ptSnONol67eexkT0QBn2Q82s7gWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798676934;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=599Mz9QhYebpbkX24FhTHHYxA0DIve3mtj512U0hBMs=;
	b=Q67N/780mF7r/WkFakG6DbIHfwYpPrzgVYJO3GBE0tUm/DgOPMsxuOIh9XaKBvEbNF7A
	 hZTlrmrm/zhpJXOO/dG0HY7ID23x/ZlCikgHAyGQhOPAFwuvkXQms9EPnx77lSZQufCiA
	 7QrLUbHJmvzeJPyO/q535CgIhptyiaRD2n7OZFbVcfA+UznCoYvHtktEyolfLhyasjSIL
	 K2WSCIw++ETciWKsCEauMzzq5R9Hca7+hufjtiU5o2w+om76rPHJmtBHnQD74sQeHxZ0u
	 sexm6dQ1H4s8Lty1i2MmrLq70MNRF/HnEAQTAXg6Y3Ljo/u6zivrMoQOY7l3KX8DFUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798676934;
	bh=599Mz9QhYebpbkX24FhTHHYxA0DIve3mtj512U0hBMs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JmBilupdNIe7hwBtM+nzatC27HeUU6r9Vxoa5gmBfVB9UnE0xaZFSfhZcUeVtvc5l
	 aVyAzqSAj5mNx3iZ3VnvBpSbvtDugmU3+zNPak673IpXCx6FTcDBals/EeiBjT9DWV
	 PoCFiTDax/hGBhAjHDlJlEKrOcDp4dzKV78beomI5D4FhNK6MCuY5pxVVOa25nXtFt
	 nxf/RPDy+PDq3r0ha+sL3SG1JYiNwnbhneBkXxXPf6zWclyJVqE2vz9K+fv56l2Z4C
	 WZzq/hpROxJwwCMcgh+tHx+qc0iygikaNC/QEMb6PjfC49WiNikX97yzfMLGrhiMYq
	 zcDVy3r1QY0CQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BA6B40592;
	Thu, 31 Dec 2026 00:28:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 529972DC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 00:28:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 37D4B80B59
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 00:28:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IJECFSDqrXjK for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 00:28:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8317680B4C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=RoqG0i+D
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8317680B4C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 00:28:52 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-7309ee564feso5193793eaf.0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 16:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798676931; x=1799281731;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=599Mz9QhYebpbkX24FhTHHYxA0DIve3mtj512U0hBMs=;
 b=RoqG0i+DXw7vt2k8OJp2AudWM3ZvE74DmgBRo+ojWtKJV0AP5mluPUwZGZos4YjQk+
 O81GQBHpsNx6n1HyaStnKvLVJZt8yEIxndPbbNhHJngIH/kbJ45Q98JL1U+bg14cj//0
 mmCkjcBTf7muajrNARNtiQa+wSdeIrk5mlc0Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798676931; x=1799281731;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=599Mz9QhYebpbkX24FhTHHYxA0DIve3mtj512U0hBMs=;
 b=fiw+Z3iIn8XaYi3MHqvR7MSXiKESPjbJg72J2/PJDzooa5LhZtefYGJebT68lTRjKh
 XAY1ICF33+iAUTzVh6yg6/u53nSyjYBSVDkWJFI6OOhMnuRRjUwg6nr0pvo4+N/44d+O
 yNnYg+vrXpUJ5yrhyRe+eP3lg5WDbWrHBWLPu6j3G7n15noY8NZ/D1R18CraYvT4mos8
 iyV22+w9xzfAo0FRGyZRa9vyJiXtzYNI6zA5ncxEZFkoiwK+HlXRO1iZ31ljMilZelbr
 nMVgEKIdqXhVNmMgImek2cJ+WMyjwo0DgXT8Qr1ADIElVOaAHu7srFMY0PtdheyH6lMM
 ldNQ==
X-Gm-Message-State: AB4q+uH7CCI+coEuvv0HNCBEJttKzNIraMj70W29GMNPa74xj14k8lNM
 hYiL5h91l7mmLx9qbGnZtfA3uc+jV2KcDi0C2FSBQ9RFXjTCBONyXJtz2TEUPpZ7hNIVMYdaB1g
 GMrFIaiTWDA==
X-Gm-Gg: AZFdTZfgMAMXqqub/LSzczhltAg6VjsYiWEZDLWsWHJ5+08ExKfxNW9AGeapSdzdumX
 M4Llx/kIBkZ5Sg7oxBg7U+8J9PQufoWW4U4Qvv3F3X9BLRFRe9KKROZ0Qz2K2Y3jhA7M2aRqf+N
 drOQJlOHpX1nOECUZ47MtH9tpFWbCxqwCsDaS8wItFIneqJ/lkXx6bqWzhaLTp913jNEPj19qZa
 cYlmWKJHYmVaUao9iFPIHiEuHU98T0x19nZf77gklZcOC518t9sNOzKczqTSNGolHBK05dmFWIW
 WUqpY4EtCki9z56L1qt0iwQwxqyKA4lyjnNU3Q+YWIAl9+uB07sBQRVA0GQ2d/cfaZd9vM9q6bZ
 OSc7lEzCTBhUdTIaD2VRHfLVmTSNQQ4gsbpRCnX1ztvZC9rbil4BhALPahw2wMMfn+0JgMk2Emo
 nwnRrElB2XOavAHneQDP9ARDBDl8u9UdzkYCq9Hol8k9/WRiLPaLaQWBnOd/yAlezOdDIxaesvi
 HCUQ1+hEzlxSs5e143IFrPatCwY6y6haYF01L8Jr68VT346eiQzwUGkNBuGkct/jOb749Q3f04u
 q2tmrnPSUyUb6iy5cVo1rqm778JYilG00HPvKMrfeFwvc9AJ2AOdy5gOoaTVIr5jzSjLcV/Hh4z
 WqqGRxT9PVbw9CwisU5xwYbAlrcfafVYB8QhiHFrFbjHxC3xs6Suqq/XjzqhZykBr9vJK6wZx4i
 RBc74u9hPXkFdqVy0yUGU/74Rnbdry8Ol6hL/S8rTqMiXo8iYudo824IJPuOoGPpY/s6kRvyRY
X-Received: by 2002:a4a:e291:0:b0:715:205e:4b72 with SMTP id
 006d021491bc7-73ac48a7534mr13381175eaf.24.1798676931214; 
 Wed, 30 Dec 2026 16:28:51 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6735cd86sm27926926eaf.3.2026.12.30.16.28.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 16:28:50 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Petr Hodina <petr.hodina@protonmail.com>
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Simon Glass <sjg@chromium.org>
In-Reply-To: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
References: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
Subject: Re: [PATCH v3 00/19] expo: Add menu section headers, wrap-around
 and colour control
Message-Id: <179867692988.184532.2694244063707575127.b4-ty@konsulko.com>
Date: Wed, 30 Dec 2026 18:28:49 -0600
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

On Sat, 19 Dec 2026 10:59:18 +0100, Petr Hodina wrote:

> This series extends expo with a few things a menu-driven UI needs:
> - section headers in menus
> - optional wrap-around when moving past the first or last item
> - control over colours
> 
> Colours can be set for the background, the highlight, boxes and text objects
> including RGB values via a new video_rgb_to_colour() helper.
> 
> [...]

Applied to u-boot/next, thanks!

[01/19] expo: Add section headers to menus
        commit: 6ca348b104a5dcd3d763ae8687f731eaaee25ff3
[02/19] test: expo: Add a test for menu section headers
        commit: bb05eef88b239a2099625040813daa0abac25954
[03/19] expo: Allow menus to wrap around
        commit: 36d62acf3e4548bdc7e5deda3eb8913a8d4ab10c
[04/19] test: expo: Test menu wrap-around
        commit: a2ea6a1e756b6ec31eb926e22d3bfbeeb98b1c0c
[05/19] video: Add video_rgb_to_colour()
        commit: 86255a366789340eaede693e3a2c9a0c3afcafac
[06/19] expo: Allow a text object to have its own colour
        commit: d2c1b3038f1432658ce83be4883bae7e4f6d669d
[07/19] test: expo: Test a text object with its own colour
        commit: d502189cdc38af860c3ee972a291df9cbdf7f999
[08/19] expo: Allow a text object to have an RGB colour
        commit: e3b38918a7aefc1d86535d1b6e94a03670f07413
[09/19] test: expo: Test a text object with an RGB colour
        commit: 99aca105aedb8ff9b951b04878aa8bc07035e212
[10/19] expo: Allow a box to have its own colour
        commit: e80e29d244ed17b6e6c7f597a0222d21653ee42c
[11/19] test: expo: Test a box with its own colour
        commit: 4e7947d5bcad376f3a0c5582c07343fe9668ba77
[12/19] expo: Allow the highlight colours to be set
        commit: eae0dae8cdc70247989c0b0c5c097927f45417e5
[13/19] test: expo: Test setting the highlight colours
        commit: 868bdf5da465eef9d7074549ea372b7c179ee0ee
[14/19] expo: Allow the background colour to be set
        commit: 1e573b86c33ea2c07cd102f710f183cba9df705d
[15/19] test: expo: Test setting the background colour
        commit: 19cb8d3db98f22b34cfa47557e13372d94b0e78b
[16/19] expo: Take the display rotation into account when drawing
        commit: a38c35f96c88346b721854b71613a15c2822a0eb
[17/19] test: expo: Test the layout with a rotated display
        commit: 4f13408d6119180bfd971a5a727fb368a3298ff4
[18/19] doc: expo: Describe the colour calls
        commit: 59963fce79fe7f7c6b97150fff281f771784c077
[19/19] maintainers: Add EXPO entry
        commit: 5ca2785fec6a32d2ef3363dc528b7cac055096cc
-- 
Tom


