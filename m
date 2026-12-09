Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB2C606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NNUJ8FYS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=K2ynIf/6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EAC5340448;
	Wed,  9 Dec 2026 09:03:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qaJMdUVIi3Ac; Wed,  9 Dec 2026 09:03:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 47DFC405A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796806996;
	b=f5tPUr0/ZohISbhEZJvcHkrkYNJs2hziG8dUP/QVwi6OQUx4HS5aGuQzmis/JctaJL/V
	 aplOUJ9uskkO0pdwJRp1w9AAaUhxN2a+VT5hS0zdvDSv7h/S2lM2aLRcZitrUIvKT47YU
	 T3C0OxrmqH99BE8dzWsNKUwJIO67ds0hEQmyb6h7P9nNYohHm32Gws0o+iGKtEXl1ssmp
	 se7G06qwQsyXRIljplBA2MB84fu82wzMXq6X9opNUuczF7ZrAztTEV8kFF+YG1gyx3Cvd
	 5MjpO6RRsPQA4rADCc8sfNPvijhjDbwuNDv4eIXyMiYCw92FJ/XMzw82WyLps4+hhEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=bMHrbsWB7L/93ZmlAIBnIgFWkaNLxFnmRjkC0oCMRJY=;
	b=Fp422ugU2LHmd+/y7LQc2K8YC0wZavZBY68nJoRVIGZTREjYZgbVkzAVglAINJm96ayN
	 2TVg2p2q3vBAgaLr1EO40p134Bqm21t3gOzeW09fh9WUGVCsITKzcOu0kgncZi1qF986J
	 Al71VgIUM7SfnHjN/G+0I1fzBfO2C9tCa1QekznXImX/YLxLlxQUx35HTkKmdyyvzSWve
	 nPw2jupTr9FZUKzkGk3sjajkCh9bKiUwQ7mrgVRRaDH7vUJhhQEnY70ma2wTJ2F/mv5rq
	 muPxda+LELQN+9pfnM8pd16p99IFg9wuedaP7+AZdSFo1qN5IWeysUgK1Iry3/Pgasg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796806996;
	bh=bMHrbsWB7L/93ZmlAIBnIgFWkaNLxFnmRjkC0oCMRJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NNUJ8FYSJ2O8sJe2erhgCqoSHd2zM1HZtGnKtU50p3Btm744pYayYR8XFCu/SE2uN
	 T5naQAWRlsg9cJggaZb5DbozeEj/BmxiAfRnlIpomJUxL1TuhJgZDLwzxMjjnnZEaw
	 GloajdyOq2BMACoceDpNYRcUe9G2mSqdFzVCFWgSqpB41nKtOad6IQp3KCODqSAdFx
	 PZT25Ttx0kJNK3RPaTChrez5ndsZNaDqw7ftE6ot+eqUl8CJTpqlsNJZ6hjHDMo5p9
	 J6f0vPEe2MZ3TdXo2XGp2c59DLFMqmj8AeJUVgoySHXEdmRjPJ0E+BdEGyUSnBvEJd
	 cCAcbZsFBtT4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47DFC405A7;
	Wed,  9 Dec 2026 09:03:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 90979A14
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8DB4F40076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g1ieWO9NnK3A for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:03:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AB521400EA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=K2ynIf/6
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AB521400EA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:08 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso4170845e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796806986; x=1797411786;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bMHrbsWB7L/93ZmlAIBnIgFWkaNLxFnmRjkC0oCMRJY=;
 b=K2ynIf/6hYhTR1217tPJo4kFyhOrKaVvNVi5dyoVyEJLA3vgU1zob7yCB24pgy3UQ1
 3Rho4yZK4yvqkwuSXApqzRa1jCwau4chQiVe8PeGBxoQiOW3TxMCJ9J8nRWo17P2UzGo
 DuSP7gLLiRr2lmR9s66T0Cmnr5tQMxNKeeIU8FaMpHf0bg8vviSpxmAHPSizPuK+AVnz
 L6trXThPqqWuysmdXEySNdFPNWCLaJfmnjK2dNXr/a9FwwH1XO8FsyhQyAUUJaqo8nJN
 udfYf3CWnA5b5bCRu9RYacgNWz4eR+sqKGJwZwVTZEorkvs69VlF+OKMtIdvZeE+SRXU
 yrCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806986; x=1797411786;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bMHrbsWB7L/93ZmlAIBnIgFWkaNLxFnmRjkC0oCMRJY=;
 b=pJePcE4SMzNBu2Gf0DiFjTy28VJb/rp47SWSdeOWbFtNDE7LTTZECe2RtvuQjXmXfp
 V1EkYFj9l/FtiYHljIE9ePGTZveep7HnP80T5hCHqxF/Ub3Dq71r5m5pMBsPDQhbP7oi
 dCENJWz8LjYZqOpOBFxkyDOMnGhjZIm86tf7qmfM3jvdthZcE/ucgdYwK1zC8nXWYeBs
 aeOrY332gQ67U+PSCMAnvDxfKpr9DmjCyy94NKRYuul00fF0WZz2QVV/i0mYz3DridU7
 g/UQsA1tSatsjy00QGtXWbG8Sr8CLhm3ubn165sW8Q9JmlSU2uHSqTFhi9XwJXEn4nj5
 6GMA==
X-Gm-Message-State: APuU4Z/P2tVQUR8bvOlaBh1g0kBAi/r+ROf/zb3WVFsqoHCUYOn6F+hj
 961hoA3CBAN/dLfRaCOpOlAjnCwjqqDHeomJo/eBfT02lXwvlo6BkOnoF5c/DQ2hnac=
X-Gm-Gg: AZFdTZdwZMU8kJYR4fC6J3/6XpgnMO4RQzYkKad8qN20h+uEjXIPEONv/q6fTRx29I6
 Cjc/9Gej7mN0rJA3tPs05zJ/zkKjURF4udn2oQeCvz1fokKQeRpI2G52TuNCk/xzqKT7gdcQ1xZ
 qsRffDRjQTwvlWPAs5axqaQ3YleA6TSfHM1C1MFv7jkU5jqEIBiv34UUk9GZCjXu1DXdpnSj8iF
 g68LQqxMb73rAbpk0V1tTaSwRtOYdCPJkuLz//1km+3ctlN5zb2KDKRCL9PwYuOVdnPT2azS1Px
 /OQ+RgNgbDQCOOL45BEE08mnYVG9Uny50cQKtA+2LDMz9gffeWzSoP3ChH6OuJdXHkK0B9NyFHk
 xVoLjtGQQQwDd0XwALpIfIpoT22MJbTd4teIitzdz9lnmlS6V6i8zyDPfAus0Oe2+uHfP0+B3gH
 T3TQ7ynnQxy8gyZKQ2PX8v9xEBRBKUq60l2GXFiz8QbKmHYGZPSdW+pFgLdFfVR/FHRaPHLezr9
 as07PUiplb+5F9mupPwxBFFeYatUJRxFK9kepMZhN/HRCM0GZtHTmKP6ozBbofBAGi5qtdfR3Nu
 mTwvmbwbhHNXB0UFbWjKjNIn7ov+LQpR/1FOZ+MYMQBqvY03n8GGnxTMPYS+i3n3BlMIL+x+QII
 V+9tl6d3Q9AWZFfXGDO/t/qB63W/I8B3W4El9vTq+0fU1wOMJtjtawFhYkTUr6RrPaxrW3WsiPq
 GOlNMS5Ws2Zg==
X-Received: by 2002:a05:600c:3495:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bc0ed535a9mr40498445e9.28.1796806986379; 
 Wed, 09 Dec 2026 01:03:06 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net.
 [2a02:8434:7c41:c701:f269:609e:a542:3b36])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d90bb9sm16011565e9.5.2026.12.09.01.03.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:03:06 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 09 Dec 2026 10:03:33 +0100
Subject: [PATCH v2 3/6] ufs: unipro: add HS gear sync length PHY adapter
 attributes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-k3-pico-itx-add-ufs-support-v2-3-e56f07aec547@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PA_TXHSG1SYNCLENGTH, PA_TXHSG2SYNCLENGTH and
PA_TXHSG3SYNCLENGTH attributes, as defined in the Linux unipro.h, for
use by host controller drivers.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 drivers/ufs/unipro.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ufs/unipro.h b/drivers/ufs/unipro.h
index bde1490397c..6e6db972a10 100644
--- a/drivers/ufs/unipro.h
+++ b/drivers/ufs/unipro.h
@@ -106,6 +106,9 @@
 #define PA_TXLINKSTARTUPHS	0x1544
 #define PA_AVAILRXDATALANES	0x1540
 #define PA_MINRXTRAILINGCLOCKS	0x1543
+#define PA_TXHSG1SYNCLENGTH	0x1552
+#define PA_TXHSG2SYNCLENGTH	0x1554
+#define PA_TXHSG3SYNCLENGTH	0x1556
 #define PA_LOCAL_TX_LCC_ENABLE	0x155E
 #define PA_ACTIVETXDATALANES	0x1560
 #define PA_CONNECTEDTXDATALANES	0x1561

-- 
2.56.1

