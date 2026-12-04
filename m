Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9481606A33C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kbx/vPjW;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=tN1CdCsV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADFE861C4E;
	Fri,  4 Dec 2026 16:11:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EQszrvGFn8RM; Fri,  4 Dec 2026 16:11:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1EB961C35
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400705;
	b=Ow6YnqePCQrthmXAeKbKqixi4fPTrX5qTQJ9Gw1pPJ6Dps6iOyhLE8FcPcxVEnXouHLC
	 /fqk2jIIYOiBoYKgRZO1tHVAqGQz7ETQd1CH9DN6OmGJ11t31vFPpAjqmjKUwEGUbrWn3
	 tvVrYo/wijsqZxN5RkmsYBnuRQDwqeszgzyfEvtVgkVp/BvDs2Gf8nNyCWnAQSVGlAQq2
	 XQ2wIRgcYREgjq/bBKjuKkPvblnUiuRZ78y0nIzYctejTE/fLBvvMEPGqhL+v1LUAVULu
	 AlAOiKg3Yp94TC69yRrbe4y1F0CBof6dxnNOk/NDROXn6E482wzj66IoxIGXfj8d4fA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=xpydx7vCSqhtHGUEtBOzxt+eEu1fqeskNZ+69pW0ERs=;
	b=JPW/LDPC9WBqacPyfOo2ubeEeMA2qbT8INeBm+MbFDFpe2WfWf5c0M9TgSjQ+R8BVhnR
	 bT7hGfFGTwAr9hOWsfrA9C9Vkgj2Up/K6uiUTA+CuYM2jafTAYdROp7lm0XIrNw6uAY/l
	 uNqWfJ4Hk3VzZthjxN7GAcSiKJMmMNKv2SRXxkUMiqWmepy9/VWcHG6f5i00E23sr/lPM
	 tINGQcSTcKDzQ/q4RiSyy/W8xoUfYRdl3J/aA/tcpzU08/YP7GGhVlMaJ7XwVO8C6brIC
	 cKzujLaUWc4J9mVdXWD7Qi94NXFVzZMgawJafsYFOfto5u7XfraSaisaUwPBkEH7vQg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400705;
	bh=xpydx7vCSqhtHGUEtBOzxt+eEu1fqeskNZ+69pW0ERs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kbx/vPjWM8ZNub5Vn7JAMOy+aAQOE62HJkBWnANiI087AZDW26CrlWiilYN17VHnh
	 Jba13VqufX0brhdSJVh0tosqFEe9ejYgE1vBzxEdxKCyYXWF3aa9I16n7n4n+z2uC+
	 dyGoA16mgHSaPhfwjH6xdl3DcWY3G4i1jWId20nfvN8CGLsFV0lU5Hiz7pfSK9jEIC
	 MvHLd03JtFszzgLGmSrWMR4MDwHuuXRNk6wx0iybWJGneneqWRlXKhtMi/TPwwqgab
	 i4IeUxzjw8PCPrnH9bNLwxrAD8cOUU0UwhfgGyY105rdQOKXZRFdrmZVNuLQMxbovr
	 GhdPysFC6GbBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1EB961C35;
	Fri,  4 Dec 2026 16:11:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B3505158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A57E440DD4
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rtei_KIsE5Wq for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F19E240E9F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=tN1CdCsV
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F19E240E9F
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:39 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-862b090e41eso611583a34.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796400698; x=1797005498;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xpydx7vCSqhtHGUEtBOzxt+eEu1fqeskNZ+69pW0ERs=;
 b=tN1CdCsV5tWGULyzcq1uy4wScZqNiU5fmondDRF0zeGfDCUFgULgbHP5q9MyXolx4W
 nNXitdr32T3WsuNRBCXYwwsU3BDxv33PV446aOv4SIEzPG1M59B0xLu58bZJUCR3v1ql
 3Uf+7DkVtvVorWdq1MYtLI6ZXdWhQdPZhzUX0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400698; x=1797005498;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xpydx7vCSqhtHGUEtBOzxt+eEu1fqeskNZ+69pW0ERs=;
 b=xqTO84H+rF8l8U/vLtro6pUHI32qEBHXQhPx92/nrFCSYlDkeBzCXqJFcRoEa4rylU
 KSrYS7pBo1qFnXJocGp1D+P3HQi5+1u99VBC6khsDA93574QQGbRjUg0VH8SdRFD7B4w
 1G4XI5Wq+dBN6m9DZiTB6eec6wrTeCD4OY6QFW3IYvju5cSfDKb7rbyYaVGqZ+wnHPvk
 xiT4I9/XjDuXUg7ZiVo0PApjcUVx0sFQznhhCkIQHzF4E1cRrVkplcr+/AHQ00QIrik0
 xOTQc9nECrpWfgzEhQRJVCWLUyyNdVG0ruCRIQMyNYBKLE+/Y8TKiAwksYvvAiSgNfLN
 RShg==
X-Gm-Message-State: APuU4Z9wge4E1qi+Q2LlaGPoB4cS8pij+5EAO0cv5kaQATsEe85UJa4X
 RYH6ryerJ23k9BJSHcWo6IQ5JnXuDfM1+RFlDegPuqWD+UsB7A6AKCBUM/Aun9ez2KI=
X-Gm-Gg: AZFdTZfLyg6hbCSF7CbFFrTwwWlPymPJgxre3oe5Y/GfBLdOvlWepEG+3627SeY6+LZ
 Tr/SB4xZlrlDjDKYAxiILZpMTg4M/jOa37uLRwoWvYYWaEpnOhIoMh2jZC8xs/bPiAyRpLMz5W4
 5C+B+XSTvdmoGr5YQt/O2ErmPKFvKoM5Y4vuTylUAx8OkKmS2qNA/66CbffulnJDvgwXTxdip7Z
 +8ni6YI0gGqGf/ZIs1MiYH4D9LT2Xm1oFWBYeKd0WY3Qidj2FMZAZZvrNdWaeA5POqBNDtPd/E1
 lgYDzHg8UGPfRd/rw+oJjOAKsVwS90xGvWNT3P2P2wq2mJFrgAG7haRkrUa7/0g1zCBjPpGatwL
 v1bL0O57aMwmRAmH3M+YURtgAa9Fw3yHIy61y8YwJop3azg9GyH6gI/rlcj1OCRfcevpZB5CABu
 tfPYFR6kA1M3ZxMzRjT+DR9j2GpPz5sNL06nmb0fgDFtpdafd6G9p8U977WL5XyD2lA4yeSuQcM
 E59sy7fcphGketn/X4Im5ZqlBwjY3ZvJRCSmJLhaZWFjB2xySbdAFp2NEsiVOQV7u/UUZ9pRAJD
 RmexI/CzmMeQXqf0H68ANxzNrUva2ApLmaE8UIGjZWAL5Ga8ZPEjSU8q55UioqckCEgeNjxbLGg
 Li5g295sAWVKYETSI1QvUjmNx0dqay1VemUr5cgDspMFz56PoWIs8RVFrBV8wyFagjONIdtFlQR
 BM6jF6u6F0k1DYE5lQPGsGI+29rsnBsQ==
X-Received: by 2002:a05:6830:44ab:b0:862:a48e:24cd with SMTP id
 46e09a7af769-863f89c9cf0mr2673386a34.20.1796400698487; 
 Fri, 04 Dec 2026 08:11:38 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8313e75sm2444079a34.18.2026.12.04.08.11.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:11:38 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>, 
 alif.zakuan.yuslaimi@altera.com
Cc: Marek Vasut <marek.vasut+socfpga@mailbox.org>, 
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>
In-Reply-To: <20261202032434.9535-1-alif.zakuan.yuslaimi@altera.com>
References: <20261202032434.9535-1-alif.zakuan.yuslaimi@altera.com>
Subject: Re: [PATCH 0/2] MAINTAINERS: update Agilex SoCDK maintainers
Message-Id: <179640069773.2132058.13709232746271424039.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 10:11:37 -0600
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

On Wed, 02 Dec 2026 11:24:32 +0800, alif.zakuan.yuslaimi@altera.com wrote:

> From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
> 
> Update the Agilex SoCDK MAINTAINERS entries to reflect current
> ownership.
> 
> I have been contributing to Agilex SoCDK / Agilex7 boot support,
> including the series "SoCFPGA: Update Boot Support for Agilex7/7M
> in U-Boot" [1]. My patches there covered Agilex clock and DT
> updates, DT-based firewall setup, SPL save/restore and ASYNC IRQ
> enablement, SPL watchdog support, system-manager bring-up, DDR
> secure-region and ACF handling, distro-boot environment, and
> SoC64 L2 / warm-reset paths. That work was tested on the
> Agilex7/7M devkit with QSPI (UBI/UBIFS), SDMMC, and RAM boot.
> 
> [...]

Applied to u-boot/main, thanks!

[1/2] MAINTAINERS: agilex-socdk: add myself as maintainer
      commit: ef42ee0c2655c58780e67516a454a4ec88a10cc2
[2/2] MAINTAINERS: agilex-socdk: drop departed maintainers
      commit: b385975609a8d370d04ff694f122f4c28fadbada
-- 
Tom


