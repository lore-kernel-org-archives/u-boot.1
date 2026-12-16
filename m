Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A97B606A327
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jvLWyKM4;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=qvTw2CHf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32A4640E04;
	Wed, 16 Dec 2026 16:00:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wqivlGGSWv2D; Wed, 16 Dec 2026 16:00:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7BD1B40C26
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436825;
	b=ijQgYyr6ybdyGawSO7qsYiuasWeVoAomlULoJh5MzJWBE82B0QX9kXpPbbiTA6+LNwR8
	 utbEK6gGdaVacJlm8VKKQdKLTkAiwXkymEEpgp0/aO4xE1/SjJWnF+vpEGHs5BQACvsLn
	 lFnyJZJeb+WKEaYydlAJ92V76McytE1Mtbg0otxM6SJStgkMhZGNR4Y1BbjEqrTy0gmtS
	 RZmPNJGIhzD1iew7wtBbc5/UoYdao3eElSVV0J/OATnaegzkdiS0DMsRXfWJy8bbG9CiT
	 g3e0tRGDfDigiJ8/cNCkFDN6XJcFWBPSQAPNcG5MdiZd0TueRKdJiVGXgUKrJFXbQBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Zg+7cfcyb7RcKXfR7p6gyEvSOYSMK6jxu+phN0NbNxw=;
	b=c5bOEQ61krcH+t+5Ul1k16brIww6AQHKeyLRfKz23224oXKoc+07C0GJffi+Mr78qJ9x
	 53hpuRTq0rAG1uby5qZHS3RUsEuQqZ1kmacP6t6+rwzvqZldC6EukR/xyu32Me4HBt0Nw
	 c99HPPrSjoLuRWssApdK3JH6KwN712a4NRGdSP12V2DsxJ8zowRbztosfdqOIW+Mw6Cam
	 u8N5gftikhZcklQWLHOt4L2x5hp5mXfPluSM+yloURplUhIZg2O8OfskMMbmDuMzR+ZXG
	 V++Ptq4DGkMXHo9YRkomMDVu6LhG4otxvsRRMR679x+6mYvciVyVcQGqlYhtMyn5ztg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436825;
	bh=Zg+7cfcyb7RcKXfR7p6gyEvSOYSMK6jxu+phN0NbNxw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jvLWyKM4tgtLm0Ua9/YNW0NZ7vho4w6viFablEH1R1268cBkN3i/r6lWHFIZSrn8X
	 V6a2G0Uq3qHvOoSuCtt/2m2y1IN413qaQdxFuyiA0weLF5EMjKOgwd3rlqCgm+sQAC
	 2c9ouhtr9BK1I9gtauFl1tS+wZNVnczIsX3pRL+zhark95UH/7LOO7QaFu8XhF+3d6
	 Y2XdxqI3chf3b9xyMXyJx8NeETEkrUWtPcUyc/CRRT7dFQX/e9XF54pNo3XhESojBC
	 JIEky7UnTUaHSdlNz5VWfVDdXuZymu7zXPXD0Q7cNdNMhPs0Bc2pvbrd8B7xuarptt
	 8Q/7abCo3DcMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BD1B40C26;
	Wed, 16 Dec 2026 16:00:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 887764AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6E70A8215C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NEAeJSzy83Eb for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6C29820E4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22d; helo=mail-oi1-x22d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=qvTw2CHf
Received: from mail-oi1-x22d.google.com (mail-oi1-x22d.google.com
 [IPv6:2607:f8b0:4864:20::22d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B6C29820E4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:17 +0000 (UTC)
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-53dbe9b8d6eso120323b6e.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797436816; x=1798041616;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zg+7cfcyb7RcKXfR7p6gyEvSOYSMK6jxu+phN0NbNxw=;
 b=qvTw2CHfyZz4uZvzlySFzmpgBPkfLQIqItp+1eIlWnHK/pQ1OW0yFCf1pgklJDtfyH
 wEuB9/V7hYwxHzMLrG9+j1AY5Ng5eQTdVvUm+vlXhI9e0BcThUA1qlSdEbTw/N8/h1DS
 41WkZpjJ/fABucOt5gA7DeY8t3Pw+WSmXIcVg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436816; x=1798041616;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zg+7cfcyb7RcKXfR7p6gyEvSOYSMK6jxu+phN0NbNxw=;
 b=hBLAGURdaxtfhHo2bM7RtEMZQRIYx1zIkszX4C2HnZOYS7Q09vHVe2Ll1T/jF+VwYz
 UOf2YUrj30RblFRQNBIHfqPIXx3nsBAiYIb5bHk73VUEcVDeCfmhOmeLgR2iai3+dBCu
 MlD49709PkS+4rMOg21qjQKdhD5ClK5h9YKoduPgaok7KBF3FxSIOE5CdSAJN0TJT0Nm
 POdWQxuqmj894p7NoDdvceu9L+SVb0goLhxhwvq1edDkcIjJA/d3ICVmFwIZj8Si+7d8
 YjigG/yMQjKhvjpsmtVdY0sloM2YBlag2d0WB4cE4XIBPyqARnH7jDmaEuhnsHnL8X+c
 p14w==
X-Gm-Message-State: AB4q+uFmEPdTnMGAxMneD5tY7RdBiCiJ5RdSnKMLFFgqkv9Dfq/I6o0y
 d5kbJxP9Wt2mJqYRLwDExSyzCCzs9zaAspHhZFvZRDBMw21jXh5ez/mGGEJTPpI830iDzUK5ILX
 +6j/Q16Y9npr4
X-Gm-Gg: AZFdTZdLyg//GciSuPtp6kYOGy60FZnJPRfcIGx92++G01RB5KsAwRKtwNx3q0awLL3
 bzyLzcrTKHIkcVw47315JsvXWi22M0gfSa5ROaIbdUUR0P35m5Hqib7K+QRAHRfpsXfY2wexpi/
 El1NnkXDLVJCC9r0MhhhXcFsOQburINyU/qciQ04gpL/ZMB9UzxL9iLEmAmMtEFZvYRZhcCtul3
 EJKpvyXwZmYhcd4HAi4fCKYx5ALmLsQTRmt2ivuU7aDKrpCa7lYED13Nq3abOlxdc+e+qmHWtd2
 i4cvs7lsGi07e1RjEUC1YvbulG/7ywe6vQfj6K0/335W6LsvjzDM7MTSpqi1V7sXu0q/0J1oA8V
 gm0IKslVq4F17Jg9sgU+W1kngA7UQL126AEEMIXaYov1Kprv6VauWV3JM42ba9zVNXcq5Q879DI
 uKcd2eF1ut6o1kPnOp+HeRtka716ZIH/hqrSrZe55iLrlYXjTfJPjm964IgLO1Ghze/9fdAven3
 dXFKdp6crFGfhNA4rlAwE353Dq76ibSiz48YpdkCu88aM8WASv6vPAnO4e1o+mXljnFODYylpmD
 7mB67c+mT6afD5XhonYxYW9DVLex9hb9oSMSD41//Aq6iXe0vlrVTFFjgbs6jzA4IndDrNUU24p
 GKYfQDAoq51B3OkAuM8AwpXX+LIBK2SjkPwkCqJwLL0Qhf0Zp8RUZfHU7IE5vtFfVr+FNIkXDyY
 Z+lrsI66ZVId9JksgBa7+PhGWu8KgOgZ025uByWoiQ1TM8kjOM9XNe
X-Received: by 2002:a05:6808:c12e:b0:580:4756:3426 with SMTP id
 5614622812f47-582536d9bf3mr264713b6e.19.1797436816366; 
 Wed, 16 Dec 2026 08:00:16 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc013686sm5122133fac.11.2026.12.16.08.00.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:00:16 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
In-Reply-To: <20261116153739.3958623-1-angelo.compagnucci@gmail.com>
References: <20261116153739.3958623-1-angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 0/2] mtd: spinand: add GD5F4GM7UExxG and XT26G04C
Message-Id: <179743681547.849810.3858966544886301720.b4-ty@konsulko.com>
Date: Wed, 16 Dec 2026 10:00:15 -0600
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

On Mon, 16 Nov 2026 16:37:37 +0100, Angelo Compagnucci wrote:

> This series adds two 4Gbit 3.3V SPI NAND parts:
> 
> - GigaDevice GD5F4GM7UExxG
> - XTX XT26G04C
> 
> Both have 4096 byte pages, 256 byte OOB and 8-bit on-die ECC. The
> GigaDevice part reuses existing code. The XTX part needs a new ECC
> status function.
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] mtd: spinand: gigadevice: add support for GD5F4GM7UExxG
      commit: 665ec93ef1cb42e4e59f17de6216840892d1912a
[2/2] mtd: spinand: xtx: add support for XT26G04C
      commit: 95110f84fb6a48415adf2c14ec58f41dfcd06ca4
-- 
Tom


