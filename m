Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F95606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bPJrIzz/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=K5tR9L6W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9980D606EA;
	Tue,  8 Dec 2026 20:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9YuCdri5uP0j; Tue,  8 Dec 2026 20:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90C8460ACF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761153;
	b=Cztqlf2wdpf6R7IBJVTevQHYbfVxz2i9Lyob8MA3kWrIwyHjvkE9/MwfP6C3YhMEF6bE
	 Yt9sql8940U+0eRQ6U9eIaZ8J2XXxhzgj5RYRBVCTuXMsWfedNnSxe20k3Xh5HlZc9L4k
	 iQsOFraVIlrtlFGJgHtdhw3wajVr5W7CWt4Cf3nhimPWhS5XkbdGQJLOJ4eylXetY8V05
	 UL/l0nkW/arpLKk/bWm+SfEbWy9ssFpy+IXr7UmwTQDBve54HcBc/LGs/JL9lBqBK1eKX
	 JyWCMkI0wrB0dC3eGrTx8CrXjv47WxihUwLevrJPrWW842b3s7YiuTg30jMxdcBzCbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761153;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JIbgI8CBZBriGK7KL8Y1EV9m3RI5KVfagITc1u5b4mY=;
	b=h52Wyli8fiRKJ/rBtaLZ7nYr/hkgWrX3y/W29ET1Zpd7NV0B1nkloi0mDmgIcgTYBWqq
	 6I3WITVvnPsbi7s/AS753x881o7fRMVOn0t1AzI2tVT8+/1jQZ9TG6kHQQHqdgVmXBYc1
	 dgK0Ip40xHjDBN6wLyaksheMAKSufml/e0x6DHnGT8toMAyIzedEsaTFRnVr3ScLWcLUB
	 GHf0ZxvOPBNX6+RkXIbJvtcP4U3kH0hlC6UfqYo7/oWv6ZiCZ5sKXex9x57t1BH3VjGLP
	 af3CnoUoRVVcplWNR0HYbXZ+c1kvleuYvmaZvUyUCUBefyHKGiB9ePp8i5hrxpt3HOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761153;
	bh=JIbgI8CBZBriGK7KL8Y1EV9m3RI5KVfagITc1u5b4mY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bPJrIzz/3HbDqMbLwD62uOf0e0iS8RtR9WXX5b08bfwnzBTVTDfCAuGmnZwzGCmPi
	 X72C1AeLD9dwAmO+/CBMG5Q6oGKrCdQ/4CMvJO3IpNRBM71Vh7ReTVXgk3cNc6spiW
	 QiAfc+IQtJyPJQ9upwWsB1kKVOy7mcfT8QZWyQkL1FqUCiZjaNy+2zyRLN3/fSCKOl
	 cNtebLkjoxoWl7HzpMBnFfxINIHcVoupJxw7/LAOjj4d9ze4jo6KFeiJ3Tp6JPptcS
	 2ZO5pkrWAhBCSmcwlcrj6IRQ/odchB3zkOvD54rbYw+T5eMN5D2BZgELeX7qxSw3Vg
	 Rb8+AgMC7kM3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 90C8460ACF;
	Tue,  8 Dec 2026 20:19:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F100E36A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D7091810A0
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WAStknkmPj6u for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0122680E25
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=K5tR9L6W
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0122680E25
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:07 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso924875e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761146; x=1797365946;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JIbgI8CBZBriGK7KL8Y1EV9m3RI5KVfagITc1u5b4mY=;
 b=K5tR9L6WeOFD5UYcUNOKocNVLaX1U0T4zbB1guwmS/1vfAeHkv3xCFTXdaHjKiYKCC
 eZ3MXBDEHHsefjqLEB3Jy8oWufAnor4qbviyTP7Z2hwWFXGrPEJj4wAZyS+l3wfuh83z
 1UP7gHIgJ1fbnmw6X6OPFsw/QfVzs2rISjS07xk3xgqmuytwD9TdIZwiY7b5mFop09LK
 K7NNUWGMAAT5sh2VWfEGcofKy2xCWw/2p1nGOf0ykIBUPPiYz0dYQQXWJd7xiiY65bxP
 9wCp89ed8EcIpfpcsryVrVBB5BC9oadNjqlHcnO+qTa5gyA1ta+5vVEWvFwiufESqpKr
 rUrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761146; x=1797365946;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JIbgI8CBZBriGK7KL8Y1EV9m3RI5KVfagITc1u5b4mY=;
 b=KRSpUYlBiKQbaXCGBGARLmY0W2s0T+V5/Ki4EAywxMuXDDwNH4Qlmb1knGUOUwuIpx
 vEERJgmbw1ZpHyssjMIPnwjV0XMwVxupm8SrbBkspbMO3+LGQH1IXvqVsKmrQmpXLDtl
 phLwpSqBUJO4AClEc5gof1YtW5VKBLC/RdkVGZFerrbT5UPlkJKKs+b20E1WUBpDlNYe
 hAI4SH7j18aXcD3kXSSoKWoLzKHLCC0zZRZY6KxAAlYFmCIRfWz/BPZ2CZqJ/fVkS7Al
 AbXYv83WTWQCPQNG3dvwQQtSX9Mh8wE5taym5TW6CZpg+6xBHGj2gne3iu+lavgIEdav
 E8Dw==
X-Gm-Message-State: APuU4Z+GSEsvkGs0AiCF+3knxcZSrT2R6dqddYEbzXZhTjNuSR3+t2U7
 wazwsxidC8S4YkISVCzsIlzAw2fnOtjp9TvWhyIDqIngWEsPmonR0aMTi7xgJfd/eUcbMQfL8gr
 VErjy
X-Gm-Gg: AZFdTZcmL/tg411eU43TeqtnT79aN3629xcZIEm90g3uVRVy7mRg/MV302M6QrHQmSf
 qX1d+wkvs8ZhrAXrm/Oo2NJWiW9CNiOu6QNCgyxPK7z7HJ/gnxh7OJfMZ/blbbkmpuJJiUUUbNy
 o/j19XR17X6SxYGJmlBp2pUTD/kxEGK5Mx5IL10zwkETRBLbPvWxDmvQJIOR76mV/fZ551+Ojwu
 sqf6pMoO6+u8U+T+omiv2/RDjeV6fUVDz7YPc3fUs1jS+Eg+qBe/dC545Fu3exRTvytr6zDv8WQ
 Vff9SS+ZYsLA7ixcF8WcaJB/qLce7nOOne7Ud0za3g4PmRXg8sXDMlIG1PGgN/q8GHm4AeWOdow
 yynQJgtjQfALs6jHpfloQdoEgSXkj3ZbgRVTZs3fCqddxbUc0TW2dkhUhVz4W508Q3wOws/+6aA
 TtY0D/ecSDsDS9s8qJ9kM2fogKBu1crjX1EdQEOgdGb4HB2F0lMwDRRvoovHRx5Faub5AFT+G0N
 mvKPQW4dLJhUV14F1zSxtcpHiMaH4KpIluqqJGNcUrHnPddlB1bGcC3mEr927lPwISJ8CwDuKSc
 Ui1Y1ZjrhxgasZ1wukd6IdPSXIKUCtTvxbZl0A7a69B+VnERQrw=
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id
 5b1f17b1804b1-4bc0ed53394mr8813515e9.26.1796761145677; 
 Tue, 08 Dec 2026 12:19:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 04/13] clk: spacemit: k1: Add GPIO and AIB clock
 support in SPL
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Lukasz Majewski <lukma@nabladev.com>, 
 Tom Rini <trini@konsulko.com>, Guodong Xu <guodong@riscstar.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-5-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-5-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114178.720960.13065081219957723935.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=643;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=KlbkE8uLlm+K9CHU+P03wU8X7+6mhjwbHrCC+bnMVtw=;
 b=uTa+PWVO2aiP3/K1bEaIHLoeWCt6KEacEXL6xyUXAyeXawLbf8H5Coc1c1mdKEVaSb9grTv1M
 6oCLEsv4OGtDGL7JbUpj0HBgWlBAS8eq0H1fSCJJzxGVzl0YWq/daff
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:03 +0000, Anand Moon <linux.amoon@gmail.com> wrote:
> The SpacemiT K1 GPIO and pinctrl controllers require their functional
> and bus clocks to be enabled before accessing the controller registers.
> 
> These clocks are currently only available in U-Boot proper, preventing
> the GPIO and pinctrl drivers from enabling their clocks in SPL.
> 
> Move the GPIO and AIB clock definitions outside the SPL conditional
> and register them in the SPL APBC clock table.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
