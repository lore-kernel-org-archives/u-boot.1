Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA4C606A32C
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oTwDIu7O;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prQLuCgt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wr6QSKSh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E956821F5;
	Wed, 16 Dec 2026 12:18:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4VuXkVf0VSDs; Wed, 16 Dec 2026 12:18:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B97B4820CB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423517;
	b=gM67IzqthyC9wyooU3J5AIfiZ8V7TPEVlhfsTOAeaiAk/ddlnZkthy1lED0DvBXuEDX9
	 4fJB04H18fZj59Nv9eEnt0EYCMlEIytrIsJxc6NKMXC3KFw0en9XUvW9DvDtaeyHV0zbt
	 eAaD2W8U5mtPUYDFFISE34YctOyGBCM6Lnc4faZptviilm9fpgU8ia+BBZxKM7J8QBFk2
	 7RcevpZSEZCnZEtgcEI2tQdzy+v3Do236+7pa8kxUzXJnXF9yqjF52R8hTRf4CHJd4j8c
	 UBEueNIZe+sLr6jcWid6wd+xf9sGbFnM3TSITHWCYccUK8bTmjQd5iyRW/s3RouhKGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423517;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=;
	b=SKC/ubJ1dIyAAGX7ZHFDaryhbQgLlYdlq170AVfJROnK+VKJJhkHUVCCYkqi/73IQwHv
	 78S7mTVBdXg3pxsxjs/GYPELt6U4YYUNVBn75dHvM9vMX1gPPlabcDCYTEPAbzcgrTalA
	 F5wiJYviyNQlK1oH7fGRqB9FZciQd2180faCs8hUyWRS8yUBTtAb4oI2H3SSB4qfQtdb3
	 8qmPBFOa8raxKsy6AdshF/Fvycnh031wUdqLhsl/uN0OXU4R/2xc9epjLhi6hYWMjbLyL
	 L7h7Y8o7ilqeeaebgTiAE0T2ScbPQ933Ri4BEzvCfV6bCd31bqcfn3+TArAUFIDh++g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prQLuCgt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wr6QSKSh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423517;
	bh=Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oTwDIu7Oo7111iiXl1Ds+xfA1v4q1tZ9gLGbCIoHjGMC9u4LGkCE3gtS1EbrbNEtP
	 ew2gYjZmjvL7aBfrxF9QT2fi21XInFmoXqlzWYM1iAI9zQashe7EfS1sHMqd3fZZe8
	 jnfenLMv5iZXa1/yPSjQtZBjFW7bsqy/zfh8athnMwkSZc6YVZoB3TZ78DLXLrLWtB
	 uRkhQ0uHdSIBaWSBtD1lhpDcgV+AmE5xB0YqhFxS4Zm0+UlKF0+o2pQP9V1yYfFmy7
	 JxRLFTExylCaFuVIJ1q0abA6jzjJYjkT1Gm+awWlQPPnURODlyiz2jZBCAy8wydsfT
	 uqvUm/DEe9G0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B97B4820CB;
	Wed, 16 Dec 2026 12:18:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 29F212FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1BDC482137
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9-tpGiJMorSj for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:18:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D4B282133
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=prQLuCgt; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Wr6QSKSh
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6D4B282133
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:34 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb6WU3380530
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=; b=prQLuCgt575dOEFQ
 HhX+GAfw0aKQ9mT/tVP3eq9WK+nJRBxDuzHAWkTNg9Fs8k7B9/I3PkzfIuNfAi3C
 N4NaG3Jgo9H3aqqU4ODi6px2ODlgkfoTGx6ONzdruGTWkWYR6ohC4dtmO8LcmTzU
 +yB0WX06XbeIdbLh7k2tOmRu6YQfswmCi1mevvS5PV9Xm2J8C3ZqEK5xA3QSomDw
 NxZP6p57hGl+hTZqtGq1a1UkElv8tar7F1Sckh5teHFn3vnoU8jCGaHr8lgzxebK
 kU1OZS1fdBEY9gs+r1bHAbrUtEAAD5+qj48QTyyBgarBhQp1czWOCJUExiDGJHxQ
 6LGPAw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a91c4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:33 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b8eb2422e2so1753754a91.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423513; x=1798028313;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=;
 b=Wr6QSKSh8D90XmWnHv3nUMCxjsQ95PzrWoD/IIr+ySUYwexG+Q+40rRjSxTd8m6G/4
 ENV6JVFNLZ1UWwwXe8D5dPJaN7MyjAj8prU3ezxjdGIgYELOSnoIdJ6iWZaz3LEy+kFY
 BEiSXojILflKQ+uQy+iCtnFAl3fva9+FXYBBJao6LtiQfrGQrZVp31vC6iKm00ewHOqZ
 Vuk1gPWaIHxdji3vX21hPx1aIX0u/4gKVUK0cWLj6CQpkYQCbsTG75ezxvPXjQEKux88
 xKFTAJhSLxAwUXcRdxNSm+SXRzy+Z9a6+6yxdnKJ77/0cpYN5Ddr2bHQ+rfgNj8vEYVm
 wziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423513; x=1798028313;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ru7A18k9/99NZ/3Fwb7An9tjmTL5G2D0R8j8si6oc2I=;
 b=NBqoKiFDBY8UCr9iG5G4R7ZA6xkk3xRiWFv65I/L96E76z5fd6xStd+V8irFo9cbxT
 FpOWHI4+AVFV3DGxH8SUDvgYhhCyx4vu2IEzzp70SVnrZnRMpllG/sKtWec/afZTVZAZ
 ZQuSeibykA4NTh05/W5dSOT1MBot4nASg6QxBnlsUb2RuKcrIGT2lPGIMnlxWyA1Pbuw
 NHrbFCS1RO7UgnrI6BXqn7sIvYHUonOs7rLpMNYTSJjWDuAu7sTIy5El1m6+bzIDSZyO
 Me3e0XWpJmYN0jG+GXKNMVMjkchUxwZAtOb7gcVeFWgMUgu+07wdLASIWJLs1yUH70s7
 b4ew==
X-Forwarded-Encrypted: i=1;
 AL+hErE9DwvrghZa5yigD4/IBT+pgYCq1eXKZrjqmo89RtB/n+boUTlr6KzsaxSU1Vx7CWx6OXlOlFA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHyoaOwdSsARVEMzhrKjV4YWoWTkv1ke4/0OHXD8+bkYj0Uzl+i
 ZE53vWsFK7SD2/QKPpnWMdVTipYHPb/hMYGs/g660LzyDUic4BaeH2OyuFrLzrhoE28g/Zs6J3o
 OaltQYqdbQ4CJCH2hcus0C1ZdJZoKrBoz9il0aBurgrS6FY4tZzLyIDmzvpWbF00PviENlMo=
X-Gm-Gg: AZFdTZdgWV3SdIJZV9Uizm55f/2lBXHcm4ESGBKYH76bz24MvkJfmsMCxGoe4jYB5qK
 +gl364niURftx/nBqOY10JmGP7mVS8QHyEdf0xLrGBex6TvwjbzZCBZeIAF3s2Rs+u/UCFo9NI+
 4R6p8djLCsfgsgDl4Q8GHEGGr66vZgw/nahW1Tguqta91EN9GA3ZlKszVtDd+8U9y8RZkfGCDS3
 8/wu2tU4Q7rWMC5ZwzMtSMT8Bd7SigXJWa5V39wDFU485jyke2I1ypCb5QZDN2wNLECPWD9TmVI
 MUpDwSd34vCgMxXTYIkO5ows6bnduktrgNRKvZAraiVjKAYn69fNGUJ28OmbmtML1BxQ3EZNfZ2
 knHewtR0sdHf9DDl0TSEcgXpenMW3dcAcHZRA7977l0cqiCll+nM2xcix0vO3t3hoYlCsse6uda
 UZXRvV+z2W1UGtJgoiqFaGwos++UnC5mSMBzok3Cr5rD4l0FHjknwBRVZUmvGSIwphhdIUYRBgy
 GkefToO9W4Oslk=
X-Received: by 2002:a17:90b:3c12:b0:3b3:be94:8ddc with SMTP id
 98e67ed59e1d1-3b94c8ce542mr1584171a91.12.1797423512829; 
 Wed, 16 Dec 2026 04:18:32 -0800 (PST)
X-Received: by 2002:a17:90b:3c12:b0:3b3:be94:8ddc with SMTP id
 98e67ed59e1d1-3b94c8ce542mr1584135a91.12.1797423512348; 
 Wed, 16 Dec 2026 04:18:32 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm1845012a91.14.2026.12.16.04.18.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:18:32 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:47:53 +0530
Subject: [PATCH v6 6/7] test: fastboot: Add test for block partition table
 targets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb_gpt-v6-6-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
In-Reply-To: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423470; l=4525;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=nNUlQAFQuXCWLaLjJ5HSDAAfrvTl8d1x1UtqrezNbu8=;
 b=jGKIgs3i9LLA1w90tR1bBmkGzCnx2oUj2u4blN/xuybcch42tp5m+i2cBLsAVqZYSuRiEBSIY
 FkAEuhIVIgoAl9/kkOQ+KEDQb3ErI1sLGlWBdngZkzcnhTFfT3CG58j
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b228199 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=bgMh1S9iD9p_vpI9qNAA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: -dGWDjBe2TadbuKSX7zHBD1arNDlAgIj
X-Proofpoint-GUID: -dGWDjBe2TadbuKSX7zHBD1arNDlAgIj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX9jp9ozS8/33T
 Jcj1m2/t9zvzfLvHTrjMtCM7XC8SV8Gkbk2HJKC1oMPQJWR3r1pGwZ+Y3PfdNwwg4b9MboNRnox
 TlzX1ePHbjpAw/iLKfaLTLzpP/Q63Sc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXwrhmz4sLaRhx
 +Qow7aq+fUrUmSd52lEY6BTwnR/NdmWTktgxkPQMJOEdoRx9N6N1dWb8QpuWmWrbmHM77dKUjcg
 WCDWymM4NIRszEkD6MP41V2YRk+qtfDpgEyTZjdA//iWWBrsKN/+IKzi2CkMFbr/nS5oQKd7KwN
 PezJs3YwTNFgzk3sokY6OqY3MY3OdnB8k7dvvIb3X30G0pKcUbXYfPuhXBH5zwmZBgFpb70PgBA
 ePGFI16WqpgL81EDZI2X3VS+iTKD/ufYIDdy7OiwFcb1sr3/NFeGAJM7BkcpXNb1ZGSkLYjVSC2
 Aw2zs8RRKPcEgimWlsX+D2S2rRVJdusOYDz4CnJs8xTrGkxdVlxb/Mi2MeDliwFH63V4WZsgaiB
 5meteG+NQGIQXDH4RCLl1Wixw4EweYAM+Xg3fT71aaJy+48AdQ5xuNOP+pWtC+WX4daVl1bn2Rl
 1q+8GmNOZk5+jOL8mAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048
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

Add a test for fastboot_block_get_table_dev(), covering the default
device, an explicit "<dev>#" prefix, names that are not a partition
table target, an empty or invalid device prefix and a missing
interface name.

Sandbox uses the MMC backend, so the block backend cannot be tested
through fastboot_block_flash_write() there. The test calls the lookup
function directly with the "mmc" interface. Lookup of ordinary
partitions with "<dev>#<partname>" goes through
part_get_info_by_dev_and_name_or_num(), which is already covered by
dm_test_fastboot_mmc_part().

Also check which names fastboot_is_dev_spec() lets through to that
parser.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Test fastboot_is_dev_spec()

Changes in v3:
- New patch
---
 test/dm/fastboot.c | 82 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/test/dm/fastboot.c b/test/dm/fastboot.c
index 5b51b6bf9dd..3696c4ef378 100644
--- a/test/dm/fastboot.c
+++ b/test/dm/fastboot.c
@@ -6,6 +6,8 @@
 #include <dm.h>
 #include <env.h>
 #include <fastboot.h>
+#include <fastboot-internal.h>
+#include <fb_block.h>
 #include <fb_mmc.h>
 #include <mmc.h>
 #include <part.h>
@@ -93,3 +95,83 @@ static int dm_test_fastboot_mmc_part(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_fastboot_mmc_part, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+static int dm_test_fastboot_block_table_dev(struct unit_test_state *uts)
+{
+	char response[FASTBOOT_RESPONSE_LEN] = {0};
+	struct blk_desc *desc;
+
+	/* No device prefix selects the default device */
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 0, "gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(0, desc->devnum);
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 2, "gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(2, desc->devnum);
+
+	/* An explicit device overrides the default */
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 0, "2#gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(2, desc->devnum);
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 2, "0#mbr", "mbr",
+						    &desc, response));
+	ut_asserteq(0, desc->devnum);
+
+	/* Names which are not the table target are left to the caller */
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "boot", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "0#boot", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "gpt2", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "0#gpt2", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "mbr", "gpt",
+						    &desc, response));
+
+	/* Bad or missing device prefix */
+	ut_asserteq(-EINVAL, fastboot_block_get_table_dev("mmc", 0, "#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq_str("FAILinvalid device", response);
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0, "foo#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq_str("FAILno such device", response);
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0, "ff#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0xff, "gpt",
+							  "gpt", &desc,
+							  response));
+
+	/* Missing interface name */
+	ut_asserteq(-EINVAL, fastboot_block_get_table_dev("", 0, "gpt", "gpt",
+							  &desc, response));
+	ut_asserteq_str("FAILblock interface isn't provided", response);
+	ut_asserteq(0, fastboot_block_get_table_dev("", 0, "boot", "gpt",
+						    &desc, response));
+
+	return 0;
+}
+DM_TEST(dm_test_fastboot_block_table_dev, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+static int dm_test_fastboot_is_dev_spec(struct unit_test_state *uts)
+{
+	/* Plain partition names */
+	ut_assert(!fastboot_is_dev_spec("boot"));
+	ut_assert(!fastboot_is_dev_spec("foo_a"));
+	ut_assert(!fastboot_is_dev_spec("a"));
+	ut_assert(!fastboot_is_dev_spec(""));
+
+	/* Device specs */
+	ut_assert(fastboot_is_dev_spec("1#boot"));
+	ut_assert(fastboot_is_dev_spec("1:3"));
+	ut_assert(fastboot_is_dev_spec("1.1:0"));
+	ut_assert(fastboot_is_dev_spec("1"));
+	ut_assert(fastboot_is_dev_spec("a:1"));
+	ut_assert(fastboot_is_dev_spec("a#boot"));
+
+	return 0;
+}
+DM_TEST(dm_test_fastboot_is_dev_spec, 0);

-- 
2.34.1

