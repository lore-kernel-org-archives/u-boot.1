Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2A0606A32D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 22:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vPaGs6fv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EwOTKz9o
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 52BDE40613;
	Mon,  7 Dec 2026 22:30:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FPMX1D1IeB5E; Mon,  7 Dec 2026 22:30:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9ED4340619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796682658;
	b=Ni9i1sFzXM+Rcak2GeyJ9rp8ZXzsYDL/etnJp4szwjoWlcHYsrNzZOKWIYdypOfMekrA
	 yh+MEoxRcd9qC9y8pHXPaeHRhBiFfpsy29lo0E6/XYoy4dhGwU9eH/nQX9blOm6+TQ+v4
	 ssPloNwEXIMSj0PM1roRxnLW6toBRu3YgaNQTRP7WRQxmPjug/L7pgSRK9/hP2oDub/nj
	 kntUpliA7LapWeGC/L0G8QiPAb6GIfTeVio/mN3+dgCkFn9ekkXGaZdI2bi7XuKq46nYG
	 12JmP2kcwx20zjc84+WEihVlwMk+DpfiOGjlNx8P4AS5kh0NmDCXxUCO9/zTuHTnB2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796682658;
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
	bh=mWXFuavHUnhaApcnsBNC6PHEOi8NjzqH2pYj54sA/XI=;
	b=DVHTornh3nQ/Xh6760+ICpkTjQWlt8/xQugiqmC7iQDy7znT5Ywq+NAlywDtsgNu/wYc
	 TImtJCBAPfJZMyaMWxC1+FKHA+sBi3LvwL+7MLItJSCvaIqQfZVwX25oqmbTVtx/3GrXD
	 RqNv86kjfHU19k5Y9z3Ww/w1Zi1WASGyeKrTkDTV+535fYWUlYbgas9241ZG+gPiLxaAQ
	 xwq1kLdsiPReKk0UP5ce3iWRwzKCiAmDO2FaBaMsdtYvjDF9t+Qu2IWNcCVs/E8W1JHzP
	 gdCBzIS9KzRSx2bREWmVobwsMSJVK3fNAG0lU6A3u/+mpW2klKJz/el8yzjQVaAjijg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796682658;
	bh=mWXFuavHUnhaApcnsBNC6PHEOi8NjzqH2pYj54sA/XI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vPaGs6fv8xApuIcqxNeliZh9jE63QKAKqcA4EbHrj6TxWVsCE7KzmVBEJvL1fTGaY
	 /ylbeMMJW5e09OZALiBNQ7Kx5Go8HyM71yllDq/wCpPCIArPFZFcXI7gEW91wOHuT0
	 PMF950HreAnuTHL4JoHBr6hwV6TJ7jJGvEibmGZPdJpz+C8fHiUM2rCvJjFOMvs5gk
	 ngR9uztVlUKf03sqrHSAxctiOZs5ZzjZ6X1T3tj/zDkV6a/31liG9TSfrE1CV4Dpi7
	 hLjHpvnwpLIXqEceavN1SBMQVmN4RqaMwmp997t9Tx3ZjtoS71ict7+wtsHiWvejry
	 QJo1zIVvPAiUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9ED4340619;
	Mon,  7 Dec 2026 22:30:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1359549E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:30:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 04F4B401E1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3cafZATxqsvt for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 22:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 372DD401A3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=EwOTKz9o
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 372DD401A3
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:30:56 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-8479f46ecd8so1643846a34.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 14:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796682655; x=1797287455;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mWXFuavHUnhaApcnsBNC6PHEOi8NjzqH2pYj54sA/XI=;
 b=EwOTKz9oBUaT8OOUFoPj2Dl2tPMm9bqrAkyocxP0/Be8FC/VcQZcjkhwGnmNcTyMPf
 jj66j9nQ/gr0wYhSWVCYNRtH/65PuQk/uylENvgrFGJf6qUR4wXJBfWrkBb2/Jz+wmdg
 yuC6GfroScF0vXmWdtgf2cioKt9DX8auFE2MRklr2BiRtjgvlAn7QbV3GiP0uH2/il8E
 nk/Lw/yc0G8Kp9aTOPtvYM/Bz2gWGD4aUPvDUHo4KTRw9aeEWW4c91dhrUa6bSc/+zZz
 R1ghr/3pJIug69Jnbjgv1wCFnIR63xGCL/2zQ/BJIBjDP8QQayYjyiZa9+SacOBM3R7q
 U1SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796682655; x=1797287455;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mWXFuavHUnhaApcnsBNC6PHEOi8NjzqH2pYj54sA/XI=;
 b=H3+fhJg6VdSeRCMdY5qvVJow/aeC092dtCzoTrE2zO4Is5DhCQnetRkyhzV4qcQOI7
 x0RjF4xgsyxXcOBeisryzjU46merQLLImilQCw5IjUxuN03y1Xms3UArYjPS+tKx1XQ3
 KMBpcBXVJ6Zc3tJwwrBdK6k8jHhiGX+/OMb8iwS6D72jFc5tXfchvUu8NMWji25PJM2A
 EMDNKcqhs35TOOQ80pWfzBgsepJrlGCX4aAo6sK6PeeO65CDONfySbnt4iowjw/HjeAx
 qG+xAqPrWOnZQ55WilSSEOeCnDyzA5Q2LhIRwy097euEd1b7wub+7TSH5J27y/s7agC2
 +Giw==
X-Forwarded-Encrypted: i=1;
 AL+hErEzPybRosrNLfJFMq2w2b3L+JRh63d7Q6P9QOq4XG0bWNbbkNIVoXDdGo5pU51vECJdzp6G/xM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9+L0j7voYWnggz8zizeh2Qxr41ZTevIP3op16rmSzsl59KyH4S
 UEgf7n7DOvXlNy9Jjr9uzX/tk62M/MZadHYRiBZ0ewaedkuRxZn6IoHWSyiYLzkeT8A=
X-Gm-Gg: AZFdTZedvgXJuAHja//dhYMReGhgKl4bSsA4CtfV1OuETxxh4AjbL/tG2qDMTZXQb1n
 vcnnsHjxE9OZlntOXYGTLCfNyXSwsc4UHQZHl3szbzth866DxHsiC5ttFld4//NA50T2l5dxW2f
 9PrGtQFaZ6M4vWgAGzDp1Gzls3U6XnNAsvJ8NrGO6yQemwm0qfpdb+NbmaamNLabEVgZVvgJcaI
 kVoCM+/aAiqA/BDqv7b9GGS1Rf4gxbUnm3sHPXqAEvmBmsTNcsW/sa+mtNmMV87yzVhEd3qhap+
 fG/lQHHyB4A1ocjGS16TRCyOCwIkG2pdAfND58Tbx4Iw6nwbMIU7YkZSgGZXSoclWoXNjhactW/
 RuzD24flHA1brMtjgUg4WuRSH2LbLeXxhZDpMAEYY4xZ+8vAFURuvOFUNYfer11TMdY6hA7+oWG
 +nF4drp/xO3CxX1fRSc5pO/KijX53rClUAb9PVmpjRSnS2yYLS6hG4OF41KqaYulYJ5O8MdpOT/
 vhJQCeld/qg1dbKtIdiYWkdJb5hMnpkOjA8VnP1jO6H23jd58W/aeY0Ri5QffH34S1eOeBoecDr
 FhecPwypN7iv0belD6TNR83WevdnG59NbQ==
X-Received: by 2002:a05:6830:90a:b0:83f:f24d:fe19 with SMTP id
 46e09a7af769-863f8911445mr12834392a34.3.1796682655186; 
 Mon, 07 Dec 2026 14:30:55 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f82f1efcsm12442333a34.13.2026.12.07.14.30.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 14:30:54 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org, Carlo Caione <ccaione@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>
In-Reply-To: <20261123-ccaione-upstream-mediatek-reset-wdt-guard-v1-1-8de81c406ab6@baylibre.com>
References: <20261123-ccaione-upstream-mediatek-reset-wdt-guard-v1-1-8de81c406ab6@baylibre.com>
Subject: Re: [PATCH] arm: mediatek: guard watchdog reset by phase support
Message-Id: <179668250323.2113561.1590312935495588976.b4-ty@b4>
Date: Mon, 07 Dec 2026 16:28:23 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=450; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=SYqCaX8Kv0N69hyPuWLeACWAg2UxEc0RRbZruJjHMX0=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFzOYx1GjH5EP9UikmdrCWI6U3krLrcSK/cp37
 RaaUZPFuAuJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxczmBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AEb4H/3FyrZkcW84lZ5+oVquFhlq8YLuEewrnARWng3K
 d4YS6ID+5nlfVl+WUWdbUZ1fRr87+LcnwlA9FOay1OuF5TLUZ0DWrO8s5DqrwW1cZnVFpkAK1yM
 4+iunlplVRKb5dvJ7HvkLxqyEuNDcxjKH0u6D6EaMOcYiwI+j+AElgI4QgIYUu8ie961BrjsX6x
 QcDj9ZLP18HD/e1+6EXhXNy51W/C08LaNBm7tSP5rKiUnaC7KrPORD2IEsDJnKqNm0BOZ04EejW
 xoWs4IDJF3ZUG0rPSn23hMPvLw2dsqcNW3bvxUUsXoz6e2tlNS7kHHK0NpHlyh+u3ZWR9Gkxy4C
 l780=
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

On Mon, 23 Nov 2026 13:45:00 +0100, Carlo Caione wrote:
> arm: mediatek: guard watchdog reset by phase support

Applied to mediatek-for-next, thanks!

I corrected the Fixes commit hash for commit d660f598454b ("arm: mediatek:
mt8189: use phase-aware PSCI reset").

[1/1] arm: mediatek: guard watchdog reset by phase support
      commit: 11834f972e99aa900810d5ee245b28e79960641b

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

