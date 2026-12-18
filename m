Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B10606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X1qSAj8Y;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=aHxK/abz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 030C4606ED;
	Fri, 18 Dec 2026 16:57:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w3SDSunGcdCZ; Fri, 18 Dec 2026 16:57:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A53D6068F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797613073;
	b=AmJxkBXa5xfQXXb1r4ljXOwbQhBTAt5teYopjMeJHV9aIJ+F3HCzKg9D0BoHUNrkI/To
	 9nmQ9KqKujcX6LupUeP4qp5k2M6I6kzGiqWtiiU/zwKjBjuB7jw7XuH9MOlTPZTlZ8oU1
	 8Ec+oa2R2dyI5xC+yhUUQisCh/LCafdyJBGrI5VlMfgkuAJoxSWcQOcxTP3hpCuMbsYwd
	 eI2F/NkW8g/UarJUdNxL4WsJHXjn9ohnaBnN0T8ijiKTsBrdxMYOnAFThr4e25ysN2hk/
	 u9eNAXyNVa49KcRS8Y1Eg+BOdgDT6yMLMrNambsH3rNBGgYgirLyvazvbPkxeYNtbUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=alFc0d6slcAcsKobJW9qC5x7R2GmMNW+2+TAeaJVOY8=;
	b=EPTamortaS11mRSHTy03QmtHKVhupgAhLozTrwsMVDLgCaNPJPF5lFWB5eB/T5XAijGV
	 xsP/RXpVnBLREbffhoEFs8zeMcZRR31kA5+DkhjQvyBVEygTeBAln0apOdy/PL7Jx92j0
	 JV8TGbyJaaZHCMjKfIl6hlVeFaE6TuAwm98Ld0njuIjIQd0in/KAHEWqcHrtIA/gPxoJC
	 UCoOWlNPZAgDO44fFsj/LXCT9QPzE/k6nPKlLSVkXm66AodI4+/64qDTXpzwBQ07a7TsD
	 RXRxovqiQeYFSM90z5mzRRS2byIrY2D3LrZsWSlw9offyxqIG3fDndekmAMRGKRCffA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797613073;
	bh=alFc0d6slcAcsKobJW9qC5x7R2GmMNW+2+TAeaJVOY8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X1qSAj8YcuyZmHgLUXtt8uyV8wEyWoDW3geIVHkYxYWf0+nlRGdbAuIIpIMpdS0jh
	 kmMvFfD0nweOKytPAECInq5cKOoGV/azC7WrBlYysPOprgN4HuU1FFC2nIuB7leWoK
	 2v/7sTxeEZysMKlJKQuAkXhCuTEgCL4dPbUp1FabMx5DkyffKIAtR8nfKfoy9yc0T5
	 VxEewC0kDqJugYsLY8Of3qRDnq7bbZJAZ0keZDm0ykpxWjFblPb6PurCB5njE7Mbqi
	 Y4on9KWov1bGSiXa1piR3Rb9if2u+z1eTz4lvi1Ta7FCULupM+x9xBd9AIPj1JoTiu
	 R+Wk7eqPihl/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A53D6068F;
	Fri, 18 Dec 2026 16:57:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 21DF4D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0743740097
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vh7zOE47cOk3 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 16:57:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 21E6540286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::b"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::b;
 helo=mail-oi2-x0b.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=aHxK/abz
Received: from mail-oi2-x0b.google.com (mail-oi2-x0b.google.com
 [IPv6:2607:f8b0:4864:32::b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 21E6540286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:50 +0000 (UTC)
Received: by mail-oi2-x0b.google.com with SMTP id
 5614622812f47-539edfadfa9so458066b6e.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797613070; x=1798217870;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=alFc0d6slcAcsKobJW9qC5x7R2GmMNW+2+TAeaJVOY8=;
 b=aHxK/abzTSNpmUsNkx+NEf2mUACEn+8Rjq53/ECdYdnuSyrRoibEyqn+wnIlLHl5yx
 vgMq9+3VcrnVGOvWVJjvTSTX5Ox3Cb9/DnAnut3JgsrxYUEErTckf4hqqC80ft5yovhL
 rnRB5VvbnjWnsNcnVyj/Wqnnhh9bprE19np6c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797613070; x=1798217870;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=alFc0d6slcAcsKobJW9qC5x7R2GmMNW+2+TAeaJVOY8=;
 b=Y/c6+GGMCKgBN1+6MLHmr+gJEHJ5P7/CGhpGMcEeyIKPJBX/e+jUDToX4K2C5xwOVP
 9lp44ti/84xyAsnNGgkVo3LT65mr8OhCXEcbu+xaG9NKyCf4hL5xxcejxpVrMi8WpLEe
 7a4eQ8BS0GbU6G9OH5NcInWduEoBxxO2GTgRRihCUXK+2KmWjmsMYgHiwlyi9dKSV1Cy
 wTcIOEXcm7S6E+adY35GlCJSqbx7/ojEzV9rsoutNpzFbQyjam4ySuUY0Ua7lM8IrOu/
 ORjLBI7WarK5f7TfS6cn1wuYK6Np7NtRlmbUqjCquwPydKrXOonsbjd/4U8zfgDRMkuH
 M7YQ==
X-Gm-Message-State: AB4q+uG8HGiao/q23MHi9DcChVEyduje1CoYetEyv2ti1hB5aiUMEZ5n
 EhuqQki2YR5bZYmiNwTFeYzLOq27xhSI6PRjUP3XoE5d9I2uP9T29OfnxYqKeqMD4X8=
X-Gm-Gg: AZFdTZfNKkbCuERoir05gNAaV6KXph2bPLFxmM93O+qZPHpPWUj4P6BpXJgUS/Io7gJ
 uVOqW7B2/znJwHFzWgNj+iA1AijEM0zilnnoaP6mLHbC2Wa7VIfMHEr28pMtdtaLo+BH+WGH4WK
 83V/FLJ5gL3jBNTrUiqPhuHXImr3Q83jJa4EW+2vCACIkaoxu/g89hAQvMlMqjDcK/0eMsZyzHv
 FMRUxT2AVlX0TjDEfz1Bck/Qhl0CpRtBVnHYKRfCPbsKo5t3OLP1WSA15l0PR0O68blht6ug43S
 W4IW93xoYvFKoAJjdxHuQCKyKyHvEJKlNpiqdRSWtWfhUryIY4gCv1zSf/nCSdXKy/YDy+Fdzgr
 m7qS2Z3Kx4Pwg+HrGEYDKpOsbyPfLUFZp9tmJvtyLYAw2aQZM38uDHaEatIFOdlgRZF8XXFej2r
 0MAg6f+M0TkTcLlfGXcfkFxgtLSobSwwq5gbPxIkTYz32cddTD65bTtnpg6VBWsIEyoF1wCIe0o
 fohREK4XZRX4J8cQUguTr6SjQl0navH6vkV7OSeevQG+3Pz4/XCvyrxotJvMyAHwUexS+avBK1J
 Yt30Xfq8lhsym5NvJiYMfuA79FfJByCN9krQB9nnVCttTkUufUh81xwS3cHsdl78Ulj9Y978DJp
 eGoC0JHbWKiA5olbHYMFSz3fRO34FCx04n+7FvQU2Y067xvcEOFlc1JJ20LcUOhsKnAxb8xvCvw
 A23/JCVGJl6VhWAdFOEnetHFAPJNoD+I1wjDcpuMfWFteSnuA3p9eO
X-Received: by 2002:a05:6808:1921:b0:4f1:7c39:8a7c with SMTP id
 5614622812f47-58273dded82mr4456221b6e.62.1797613069667; 
 Fri, 18 Dec 2026 08:57:49 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043e92dcasm9541590b6e.14.2026.12.18.08.57.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:57:49 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
In-Reply-To: <03e94af0-3516-4028-b45c-26e998fcbf32@arm.com>
References: <03e94af0-3516-4028-b45c-26e998fcbf32@arm.com>
Subject: Re: [GIT PULL] Please pull net-20261218 into main
Message-Id: <179761306859.1471591.9244150482686528169.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 10:57:48 -0600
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 15:23:34 +0100, Jerome Forissier wrote:

> The following changes since commit ddb50d58ee013903c11cb9a8f066cfe0b845b842:
> 
>   Prepare v2027.01-rc4 (2026-12-07 17:51:58 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-20261218
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


