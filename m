Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2166606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pws3KbYi;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=l9Vh+NU3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7EF0682865;
	Fri, 18 Dec 2026 21:56:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KF8ZvxaEh5tP; Fri, 18 Dec 2026 21:56:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D836882868
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631013;
	b=qdFYZvAkyIzBCrc7Z3LBafx395m79nQRq9hB/gPwSlmmwAudjqtbFdMtaAT2eBZRz5Y7
	 1pZuSpb4Hu2yXDO4WuIPGWUngvger68XF68R4gnMDKMv+27bqUWOQzlqnVbHPPxNX1+pS
	 jNMRwlbf+zncbzXJn1e2hpD5J9EQBLOv9h0HMOv02GrsNTuEcZW2547agy0r7A7wo2UMn
	 2AJmLfKPL9j/7yMxUNlyHidJpIWkv60TnCMPA/LM6AgeIKNAaWTzeSzn4AKJ5rIyH9MYK
	 FYzmO/UMSr1UT/Yo8IkR2d8blJaSfOSS0g47X3c6V86wh11vfTn8UI0bJeRnOfiVx6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=09Y5934+IR67klJ2gGEwS8lRCrC03a0aY6GIjZiMTv0=;
	b=NPyboJsgjEMZ89gPrNR2q5BEzffJj5nmm+0KSVgpib4dXil3pBP3RHwVbUoIVDfESJyO
	 swpu9lsPQPfhkb7Z6u+jAujZO1pHVPwSdrZfJMYaO31+lZFr8BBq/2A+MBybn2+KikvnY
	 YV9JaO0By26IOPXA+o4eA4PLoty6rmxkO8CsOAmzZWPUXM3tgNrs7Nuo4XyWnT5lQRf8r
	 oLBRU0CTwzGBHsGHQbOWvY9fdpEJDrvfePWbWSu0EK1eHKFM8xo2GXVYYIeMmK2bj7Xqp
	 QwNvc6v16c0qz+ZBhLC8h65n3sMdUDZp2wSolqGQvSqAsqSlzBwvfvyA94UOzIwxnGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631013;
	bh=09Y5934+IR67klJ2gGEwS8lRCrC03a0aY6GIjZiMTv0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pws3KbYizdqbyRKYJtgayISWKxhSHTP6MkvTTPE9qGylY2zTeh2hc1IC4Adp1MWZ4
	 NbOK9S4wAWwsARD72fFs2KjqYuTLXd0vJQR5lq/+xr8e8MytevHUjlPer9SVi6UO2d
	 UhjWTaVd0wpKmEKm/gcfaT/Z1T+m18KJfDvLZ02le+9PqTdtEBaxjdU7IF1XEZWnLa
	 yujVMDCVbaS834jmua4Kyu0DYD+bUrTgij3gaiGWkBl99QUPnZNfdhIewMSiYrkuKs
	 bytfSMmnohcA5BIQAKpPiJYkZvMJVfS3I9gP67SjD6rFdwU1vYm0roBD2qRh9zHpTq
	 dAyYAaIiHvCOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D836882868;
	Fri, 18 Dec 2026 21:56:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A8D65F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9AA7641179
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wU_y2mwj2A3A for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F113D4116D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=l9Vh+NU3
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F113D4116D
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:40 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-4a76f0cce5fso1115105fac.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797630999; x=1798235799;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=09Y5934+IR67klJ2gGEwS8lRCrC03a0aY6GIjZiMTv0=;
 b=l9Vh+NU3jMizoTgJ1BHTADnafWlrXaendat3NChsQF/XlWcdn4WZ33BGIWLICZ0ABH
 e3tov8KEeg3DFmLaujOWhwoLouuIBWZeO/GzpI47ZNlXLxDU7vFt0xtgto2RDkwdgtPf
 ZO1iqD03lU1ru2a5R/CXSLwkL2j2cPxE0Lf/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630999; x=1798235799;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=09Y5934+IR67klJ2gGEwS8lRCrC03a0aY6GIjZiMTv0=;
 b=Afun+gry4fJYjQ7HYj6g5W6m1z7SNpz1KObbXznYVlBYX5i18hBeYBXDrFayHQcXzB
 jxGCdxchKWRi2KJkeU0eovOc7oyMa8ql7EQDV909e5vW8+Fzm2+EUgSGzkmxPB4096vh
 UuxFTa3U/yvVJaOS2su2XKDbdecZLhRxG9/Pn1o4kWOPM/J6i2tqNtqf+ZcKyxXV+tqF
 nZKeQMFZ5gIwILP40kWkPCXYLv2yNtiHSMVuoGRgyDzT/F7zjvOWLFu/XkgQWqKgO93x
 dm6cuEcEDoy5HeGD0ziVhGpsA7UnKDp0cU39ygsFAa5fXpewl2//WHSubgPLnB3kP2zi
 +COA==
X-Gm-Message-State: AB4q+uEZ0qHtCL/XRahyKjoXXELdHCLeL6IwK1lpz4CwaRI64LWTAZlA
 LHIullOpfUR3npc7KGAqqXKdPNxecjBfKzHC55r0JzrZeU1vcGJWQJvLcrT4a4nH6Naxx9/DY07
 hG4FYCNuCRLMv
X-Gm-Gg: AZFdTZd28+QsfXYFV2rRFqFhAMcDcNokzb4GD3Gzwf1CUg82jarHYh8YVYq2KaqzkSY
 k5e6f4tmXQvDzN89G/IoNt4lhhxA/cq4iBvrfK0NUQ5kaDx1n3kR3lvMpdrtgxu1bu751ku5Osw
 7GzeITE2XBv/6RnrQSlp3QL1Zie4rnk3c6B/2ctEc79vxTciMeBxoq2aU7hGxeZZV1/Og+WDpKI
 3hBavD3OqVCNDIUN3DCSsMqhllNHb+WYUJ0zhnlOG/qbID4WcZWGfJ5wwx/EawRYfJgPWGE/kpJ
 WSBwJ6yrhjbuADBwK8QS1Ci4hH3kgY2wQGGJ9NOuDFB/Rs1lG71SkkhpkU5idq4aI2PTyhEUWrY
 yWA15pPhVFIKZLZgUpKM9ScEwUz+rzQ2FgItZZHd1axQrjSRL8beS7LewIJZQn8dcE8XmPgd8Lj
 GZA3qAm/CNAcvWVA/PrpS+m4nQ7GuDGj2lpjpeTFdw6KIOWfTZIXqJ6t0GXrc7QobuKp8dsIa6H
 qMGVYqVEuwJLJAoi96BW3vEPE4jogR0v/Gmtcwi0sKzN81N196M7lQP0E5wGpzBsNWgZteFTThi
 xtkBEBJEYHJxTYUxQpFQ7scOz3tsJHRz+hfyf17VUxhsEGHQt1SWukRoOEtTBbL2Pv28Z2I11kg
 +D8UwKa8CWQ/QGa4vp+EIt/AlT+hoL3rPUd3fIQmXdIeZgZNlgU7laiijKcbRo/uOkESeXzwJhf
 eHZETaNiXNOPYKpGI1/EqDLK3ZFESi3WLhA9h8O0V+5q1xpZyAXuU=
X-Received: by 2002:a05:6870:82a5:b0:439:a524:a29d with SMTP id
 586e51a60fabf-50c8760a6d0mr5114549fac.1.1797630999406; 
 Fri, 18 Dec 2026 13:56:39 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:38 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: ryan_chen@aspeedtech.com, chiawei_wang@aspeedtech.com, 
 BMC-SW@aspeedtech.com, joel@jms.id.au, neal_liu@aspeedtech.com
In-Reply-To: <20261205024411.74546-1-prasanth.padarthi10@gmail.com>
References: <20261205024411.74546-1-prasanth.padarthi10@gmail.com>
Subject: Re: [PATCH v1] misc: aspeed: add read-only AST2600 OTP support
Message-Id: <179763099820.1640626.10939118882163141994.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:38 -0600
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

On Sat, 05 Dec 2026 08:14:11 +0530, Prasanth Kumar Padarthi wrote:

> BMC bring-up needs a way to verify OTP contents against a known
> reference before booting Linux. Provide access through Driver Model
> so the existing misc command can be used for those checks.
> 
> The bootloader may inherit the OTP controller in programming mode
> from earlier firmware, so the read path must establish a known mode
> before accessing fuse data. SEC54 can raise the protected boundary
> until ARM reset, so a value sampled once at initialization may become
> stale.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] misc: aspeed: add read-only AST2600 OTP support
      commit: dc9799b9992adc43a8ed52d21929f635f4fab6ec
-- 
Tom


