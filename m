Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5D7606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wIhEw+5k;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=rpYmj44g
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCF9A81228;
	Fri, 18 Dec 2026 21:56:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ee9mZ8hqLPi7; Fri, 18 Dec 2026 21:56:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 326FB8122F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797630998;
	b=i5TV/BIPlWnE5wMLPUd6NtUA64xY3P2ypzKZMZJStR1SUGE2Ob685yP67rQlRBUxTgsq
	 Y+94JDRe0jIr9jRGVdtQfXgJt9cxsRlaCs2J6HLJ/CngJRQGMXtEB2KYSO8zjOxNCNahB
	 eZSia1k8yG46ectlnJQuue1R5z8J4VQgQI86KFJfwlyY7HX7KhO0uqm/0u5IZE7BH4sM2
	 1am5TTds9mPn69aK/XN0Eogsr2DRLZq69sr91o9ZojcLxzeoAfXJ1EoAZgdksTRGBnuvi
	 jg0fJoKTSLF4E0DVla50n5GaCQ1MPvT+oXiMK3AQ0TzFhPw/Z8F5RUO5l6UpxtDpfgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797630998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v8mRkN698juShx4uQb53+BHS9kBJKpquXRhV+0bGcoo=;
	b=kFpq6q/XRLArM8WkytfD6CR7uCLMaAYO+uLVlfqucG1ekrE+FnhLT5RDNUpMCU/yDR4h
	 54wP+ZcfU+a03d4LHdHH1wDuYWFSyKrP9KpbbI11ArxYxDdl2KNfnJRUGkoLECLOO8HGH
	 0saNkFS3zJsmar2rfFiFkppb2GxpEPw9Xwqoh4fohAPJmLYfviYCR4YTrqE9xiJAykAtc
	 nWN22B4VYwoBxwlP3QII7H3hhjyjBFXFU8qxNL0GI0duCJlDbXf/1v18BEx7Lwe+xoc1q
	 pZBZmX5TDvomH+YqI8MZSkqwzDq2lFTFtmzOmqrINOyEsY4qDEVmybQcc68R7I8iy6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797630998;
	bh=v8mRkN698juShx4uQb53+BHS9kBJKpquXRhV+0bGcoo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wIhEw+5kYGHx7VBPNkElRyyIn7HlCHIuKM2ALvpsj3TJYhPKWzn810cmh5WNEKHCV
	 c0KNiviF+wuKRWlAIg3m1Nqi8aGHOXEnnEUQRE0ICHEQYg9hSBtdZITZgf+R5mUu/s
	 e4DQBvBtDp+bAANFZlKi/tPGAEs7rUc5wD8WKdEq+OOWz8Gy+CBgkX0D8fga+UQK/a
	 5nb7W18Qtq/ohnWAl+1NfRNtAnON6Cw+JUB85qMDVPcb/A0U/6jdXnLQs3bRNF26O0
	 3edyB0cDO8/rtRsQPI4re4x6BKArbrd8L0YlVHtoJVLCWu8TPsqnhYzAOfBTnDyUkL
	 Sp68wbpmKBThQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 326FB8122F;
	Fri, 18 Dec 2026 21:56:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 81E959DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 682504116D
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DnBBOzFCODDS for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AF953410E1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=rpYmj44g
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AF953410E1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:33 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-58397bcbfb0so578488b6e.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797630993; x=1798235793;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v8mRkN698juShx4uQb53+BHS9kBJKpquXRhV+0bGcoo=;
 b=rpYmj44gsm59mbHwkbHWM352OK8hU9wbN1AxvTJWBQEUABIVWZDlLxBoFlO5OTjUhb
 eVs7NwxX9snlnU1mg/7Dy+aUny3NmwnZoFnDQxfuMSGahRm6Tiydcy7jEKVLg7glvc/b
 DHJgQQgrQKFdu8/KQkg4pOMcTgEE5x9yyF68c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630993; x=1798235793;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v8mRkN698juShx4uQb53+BHS9kBJKpquXRhV+0bGcoo=;
 b=XI+KloF17W+DVzvjJMxZcgh+OR7hkWkgdxxB9xrfK+Zc4HEWoi2Tl3qI7fSxRMsMEK
 e7dzCs1+mDFq/Qv+8jfpYC9jmfk8YniUafpB2jjNPoUufae1LODZIPXOHR9Ez9Fjoyiv
 0qzKY4BTrLz7ilt3TMGZR/iZe6XkZR82VTPdgJ3BMLQYGXayIbCskldSWuw5K/tbipJk
 Dv7DpdMN9cU5SwcNxchuC6AICuP9bhmd+sT+w6rFplp6rj55wmfaYaKTBa3aGJ35FRIa
 W0/lBCOmHryueOuU8C3dFAoT4prGrmirUDps0eh8AnYyzTPrkKgGa6SLVvaCTzFpglK9
 CIhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG7Hol6n/HOsraiE4sOzOmya8msZ9gTt4lGaBrWg3GcCl2KoJMu4sDlCkHbk5g405zK69yQstE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHqne6SpX9u45FcWRXCQ0j4A6lF4liIi7IY5p3fL3pqcO1pwOPw
 ykkeGCVNFWfVOg4915WVq1Y+eW6Ea7xLiuuJTLfLh3tDATWlR1u17TpoqhuPMvujEek=
X-Gm-Gg: AZFdTZeY3QQY79xw+AxOfkv3aK46Nh/wfLPMZ3euGSQdFblDrIc7PNnFOltwPHHHrWm
 ePWOcQKQSIbwMIDXUMN3pUS573hdo/LfFwojrrf9JYKPphAxp3s1+T2mXOz5qX95BEq1VfEwXm+
 yGMbFOmmF0QiyZSHx85KkI1EPkVB9aJDisnrWLl75SywwxuGpJ5K8PT8kOjx/fCYDaLmJsu3aD4
 vAht9KKD8jITwFKnjBd0tqKTUHn9aUpZC9ZhgJvP+hhCCzKkzF9MOKf/PHyD/sPpsYz4RFdBr/h
 K1sOJLUJnJw1zYd/ov+A2Qe7tscgc0H8uF5yL8m6A70zYKcB4FWQNCnRiT9XK5RNRYtQUCpyNeS
 RVvq09kC59ZokfbkjZsfs6HjIJGxKJ4rQHBxz9gPlDbVRAMjK2yLeVP95gyTxFpnj1kp2Rmksww
 FgpzrrmgzykXedNO/K5NHjrn13GNWa9IVLax8XmaMoGWahU/Jl66XZ6gDGz4TCDFTHp8MI+2ncV
 KIVI+PdG8lc968+bRuidR6DHtTPbNzRmaXy44DZWklGqGwcNOItD/3L7mL8uiR7jKZxR1IzQoOB
 QL1V3Fihz8gROsfYAuhv6yXydTvq4hcT4VrFqJtJTyGQcAfiXE1yXeNIgNJghXRub2h91BBQrG0
 sTg8vxa1Wvu4tcT8U4euM4mMwExFUefk6/7ReqkohO8oRlZVM7aWvshnfj48gkLygrCvtAU4xtt
 Z2t2sJ1gDQloa57I08FgGU+OE+m5ZW65TfsrspjQkz/u69lcuMP7A=
X-Received: by 2002:a05:6808:23cf:b0:53c:9db6:3586 with SMTP id
 5614622812f47-58541b53290mr31412b6e.17.1797630993125; 
 Fri, 18 Dec 2026 13:56:33 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:32 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Vignesh R <vigneshr@ti.com>, Teng Wu <gigadevice2025@gmail.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
In-Reply-To: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
References: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
Subject: Re: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55
 series flashes
Message-Id: <179763099233.1640626.3587769104057394019.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:32 -0600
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

On Wed, 09 Dec 2026 16:46:55 +0800, Teng Wu wrote:

> Add flash_info entries for the following GigaDevice GD25/GD55 series
> SPI NOR flashes:
> 
>   - gd25b512mf  (64 MiB,  3.3V, 0xc8401a)
>   - gd55b01gf   (128 MiB, 3.3V, 0xc8401b)
>   - gd55b02gf   (256 MiB, 3.3V, 0xc8401c)
>   - gd55f01gf   (128 MiB, 3.3V, 0xc8431b)
>   - gd25lb512mf (64 MiB,  1.8V, 0xc8601a)
>   - gd55lb01gf  (128 MiB, 1.8V, 0xc8601b)
>   - gd55lf01gf  (128 MiB, 1.8V, 0xc8631b)
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] mtd: spi-nor: gigadevice: Add support for GD25/GD55 series flashes
      commit: aced9bfcd3306a387225be66e23f5d7f66498363
-- 
Tom


