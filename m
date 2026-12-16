Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E67606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f9vUTa4+;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B9egTl8a
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E42C8225D;
	Wed, 16 Dec 2026 14:59:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zllG37N-dQh6; Wed, 16 Dec 2026 14:59:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD05282245
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797433197;
	b=Qs2LaKdMJJZSZ3z6nwUj5yMRTmDqhnJ0ugoD6VUoEMVLbWgW6hQh0Oin/IqhConxlHAu
	 W2x+Mf8UEWJ550th2d4iHtxCwq/7CN8KyC7WOdi5/073WssiuXDBk9mxcnEBmqTPcf7zr
	 N61+iJWKkD9hdj0g+iv0k21Ha7GtWLQ9FTsOkqdI/KVnrHKHmZGBOwYlIV/Dy6Pou7B2e
	 FYNo6cpzv29UjGAHHVUDz2NsxLocHyF+9/s1mADRbk9y3KtPAV7J8K0k01wnpwdiEn/rb
	 FXYq9XQ+GMM6B5dnne9ZbUhGykSFAsEh3u2PQ20Wr/cqFNPu7bd6KYhL+DMCqJ08dMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797433197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DuuUhsmWFczN9uCB0mGs9/U2DaSyv73Pcv2ii+y0lk4=;
	b=pdef5qpWB385mBAXco2YnQsc7Dh8/Nhl+nAvSrRM/rpV+LnquX05Nh0PJeDcqXRz7JMd
	 RssKxpafulgsFL1NnQKg1dDeuTzwToCYYi3QuHc7J0+IhddaGF8QxBb42ufb+j6nPhwFN
	 W0vheaGltw49RpaoRacgtDHmBCsfbdltmg6T1f+Rn4jCEPlytiNmPdsQ2hNqg634PA/WH
	 erW91N16gupVXbDDkLoQVeqvXhu6+bQ7p3xBl22N2F8tnvoYPaJ8LXnaIODf85FUYoIsP
	 Upf7WHvAGxIk7LT1hldIe6c/oe6NedW2TD0OsZZGXHb4tipc4eI+C0Ah5ZBcAGBYkHA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B9egTl8a;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797433197;
	bh=DuuUhsmWFczN9uCB0mGs9/U2DaSyv73Pcv2ii+y0lk4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f9vUTa4+fKi5RICFx2Snoe+tb0G8nVLgk/6xARChvef2spuMJ0lYrwd2nsB5TuJu+
	 ZudAllU91dkKRvCuOPvKD9PLonYjZ/jCLcfrwEEJWVtcDh5Vyzom9iF0a9VPIHNe0+
	 pcLER9axOUM+apJynaI7Fyu/31m0bfmjbOloBOTNDX5e8UO61EEkGLZjw/pKuuN9iP
	 s7Z/VNZG80zyDd8hpth7JVLJLMQaeckgvG5UI0j182QZzpsntb9K7bPcQE3fJpGUQu
	 cNcs1CJGPYR027OJUDNaEYMKbTg+LDv2qv6pQKFTVdunGdEGt/yyChQ1ICy73GVwpA
	 DFjvqRmpwBXNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD05282245;
	Wed, 16 Dec 2026 14:59:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4977B111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F0A68225D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J63rutlIWa-1 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:59:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D2C8282224
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=B9egTl8a
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D2C8282224
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:59:53 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so12729745e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 06:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797433192; x=1798037992;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DuuUhsmWFczN9uCB0mGs9/U2DaSyv73Pcv2ii+y0lk4=;
 b=B9egTl8aCWk+iar/oo9SBo2A7A4R1CFxdnFlwfA2s3VY+tVl+mxREwIQ2cT/7silF6
 fbW5hKkZgb3JwkoxyML/ZkWUsLTbdlkaIoYk8O2EQtbAlSJDdVL8xDlw/3o9IsfTps+Q
 V7IXtl/x5HuIqozJ9ywUWaUS9dDAb8wRHrKZDfvP8qPXUAyWyay7ELb0e3i7aBBZd+q0
 UCfrP3hKF7R+W+PxQ7m3oXbKm+vTaUSkbwn0tg5cnyIBfog2VJSn6x6VVMVJnnNH3F7c
 ZhFaj84YYKVlNjYttTZ6IfuDnBGL97kak03v2ulcdRMBU8orxp+65x2dKaBklnsnJAiB
 yrOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433192; x=1798037992;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DuuUhsmWFczN9uCB0mGs9/U2DaSyv73Pcv2ii+y0lk4=;
 b=TwbryJggli99SFYdbfzSUSOQw1DNlG3cu1pnQ9jcOfOvOgb9cJz9uUJuw6p0vyZTzF
 KlqW49rV/0L3uQ8Y+0mzUq6eV6z9WxBJYNZnoadpz4hXHjLFmavr7QTb3QfGHSvFqsKG
 qtDypyY1TJCabqyFiROsgZgMU0TRa/ZDTNQKahQGH97RfDl1T2K6ZMl5x0arT2rUTqx1
 RO8htLchqZTLmmx2ctTa0TSoqmICmZyNavUtdSg8K/XvqOzOJDlZ6TO8yaoLI7S5LENO
 QGfzAExivwIOY/+HaOFHMS6Km9wip61HIjcoCUtGbxNMnGucwwudLUR7asPPRKgAIfV7
 qrXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQ0qM3nltccE/XoaB2HGHONPeQAfdAZeiX4C71Wh9A2lC+5AW+y/4ON0hq5yUHAkZuhiDJVlg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEzsrh4oA8oFPXrilHWUrWidDfhfZ3auByytcy2WRhU894/uWXu
 G6d6VjGnLMHnQGeHUYDPwjyZ+BXHL3NzaX0w0q2xoqg8ib4KRaB5XFlhDbrHlCTLynZw4Dxrkn0
 dgtvl
X-Gm-Gg: AZFdTZcJ76AXhZnL/iuf2aqjokAmtfB+kpJh2cbF3vBCaOEXzwKGgWRAJaqgETfRedr
 ehVUKB6Cj0au6LMx52quuZYEKaVqKGBsHlJkPejFh+Vj+3Zyt4XasE2BRnbiAd6LDicE9eLhKg0
 OiQ/IY4lzbEPGapJgR8VpO/yEm1u9VHMC7/xr6e4cv8GSWZCMTmuosCMIaw2fxZWX75Cncu+h+/
 8iOdz6XzjCKrVmSn0IEgck+PZtWRuBG7lvgrARIrl0jrx5oRHG1BkZe4LNAOwiBhVfH+OoXSyIz
 PBFAR727n1bZHwxT9DdjZjsjLaL9Z0v1M1zYWZdefOmSx0dEijg3ETN5aSObv0mtmQ8L3JwGXcL
 yqSEXgOGOtU0Xxp7PsNuomCXm2cXtH2MM0bZwLfJbvzsNsNMWrozhjT3EZPoybM/a2Lvev4wrGa
 hsBJ9dCDFPMxKE/lywHsAVKLF0aSDh180MG9FD1eQ5mQWb6WhANvw30jvrU3vVVcWXQCH/vj/09
 E03oJXaDBPTyTCj070LVmdPvwAeHWnD0/AKqTk6UXPakbe1XS2Fi/yVjZMeK+R6Q9FkBbErvkzP
 m7UIXTWQaiLbDTV6rOz2Pi44Zq8nGjvYebUW75HPaVnp1Z0XOlGzvv+RqEobj5vY5Mna+hM=
X-Received: by 2002:a05:600d:8402:b0:4bd:93ee:fd9e with SMTP id
 5b1f17b1804b1-4bd93ef2745mr36021805e9.21.1797433191501; 
 Wed, 16 Dec 2026 06:59:51 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1d61sm113169585e9.7.2026.12.16.06.59.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:59:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 u-boot@lists.u-boot-project.org, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Carlo Caione <ccaione@baylibre.com>
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>, 
 Jens Wiklander <jenswi@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Jan Kiszka <jan.kiszka@siemens.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Ryder Lee <ryder.lee@mediatek.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261116-genio720-ufs-rpmb-minimal-v2-0-b64eefcfb0f6@baylibre.com>
References: <20261116-genio720-ufs-rpmb-minimal-v2-0-b64eefcfb0f6@baylibre.com>
Subject: Re: (subset) [PATCH v2 0/7] Enable UFS RPMB-backed OP-TEE secure
 storage on Genio 720
Message-Id: <179743319061.2383476.2318925917630278384.b4-ty@b4>
Date: Wed, 16 Dec 2026 15:59:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, 16 Nov 2026 21:45:03 +0100, Carlo Caione wrote:
> This series enables UFS RPMB-backed OP-TEE secure storage on Genio 720.
> The goal is to support pre-OS services such as EFI variable storage with
> the same RPMB device identity used under Linux.
> 
> The platform also needs the OP-TEE UFS read fixes [1] and MT8391
> platform and hardware-key support [2].
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs (u-boot-ufs-next)

[1/7] ufs: rpmb: validate requests before issuing commands
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs/-/commit/667ada8872feb1c68a89e0e1ae7fdc66521c6017
[2/7] ufs: rpmb: stop the model string at its NUL terminator
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs/-/commit/3f9e882f7b3e701a41276db22f2f8ffc5fc84978

-- 
Neil

