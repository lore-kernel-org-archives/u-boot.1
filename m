Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB93606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 10:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eFEoKoLR;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kD2XSvW3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 002DC40597;
	Tue,  8 Dec 2026 10:16:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id folp4hpNP8vW; Tue,  8 Dec 2026 10:16:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 55433405AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796725015;
	b=kYfpQq+Im+1n4/2pODZnHxgP8c7MRhkBc/EQbqE7CkvDQctt8GalHhu1CaD62OUACR1G
	 OKyy8Iaep7S8esscW5xqebLUKWlKeyfkOnNzKVP/jbjnaBtLUnu4Yj6MSzTKNSqTY22vr
	 eCQT4aGb0OOkwkB62qVmKSM+5ug70/o7tBNfaayqgQgx198PRyWVKzBizqo5JFvvALN7h
	 vEQ25KDjaLBXc9HAYuSGUiyTTfcyilRzUi8PcGo7iYYm59aEATqDp/3oMtBbj5hTYrfZN
	 lJLbIBesizOWVZpuPEEJVOesb3yI8i4TMPiAQazAtikNpdChQP4sjsiePONWFod5trw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796725015;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=oEuiYLDVvmboRl9PoWHrSWMqg2d566HuzwrmX5o7zDc=;
	b=LRMQZodrFAQwgZpEkmWG+ZTKWAnHH9zaVID0Um/cWELxi4zBn/EKRyoaUOE+dk51BG//
	 e7xPuidXDI3Mw1+VDEWAGK8aLte4WnXjf/sswXiKM5JaTjp+Xj4PY4OPCAI1ZeOJQVQc2
	 EEWqjJyTn+sp2aA/A/+vPE74LQ1pSCee8Hmj/eANFkk0DYeW8Bv2tle4XUNC6AJDd6h0e
	 Z8iFcjmfnOA57s4DoapPYjw+bDQQglqAF5SVM9AUALcNjle1UsPDHD47E+UkBTHZdQzjj
	 Eao4Ic/J0JhivKqYcXCuo62+QY5EA4iItVC8sJqTMbi9BE22OmatZwlyZTK3MkzHI9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796725015;
	bh=oEuiYLDVvmboRl9PoWHrSWMqg2d566HuzwrmX5o7zDc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eFEoKoLRRYieaWC5YKp+85T+n/gx8a3X+O2vaRqgHXo6alReJC406ZkySU2rQqWex
	 ZdB4+j3QCTLg1Cua5ZNaKu9+I8LluVtslRvail5RpLJUwUPDxcOx+q6vrldaZMBCM0
	 KeVsy4/o1deqmdgTvB5uFm2XAaOzjBMPLBlzaxnhSgKLQrIyupnG/4BE+3nnY+UBdy
	 WMOx+TDt2UebdCbgIlHVkm4dHUxUWGZL5byRnHMBIJxctu71JPdY1kprrwTVnY6L0J
	 sVzOZVXscF2HrRtxFo9qIi2l5vWZwh/Eh7yxdmUXHtC8w9mT7DveZoX2Bft/ZgzQQo
	 FZahNDi+moLsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 55433405AA;
	Tue,  8 Dec 2026 10:16:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CEAF2BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 10:16:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7EDA380D10
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 10:16:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0abDfNCTLg9H for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 10:16:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7B3F580C87
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=kD2XSvW3
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7B3F580C87
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 10:16:50 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so38063825e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 02:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796725009; x=1797329809;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oEuiYLDVvmboRl9PoWHrSWMqg2d566HuzwrmX5o7zDc=;
 b=kD2XSvW3agIC48WkdoHP5mQnZCLBxylxQEh2rdqa5pnBzWghHfAvFKB47I7/+9U6+X
 uYgPvTU/xGPyj7XX0HkkdzpMlrvX4wzSUJTS0GwxgUxjs4KIVgVz4jpKQNUnJkfLJDGW
 HDR/NeQHPMVHN/Jf2qrJn9G6cDBBWFCo0udEjqmsayGyAubL/llLWOk+g/2GHLxSoICF
 WQxKgDrOkdwB7QwukaN8j98QuR6GW2N2Gv5JakY5se24/WogZoHrV9rCgkYLpZmU8UZh
 YvBUJWlXoURJ2bVeBS2ClQg9Zd6Zz5I2HFeckYVBf78+tEVRLP/l/ao+r3d2jcIvqYG3
 HgwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796725009; x=1797329809;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oEuiYLDVvmboRl9PoWHrSWMqg2d566HuzwrmX5o7zDc=;
 b=Yx6w7Ez+0SUlLvC4QQlXsCayRUKnK4WMWEyRHgeQU6nBJDwNHKlt/7h8bnIl18n69k
 U4NFHHT6vYXHmYiNnZW4W+re4SAQ8VE76JJGO5RiTQroXnNgoi9Wd1AG4UiA0whKXI+2
 UTyDQwH/a60eMUaCMNkBy5xOSMh1FgOesoxn7W06Qi/sflt06X8BD4ru7rh+2DEWB/FB
 1mKCaklw9ueuj9H6cZvwnO9BgiAuU5r8lBv1MIFDFzLWVb2D1aFmnZsalDqgeBIe0e1/
 KB4NJSnKu86KplLMk5T57IOmY3xxjI6CAi5CBAUzpUJNzG6AaHDlz7b996yne3vSr/z0
 F9+g==
X-Forwarded-Encrypted: i=1;
 AL+hErHAztqxUuy1LzxC/lKwsh0q/RBXdmw+V+H1gIIcgD4Mr1aApbt2L3+fqGh6Ec/td7JTAoQkbVA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9xjJdW0e0BNxuK53fML/apotXBpQ/Mg9sHmWnN1u3GuQkO8ol4
 +PeOH+MbgSoNgDIsa7WRKWhtjGsWlh27DTULyQhSFEw/dLSc087GcAWbBtGvv75R6hI=
X-Gm-Gg: AZFdTZdSzBmJM8CYrfNBMrZV8Li8e/Iw6TokMl/Or0W9CaW0rGHvJaq/F1AiIcVOE8M
 19TQu9i/efoUPqM40E9sKazWIGXtEW1UqD1NXeHRsKZdNGYvFiPtykA68iwXe4B2+G971xbxd83
 x5+vpUY+MInIhQVKYlDmzX8wOzf0y//RJ0EBnJ8cncvhALUiKai7nVlNOTyEHQKEcKJnX4JVHc8
 LZ9CG3v3hxpDhS0SPo7ouWYJcjJWZAl9NtaLnSuDBTUkDWOcVdW0/YTBAp428AtXdV9cbi9rsf4
 wEF0++DoLadiJX0yktbtmmLOa75COW9V26QP1EV60eqPzqbYWF/ppxSlZz882nwyKjb48P+fb9Z
 3Rz/vByd9AHrhghCqVpP1eWMADwq2uAmwRai/Z267582pmMoFCZ5x3A0Xskpi2fSDFpoSKdbM8X
 JllJ1SpnvDMf4Si8WIEToWepuZMw6MxvLlj8JgaguQYPFHBbj/5mfz5VrrFI6PEzgs1BQgl2Zq8
 7U54t5ojg1RptD2LeQgOYHwjCoXUDB6/enkdbgA14vIp7nYA1wgNX/k3qBbmAjTu9umS5yfFmtl
 MMziUXAvZ36/1ZTKUNqfT1Q6QRLr9u7uW9gehBQFyb2GXvp5w6Q=
X-Received: by 2002:a05:600c:e54a:20b0:4bb:e402:33ae with SMTP id
 5b1f17b1804b1-4bbeb8b158emr173134515e9.16.1796725009072; 
 Tue, 08 Dec 2026 02:16:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426821asm30680271f8f.45.2026.12.08.02.16.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:16:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
Date: Tue, 08 Dec 2026 11:16:44 +0100
Message-Id: <179672500435.3254221.6616391427632396555.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725007; l=558;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=G68X7/4H64lEJq/O3eOE7t09xX4nTgy/ik7W3P5GkLc=;
 b=nwwfnO55sPu2VEKClnZHo9a3QQEpETRSifB72wgJo/I0evwtfc4obqzxM2CoCI111xEG0YQw8
 SxKSHIUL1ifCdKOigwSFgbXKp21MiZ6i1Q7jdMG/fidIrq6TD1YPWk2
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 11:14:06 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> net: lwip: serve Fastboot over UDP and TCP
> 
> Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
> lwIP. The UDP server shares the legacy protocol handler so both stacks
> negotiate a session and give the host one response per sequenced request.
> The TCP server handles length-prefixed frames across segment boundaries.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
