Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2556606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C/BNFLS8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E2uvjpfY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1ED9810A0;
	Tue,  8 Dec 2026 20:19:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7X5g7MKH6NwP; Tue,  8 Dec 2026 20:19:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 23647810AA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761156;
	b=KLCl42V/PnrE0vCwl24MCm5wApW3M9eKF3LxJmEcPPABv6dk+ont/lqcC3dGdccNcl9h
	 h7IUGNp9INJqu3z1YdQI1j9VeUYKnk7e91+4u0JnT3oFyiI5+PtvZNJ0VlZJVapLSynkk
	 tcLojfmOA4G3l6/cZ3DmsegYgqN8pu3g2DzNcQYl3AE5sUGBd3cRcFzE93s7aiSAUgTzC
	 bd+24BsHsamtmBXm/DanILAyyOfaRQUQ/RZKjoigzAGUgtOXYfB9B/IbAH8O5a1rs9GRF
	 5aeGW4qSAd4aKYJ6B4+eih57fcdSMk1UQQ0UzEoIvbWNetWoMKrzjF3apb6Nxx+8GpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761156;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+NphFYDAjxoIiaZbcSnWyH1e+zWjURvIanpPRPv5GO4=;
	b=qOFjyKRIt0mh4qxFMwZW2b/z+NgkJjW3DxELRg3F/mjIcVPsDjQi894uBWCDg47wxJqX
	 IVa6OhFs/YWhaytbGuRUYFvBJdCQV/z261gE3c0p+VPML+sxL2W2Dw1XD9P0v15o6QPxf
	 fJbdBs966hA4dLxb3OuVfFDBqTr95ODWQ3IvJwiCSE3PJnsO6h58iznrgR0LBe/H59S3+
	 Z6tPyNIYg7x8N0FmGGy9c9asetmFL5AwE+tG4a6sm6tBOjnQJob3lX51IYMTZDMvtgt4n
	 ZI71I5cUqVzGk9UIxy4cP/J4cXpQv+fXxjS5SfkzM0/lAiAe3aphoxeHTSyqNm9VT+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E2uvjpfY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761156;
	bh=+NphFYDAjxoIiaZbcSnWyH1e+zWjURvIanpPRPv5GO4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C/BNFLS8mPalrR658cJ2f9C441aZF4eOeTSzPr/+rHbXNurgt5upBVABXpvMzZrDg
	 LpcT/UtLOS1HHZ7dKcRDORnc6knopyVJYZjXkIzOsdMVsF6+TXeL2MxAmnwcrEpU5A
	 VYPA6Vemq6PccFFFo4kRQAx3DxezsDjPF2UomsUPE/5bGZ9Vulzkh+CBRL5HDlnpVL
	 gD2arZUvDJ98Bvy/k41XhMJ9awyQTfU+9hLzu2wtGnkk85t+SNdNco9yW0CR7hZoZG
	 oqm02MB/M/Y5K1NDu5oCsrFsDzkIZO457KY3foGmBn8PQ4hwz0HK/wOV9RQ1erG4oe
	 WFQx2Di4WIIrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23647810AA;
	Tue,  8 Dec 2026 20:19:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BD1BC317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AC116810A0
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x97iccvlYELc for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D30DD80E1C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=E2uvjpfY
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D30DD80E1C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso1343275e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761146; x=1797365946;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+NphFYDAjxoIiaZbcSnWyH1e+zWjURvIanpPRPv5GO4=;
 b=E2uvjpfYxQGJBUBQI1egoIVzE6gpk2LmBgyfJcZvOzg5tT4oc7yDCEF7KCz/wQnUcf
 ELt/ZMGCh3WCRGefzR7eE6MtDy0oXEMAZc0n7FjIhIrWLg4E0G4RCO1o7dtnJwR9XZM3
 fZeW8UbHFTTqUZyM7Z6VY6YCbNPtGeu5KneJnwmnJhEVysnwil+eKou8tPjcyDA1454/
 /vJToEZCmNNqQJ9y3FfUj9ZBjYc+6la2YhKpscKmzsJ85WMgBzqTUd1CvCmpC2L5J5AK
 hdL+86NlU+8I2doAomyz8glAC78DrbDKyh/dW5xUrNtBboNgw59e52XEGQaS3O/4LAag
 EixQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761146; x=1797365946;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+NphFYDAjxoIiaZbcSnWyH1e+zWjURvIanpPRPv5GO4=;
 b=RlheBlK88XD6sU4BzZG7CmiLfjfeCPnmRkXHT6dyYbGRr/cVon05soxYbQh0guM+QM
 JfnSR+ODYugLvGMf67DBbxLJ9GHTOGXBrovhq1dgRSmn+OYmwJ+0WNVXXJM8rHHh1kcM
 FUR5LA9wXEEWBzLuF1ddst7OpGuBCNBnYZf4gtnW4rFWNmkoOiW++BLULGZAEHOi86Bp
 98Af1K9+jARadOTpEzJR2HX+yndhi6tkZ3T55+3m8RdawKLQAIRwgHTR+XkfRC5Au9x3
 v+ODufj52f2tH9ZRYRYded06QiPp4EmHO9knU6kxj/IvWGOImUO3wbXB++F7vS6Ju4pn
 c/ZQ==
X-Gm-Message-State: APuU4Z/sMilovqLt+nwJ0p5dDGqhgFiLRgGPpGldE+p8brAT11A1hGV3
 vXojUpExiEo2SRfJpAR5MmvOepYbqKtL6htSsB2lqMmgSUAsdZ/q+e5356apdkZ3pCo=
X-Gm-Gg: AZFdTZdeDiz1a2d1/wS8RrDh1Wm/sSitInQxPqu+oXccQLswZd0ntNS0caosn+m2zA7
 vOqYtdG66jjCCLcujQ73pgE9hxlH+OQxYJaUaHHj8zhCQg8lttKyWMz1Jed7x4masPsQ8zf2NOv
 i32W7/VWmEtztVjg1uaEJKABMKrNrXb5EBw2RQzLPgtoFmRjcXStTyaaRS8JZ45HL5RfMOMiE/K
 wM2FChtWghq7eC7+Qzn92K+Yc2pKuvU1Xibv3WhKxIRxLwZTuNFhM2Lpl/37NJqJfRMd4QpSj4a
 ewtfXJ5OWXnBJED26Lt8mYlq+11EdcmSSNyC7d+CGR2H6hKDH0TAEIWXF7kZ0G7jlrHL07GaNIR
 bFPDgswb2hZmNd8mJFIaKB8ZXa0AiGd8KR8pzl34cONbcm0ajh8jfGetTUE0oEsMphkEG/Sse26
 mgkL0CJp4Mc9ZuZJmyoERzfbFHx4jVlHPYEgwOQLsLNzFxxsv3kx7tMq53p8lK03CpLOP1YN1Ol
 LVtzIlnOhoqZBlCoS4O7f8qJH8gGPcvKcfdvxHbR3YBxyHiupBCV0zWiTaC2arPs6nEYqco2/dc
 kVtO+AyybBznj3CDig8VN91CEJcRsOufM5uZxg+7lGrOCmQVBAw=
X-Received: by 2002:a05:600c:5486:b0:4ac:86c9:b09c with SMTP id
 5b1f17b1804b1-4bc0ed1114bmr10268465e9.13.1796761146376; 
 Tue, 08 Dec 2026 12:19:06 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3
 pinctrl driver
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, u-boot-spacemit@groups.io, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-6-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-6-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114178.720960.10205852999243108513.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=579;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=iZOS8rc2Hd+8SP2KWp+wxL9/wEhsQs6N9n5j3ZQV2Hw=;
 b=EYPDHo2UlTfl/1hrbJ+1/kMZT/qOaIIfCwnO7/OINDV4tQsvRsxRXy8ZRqOBTu1psPihz+GBn
 GXX6N8lyPCDA7doaNOJQpZUfq5bYiX3xVbRh7KPaz/6rHkyiCeBMgmX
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

On Fri, 27 Nov 2026 10:30:04 +0000, Anand Moon <linux.amoon@gmail.com> wrote:

Hi Anand,

> Add a Kconfig option to enable the SpacemiT K1/K3 pinctrl driver

Tested on a K3 Pico-ITX with Junhui's LPDDR5 v2, which now relies on
SPL pinctrl for the EEPROM I2C pins, and Yixun's SPI NOR series. SPL
reads the EEPROM, brings up the 16 GiB of DRAM and boots U-Boot proper
from SPI NOR.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
