Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB830606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ITat5l7z;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ephYfmf/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A5F241179;
	Fri, 18 Dec 2026 21:56:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZCtzF19P6z5b; Fri, 18 Dec 2026 21:56:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B812411BE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631006;
	b=DZ31grrWdS6y7q1YDMVyPUWfb3gn1EB3B4XQ82kBuuTp7gHF5/sZPlbjFQBFsMPHlvvm
	 f40CtFsmDG8Niz9qC3EB4AqL7kV4/svcLrpKnlC+BIH6Ww6LEfnS8pasJtkaUmYytCliT
	 OPgdT8vuodcdJ8MJQTRVHf9IvKdn7CLxYFdG5AWg4kwvT1OeVcqSh/ttVb91vd4vXFCOl
	 jKsDbfxk6XwDGsCx1M3EXSVaHRow8akcnxfJm+ESGSFu2FCC8oFJIx+3dS0wXzWB0R1M3
	 9qwNIp1TSmGBxemu2VP/P6uEgSButKLc5PIX9zocr6x2rSRiz9vHzeZnrepy0O9s04g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Csn7Ux/CGq0wKK1XNCh+jUlWYIMI+dHn2zNL/mQv0X4=;
	b=NCTz3+wddhvnW2pKpQTBxLUfLHSwoEKuKYjh6BC6uPYwHPJz8sdo1/t8LqLuyor+vdAn
	 HcHSNjos5ODXftcvyAlNspVjgkMjTKtGqHFMbeFxuIPUVPSIFXwQ74apYo0CsdV5Z4wAE
	 jrjhAIZuegQtOuSwsi7tleQs2LHUB1Mal+MO3+yel3/zQ0ZARe33ADfNbMsb4uXKJaKFS
	 i9a6ChP+vyFtcV0d5NazlRk8oXajrWQxpNd4U7Mx4fFXiphC5WUHcKGfjH73FM3+O7pVc
	 A4iFJt5r9V/zj9vUHsZK8TEjy9ge8Qe0gqcjCJ5CO4GrcNtN8MR78QO+vNiw3lIcSKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="ephYfmf/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631006;
	bh=Csn7Ux/CGq0wKK1XNCh+jUlWYIMI+dHn2zNL/mQv0X4=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ITat5l7zWtctqVcp+7W4VBlfxdGs25akP8Bx2iSPY5/YfUnVI/72MHKcaYngEiBL7
	 PLMNNkh0eriD8GSP2KwVjFOP3jRqqe5XX/R8D64tf/5ZpQPqqVXPvF9x0/V33npkUY
	 HexsNTsIWDRNSvocX0Vr83fzIuBCVGJu+suCxHNxD+PExevuVspjexEWjvQ97Z5eI6
	 4MfWgIluaE62eQXDIxIWG8uT8kdrPXcGbX3Z7RVestr06wLtRPSfVcH6uEp8c8GJT4
	 urBPNMX4H4xqSBvAhlagYUIpTBtMODh0D/QyuE5zaNw/Zv9Rk0OkjLYxtvf0XrkY9I
	 8WaIYpGNEXj8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B812411BE;
	Fri, 18 Dec 2026 21:56:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 05F469DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E9165410E1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FacBSwQXV_ix for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 215F1411BE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=ephYfmf/
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 215F1411BE
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:36 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-720ef8fafc8so1330327eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797630995; x=1798235795;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Csn7Ux/CGq0wKK1XNCh+jUlWYIMI+dHn2zNL/mQv0X4=;
 b=ephYfmf/H6I/FDH6hSBMQd9XjvOxzg807GlClOY0AOV68Z2ESceB1QxpT1aArBMsNS
 +QU1e6h2vhiyz037EybQkni8x2JHUt5ddwuYroO29XO1HtpzI1grQBjYVs9az5yvZ8Vh
 CaAruRyPRk+Zr8uV4Ek83nmml/mMlKmPXqzuU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630995; x=1798235795;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Csn7Ux/CGq0wKK1XNCh+jUlWYIMI+dHn2zNL/mQv0X4=;
 b=E3rTVekSmGzxIV4fM9WXqnoV0IhPisj8Xu2Shq/utwtLR2ybr2OdmuDNVyk1JUPOQ7
 FuHz+F1IjiXEkAqKgWAIVFVXLefwd0+tJ3z5VAokxLEZ3dgCRLD38MeqloGCmgx/OMV/
 T/2QhqjhlbYyWOonXmlEyDTJzv6ewBrFkdERlhk6G/8Z97xrh44fz8wVSUtKhmaNfMSl
 3Hvn6azviSi137VgkAIUpc1nbP+zeFBzrCWZC73UPb+x9SvSDapfRL16IIMAw401bS1X
 lD6hDeRkoqxAMkokdz5/lHrNZXRE5fL9OxJsPHZ0LDHcyDvP1MpCvehI/fBIRaHxnY1p
 hxQg==
X-Gm-Message-State: AB4q+uGuZqzZZ1FlVKoEXH9f7yrxBvqEzkB2VI/cGqlNWStOOv3iLhgk
 LVzYkiP28MtmRILF7mZSRH4fkKig9t2OOMuEIhWJk3eP/ClJst6yTJP2qsguhq46KEY=
X-Gm-Gg: AZFdTZdMEkkpy1kXC40SMjlO6l37rRcZBl4xH2kNhPmf7+I0m5ESAMBuHBP8oPdcSFY
 daPo5WuW5A4mH2/ThNTgtf86CRsqCmaAaA9MYFC4OqSMj2e1kb71OtXP8/f06wj0FiwKSUrMLz9
 64nHOa6oXOXMAE3r/9lxk6sOnceMccu9hpTjSl006a3fKgxWt4g7WjMdp7HWcL+++fi30Y1yyo1
 E1ycndGi67rmaMWTDhd2uo1HEA4OnoqjoiA3ghFcdR7KAp4EGkZ1R55HXbshdFB35v84P/q2/JU
 3Mp2YWIzJr0ZgJtp9e5DwkkLAb7HzGgZz4k8mTP1/cehIFZfFzCGcBNye//xEEZhVDMLfVvIA8F
 pysSIop24SJaY7vNT4ds4/HMkLNrkz+BpLEXz/QG8NVP9NgxgTgOirJk1n5EKEdevPlFPWVds5k
 +WdQtUSHh/OFFSjnNKsI9vBRjRmGF6KzlX3cSW06nRLe0EcRyxc4lXzv7KmLADp2o3fe5kSPXae
 +YbpUJydBr7KFatlXT97nilqVeobPS9XuQNGDDM2jjSTavISOLf4ww38DVQhNMGEvoWlqQFjWA/
 wJYSmnI5jXQEeIYj32FGAIz4akJsjpucmLdfmFVqDB+CNAm/ppVcDWZnf5Gsb9hdzjJQn6itKuA
 c8g91ASxqcjTr9CHFtSISY3zYcqX89UHWqFLRuxuRbRB1xUNVjcTa+UO5Pt6KTE2ihHmv75WjM6
 ENdGWq/8oyTwn7MdzBUpaQny9p5FCIKlOYKEDMS1CSa2nG03s5LpQ=
X-Received: by 2002:a05:6820:1506:b0:71a:ee31:7b6e with SMTP id
 006d021491bc7-725d9183c26mr4953729eaf.60.1797630994675; 
 Fri, 18 Dec 2026 13:56:34 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:34 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Dan Holmes-Mitra <dholmesm@google.com>
In-Reply-To: <20261203022028.02-00-dholmesm@google.com>
References: <20261203022028.02-00-dholmesm@google.com>
Subject: Re: [PATCH] rtc: pl031: Check for FDT_ADDR_T_NONE in
 pl031_of_to_plat()
Message-Id: <179763099392.1640626.276040860153901630.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:33 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 02:20:48 +0000, Dan Holmes-Mitra wrote:

> pl031_of_to_plat() ignored a missing or untranslatable reg property from
> dev_read_addr(), leaving pdata->base set to FDT_ADDR_T_NONE and faulting
> on the first register access during probe. Return -EINVAL when no valid
> base address is present.
> 
> 

Applied to u-boot/next, thanks!

[1/1] rtc: pl031: Check for FDT_ADDR_T_NONE in pl031_of_to_plat()
      commit: 35bb2a907890f5f047f6782f8e9447935769ca1b
-- 
Tom


