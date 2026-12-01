Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BCC606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 18:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DyFcTY3B;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pWhap+Cw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF657408AF;
	Tue,  1 Dec 2026 18:31:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 37z62JnM_-Kj; Tue,  1 Dec 2026 18:31:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 228EC408AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796149884;
	b=fVfU6kKHFaUvmIYmw3igNUVPFi/tABD3U92HvKIqUZCFTEdjeDcg+yPxkHNg/zyDkAB7
	 O5zyKLw4+qdaiAf7r2e6IeK0snUhpKtZtjopz7P6yFdb4FVViL2Rrc6zxLoIGv7+vVvbo
	 ugU+mXAl2neqLz6GoqYF7OIWZkebZAVKCDHxHbxkI0QOReNIUvjM2LoSoQOz0xQ+jdpAS
	 iC2LxVqLsLoT3DIeZhkvN8VwU2G4W/OMTfMaj5P5Jez2MzYe36rAM27WPrjyVs2nXVBjL
	 UZ9cnk6URYNyB/MopXlAJ6lISSpNafGPJ64YY/Xed3sob+v+dLo9Zyvymh80v5MEfVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796149884;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rgnMUi8Nu71nX1gXWgkAJkYyCKX4Dsw1mT8JGW54iFQ=;
	b=UgfxESVuLKTQ2qd/Q5PyxOBQ0+GGmqVSuJvk7/22t0P57bjVrp/nwb9NFC3KjWlAAlYu
	 MXUZ/ooNv0yAKIU8h+9Gc1vXiJmYAKJmPG76OF5VmHBDWlkNvdNw2javxQ77yog1D5P3+
	 EzBb64X3cuT4DdgUitE7ENLwFNerbfZv80MNLxfXdGk6IYLv1HpjWkZKr/I6eHqP7TamQ
	 Ocqh39qWE4xv19cJb4Vzk35y/mt2BDAxqSsGFz3UyeQJcsaaSTltpPfv+emtf0suvB44q
	 80/mHCVTcbTAxxLB04jPsRF8c/0h6NGJEp7wXyMu353Q9kVDWmoXIKnRJtlBueSN55Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796149884;
	bh=rgnMUi8Nu71nX1gXWgkAJkYyCKX4Dsw1mT8JGW54iFQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DyFcTY3Bp6UUnJo/Krh0NScFM9iOMzrhh1UR7+vddQuO96Wgmv+E29XUlIZsZtQ/9
	 ISaX5qz/Hs76WixlIO0iVQPisJ8lTG4XNPy/TEYbnbpbMYhHIsPkY0kjaMW9Z99z3K
	 wUZ+yMwovhgSgHn5fmCT4oDYae/Fd8zr3UcmMagWgCCZOxOn80y7pZnpmyHDcBJegb
	 uorJMPirFcwZcUS3urZJqtCE40LncQmBkNm8JiHvyK1n5OHpZVI1LlWAAD1j2YQCNO
	 ayP8VeqX2Q6vIrnXNUHcXvVhXFSXVnS7sKNy98MgaRAZrWs5KSsDf0Wg1XISXuaQe3
	 0wII9NtGfJzaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 228EC408AA;
	Tue,  1 Dec 2026 18:31:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 62488472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 18:31:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 478B7810C7
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 18:31:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ysPgScl4_1Bt for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 18:31:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9FC2D810C6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=pWhap+Cw
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9FC2D810C6
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 18:31:22 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-716d052dc23so6003349eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 10:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796149881; x=1796754681;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rgnMUi8Nu71nX1gXWgkAJkYyCKX4Dsw1mT8JGW54iFQ=;
 b=pWhap+CwR4BjE/SSbn9NyO12h02Va6GjqqVZQL8qFdSZ5+hdCa+mqaBoO7W5OEvHVK
 nEYYNdQaeQHSTXu86P9+XCEg+LZxMN3K1EWKdWOGemyhxZYz4aVS6wvb6a1xF506W4bg
 pioHRxeLA1Syp6ElBL6w9l43aKfcBg9jyPVT4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796149881; x=1796754681;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rgnMUi8Nu71nX1gXWgkAJkYyCKX4Dsw1mT8JGW54iFQ=;
 b=nWDMqf20Rb8fNiaf3txLkFAnaIeUNh1f614VXR4myudk1k5WNzU0RwfXL3bj12sdL4
 Rw6M74U0RtI3ac9wDKDpp92xbYqC+P02uQB79nIa6xIxk3WOkbge39s1r4OE7F+OFtyM
 vOjOvRRfyzyEfOav+q7f2x1DwD3+BzM40A0Q0HSLcZHSI/OsbWhTaXwkmXzlFSWQQCJA
 aTwJWkiMZCjoa06GUwcmX89X5NoUQPESKdKk9KyzBHXVheQHbIJEXARFolbMpnTZltS8
 1xAeDxeyRxFKYvELCl3OvXtBb4HCr5e7imgnelt4fvOG8/sUzN1JypGHaApFIBJfNirF
 DOfQ==
X-Gm-Message-State: APuU4Z8Rf8cbfFCujxtw25X2BhcTwPAGUDEoIjgMYhVz238mbSxrZwJl
 vGD9VRHSPwaeeCPCuDTUFdlQgp09HtKhhUUKxXKlcJjYydYs6zSeD8luU/F4VDcsjHqNY0aIYtj
 /SVK2uEtDB/y+
X-Gm-Gg: AZFdTZenMPdOfRnC18bZut+qkWyZv5pCGHWDviv1FxBKf7Ba5EAcVFP+MtpK/b4lmWW
 Zv5K7IQ5KW2ZsTi6p+GzDfzASEwPETY4Vq7T99AV9s1d+NtF3y+SvD/FMuN8lwTFQH+iS2dEb6I
 i0SyWefeSsbGsPugVM7kCXzJk1nXTeRNG0vVUYzjuTXS5Bo0TsvG2tbIGOBWHOGAQRfEEURgb5L
 HtQkkBGwwFwsKJlFBnfyJI02SGy7c5lOqll5G+DTmqvxtXf/KIJsbwa6MbpErWzDsf8Ub7GElML
 PJV4A13dbmWXLTUsa9F6ueOZvhipg0aOmxBTaqAKkH5mnjeMzaJIcB7hExHrDbMoqoUhFbJPIGk
 ccyLznZ3kq8bCpjOYQjPo+LmD0OBFOMwKSotKiYdo5x08oYKCycnXasLIlVJWqCPfeA1HQOatg5
 CpKH/DUZzfz9w37d+OgDW/3ZsBVIDVi8d61jaAeOpj1cOxUwG+g6/4d8IWaA93jeYC8zg0hcxUJ
 nFOYrjd3hRkCY5scNvrjLEMfZA+SoKkHdTNX20vSed6OJkzppoLhVhVzfHFnrexUA4oRlaYm4fF
 yswJW+9l7Vl8erB832fBocuu+aAmxPMOfq9vWMjXiFvo18ZD8x5R93hHlCGCoiFr7Fsjie/aGI3
 cY48RIpe8BS7VcTPsEBARbeaMkGyjq8po725LZv9qiDu9ZlYP56+CO7hg1v8TZbW8JYnRDUNIRh
 hh/eJ+UyAGE5DOsn8bem4ikEkQ9/Dzrg==
X-Received: by 2002:a05:6820:3514:20b0:71a:fcbf:2476 with SMTP id
 006d021491bc7-71b3942eed3mr21108764eaf.14.1796149881336; 
 Tue, 01 Dec 2026 10:31:21 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b8590ba0fsm13294525eaf.2.2026.12.01.10.31.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:31:21 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Heiko Schocher <hs@nabladev.com>
Cc: U-Boot Mailing List <u-boot@lists.u-boot-project.org>, 
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>, 
 Michal Simek <michal.simek@amd.com>
In-Reply-To: <2eaf99c4-2a71-ad07-7845-e1c223b7ac9e@nabladev.com>
References: <2eaf99c4-2a71-ad07-7845-e1c223b7ac9e@nabladev.com>
Subject: Re: Please pull u-boot-i2c
Message-Id: <179614988004.1009080.10043213730564906468.b4-ty@konsulko.com>
Date: Tue, 01 Dec 2026 12:31:20 -0600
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 05:27:03 +0100, Heiko Schocher wrote:

> please pull from:
> 
> The following changes since commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d:
> 
>    Azure: Move Qualcomm boards out of aarch64 catch all builds (2026-11-27 10:52:43 -0600)
> 
> are available in the Git repository at:
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


