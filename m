Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7006606A681
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 22:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tO8G9y5r;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WXND8226
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 839FF6079D;
	Mon,  7 Dec 2026 22:41:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kOos_DTBGPS0; Mon,  7 Dec 2026 22:41:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CDD386067C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796683305;
	b=oMmIpzb2C0prt+oNNVgxpMJBXEFPv8Fpl+lHR3hSIV6rbued8f2nt6bFs2u4E1pYRLT/
	 JBHNGFV23PKdxxIeh5Ksu1gMYVmqTn3+I4/jYvNrHr9HS7mq1Oxz0iEVr5U0l2b1r+Uka
	 LhWAXxXlEwJQ2tl/kMeQWCNJNLtAn3C4Hk01xF8GSk0jiBDDpiQ3NRam5i7yzf2v6bXJC
	 KSM0YdWqJQYDxx7/66ubOL/yOnKtdOcIRW2lzv4rmR+8NeRqBTalZfGxCxjee0xo4Gi7A
	 X9KmqvoXyrcyAbbuvc7015x4UN4pdmxJjKChchgSckN0koPvuHuItzGARZY2Uco6x/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796683305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=jZhoJVFuMI/mmUdowD8SCJpnvFApdf7/bYh+kzbkXbg=;
	b=CLaKxYO8DdqyUKPm3M+FtnY9DfI7DOWEbF7WHzpDoAajbLF39lejttGQvNkwf/iDqnB6
	 JJKAXjntXTUaLNGAhpPhQ8rKj3KcGxvAU/Vo1OVtmHWdLEOGds0PAKpirdcFMpgaL2w0r
	 lU4Q221N9qrMWbeDYpBRYSuVaSSZxnAg9iZ0k+TGA5OXtdOuoNrycd7/b7eXsyxROY/w5
	 fOEx6oLnTM2LocqHkJeR3si1d5VI/c13ZtDtWfa02oQ51BA09UxwU7W9pRGOmSnXqONR8
	 HSGRlUrWYAdRGyWSWZzexYKAiYs54hF94XQbINiFqFcX8xTRSoo4T+vE14EsnoE9UCw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796683305;
	bh=jZhoJVFuMI/mmUdowD8SCJpnvFApdf7/bYh+kzbkXbg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tO8G9y5rIM9oij/OWEiQg4mrIeehD3MwH52QsW3WKKwUFgCLOB59D7D1KR+UgJDTC
	 ZSglStkiAfDepdHuYgpiH2Mdr2jXP5owJbXkoku0YhhxijAS8HDMYgVK7kCb2BB160
	 wjjbH0rhmDuStZyP8KIUmZ+0YwQ0jwkBbrNwNc0jwYS27nPqPoEmzlYH8Q+krY/R2Y
	 GbA+gsWr2itCnFIrCRV4J/1UGn6TwLgWGLrvPGsokvowTRiRgoE7Mwv2cBBWiSbWgN
	 K0U/fF7ESNVrHWpaW0rp3BYaEEIYakjiwZC4lZvxsXhONZHcSYCPFVn0izouUDY+2n
	 VixWSuPMGdnxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CDD386067C;
	Mon,  7 Dec 2026 22:41:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FE8B49E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:41:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 55D04810BF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:41:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gKToypZEoHlv for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 22:41:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A89FB810BE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=WXND8226
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A89FB810BE
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:41:41 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-4877837890fso1775337fac.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 14:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796683301; x=1797288101;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jZhoJVFuMI/mmUdowD8SCJpnvFApdf7/bYh+kzbkXbg=;
 b=WXND8226TuRrs5EE/1pob8v27H6WZ+9VWHO/hkQtsDdHc7D4neNWl2Qi0KMktKsICt
 usRUuOGOok/mNbnGP7pPVMdia/fiKtcHSjargoF/kR0zzZMefRlkC4iiGBk54aUgEii8
 C5j6IPfAufRtysKW17FPNKgFXQzLHgOgvwAgrJmIHxPLRxxixbeCkgPjQ8fIzEZXEVJW
 fGNow66NgMH83/W8Md7heg1Nj/fnJ3hn/fzy1RPIpJWoheCsfWpek663dglufIxbafEJ
 eM4psSex6ib/fKsqhMJh63UTFXaEm4aihabv16exybKvfpYHCgt5S+f3eW9sbNMpxoEn
 Nb4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796683301; x=1797288101;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jZhoJVFuMI/mmUdowD8SCJpnvFApdf7/bYh+kzbkXbg=;
 b=P4k+fLta2dC0Xf3grjAIiKzNXAd96HJuhudwZOc+q4uRdhrsSWRjUTRASlziCxDcUT
 gbDl3HubAwkn2RqhtWc5pNk/DX8eRUOzhtCvvmM/P+QL6lDHydlgfi4yNsSp2rvPrgDZ
 7Gir1fLLuqXidxG+jb1POUB2IqJTvhyvWltyVerqTcoknsu5wYglUXhEqbpGYEU4pQZH
 4uYr6s1emJOh2NNQpEGrYkYMWp6Ezgx/26k1fD+JamZRGKmnq0bcwQQkYgqYo0pwFEyT
 F/NHxfmBRyRGzuvy9mOL/DCHp3fY62h3lX97HAQjPySqUaumuqckI4EVnowr/H304fMG
 qD2w==
X-Forwarded-Encrypted: i=1;
 AL+hErErU5Nu16R7GSfQPQxk5G5BN+9usBrkpzS3tLhMQwsAgXapxf2DNV65BkPbZo8FsMZ028ofNaY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8VW6Jo45IYuaHiZFelP0zSCbKz7uU7eVNytbVUQmbfNdiEFTsD
 mWnEqhujXHtgB0YILTyFO+jb5CK7MJzbJSuf00i81NkI5rAm5He+GJdo1O2OUYbNinM=
X-Gm-Gg: AZFdTZfAO7gwxNVSL82MR8SLqbj3YvH2EZ0N3IfOuF8wGogPEYcKpHzzd7J6G1GqXqn
 /RBm8WBoPAGi/qJuUUMcdzL7Q4hVsArd/uh5XAqxknob59lthL28q3TkTx8AokqBp9ou2TpQRii
 hcg98ERPHZVuE4pPtSmZGe5jtZTu7OW0WU9CW5iTKx8yys/LPoFoeelQiQIfVOAFypoznagAJWd
 Aci7vnPo9MV8RnKCyX6/BvgnVzbBJf83rbKZ4VBu4g2+/YcTBYz6VEX/PoUf6p4jCLjxSR5ItjC
 sPOBKi493EQul4QrMRZ1t/os+CDisf5bK6FJJ74OTLcGtg+zRWVOLD7Gt8NlTUiMVuwO1QwtTbQ
 UeMX4rvPaGbeBhtnrlW5qMSEtLyK4hqCumWUarOp7lLfkqc33xCTuWAOjCaQ9uz08nmoL9MxVwU
 hg3YqWIgULJSrFFETJJhXEBlH8SmR5ZXgfLbbY+NDHnOlFsN87BVGfpkbR52D72jefbxDJ2uyn1
 N6EyjlV/CpPu4giw0LkMwjGiqa9d8q1S7u/4FfyAzZFb3LDmtEo6Cb0pgkSY2iYH0QW17CEndo9
 M69z40XqXQX6M030+dwj2TyoaL5/nRE2dYRTFTBnGWwinvPOosa9DPEG
X-Received: by 2002:a05:6808:e85:b0:573:b76a:32c8 with SMTP id
 5614622812f47-57f207c8455mr10503046b6e.42.1796683301043; 
 Mon, 07 Dec 2026 14:41:41 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f664f91sm8920778b6e.5.2026.12.07.14.41.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 14:41:40 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org, Chris Chen <chris-qj.chen@mediatek.com>, 
 Carlo Caione <ccaione@baylibre.com>
Cc: Heiko Schocher <hs@nabladev.com>, Ryder Lee <ryder.lee@mediatek.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261123-ccaione-upstream-mtk-g720-i2c-v2-0-7d3f843db7ef@baylibre.com>
References: <20261123-ccaione-upstream-mtk-g720-i2c-v2-0-7d3f843db7ef@baylibre.com>
Subject: Re: [PATCH v2 0/8] Enable I2C on the MediaTek Genio 520 and 720 EVKs
Message-Id: <179668329100.2113561.10079995098959153509.b4-ty@b4>
Date: Mon, 07 Dec 2026 16:41:31 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1420; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=EqBQtF9E3YJiJJsUiHSKNgIA3xMkdn9KigCWILleqTg=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFzYcO5QLqsQGnqnD+KbUuGWz3TTXJ33SlIkXG
 4Oh0kxYElmJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxc2HBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/Ah3YH/iZT8zo+RY0kJwxnqQcPkLFepi0/6rnXw89IlI4
 XJhFDRdWZ7oGHeiVpo6rSf1jVnPcIsOzTzZc1GHr1BEz3N5phoS3omnJ7g//mSBIxpGaACxqgGR
 0K4e1SD5fMbkaOZJ2W416srDH9oWz2rBCIy8EvjSOR7RPCw6PrgFrn7Rcmpw2UGFJNFIqXis03f
 X0F0px93deC9GGGTSaod7UnSyvup9wep4/Nr0imoQTHEroEIsAwC/pjZ7EeCSd4sCtXk7CB/ZXo
 56c4mp+yToXUcZggL5bPu2gVvi/PKIbCDVDlfahNpf8vO0Ct8hVjV3/6A3f58llrf/BUKoDofvw
 tqus=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

On Mon, 23 Nov 2026 11:22:15 +0100, Carlo Caione wrote:
> Enable I2C on the MediaTek Genio 520 and 720 EVKs
> 
> The Genio 520 and 720 EVKs share the same I2C wiring: an MT6375 on
> I2C4 and an RT1715 on I2C5. Add support for the MT8188 I2C controller
> and enable both buses. The series also fixes clock gating, pin pull-ups
> and DMA buffer handling.
> 
> [...]

Applied to mediatek-for-next, thanks!

[1/8] i2c: mediatek: align DMA buffers to cache lines
      commit: 45430a774ea35944f7f151ca2838f4217785947c
[2/8] i2c: mediatek: skip DMA for address-only probes
      commit: 7f14b2c99462d008a637fcd53d4329fe59d6698d
[3/8] i2c: mediatek: support 36-bit DMA addresses
      commit: 7454578809441fbe2ff62009c3460ab23b85d629
[4/8] i2c: mediatek: support the MT8188 controller
      commit: cf0e371b055cb2997d84d313d024e3f8e1dbf9ad
[5/8] clk: mediatek: mt8189: index I2C gates by wrapper-local ID
      commit: 8d79d934dd46ce9d9794b82529d8f83b56073ded
[6/8] pinctrl: mediatek: mt8189: fix the I2C3-6 pull resistor offset
      commit: e9544a870b329029d0986d01df32010fc7344903
[7/8] arm: dts: mt8189: describe the I2C controllers and wrapper clocks
      commit: fcfb1197a5764a0270849f350dd01e4f0ae16731
[8/8] arm: mediatek: enable I2C4 and I2C5 on the Genio 520 and 720 EVKs
      commit: 780a209f9bebc04171e22257e1aaa54767d44c21

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

