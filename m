Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58D7606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n1KfSZD4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A3sN1pLN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7MmnFhF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 94C3E608F2;
	Tue, 15 Dec 2026 09:48:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LXBnyd9XPWyO; Tue, 15 Dec 2026 09:48:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A68A76079F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328099;
	b=ZkwaXyi7g38rtbjnKmLYxn3rKXA2K7PxzM8CjJhr9A++ETQFbS20N1fSQZqkJZ0YMu+8
	 WxXXCCuDp5wN35W7ZzzDdRD9sEOxb2HSDcwcOJqX3T84GjxJez5Gka/x2+CkzAoCpT4go
	 q301Z90rJSaSxhbOoqZwWDm1nKciPU8pa+/aKcgjdAHpS6PzXDAS3+KSV5FL9tbVt5EVO
	 gufgeqnUZ73VkCKssmEIwxz1yRfE/zRYMEvnjt3iE/f2ZGnwAoe43TrjUuPf6LcfEWyTn
	 +xXvUVv4Bku+CxZ83ExfiWPX7mT9uipDasqipqOhxH0so/s5N9f6NWPaFwG2mZ+OtMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=;
	b=s7R/hPcTKFgjd8liDaY7/0lAl4kOi16KhLz2Wpf36MKmjswrSAJUBDEta/NT+6O2ocEn
	 1FMm+WMbYcDKSnIl5Xp+VLo/k2BRBbSmpTwFgb69n0uxNd1xdlaKznRKBVu4jW1w+rxWm
	 SjiJ8H7Hg2IwN8TcPcqq+z5B6jtEGerJ9w/+0pDzjVS7FN/uI3MEVC2k7TdJIcmrpZK6V
	 PyLD2tYpIfYygteyKiXNtw/ePTtnkj0Mn+UYn++czLzwLVSXtTYKF4L5faTtB3F5Roc+F
	 twDaANj/S96ZGq1umWH5c5NBUX65Ed6AV2L0V01wV1rN/x+Mm+9g5CNC9mWbV33KpJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328099;
	bh=zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n1KfSZD4/U7MO01g/QKV4crlAUSRKiWBzgHK/rX66Rh930PES6tCLmJOO+spPxlwO
	 GCSY5Ahl3eGg8e9H/puVMbLypyCFaXxjRdae4HAE9YhjftxYyp0A1cxD2vkgAAr9D9
	 YqtzQyZfXxH+CAmivKdEBey1vgEp+UxO2XJXPenlznCRdJw8iWOozAIRfqB8EeceQM
	 X0kwSaKGWxCvYjGj5T8Zab9F6XMJjdjEQo/52L4C7NyS/oFQg96eUxL5SMnZ0L7sab
	 DQEX8Vy8/5MYnYj294ucmLls6QVp8OLXrau0HsPuiu55pXetbhLYZWYWzl+11unS8h
	 vH1hy/I5AQQ+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A68A76079F;
	Tue, 15 Dec 2026 09:48:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CDD3D3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD6B24005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6m1F9QtOZCwo for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:48:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BB6B240042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=A3sN1pLN; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=U7MmnFhF
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BB6B240042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:16 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF6nOOG1749263
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=; b=A3sN1pLN8A1XRUBK
 H5/N5yhgDM9Cy3xCIxxo+CqA313wa56Jjl0y8F7t3054fAsKy3rox7efQwB/D0H8
 nSjauWRjVdluJ09zSlCIhQP5IV3WMzMw6Qva0Z7eJYzzt5gbZyJU9g1/7oLq/vz3
 fCX3+i3JXakKufzwaIi2rcZG1Me7cOqmo5WL94hhOvwenRhhP+Iv73JlMY8+DgPG
 NH3RNrotL6fgxmv9TdTLKGD/QrXhEFiUQpmvbz+6iD/sSh3Disk71jK4EaqJAACv
 KU6rRTxhFz/eGU+RSlH3FQJ44w9qCY5PNwExhhE7mACoH4aijt0x3erPDfAF/H2K
 1NENtg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0t2u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b4232374d6so708875a91.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328094; x=1797932894;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=;
 b=U7MmnFhFVMhPaZAxRy7Y6wjTg7ZY4Xf9FvK2d1Sz4RSArIP4VaI2bxZI3t041bT+l1
 Br3WLrEuGzuITVrk38yrdli1wBUVEE9c+ZO7NwRGJzMs0I6GhgswvxFBoRawDO9X1tZp
 bCe0G1mVOM3sRIaganaISR/zJWzBnrrsgY9BCxRZhRkNN0n+Xxd5YkmFHdttK0xfA/cj
 +ra0bFl2zL4OEaNR0Dcnrxn9nJbz9h2SUTG51FPRuYE4ASRfpAMpCuup/tcyFjp7a97y
 xA9rYzsgEd+jPcPpP4xw2obWxppXT1HUC6+rZ6FoxyQJfjRmApINRBI9WNt0ubRn8+AA
 0Xaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328094; x=1797932894;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zy1Dl/QRAV0T6PIpjqi/v3Pm3jijwpxPz1p+zKhwvzI=;
 b=2bY+70SontwDS/vc5u+N4L3wF0WrYqcGHIFSzXG5lmcGfoCEjYSyN2z6rUnFIHCT6M
 eEJQT/3YaEfge7oqSYtC9T0AHPXG4L8OiMHBt75bVUlZgK84R3NnCnMY9z54AiO1te5T
 ot0vEJLFbj5GkF3OaALgmZJVzIo0xZGQsBJo+0qyRxDQnUy0J98VHAemk5mpdadwK/x2
 ++n8Mqpceas3nxd+LDlm76PXkSvueC94oOSi2R/d1+iO4syzQwBQv3cbO61u9OqZrRP2
 7uaPELHtrcmFU60xTDIs4Vb3p3HVhIIUsJML4A9JpIkJPnBCWyyvF6yJxLtv8+PPM9ab
 WUjw==
X-Forwarded-Encrypted: i=1;
 AL+hErFni1F/gg49bkooCwKmZq/X16Cp5pWsL5MzX1c/v8wxz5Nojqc3q8VZo8E2tl4YtL4vykVALM8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHSw6eZ/iLZTt70vpKIFQdcQr6pDEx3u+9xMtz+RPqNbga2av71
 9WnPN45+3Sl7wt3smVLNWncbrNjrz63rSm0/Ic6v8EDDsywxpBrPjhzkdY1SnVJcPGnNm4RtWXS
 1Yi4T/LLCithVqAHckwswa914ePMhTgo+lO0WNkVO73mbvf2ohYCJPZ0xMzXxKiqC1UZP5sc=
X-Gm-Gg: AZFdTZdzUYRmLBeHWc8+Qpq7X81xLZs8BUxKm+8tXr7hYzIK5UHnPUyj4ykRnkrwPxh
 nC66ilnBmYtzy3Xdd0GhZXlc026I7UdszHYuM3F6yoZvhrr1Lqej9dUyrDY3XpUnmQdPm8YEp2Z
 D8yjn60p7wQI7oAXfAKL+tyf1jXOF3PrbN3txeOG2g2v8jepgklNcVbvv67554VQgAKayjYle8i
 tfJeKsGmHcIc/Y+OOX4cxt0Z154JIcZbSSOVEgBXO9EAkPMVEuZpBFx+5YlRyVkA7YXmWZdSs4g
 JgQLQBC1n0kajK2H+fgtY+AVcw4mtlVmPpErNkkbOEJp565K6UZGl3riR2Z+B9DqRr4NTxDPvS+
 jf3z2QINPJzzFFK1k7i/ECPuGNFJfrRe4ExBrDC7+GQDKuugvF67T0bbqTn2uVCwpFXITyPsWgf
 DkLsGC38tCalCoUwkof/jnCTjz7T3rc/WVeOimTk8hj/oiEics3ji8JfocU67WlDrRSzcvi3dst
 8OvkQ==
X-Received: by 2002:a17:90b:57c6:b0:3b4:127a:2bc2 with SMTP id
 98e67ed59e1d1-3b9312e7c54mr1551213a91.14.1797328094247; 
 Tue, 15 Dec 2026 01:48:14 -0800 (PST)
X-Received: by 2002:a17:90b:57c6:b0:3b4:127a:2bc2 with SMTP id
 98e67ed59e1d1-3b9312e7c54mr1551182a91.14.1797328093703; 
 Tue, 15 Dec 2026 01:48:13 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba5881sm3045967a91.10.2026.12.15.01.48.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:48:13 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:17:46 +0530
Subject: [PATCH v5 3/7] fastboot: Add GPT/MBR partition table flashing
 helper functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fb_gpt-v5-3-7af8fddc07e4@oss.qualcomm.com>
References: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
In-Reply-To: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
To: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797328070; l=7078;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=mXhXEczn9S+OsoVI03gU3cxhLJXxk3QOU6a1Ph3oy88=;
 b=5Fuvx6DIXDBqxHx7axmzA1o71MCocXDt9JE36tKFUusBk1G4t6h2MRvVGi7yAQDfX6PgkkC3C
 4sEJdY5G2JUCMjPg69IRaKBpZ6pjwIRls/jlDK36S4a27ZMf8weghll
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXzZP2EnLijqkj
 GfUqA2FIYLe9B1tAtLBBLL9X/Z0e9ErNuvEJo5gPEWbpxYefEj74nABBJaZV+cJk5ev12DA4Tvi
 rPwk9jg4GIGou0Oegc+sJgcvgfLWnDg=
X-Proofpoint-GUID: j-ogX3DyEu6lFx8ubW3kJHXcH4EhRs2V
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b210cdf cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=RhEiN_cNlTpCOHLWfbEA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXya8Lln33dGjq
 oY9a44vFF4xyXGdUqnTmmIhWjgX33Y+CGlbuvuGlR/U7bIkQ2LmOJQwuWtbNQrdT0hUbQdfdN3a
 St79MbIMihDKZwdZX/eaxadLt+Fpxy+PHfLOXMU8O0/ffbQ7pdL+PFIElwT5K+3G3ofin3A5nqc
 4hwEDEB/l8Be+q0D16u3mZsavgHCZgEek/3sKNFJ9VbAhLldFjCCkxEctoseBFzmMzzRDfQBf6h
 IugXfZjMEdfsG7iAHTU1VqcCxDlh1XwV3jcl6Rs+9gl+p4qA1FQVfaYJdU/m6d0nQL4QhmAfCDS
 7nnLR+t5HCq1qgQ7v6kdkGMqK2b2U61EFWXdabPnxCWZECT2bchYUcdZVDogj5xhQu27nQfU02B
 1mZ16s1AJvJuVIh2/MhwHX941LrrVs1QoAhsPkRZ563VbPl/I370wQr0RCf0ndV1g6nj5Ygo8Sm
 9DgjZpZ8cHoItvhIJIQ==
X-Proofpoint-ORIG-GUID: j-ogX3DyEu6lFx8ubW3kJHXcH4EhRs2V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the GPT and MBR flashing code out of fastboot_mmc_flash_write()
into fastboot_block_flash_gpt() and fastboot_block_flash_mbr() in
fb_block.c, so that the block backend can use it too. fb_block.c is
already built for both the MMC and block backends.

The helpers take a block descriptor, and fb_mmc.c still gets it from
fastboot_mmc_get_dev(). The code is moved as is, so the messages only
differ in the function name printed with __func__.

Convert fastboot_mmc_flash_write() to the new helpers.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- Only move the code. Sharing it between GPT and MBR and the message
  changes are now in the next patch

Changes in v3:
- Pass a block descriptor to the helpers rather than an interface name
  and device number. fb_mmc.c keeps using fastboot_mmc_get_dev(), so
  the DEV_TYPE_UNKNOWN check is no longer lost
- Share one validate/write/rescan function between GPT and MBR
- Move the helpers from fb_common.c to fb_block.c, which already
  includes <blk.h> and <part.h>, and rename them to match
- Drop the interface check from the helpers
- Drop the __maybe_unused on fastboot_mmc_get_dev(), no longer needed

Changes in v2:
- Newly created in v2
- Adds fastboot_flash_gpt_partition_table() and
  fastboot_flash_mbr_partition_table() helper functions
- Update fb_mmc.c to use these functions
---
 drivers/fastboot/fb_block.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/fastboot/fb_mmc.c   | 45 ++++++---------------------------------------
 include/fb_block.h          | 26 ++++++++++++++++++++++++++
 3 files changed, 76 insertions(+), 39 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 79a5e2e4ec3..1131065fbaa 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -320,6 +320,50 @@ void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_pa
 		fastboot_okay(NULL, response);
 }
 
+#if CONFIG_IS_ENABLED(EFI_PARTITION)
+void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
+			      char *response)
+{
+	printf("%s: updating MBR, Primary and Backup GPT(s)\n", __func__);
+	if (is_valid_gpt_buf(dev_desc, buffer)) {
+		printf("%s: invalid GPT - refusing to write to flash\n",
+		       __func__);
+		fastboot_fail("invalid GPT partition", response);
+		return;
+	}
+	if (write_mbr_and_gpt_partitions(dev_desc, buffer)) {
+		printf("%s: writing GPT partitions failed\n", __func__);
+		fastboot_fail("writing GPT partitions failed", response);
+		return;
+	}
+	part_init(dev_desc);
+	printf("........ success\n");
+	fastboot_okay(NULL, response);
+}
+#endif
+
+#if CONFIG_IS_ENABLED(DOS_PARTITION)
+void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
+			      char *response)
+{
+	printf("%s: updating MBR\n", __func__);
+	if (is_valid_dos_buf(buffer)) {
+		printf("%s: invalid MBR - refusing to write to flash\n",
+		       __func__);
+		fastboot_fail("invalid MBR partition", response);
+		return;
+	}
+	if (write_mbr_sector(dev_desc, buffer)) {
+		printf("%s: writing MBR partition failed\n", __func__);
+		fastboot_fail("writing MBR partition failed", response);
+		return;
+	}
+	part_init(dev_desc);
+	printf("........ success\n");
+	fastboot_okay(NULL, response);
+}
+#endif
+
 void fastboot_block_flash_write(const char *part_name, void *download_buffer,
 				u32 download_bytes, char *response)
 {
diff --git a/drivers/fastboot/fb_mmc.c b/drivers/fastboot/fb_mmc.c
index faf345fbcbb..289f1046e19 100644
--- a/drivers/fastboot/fb_mmc.c
+++ b/drivers/fastboot/fb_mmc.c
@@ -397,26 +397,9 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
 #if CONFIG_IS_ENABLED(EFI_PARTITION)
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_GPT_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (!dev_desc)
-			return;
-
-		printf("%s: updating MBR, Primary and Backup GPT(s)\n",
-		       __func__);
-		if (is_valid_gpt_buf(dev_desc, download_buffer)) {
-			printf("%s: invalid GPT - refusing to write to flash\n",
-			       __func__);
-			fastboot_fail("invalid GPT partition", response);
-			return;
-		}
-		if (write_mbr_and_gpt_partitions(dev_desc, download_buffer)) {
-			printf("%s: writing GPT partitions failed\n", __func__);
-			fastboot_fail("writing GPT partitions failed",
-				      response);
-			return;
-		}
-		part_init(dev_desc);
-		printf("........ success\n");
-		fastboot_okay(NULL, response);
+		if (dev_desc)
+			fastboot_block_flash_gpt(dev_desc, download_buffer,
+						 response);
 		return;
 	}
 #endif
@@ -424,25 +407,9 @@ void fastboot_mmc_flash_write(const char *cmd, void *download_buffer,
 #if CONFIG_IS_ENABLED(DOS_PARTITION)
 	if (!strcmp(cmd, CONFIG_VAL(FASTBOOT_MBR_NAME))) {
 		dev_desc = fastboot_mmc_get_dev(response);
-		if (!dev_desc)
-			return;
-
-		printf("%s: updating MBR\n", __func__);
-		if (is_valid_dos_buf(download_buffer)) {
-			printf("%s: invalid MBR - refusing to write to flash\n",
-			       __func__);
-			fastboot_fail("invalid MBR partition", response);
-			return;
-		}
-		if (write_mbr_sector(dev_desc, download_buffer)) {
-			printf("%s: writing MBR partition failed\n", __func__);
-			fastboot_fail("writing MBR partition failed",
-				      response);
-			return;
-		}
-		part_init(dev_desc);
-		printf("........ success\n");
-		fastboot_okay(NULL, response);
+		if (dev_desc)
+			fastboot_block_flash_mbr(dev_desc, download_buffer,
+						 response);
 		return;
 	}
 #endif
diff --git a/include/fb_block.h b/include/fb_block.h
index 3b1abf647a9..18d396f8cac 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -97,6 +97,32 @@ void fastboot_block_write_raw_image(struct blk_desc *dev_desc,
 void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_partition *info,
 				       const char *part_name, void *buffer, char *response);
 
+/**
+ * fastboot_block_flash_gpt() - Write a GPT to a block device
+ *
+ * Checks the downloaded image, writes the protective MBR, the primary GPT
+ * and the backup GPT, then rescans the partitions on @dev_desc.
+ *
+ * @dev_desc: Block device to write to
+ * @buffer: Downloaded GPT image
+ * @response: Pointer to fastboot response buffer
+ */
+void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
+			      char *response);
+
+/**
+ * fastboot_block_flash_mbr() - Write an MBR to a block device
+ *
+ * Checks the downloaded image, writes the MBR, then rescans the partitions
+ * on @dev_desc.
+ *
+ * @dev_desc: Block device to write to
+ * @buffer: Downloaded MBR image
+ * @response: Pointer to fastboot response buffer
+ */
+void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
+			      char *response);
+
 /**
  * fastboot_block_flash_write() - Write image to block device for fastboot
  *

-- 
2.34.1

