Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20029606A6A5
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DEeM7xS/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=F0DBWcPM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B045F606E7;
	Tue,  8 Dec 2026 15:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4qaLqWkREDpL; Tue,  8 Dec 2026 15:34:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 10055606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796744089;
	b=PjUZe0B+o1MtBJkOzMXq8cSgoXf/C9DjuwPUUyC8pklt7O8N/W/w/9fkPbpIXxwfINwF
	 5AL5SUOd0AGgNzCJMxLgnnbVo9EVHjpJSFZaVWE2JaO39QdGNbAb1czjUg5YY1c05fdjR
	 lpYbAhTQvTb0uXUrxDEMx5PAisF0Pxa0ZVoX6OrNMM7FXNS2kB6k6n2ZmkjopjFKA1UzC
	 XAOiT0Y2zAmR/GOwvVdK60ggEIgscCr4kDEsYIjnLGl5AFPQCPUeRTgjIvFqTVL4dxSw1
	 MCVmexugoZQ13yFtEch+/mosXr6zdu+K3L6AgR2IFj4blmkooDr//Wn9zKCWncOb4ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744089;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+5pDGzbe4WLsOYo7yTe4GqbzMpUATdG2h0FGM2dv1Wc=;
	b=TGKOpZe2KQY1g0JFLM/55os9pLmQFAu34450O1j63zMmo/j6D2jH6Oi8Bka+kXU8sw60
	 HbQbDDiqa7Yw0H714rDbSB1nEe3d1jpWKAxBQcgyiQ87QGnF7Hc9juCsVh2Lka8jkmBpi
	 wgqDVOnVbw0A0bc161LiqELgFuecDi+kG7Rh1FdbqD+HROTETBqNHChLcrj8TWcXILeF6
	 fBTSNyKrA867nPs927HN01N6Cp11QCE4zFdYy6KEl64VBRrT1xeq/GLeCd5cJmKvhvpAi
	 mDZpTb5AQNDkBUqE9s7ZHT3mbgzKrwh5gGEH/+G0QUFyaY4+TZcMgMlENsgJPFt9U4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796744089;
	bh=+5pDGzbe4WLsOYo7yTe4GqbzMpUATdG2h0FGM2dv1Wc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DEeM7xS/svA3Joi55dqENccE8z/vwRGWh5Z74oT6UjUnb0hGcdOzeGczVp7ZUgUw5
	 JmdV6BKhecyf06FpK1QCbUDgiHkxAqH+2KUUn2fq+UVnRWbnV2Sawc0pKyLxlNVPIY
	 qswR1Mtr2k0iDUG29da1cmZvUhBIKDZhFyHoRj/xtGRYozLms6R1ogYI+rFpI5j6Wy
	 60URvqytRsuGfL1yQ00Ar1IVrhzJPBo+zo94rH29D9dUXv8+x5LEVl1eSZ7p+1Zcvj
	 LqJsGTPV1ChdDUujpN5EdXdBi9Pz9hSo689kNPIruqvaQKUm0PECqstTbigGyPmbpS
	 Ab4VfoDgrrnuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 10055606D9;
	Tue,  8 Dec 2026 15:34:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 40EEA1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 270CE401CD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6XWzSl3z0G0j for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:34:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3BB38400A9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=F0DBWcPM
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3BB38400A9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:34:46 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so38455305e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796744085; x=1797348885;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+5pDGzbe4WLsOYo7yTe4GqbzMpUATdG2h0FGM2dv1Wc=;
 b=F0DBWcPMbAyPcgKKHz3Xb1n3Xrpy7ZhKpgpy0ciSEH1XhKzpDZnFXKakxjth3kBx+e
 bC5rfbSBZBX/eJvOilIlt+N9RQpbURjdFKH/5JluqsEkVYs6bDtVJW+zfkt0gGomhuiN
 x/H6NqKDXqVntzEnE9/Umh0F8n5cJbqmQQRZpjCffOTKzlG7bIVSd7JKsdsLu4UVqKio
 6LqEAlTsTUDSwt4iip0bNeIKclu/u3vhwdWG+54KE0EXvjC0MYdLm8yI/o6nEL7oYOQU
 iVMtGNfkJCv1shS315YfUVkRHLE4i5qPqDH4v4YXM+pCVorfotzeqy/oYgEvujJVNojw
 0bRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744085; x=1797348885;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+5pDGzbe4WLsOYo7yTe4GqbzMpUATdG2h0FGM2dv1Wc=;
 b=xQUwQVlfy5EwbqLQD/FYxjmTabMVGNX2JS4XpUlc18ykjgtm0NV9MW9LsCLHS44e7O
 EnKmCZNqidJolCJfbtE5nQcAf3KX90wHImLYbR3Swz6JJg8yUkp+b4ULpCsY0lkcNDid
 VP633R1HcFfHvdVgtqYz2Bq1scwo8TkMbkdMfFnvzcbC/SqXhRhyCaEkxgjShoxj2frK
 JxROKeU3YhC1npGzSAreiyJ6drPIyaFN2tEWneRR/vd7DKFXJLTfZQlxK76poCZLtuBf
 ogIO0Es2x90NbaKh3Wn7ZyeJrdl7vUoQ5ZTi+qvPqiuEukZtPOjPLA6X9SBz0hA0Nu4H
 Kn5Q==
X-Gm-Message-State: APuU4Z8lY9P+4g+5Mp2QHaEEEwWFOse2RFHn6NnczkaLki6ljaADhFyU
 7ifpECNhOTxlvKZWJaIfyYyn1L3qXOOEskm6ze6MfeRJ37SdVamS6LrIrvErYfm3waY=
X-Gm-Gg: AZFdTZc156DPTkmI7ZFp+4PoCpKL0iAl5TpRW94TjV+ew0sUKNWwTscK4s4t4JUEvg6
 d5HBOjDPlgPDxuLi9k73naZo+RUnW5EvbfXvxCam3+o2lOGemF3KL3EhV6ifQzu85bInl9I23Qr
 6w8BQ+C+61Da3wuNByfa48k8XtiCogUy7kBhk/fk02aDDe27RP2h+cg7RkHf1HP61CPESnj8UCU
 +SYK5jMrA/as1/LjzubcKAX/KSw+NKd4rV2I3tbSJNM5PiOMY9VV44c91M9BPSWmoHj3ReQg60X
 1yugOOiHEHlRZHn7uPdZ816ZAK36CbM2QwZfs1/RSYWEJs57UmkKaMBCd3yyWNI0uKsgfGqPGFl
 +nQXYGexzdQ4VlO7eTxN3xA7ir/aBbosXzEbZk4Lko77cghjdanZPojsz+qZIUkVIpGJGZmvVq0
 eXJKurwQpfzPys/7tmkh3Znhs/CmBvT6KN+9teCepNa1JrtnzFbojGlUSVvlBjhgFrJNk07ZuZU
 tCm0TPEErIDGtKclsS0RZ24SfiU5FpRNt9CuOjnDf9Z/+5ONhZkn1Lpd329TzS8OZw/P4ugNhW1
 HnVlQKZBfADncywEvJPiT5XTMy3IRNqNpXB1TOBbVeny6qKc1oI=
X-Received: by 2002:a05:600c:a48:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bbeb8ef5ebmr307145765e9.31.1796744085042; 
 Tue, 08 Dec 2026 07:34:45 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5ba8bsm102110425e9.14.2026.12.08.07.34.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:34:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/6] clk: spacemit: k3: add UFS reference clock
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-1-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
 <20261207-k3-pico-itx-add-ufs-support-v1-1-d806b6d2db00@baylibre.com>
Date: Tue, 08 Dec 2026 16:34:39 +0100
Message-Id: <179674407998.208986.13706708026329657829.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744083; l=519;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=JE2U805yUDGdetIsHLbv4tKFOI9UL8ah2bmsF/EbaNQ=;
 b=o2c6h5QaXtPkjqrBbLdDGJ+oqNWJu2BtabOWQTUqxnEnvlW3q2BKZHmqa+KmIdvtXgcIOvjeD
 VTewEHQiY+fDkEfkMQNhj5qIF6W1lU6XBEsVd5ENlF+VDO38QBTuQ9x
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

Hi Julien,

> Based on upstream Linux:
>   8abba78dc0ee ("clk: spacemit: k3: Add UFS refclk clock")
> 
> CLK_APMU_UFS_REFCLK is defined in the K3 clock binding but not
> implemented, so any consumer referencing it fails to get the clock.
> 
> Add it as a fixed /2 factor of pll1_d64_38p4, giving the 19.2 MHz UFS reference clock.
checkpatch generate warning on this line, too long

With that fixed:
Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
