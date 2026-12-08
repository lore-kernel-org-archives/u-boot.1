Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626DC606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rfCk5t0l;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UC6aE366
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBA2F810A8;
	Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mLnAXXl3rMe0; Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1960F810A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761150;
	b=CahVNPuZy/l+OFvlAFS/Z9oXjCnN4tJaxjQJihBkniuAY5bTlCWjiOMtoAz2y9gMffHd
	 OkQbT+EcqIuGEIVt8Wf5/EyUDhNIyqBiO42PbGv4Qz6HQptstWI1eH5NzNXtT4oZzGIi/
	 YKNaiFsdk7a6NNpvQ4xR8jubM7dQByaXOH8Y5FCGOUghbokyzP/UCu+MGArCjsb+NsMJ/
	 rABTOgKWROYws0fjH74PMMgffwMEkhgxiPL6mU8euKJSKCuEG1+B6oAsNeMrKbuKQepye
	 WdNWYY8331mLJSrO6T8aDJk3FGH4olorpx/VAZQwSFGEFVBUEBF45LaXnZG0kvv9hTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lbMF8pXaKEYeu2XVhXi/u6jPm6/vapLiIWpPAhwBU+c=;
	b=D1GNYDDIRkLyj/IJMOd1LC5dK5ILNftdWg1kjhc8qqzAswief3f3tUGXJTv3ySsVWJSj
	 gdT8H9XO3HOo2gcaHLBBiwCuwWekfwjlShMx8/TVriT3/kdWCKVOHHUGnf3H2alszQ/i3
	 ZubSSABNLtOts39pNUXRXXa0tg7lY8/fFXnF+o41UwFFQJLYYpBigdTldK4Dt1EUtmeyh
	 IDlgxFkrlJupAJ+yqONpneBT20tu46mTQ9vvcbT+42lXXNYLDgPC/phzUpsWOh+j77Rtk
	 +2M88f6zHbo1Nnqk8FPTSMSM9BI2uqOcllJvr7vzD+NIq5UAQTubkYlAUNTJSR7MnVw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761150;
	bh=lbMF8pXaKEYeu2XVhXi/u6jPm6/vapLiIWpPAhwBU+c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rfCk5t0l4mU8STENtyydRV+wbVpcdZmXFTfcEu2eK3vbhVnHnteCVdL1CWjK13ecM
	 aacsFCOvbQEj16UhmsgYozeNsp+ts+MLLaM1mgVPSPTW7YZBUmjhZ+b+tGPs32rO8h
	 gNOmUEnz1FBdUeBIo+yflGhKSKa0MwNdPzZaRARWIgrMAHgnuO/eGqjGfvGz50/0TP
	 k1sRHF/kgBrn/nBtp3wu+rx1hkAA0gr6cLAh9OH1Fs20gut47VLv40YQ9ldiHxYqE1
	 hCJWijJxEkmvaYxzYvVFItXpmArEN3TujhCkxqOI6RKPLy8NwlVIRoQIvYzx6Gcz1V
	 JIzMSbaeXP/gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1960F810A0;
	Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B62C36A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 51398405B6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Hq3pRi2uyh5 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2B0054005E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=UC6aE366
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2B0054005E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:06 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso1146615e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761144; x=1797365944;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lbMF8pXaKEYeu2XVhXi/u6jPm6/vapLiIWpPAhwBU+c=;
 b=UC6aE366znsHxz4Kl3wVZnwJHYGSoWa/r69jwBzwuhXsQ1APB+I3xRwew9uU+5qNn1
 rRVmb6/rgz05rm80MT8JMdNVIkW4g4TycJkCZjGiy3//q+LsIWoeCo3EK/+dzxJI+Ku4
 acBV6bOIpG1XJNTw7lsYiPOKcq46iNsNcJfvNe5aWAYvl4hhHEikz+jAyVQ/jkldFaY+
 ISfAtMmkRG+UWyy6BUAkMYz+xSHSgPP2PgUb1L8ZHRfTdzrW7xMx6UXeLaEA8nH4XHna
 6XJSOaJOsmPbTeoYol6HJj0mqAVsFJcXp9VlH/br1BHBXuGyqrNsnvoeWxRvRcCqMvWW
 3WVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761144; x=1797365944;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lbMF8pXaKEYeu2XVhXi/u6jPm6/vapLiIWpPAhwBU+c=;
 b=rgnk8iN35jYn+NfzT5NY+JJOR4/s/1LGu0J68N4llBSjx4nGw2j8Ed6YacuaRp1gE6
 svKwZJmTnCZAm+Xicwo5QOLre2r+heqAIdcHhYO1+c+mV9Onj2hEc2XpYQxBiTB4bqjh
 GY2ER2Dut0NTggopj/jJsfbIKORI9d5LzBXZL5DU8+n/NgCqoTDK4qC9C1Z7jc0U+MW8
 yGCxyBjQYzNks6dMUaJO59mWoPGzfWY+Pqe5PgUN8d1Dfi+u6K2vHjXw+9+ceUzkyCdO
 PXwICkmnTQ78FbDspDzi/EXA3WMjcHPpJqDnxEDZnxo0oM44C6wLQVXDHmqWBk4IEYnF
 s/7g==
X-Gm-Message-State: APuU4Z/BKbkphY6uB6so7nsogUCbZcCDCbFdMRkAMxBdX4h+sYM9WQw8
 XYDZKuFYyi13stVpxXs0FXKJi/FxRpxnLcIowTobL3wmHnZtjY6ZpG75RZNGNwvjo5k=
X-Gm-Gg: AZFdTZf0+mIg2cTIxcJoojQ0IWB3tVmQ8qbCX1NS+/3es8T8yltTpZv2XdYNAxMjiIl
 BBHoEkD+HxCcQNZlaTbSi8UYiEW4l4kTRWxMv2ekDk9SyQn+tZTp+REvTE+E2WPZ8EnGMnFnqLl
 4jQ6DiQwH8uX5qaPVg4K5Q3x1FWx5NkO1ISkWoufHzbJlFy6HSkkib5A5HZ4i44oKpL2UElPEuu
 5Cz6pxG3tk0rW02hPepZbiVOfXp92sfmEnnseY8m6vJ+7RufeYZgFjz9mu7FbmMdqD4shunBY0Y
 vq66hvNsnEuEcVnqn20/Jt8Y123mbJ+sYfehhUn+5MnERbP5URbeLRHyoxTtd0N8lYxJ1qMRD87
 oCADSz2KtThWPqg2SEmUry9hDkHoAHJGIafxxQp2MOXqLJ6Ariu25tQvy3VSuxbj9MuLiOX2XEh
 1bT0GjeEHAEjSfs9wHBPHlkNE5Uj8X+1LBGLLsADTG2B7+WgecuCCqJzUz0tthY1/XxpdhCKY68
 OB9yWECejZhzoeE/vGU9xHmxozgGnALIvx/04FvGV2+ec9oPmUeqJy82EfazgcTKCwXs5uPr9xy
 IzKyzpH2Xmz0j+zQBfLydT9zVTcd/FI6oexs+Jc01tXUtg0gh2M=
X-Received: by 2002:a05:600c:c093:b0:4bb:685e:cc41 with SMTP id
 5b1f17b1804b1-4bc0ed27d14mr8135145e9.8.1796761144266; 
 Tue, 08 Dec 2026 12:19:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 01/13] riscv: dts: spacemit: k1: Move common U-Boot
 nodes to shared DTSI
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, Guodong Xu <guodong@riscstar.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, u-boot-spacemit@groups.io, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-2-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-2-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114177.720960.16743991451651360851.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=618;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=4tWufWvixek0Um7b118jQn8V/9bsPyyqv8UScN/rvHg=;
 b=Z4+CwTxKSalE18cHXlRmMH9Y1jsWstJBvm0dQfCV4I+FYeiCVbQu8wLCnoCrct3GocvwAGopw
 fRmT99LSK1zBrVFTLaQv9gO3fQ7+mVSqQt/FA9aVYH+E+rRKDKtgeTS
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

On Fri, 27 Nov 2026 10:30:00 +0000, Anand Moon <linux.amoon@gmail.com> wrote:
> The Banana Pi BPI-F3 and MusePi Pro U-Boot device trees contain
> identical Binman descriptions and memory node overrides.
> 
> Move the Binman description into spacemit-k1-binman.dtsi and the
> memory override into spacemit-k1-u-boot.dtsi.
> 
> Include the common U-Boot device tree through DEVICE_TREE_INCLUDES
> to avoid duplicating these definitions in the board-specific files.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
