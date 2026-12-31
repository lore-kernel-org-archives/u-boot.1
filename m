Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B69606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 15:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Bd4DGGiD;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=j84y6A3/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E12F7405B8;
	Thu, 31 Dec 2026 15:23:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MnQ8kpRbrdnO; Thu, 31 Dec 2026 15:23:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 46EEA405D0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730583;
	b=bP7M4BPxgIelPl/PxV3mnE+Oy6HPjtCbhI/iHQac3bit5dbAhqYckRhCaXV2IVaxlz57
	 kDJpiTucD1GgCmeqZVPHtMi6WyNU1PZA33umXR7LVpHu239qcI9D8/edQ39dnj+5Mceze
	 WafVriyxAdXCB3QdhD1Cdb77BPHXzKQXSj9nQUgxdSruUgl1rA9Lc1DDgFmkW5wjrw1q8
	 Il4L0R6UcsV4hva0xKPp4SEclihq++a6h/ztpjYb21cMjoITBnzXfJH8t8EkEJ5uEf08j
	 lKpfrkxjopFG4IzcHuQpdeHkXxdvYWVEKHQiI+qjU70rtj7Yu5avWUX+DwkGCyl3ghQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=X57BOzwFEyWHEPc2/BSi+7fMAq59x9Q/cObrX9M1MQw=;
	b=ZJdDG3xRk3L8oxtnGmqaxJsxBdAMoLaRNbd5HopeL0p+1r07YIAzqHmYWAiv5n5AQRDx
	 f1x1zoIDDYifMPCuNiG2aV3y+h+ZzuCc6NFHNYCVAP3VS/rItPjPebMbWTfzb5wvpeMHf
	 GmoTJLhK9HOCXSDia3EuIbDoaE92s3LqUxXCigaKonMifH9kgxGeKJQWsXGaLENyJQOUr
	 t7eVOnm+2WG79iwXVATQ9DcSJ/7ky7FBZQ7Idjun3AHBAkKbYu99VfOjxavkHGuBo7IRZ
	 NWGcb72PxLGWl6RtxMJ8qf/0A2QssirbitAQVKRZBRlHCpSHkKB3gTWlcAfXLEhTLNA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="j84y6A3/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798730583;
	bh=X57BOzwFEyWHEPc2/BSi+7fMAq59x9Q/cObrX9M1MQw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bd4DGGiDJgTIDVSnN6qizqBtvoVFighnEV0Au8f/sdx0ijpe6U6tUdRbdEgQ6CVro
	 XrS4k0YtpcJVQfAmxQuA8plCUHCh5bQDYTPyMS3x5jIa+YPHhtbH3ncfjm3XLNJ3Bz
	 4FvkDP9FANXK1P42UmK29Nj9K0Ggaf3lg00zhcEMtePG0UsAB3HvHb1rJa7ITMSld6
	 Br10uLTuPdl5ibJFFZGrC1aJZ39YDyON6TTxVYY4XmQVHipDek6XLJ+uWrTZ2am1lH
	 34mHNClsFcMH1Tij2IqkSzIMBjTnn5Ydi/MtbgoyIaJ9nV2czKJSSQ2vqkvuclysdR
	 oMaSMOMhlJhyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46EEA405D0;
	Thu, 31 Dec 2026 15:23:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 601C5448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 45F91405D0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 750IO_f65cx2 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 15:22:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9787C405B8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=j84y6A3/
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9787C405B8
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:58 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-866709790c8so4622637a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 07:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798730577; x=1799335377;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X57BOzwFEyWHEPc2/BSi+7fMAq59x9Q/cObrX9M1MQw=;
 b=j84y6A3/LwcZ6GFji67OWebXFOJpGs2PbVepWAvT9wc1ha4xF/JXOZ7MGIR4jzHoAX
 inOfP/iZW+/d2vYbhtsL9pKSHi+3e74JiTFdQMmUDRkoWL4PgYkEXbKe8rxc9KBARxAu
 XY+vdLw6kwzlST24I+hhro2ezHGQM/eVJdLw4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798730577; x=1799335377;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X57BOzwFEyWHEPc2/BSi+7fMAq59x9Q/cObrX9M1MQw=;
 b=URfDEADKCgWJDhbMs6QykQPgy8BQJDovmE6Z789YG4o2QxJJ1Rp9qfsuRvd04wzGLk
 gLKXfKLwaczwNR0BkYEQVGxkr2yWHyr24zg+meMt1B7h9kx8bdBhTkIZE3DpvRu+JvhB
 J6wskOdF1qkZbBU6yWGsbX9y3VjqXFg7mT65q2FzUWPPcTRkGRxuuuyvCYeHwzwjFpe/
 jVqo2AAXLAqVjd8Cb+YqN2H0CZdmT19H/IfipTTE3tPqaDjxUpyzfBdVMvFlJYNP72PD
 7PaixnZ7EGzX02/69vZ7VXlSS1VHBKSjJXiGYCScJ8WvJRUVfdTC3SMtVrCtw6ZHLNIU
 hrxw==
X-Forwarded-Encrypted: i=1;
 AL+hErF8p8fEIxzpYUzFNN+hCOwC3yN7bbXsIvRpXR5dU/IfpkAGE9JIAP1geU0rdgXY5z0Iqa8JMAo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uExp6a24PmpDXE4ohCToUAlgjRIAzUplVu1akEqkTHpK9OLYN1g
 E0Qz5o5IMfKXI+I8ZTWW6amoDIKqOp2tJZrpt3U8qCBZAa3o6CctNsTr8bTlBEcS1N4=
X-Gm-Gg: AZFdTZcwFPs3m/Usercqq64NhPON+K2rJwpEqVBI/VggP0ksIWSt0vHJRiCgJzBCSYF
 v84POV5X+ljwQKrKAoHlJSxkzDXCFhT6CPze0WTttuOC1/JBZ6zZEdjNwLYop5lHPttdeBAxb3m
 DLXsqsnRHDYe824tK9zS/Zta7RF3QST6daT/FmEhh8CHxFQIkc5exsmI9tXGlJuimw79O9wN6N9
 BS4BWkpFDS5jRmu+fTWjsmc2gfhrEXBAsL4+JOg3ZH5Q0IGUdlEzLLnHoMkalPAQnGrDM++hffx
 u6WoLGGCTDbQQnoMIUvrah/cuEiVmInwyCXeSmnOsqZvHFxysAY4TdNc09kflNsg3xszNkjOvmP
 kImHbBKDDI2qIGsTOGP/LC8EVIwv2+UR5cUN2FxslBaDFQYe1CYZ3Vsv7fhzv16L8afHy6tdXZb
 RNe3kBa5gkkZsYZFVBTxNk6IOnRUhFCvgKH634JuYzf+QIjTqfgiQJ5wW4M9hGrHuoxWpVk3rYG
 Z5p0X2zDAXamY3R5F6Oip05Dnggg4TkAK62ZD9VJffSBcV2/wozPaeFpH4smVJRtxp3kggPXzv1
 Ftqpz45GdKUvXaKZH1gjbG3ZfFgX97W66842poT2snMHw7vz2EeFw3WJHQHpSQZ1noSualSatcB
 yuS9Y12Ggjj4lCzEybCi9a73TEa8590IOERhns/J7KX5FO7O/XGpmUIe0a/rOMXqEF8XF3y//jk
 0JUMtteFbwfSzB2lbwxA0Za3/eyFBgrLHVKXn2wIelE26rc673o2c=
X-Received: by 2002:a05:6830:2b24:b0:866:5586:464f with SMTP id
 46e09a7af769-86683ff1267mr23308864a34.6.1798730577262; 
 Thu, 31 Dec 2026 07:22:57 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm35274744a34.4.2026.12.31.07.22.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 07:22:57 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 u-boot@lists.u-boot-project.org, Alexey Charkov <alchark@flipper.net>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Anthony Pighin <anthony.pighin@nokia.com>
In-Reply-To: <20261223-efi-capsule-key-dep-v1-1-7b1300549535@flipper.net>
References: <20261223-efi-capsule-key-dep-v1-1-7b1300549535@flipper.net>
Subject: Re: [PATCH] efi_loader: Make efi_capsule_key.o depend on the
 capsule ESL
Message-Id: <179873057658.354287.6785231615948899842.b4-ty@konsulko.com>
Date: Thu, 31 Dec 2026 09:22:56 -0600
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 18:39:09 +0400, Alexey Charkov wrote:

> efi_capsule_key.S pulls the generated ESL in with .incbin, but the
> prerequisite sits on efi_capsule.o, which only refers to the
> __efi_capsule_sig_begin/end symbols and does not need the file to
> build. Nothing then orders the ESL before efi_capsule_key.o, so a
> parallel build can assemble it before the ESL has been written. This
> reproduces sporadically in the CI's sandbox allyesconfig build:
> 
> [...]

Applied to u-boot/main, thanks!

[1/1] efi_loader: Make efi_capsule_key.o depend on the capsule ESL
      commit: 1956819de4f06081b53f61d26666f500ed451692
-- 
Tom


