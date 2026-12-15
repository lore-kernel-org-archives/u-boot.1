Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E517606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q+R/hAcm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyDK0MsK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PMe5ljXm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1A37560ADE;
	Tue, 15 Dec 2026 09:48:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fTlG9dQzdRbS; Tue, 15 Dec 2026 09:48:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 336ED60897
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328105;
	b=McCSOSD8xzmSpyFCAKcYiohqxsATM26Lew8XLFv7L+JAukYCRyP7xlnY46RGkibPxPnb
	 ipTrh5NDH0X0lQQe4nsUY4cqeGmZHix7afHTXZrF2Vf3/cKhtmy1tBgU1CoerTm8qXdcW
	 vPgAncSoC0mdBFQtm3k2bkPLno2+2lC72OPaHI2hKH53YuTeed+ioooZr4QMGLQPvJFyw
	 XGBElAjDAlcUtxTDKDW8LSPJfLVUT5+GqINvrkff6QisG8xriGsTFqz3va9z3F4s/xrQQ
	 oGMUz9ENc+WlOidT4OJ2dAWOv7xXAbecc4gysf6f2ZYycwPHtX7XnJkmHL6URvJmNtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328105;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=;
	b=mNYdvgfJLoS+TJthirxAzqHtbZXyXe3b2v4esgN5zQxEdix42i0qS4WaTGMuAU8uniHI
	 sqMla0cBP89Ttvf/FVUsjNct/1iNmp3VNxLv4+2kJVCn8fPijn7p4DDgZ21+lcEil3DaJ
	 Gdh9fblJga294kWt3YWEZwHmLuBm1+l4iB4h4pcdEXHMCHGb1jpQuCxB7xiZ402RO8gGJ
	 fYw0VvPxTVezFeEAbit4emqL1RH7RmnhDJz9tX5XZcgYzoi7CcW57AJzbhLfywIUMQFQB
	 O8psLHXGNagu3hd9r61YkL2IM6jfKBAAAbPS6NLQ8yYNj/gp0ZgiTuzmIvleCBUYmbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328105;
	bh=x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q+R/hAcmtZ8NCkHuysa4ImjLmNSjNi7dLsO97kCGAdDkutPrWONw7HyNB8fhteWCy
	 kCaurJEbWeG+UCsruvWfbG/uAqUNJfNhciY2pFckwWAr561/2HMmMXVJiCo+3LI7Mo
	 8BQUjXgGK26by6FaWdAU4jC7dzDXjf3H+Xzd5o0JbNCfb66VpSjvgRfff4DfGub62W
	 8NK9fEuGVOwhveFLaL6g2IYnaYIFNNPu5dnqL+9s3+fOtbXyO0DTupRPwQxq9jKKWF
	 OI7GRjGAw0xIUeccb0BubJesQo9R/85+OyE/BzhPwnhrENteqC9cJOij1BMNrXmgo+
	 J+cGJCZhspjDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 336ED60897;
	Tue, 15 Dec 2026 09:48:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B1D5372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E50D0404EB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KxWCBH7x209o for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 923A4403FB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=JyDK0MsK; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=PMe5ljXm
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 923A4403FB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:22 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF96CCT2763029
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=; b=JyDK0MsKw7Ys17eA
 uEPKHdWl/JIBLZZVcikaG3z9jwh3I7otIoSRnpf1nG8zoAfeh8tBoFNWtsF8potw
 RVKRMn26ov3CIsezTLZwB8YUxlHXUMJDJwY1jvJFTEwyIKDNlHqgcEm6Xyuma3l7
 +YZD94mCiZ2f/0LHewj/sDgmvzusxyjimnnimS0LlnA9dRfBPm2gzsjlCteSvJDW
 Ewy2H6Tqq4LFzSqy23qOJGRwPlR99OAZXjB6/cdUJdcO7dSJZGSuDP6CTPvU6t4i
 lty7ca2FLfCtz39XsZDFXeCtpHr8jUjqF2Vez0QeNqUXYyI1PJvlz2Wf5lxkiRaM
 TaYQdQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sam2v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b93133b79cso501832a91.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328100; x=1797932900;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=;
 b=PMe5ljXmbi89rgNQQ5i1NAo4IkK3xbMxtaWOYNZLFihh/Yhc6G3vxoKdoQnmEWxLEO
 wPBd4+Wk53sJAkTKWA/J3GBugyS1dLGEbE9ywQLIv3Du6WXockwK6oK8WUJaQakAe/ej
 p5tePOENhjsHmlhRMZUfabhOG9gAHiKsq/SPWwYNuhtk3MjMTGiJd30lxVYMQXg9cDAi
 5gA5w+0BZUcPcNJe4nq+H4m+9uTHvblFFYZewKGxI5/k0ALuMwSAwzfXMa3bimBeUQcZ
 2zeeXvcVOTrYqE+H6MSbzKrICilj7PxMCgXhBh/FBg9X3VnaSTzIViYGckwRdNED7cMa
 bwzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328100; x=1797932900;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x8hU/lCX925ynMQumPhDUyeiCAWSlMz6B1lsNoVCR8Q=;
 b=s8/3uAx8FfnAjkZwBoDp+c1AUU1R5ZJTTRmpscreDjyhUYZ4RtykSf9fBxbsa/QoIs
 sEz1CIPncc9gXWhQl2vpS6lPPSUAZwCTtLOCS4fwr4kxfx1bUXQQvNwn3uB3xy5ZwXiB
 49mampZitG/UKCX0jxlD5qoGGjjiFFD2sO504LW5pfkUoOBHFhg1vW22epDUdCqBLPuB
 js/s9GaX9vecdwCHS06o3+jmySiLMdvPC5zy8RZrNXq3ZYjg3F+vrQM/ZdD4yXEG7WYU
 xLvvrRXsGp2ViG/5fYj4auCFrzTZulOFPW5dv/U7aq7gWtrKnChzI5PU3OARsRd+GMyW
 yx4g==
X-Forwarded-Encrypted: i=1;
 AL+hErHutaQH4BlHYSVJfz/8qPGA38m5mP5TOYP5MupeNq5gi7IiUDhJ8Mbg9ZxGIg4ZuJFYrTCLjW0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHf7lQgy/28JWsKpujsb6BtKnAXvUWATmb3073PuF28thfnAT/7
 DlkBD3XnqF44HpT/sLQMtJggwCxMQZVRc5P4zARytsOQN+aXaqQ1CvrbLfpdo3zbp8LIVWGUOLL
 bguvFRkDR5UjWayPCFhCudSc9daiaSBdj9/AiA8ewfjXabgM1fdjDHCdzMJvuWFZgL3BHY2g=
X-Gm-Gg: AZFdTZegluIpl2CogoDQ8SVpTkT+GXtFxYZNsWZsr6hrPKi6okeTcnA+ocZO13QuvMi
 W/69GrSEvZofZmx6Ftnv7/XVzXFZLdOJmZc707LDq2KW8VwfmZ+UVK3XIcy6SrSc0eGToOeZPRX
 bPokf/9+cGKE57j8WR/++j2nwnWNIOl4WMCH7lP+x9wxqu1npqc6SbAXSavOHKae4uxvRAF6QZb
 pJjdrHEfRzApV116okXnrjLpHIQtcGqCcFBFAklSCV171Vbp5yMse50+sDhxaWpoLmQKerA/SiU
 lUY8luHQotA8n7ngxTdrI7REiATngRkyHg6sagPeL1N27TcD0838fb3T0QWHVuOfcrcI8eClGeG
 3K+rxOGtoTqdGjLUVWaMbqtpi337LPnlC2saUD48eaOveIanbAcEnUDxI3fMYWHy/qxmpGb6MXt
 1bnXokI4HR310UV54ipob92ts2Yy9Agh11zbyamoulMr2D9wVeQMbxUPaIX1SnBuQC7Df5E9AXw
 InKzA==
X-Received: by 2002:a17:90b:3ccf:b0:3ac:97bc:4c98 with SMTP id
 98e67ed59e1d1-3b8ea027877mr7547748a91.64.1797328100028; 
 Tue, 15 Dec 2026 01:48:20 -0800 (PST)
X-Received: by 2002:a17:90b:3ccf:b0:3ac:97bc:4c98 with SMTP id
 98e67ed59e1d1-3b8ea027877mr7547730a91.64.1797328099574; 
 Tue, 15 Dec 2026 01:48:19 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba5881sm3045967a91.10.2026.12.15.01.48.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:48:19 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:17:47 +0530
Subject: [PATCH v5 4/7] fastboot: block: Share the GPT and MBR flashing
 code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fb_gpt-v5-4-7af8fddc07e4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797328070; l=4569;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=tdU2cC3KbBMcw4VDyTVcVtDDUbBVd7Croyn9HjTDhKc=;
 b=eVnJ1/wbLYsUiYAywo5M+uTn9p3NL14zrd+eLEbsNrVUxRPPw5aye8MYM4AmHY3NCyJ8Ueg65
 OJqlFFVEz5cAMUGPKJn2yetEg4NUm8wJj3VNccnmAgIFhegrRRz3K/s
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX/zO/AlEIYtI3
 FFjPhujh1Zekg4DmmZxMyvtKIX+kG3uubNf1Jp1uBqi1M96il0paMAz+3ioh6ive/x6/Kk5oBYE
 MGeNoBpsRg8jbPx9o/giOh2vELt13r0=
X-Proofpoint-GUID: JdhB7jiE1ObFQ4VisenAJatHw4_UFr8R
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b210ce5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=qX4otdTdsYy3sYxKiHsA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: JdhB7jiE1ObFQ4VisenAJatHw4_UFr8R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX/J686WGuxGdF
 x9iZdH+ust8qkvHn+ssKW6adH59V7WmZ3C29wif6gM/6msKoqMoFrT0Tz5nPoW2b7kh69v11uSj
 kIiUSaTqk3QxYom+xvae+ZEU/+7LcMYTrhll3OKN+5qJ8Zgylk9ZRjYvzYrrpdUKCj6TK0ahBgh
 dQWdfsb48Pa7Dh2DPt4fmZPRXgqDNrxeh1xgKUWZvUgBUCLHxoAK8cLI0QszzkbuMrUdhuTbLmc
 G27+rphNuGmocX5O74jXtB5dFkF7yyP2T3CcdaJsemzAdvg3oftuhF/9PQWnfhkZrqCFxNC99fV
 J/OtXNvLS/xbXlT3NTIL33p3x8LO9lBkwEvXV1gOx9QlCJkuc0rBlR7DfbGFTKs00oS2BJAJzQ4
 ghcmW78VHMMNtEGG6K9iYaDbpNp5rXDRjqgI6Jah2OljoJP8z2LVsaa5qUKm/glGAG5vT2VU8S8
 m569TwuhsIBES4O/gjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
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

fastboot_block_flash_gpt() and fastboot_block_flash_mbr() only differ
in how the image is checked and written. Move the rest into
fb_block_flash_part_table() and pass it the validate and write
functions.

The messages are built from the table type, which changes some of
them:
- "updating MBR, Primary and Backup GPT(s)" and "updating MBR" become
  "updating GPT on device <n>" and "updating MBR on device <n>". The
  device number matters once the block backend can select the device.
- The response for a failed write becomes "writing GPT failed" or
  "writing MBR failed" instead of "writing GPT partitions failed" or
  "writing MBR partition failed". The console message changes the same
  way.

The "invalid GPT partition" and "invalid MBR partition" responses are
unchanged.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- New patch, split out of the previous one
---
 drivers/fastboot/fb_block.c | 72 +++++++++++++++++++++++++++++----------------
 1 file changed, 46 insertions(+), 26 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 1131065fbaa..b9fbb81736d 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -320,47 +320,67 @@ void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_pa
 		fastboot_okay(NULL, response);
 }
 
-#if CONFIG_IS_ENABLED(EFI_PARTITION)
-void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
-			      char *response)
+#if CONFIG_IS_ENABLED(EFI_PARTITION) || CONFIG_IS_ENABLED(DOS_PARTITION)
+/**
+ * fb_block_flash_part_table() - Validate and write a partition table
+ *
+ * @dev_desc: Block device to write to
+ * @type: Partition table type, used in messages
+ * @validate: Checks that @buffer holds a valid partition table
+ * @write: Writes the partition table in @buffer to @dev_desc
+ * @buffer: Downloaded partition table image
+ * @response: Pointer to fastboot response buffer
+ */
+static void fb_block_flash_part_table(struct blk_desc *dev_desc,
+				      const char *type,
+				      int (*validate)(struct blk_desc *, void *),
+				      int (*write)(struct blk_desc *, void *),
+				      void *buffer, char *response)
 {
-	printf("%s: updating MBR, Primary and Backup GPT(s)\n", __func__);
-	if (is_valid_gpt_buf(dev_desc, buffer)) {
-		printf("%s: invalid GPT - refusing to write to flash\n",
-		       __func__);
-		fastboot_fail("invalid GPT partition", response);
+	printf("%s: updating %s on device %d\n", __func__, type,
+	       dev_desc->devnum);
+
+	if (validate(dev_desc, buffer)) {
+		printf("%s: invalid %s - refusing to write to flash\n",
+		       __func__, type);
+		fastboot_response("FAIL", response, "invalid %s partition",
+				  type);
 		return;
 	}
-	if (write_mbr_and_gpt_partitions(dev_desc, buffer)) {
-		printf("%s: writing GPT partitions failed\n", __func__);
-		fastboot_fail("writing GPT partitions failed", response);
+
+	if (write(dev_desc, buffer)) {
+		printf("%s: writing %s failed\n", __func__, type);
+		fastboot_response("FAIL", response, "writing %s failed", type);
 		return;
 	}
+
 	part_init(dev_desc);
 	printf("........ success\n");
 	fastboot_okay(NULL, response);
 }
 #endif
 
+#if CONFIG_IS_ENABLED(EFI_PARTITION)
+void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
+			      char *response)
+{
+	fb_block_flash_part_table(dev_desc, "GPT", is_valid_gpt_buf,
+				  write_mbr_and_gpt_partitions, buffer,
+				  response);
+}
+#endif
+
 #if CONFIG_IS_ENABLED(DOS_PARTITION)
+static int fb_block_valid_mbr(struct blk_desc *dev_desc, void *buffer)
+{
+	return is_valid_dos_buf(buffer);
+}
+
 void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
 			      char *response)
 {
-	printf("%s: updating MBR\n", __func__);
-	if (is_valid_dos_buf(buffer)) {
-		printf("%s: invalid MBR - refusing to write to flash\n",
-		       __func__);
-		fastboot_fail("invalid MBR partition", response);
-		return;
-	}
-	if (write_mbr_sector(dev_desc, buffer)) {
-		printf("%s: writing MBR partition failed\n", __func__);
-		fastboot_fail("writing MBR partition failed", response);
-		return;
-	}
-	part_init(dev_desc);
-	printf("........ success\n");
-	fastboot_okay(NULL, response);
+	fb_block_flash_part_table(dev_desc, "MBR", fb_block_valid_mbr,
+				  write_mbr_sector, buffer, response);
 }
 #endif
 

-- 
2.34.1

