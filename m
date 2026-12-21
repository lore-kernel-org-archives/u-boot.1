Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87205606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y46g5jXp;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=choaZEww
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A960605B5;
	Mon, 21 Dec 2026 21:19:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R-M2DVWOLkO6; Mon, 21 Dec 2026 21:19:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B6D56605D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797887940;
	b=KQItwG1lwiWqB5uzwL/Dyd7wptFxVfyPDKWEBiPEU5ngUBRjs8knRFRAnG/+ZEoF4Zer
	 E5SSWkdfmqWmCRrxAgWNq2JraYT6HIVsmHFFV6usVgSiQEH2wtmI4ud9/2lRNaGcCiYeP
	 Le3N+lRpOPs5wX+RArBRfr21rcPp8pw3MiQzZGZjIwSKD5jJSTjsh7eMjHdWKuUdpk/bt
	 St2ao3oil/o0tYzhQZqMPLtujl+8FjcfV2jx+jTvxpfnXQIuxfPPcwWsSL8UV1u705ufl
	 z5TkE/aw3a3GbtTRrjP5tOdwbTfzmLhbw/3EVbhyoyXQvLjrmgf7Nt/xqwXO/xKscQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797887940;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3vlD9h/5p5lC6osKqo5i0rl4vYXZjilXC/n/n7ScdjI=;
	b=dc8lGfu4rnoSk9y/dd5uSDE758PaKCsqd7YjXqwhIHvUtD3ZbNVMZJCMuUYvx+gvl4+4
	 09CUnz/sg2yBIPkpINlVnD0gfG5L7hsVmLr4/pKS1gZXMyqoEGwRk6LOukoXTG31iCYdL
	 pG/5sJnvhH7cqEDL3zYcTRkfr/C+qjZBQ2LdjPSApEY9MzFn7t5Y3SGnKMb+NAT2nZ2qN
	 5oKVHgnvRlL5tJMWWTYbjL9Stq+AT5jZrYJJhYwqUcldY8acRsSYMmzYes7+W/72kZbLH
	 BCQnzYyuTe7JsC5DXBQR4fD2cazzK6FYg+wmbmOFsnSJIEPZxqRIWkDmyGfC15QC+jg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797887940;
	bh=3vlD9h/5p5lC6osKqo5i0rl4vYXZjilXC/n/n7ScdjI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y46g5jXpY/82qSNKv4zYJbBrm+wYFHopmpMRcaHu5w7J6kJFOzaMHCMg7pjZWV0UK
	 Efr6U1Dm2HnWjJYtrWSMetF8bpvh//SWToKlnFR0PIyrqUglZ59dvY3sx6RI4LxnfG
	 riWQnpu60JXNX2pFPlUr7FG89vqUfRFdNhra+JQf8gIq/VskIZiocOh3wV4QIlLKbx
	 69WNxcv+3CmIPV2K6jPO4lZY4aKwH2fUtR234nO4Y1YY/3YPQgd6GZuqOAZxi8zAkz
	 YkNSM7pyppfEvOwGuSNHACk5prfyjGPYyJDrS5sUgZs37Ehqc/Cu3pR/hCQxBNYqBe
	 hudNIIH3n/0CA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6D56605D5;
	Mon, 21 Dec 2026 21:19:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B6FE19DF
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:18:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9CE88403DE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:18:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gDR-_iBxNod2 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 21:18:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E9FCE403B3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=choaZEww
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E9FCE403B3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:18:57 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-86611ce2fabso107851a34.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797887936; x=1798492736;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3vlD9h/5p5lC6osKqo5i0rl4vYXZjilXC/n/n7ScdjI=;
 b=choaZEwwOAHl3b3HIDHFbcLm3uUlkv8UInT8jPMEgLHYOjsQ5dU6f8hB2XDSrZ4HWa
 te9C0GGAh96isKbMsZE6wLXLDo/SHvpGBmMK2Kw6sroBW+hQF71gebDdun4v0FSKveZn
 2VrcIeF4POBfudRGQ6VVka8f9abSZCS3P8MBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797887936; x=1798492736;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3vlD9h/5p5lC6osKqo5i0rl4vYXZjilXC/n/n7ScdjI=;
 b=poezBbmsTz83fK7mZ4W8Iibr0jIkIpSJA9iMo2zNFxCzWx3z2HjbuRoPMZp5zIwlS9
 OgPhaY0TuB6SJE9eyQs1OwE9UxGNJqx//CjV785MVEwWb6lFFAUWd0ea04C2n5bGLy9c
 HJSK4tzmZ2zQIZO909xuhEc8ydseJPNYPT/u5vT5w/+0dWOoJbL1Tbzr0Sb/G5thJvZ7
 3+LT4hq72vYFfJtKS6TYajXOOS/PZe4Ik21ZqUDHR0tiBa5AP3d1gTsBtFqjUufDCPLE
 aIIYiQoHoV/yjH9jBhRRAXBr7L/FI7XI3baBNLGk/HDYKGSI00xloYraIrdCu0XdfdAh
 L3XA==
X-Forwarded-Encrypted: i=1;
 AL+hErEnF/BpH5Jw2tbU22rEf5sqOX7tjjQAI+7Magf2tgevaspp1ihy5BBTXhgDy9ERF3QhzN9DNHk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHzbpCKZrzbmaah+2bRCQdPLz+euO3NcqLO89oqw7XTMSm92+Xm
 7qNZfl0W7luiX7gfEJgFvf9OdqEI4TjbSOuiCvkJrEXKqvBt+GQcHBg/l2hQhIGeefHDWrTSaBl
 DDm1M61fOcQ==
X-Gm-Gg: AZFdTZe3kZouEuMmDJDdLnlWRCveztImu9sKMfaiPvBAWcCsq9zVjbSrSv9Ctv7TsY6
 hAqtulXu0UYPssTJ5CGEBZKOniPuLf51UjKCelNQxOo++kRzprZpOQrwgVAzXbw70FnodNRMEAz
 lGJ9tCH5YfXf7FpiaxpEdgH/bel77mATT99yW9sD6KUTWeat/NTQV/RXepWwcQKOujWjx1f9fQo
 QgfSQT5s4AqA15x+EvS8PPqsoTKSlTUd92J0B+xKQQfMyQU7DzRTnr3Lxr1qmMoaHTefa9E5zwS
 1BoIuTSlLX/i6BanP9FG68v/WBKWz4EJeR14FEFDKccAUENiXrA54AqLlw+Co3nYmKgHwV9oIC4
 ix1BkiPV6Uv/CowDWZzEarTAORjYHsS45ZYuEjAle/fQDp68rXqQ8+zJ5AfiE8bF5/U1mrfsMPF
 db4j/rVmzNBTj37sYIHFeITbzWc72XCdIHoU0edxl484jXkawESWOC/ENcPHC16DMlgPFYoA4fu
 D+4mCgAQdoPS9Hmb17XegC8qh7C+QKd1khT4ULtzqx1HJHDSg9dAfCjToIUerKSpK7becPEkdwj
 ETxTEFA/yyvHc2yrPOi7R9hG93sc7NBd0ZpkhQsHJPI9g+W7f2g9HTOCvEdxnQAUTOp+ot9W520
 3e2Rw1cksFvwB1XFh+Sm1HNYUjw2TDTQN47HEA1YmxpW9aScIMQrBFBgT66ZJrmpEgNYJiQhqty
 x/xUwjohsaihqxkV35UiIrkc5FwT8TJiU5R94mfoK5LeDRPR0DR3CjS1QKixI+0/syplrFMznl
X-Received: by 2002:a9d:65c8:0:b0:866:61fa:ec0a with SMTP id
 46e09a7af769-86661faee91mr4191145a34.12.1797887936389; 
 Mon, 21 Dec 2026 13:18:56 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-866802b66b6sm296999a34.16.2026.12.21.13.18.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 13:18:55 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot-amlogic@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <50b8a6b4-a488-451a-bc04-90f6e45ae8b9@linaro.org>
References: <50b8a6b4-a488-451a-bc04-90f6e45ae8b9@linaro.org>
Subject: Re: [GIT PULL] Please pull u-boot-amlogic-next-20261221
Message-Id: <179788793524.1862870.2160599004729625833.b4-ty@konsulko.com>
Date: Mon, 21 Dec 2026 15:18:55 -0600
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

On Mon, 21 Dec 2026 15:40:44 +0100, Neil Armstrong wrote:

> Here's a set of Amlogic changes which are fixes and enhancements of
> the Odroid C2/N2/C4 & HC4 boards support.
> 
> Thanks,
> Neil
> 
> The following changes since commit 6851b31c76c8ba6ff148f59bf53ce1642ef95987:
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


