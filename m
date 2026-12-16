Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9CA606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lKAXllB3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mAAH/bFv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fm0Eolfy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3693C82161;
	Wed, 16 Dec 2026 12:18:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Bc4fCX4V5Ft; Wed, 16 Dec 2026 12:18:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3EC6D82133
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423513;
	b=EFcyqaEeFWU48FDNMTKmStW4sx7n4b15XMCCUuKr4JwqGtdghTM5RmVKytjmZG7DQEoN
	 2qsZcuDJ+4j8IlCRTM8F1f8VoaHv4FoYPtbX9r39CKEwY0uq/5iRTQV5f2ZrKkWZYf5+F
	 VaC5M2wnzE/4UaQpt0eHR3ss8p3+XgrL0V64TN4fhuSo7UuFrCs48oju1vqDV/URQPcES
	 H0ImNspRx+ValMWujbrt5pbrA/zZvUl3DSy1ixeGoVDkLlRCnS/lSiCHzTd4P4Iim7SSv
	 zawEQL6GAnBIbToBJy/SaYqfjNqItG0LOL44lKUlAT6YxWjwXFGTj719uN5ttz0sLFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=;
	b=nzWFRp+xI6lyzclh2oQ0G/XJ6s8vVEkyX+W4ytFjuJWmXoUdCAZH8Wf923Si6Nh70ozb
	 u5ewb4qcm3T1WLi70vKxcLZzRHPKUNmzTPTirjc2eC8CJgh3BxeGjOSyFPqk9jJXwEKqX
	 v9JTMqBrQRvtDQJWtgfb+tQ33xnrCZ2HBpApMWH8s489Jl5X4xnc6FR4OSJ0miIZNLsED
	 gPAc+T32v+r+TDOxhMI1fS8cOmjCdmpSAo902MLz72zSmGHxUc06SCEJ8ZV/dCMmNNaD0
	 Pf4ml732NE0nvi6c3UpFp6Ljtj232KDe2SN/j//opfcDevZakWNFbM9Yt9Cz1K7atKg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mAAH/bFv";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fm0Eolfy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423513;
	bh=lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lKAXllB3YaWsLNvdy+yJ6mRH6PEYJ4p3JU2JjUeErSCegA3pvtGlsIfsnSZaEBuuk
	 Dh3B4ba7P0YwMNhmU0bKIdr8OTumPWR+QbaQ73/coBqQBun+zKU4eH5rdBtwxMaljS
	 i3TzIpa/qmKsTL7WADwzixUX1QUd3OGYBELYdGVsWB3RqXHqTCGz8y+N/8dXxbY7iM
	 8L7zjJSzNQhpBHg+gkOFS2IZSsdxLlhv7dmEY7WUNFdGWL4lP2NrUPf5nc6GFgr+kt
	 KzvCyerLMWZUqL2WsnJmMig/oy1y593iMgfZbVssa1wbOVCb+RDjmP7OvoYdT2K9Ss
	 vqykBH5mv9Nlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EC6D82133;
	Wed, 16 Dec 2026 12:18:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 59B9D4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3FB3782137
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vardoUGmUAP6 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:18:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EB1EB820CB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=mAAH/bFv; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Fm0Eolfy
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EB1EB820CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:29 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbeiK259670
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=; b=mAAH/bFvoYK3Cse4
 w9F7e6qglWKxrk79G2q7cEbebryzjHVGnkNvX5KFGEpsD5bnzKh3BNCRY406h0Oo
 OfzMx2p8wJyojpnbNVie2ov5fxkFtoaXv4oB4kMkSAJ3b6u9aGNHUrg0/+rR92NZ
 d+Pz/kf6Jsd5MutVKSrxGTKUWuIzZPhDuqNIhiOKgWCLg/EQIPgC3GiWfSVjOC/P
 ggiU8z6KwZEgj/yydCoTHhG1mm/P+viA0vjgAEBiZOwt070ov8SPs0/ujfSACIJf
 A44Tg2DoYeDLE9nUmez+00nWWksLeWletkiQN/p6quSsvuRaXFSi3WOBBkwHuPOz
 WAwozA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gnry-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:28 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b60de2726bso2502257a91.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423507; x=1798028307;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=;
 b=Fm0Eolfywb263BuV75msSyMJMinLV/U9Ftj45r5/KKSdA25U4VvVVpHKCFvL/vUr/Z
 dqOhSWz0wJeE7preG5GXSGlnzXZFATg2Vk26XBtaxyKFhaKYwY3jpAF+NO4h/eTEdpSk
 ilycRmHcaDnkRr8YHCE/MfbmY4myIzLCzftAjYx/EOzxf85viB+A/GARJ0ecJpQ/nm9V
 cYsO/yvqdc2SAfK59vCM4QZ4Zl1RjVirsPQKzyb+BzJYId7kZ+UErejVRQLMi8UVpYWy
 ckOTZUvjgjTdfjQrOmiHDmOioaqLlaB5HgrwLcn4jC7AnJ1/wHfg9f/HKUOIGDS0N87j
 N9dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423507; x=1798028307;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lrHuj2hgE5tTUpEpaQ2CZtj+Vac/Wt4nnKM1JctKmQM=;
 b=N2j8hmKdAjrFRi3GT9W6NGIHZVPTV3zIViGmHIv1wMeR61joAfvoMNhTNWIwz0C/hF
 +ndGiejCev/gdkm4gqU+Q7HNjwE42CgixYAoee/wHJ3OyxYS9ZyTA086jlc/8N7QTKpd
 Gp1ZedFs+WDr5hShc5nC6WMDxegBqNk67U7/1n6f/IoWTvwy1k+Ac1VXhp+SbH7Tnse8
 LKaqa16Eo6d4FYLRsh41T8R7uH7Cq9vwdqcAuakWacI1djZuUjkHfjZNyjRpJ4hSWsbV
 BpQDBylkhtt+ffkhT/Ghvv1PNnAbqGb8zvrFtagoXXRE5nPMAadAKMG/TzqeRHJX42lW
 QU7g==
X-Forwarded-Encrypted: i=1;
 AL+hErF9gzpiPiMPNs2mblLDQWiI8+saydyHotDrrD4LklNJGh9uWsjj8xKcneUUx8QL3lgeE3PcxiU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uELnq4lypJg/XoPGRgIZSTbFIPCZFV8hUTe6M15T/+TmzgsMk74
 cVf4v+YQRDyADTG5/xTymKk1ZcPHiOGIOrJgFO0HIGHecWaI1kR/pe5BbZZFnQLIqTVX4rikF3k
 lTDSWCMJBI/ck8ShmjRAOg9HgFvMO3W84hiRKGVW7hVLIcYPT0prqXx0dHsdiLyyMl9hJ+7Y=
X-Gm-Gg: AZFdTZdHZfhZg3kkWwSa5hn9uqQfTD1ccnnxb+Dc+iKvIcOF8HRSpBqinJxP4ysV7SX
 uqgipQ4EGGcnxI1mPyNuN91lPhmfoGUmZRxT16X+pm+MrIn0rTYvt9VKCWRa5YQFXbly47HnDwv
 twUzs8yRFhy+c+LheQ6TJCHmylrQMLeCryQ5s+tTrKP5PmyTU5D3DNj+JQDO8daFdQgAXNOB6zM
 qv+R99Us6Ii8lDZc4ZbJrqejDFvfRyiPhmMzgUxUmtMe1DDsHYuqMsCKd9oCcVgz4HpowhtCCUi
 XTLr0someyEKwCvIyNiRKrB1hxxRBY7BH9HbH0IVPgEJa3rdpedljB3eT8qMFG4NL4QppKO5qU+
 3PmDtFPd2O+WBETB5t+nrVxkn/vqUJZ9q5rUDdgEXg21bg7CJMeolKDDxFPNIIhbsb02WjLcGGv
 VvIb+ofF2lWJ9zvnitKGEXEtiC5PeWt97OUmtXRBUx4tGJL7yOWdhf/WJ87t1rsM8toMD6KKq/o
 w+PIixWSmYJKBU=
X-Received: by 2002:a17:90a:14f:b0:3b9:5393:1fa3 with SMTP id
 98e67ed59e1d1-3b95393222cmr815904a91.6.1797423507075; 
 Wed, 16 Dec 2026 04:18:27 -0800 (PST)
X-Received: by 2002:a17:90a:14f:b0:3b9:5393:1fa3 with SMTP id
 98e67ed59e1d1-3b95393222cmr815868a91.6.1797423506499; 
 Wed, 16 Dec 2026 04:18:26 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm1845012a91.14.2026.12.16.04.18.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:18:26 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:47:52 +0530
Subject: [PATCH v6 5/7] fastboot: block: Add GPT/MBR partition table
 flashing support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb_gpt-v6-5-d13d53e8806b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423470; l=7444;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=LpstZ+9scO+0a8s1M6uVWS0MpSZ02JYJn09g3Wr0onU=;
 b=R/P2IGuL/8g6bHOjuevyO+BTOJmXmMNWOtmC6rLdWcxVJM3k9edrHQLflwdPlc6N/e+Yn9kNe
 7k6HWMMc/plDU/OyMwlhaqs+M+QsD2Aybwfrb/4s2n8+ca9F5/4iXTF
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-ORIG-GUID: rwVDP4ELq-rneRPjbXp4-9ZEk66Ix-TO
X-Proofpoint-GUID: rwVDP4ELq-rneRPjbXp4-9ZEk66Ix-TO
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228194 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=mxT8Nfj6f3pUe2hrGAoA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX1Uo1aREfQHUE
 iWb/83fg/jeS18GIsTd1YfSWh1uXpm9qv9sLQv+UEdFQPZN7/ShIK275ucy4ZiEHY0IKX6V3p/I
 qqoCKOdsjj/TuBTfblh7lpr4JO38xvk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXygDC7itIOwAy
 WUOkHP+zj9V6FBDthZX2itkTyUfxzpNp0DMOpl2FrjpD/uwe+nbqPwqIWAYfiSpMiaSQwWT27ve
 VAZiuBeu8lBd4UezdteYJ+rnPiLcK62XhQIjLuQBhUCIStkJkB3EBsIIr3vDyU5p0Fc2eu04K2L
 0eGZV8CMmWWvbxyhX2GHvO9Ln3x8ilaQexCTzstkKt5mqo5ZNoAiwoWhHacquwEDzgbP4W/iuXQ
 JF3tzYRngBfPHz0gwnEuOuTsXyo8P9dO7wsMUEjBqt65ZmcE82sH3ar2uUAWQrXemu+y6vfXtQ2
 qnlj/61kiEEWDoh9UOJZB88CdIa8gsxuxDXfUNPSn/wnmHdoMtPSzIIMQyIdl1Y0Yq26H4b8bqd
 XosBP9DcloEaGQYNoFuQoTQ5hAG0//JUDQsqmhIzUtDWQBIpKQmltXvRJ5JINcOcn57Vjsz2Vre
 X9thLuY/4aUn0nLiXsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for flashing GPT and MBR partition tables to the
fastboot block backend. This enables operations like "fastboot flash
gpt gpt.img" and "fastboot flash mbr mbr.img" for block devices.

A device can be selected with "<dev>#gpt" or "<dev>#mbr", matching the
"<dev>#<partname>" form used for partitions. The device is parsed by
blk_get_device_by_str(). A missing device number, as in "#gpt",
is rejected. Without a prefix, the default device is used.

Update Kconfig dependencies to allow FASTBOOT_GPT_NAME and
FASTBOOT_MBR_NAME to work with both MMC and block backends.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Use blk_get_dev() for the default device again, as it already
  selects hardware partition 0

Changes in v4:
- Switch the default device back to hardware partition 0, as
  fastboot_block_get_part_info() now does

Changes in v3:
- Use "<dev>#gpt" instead of "<dev>:gpt"
- Merge is_partition_table_name() and the device lookup into
  fastboot_block_get_table_dev(), which reports an invalid prefix
  instead of ignoring the parse result
- Share the interface and default device lookup with
  fastboot_block_get_part_info()
- Drop stray backtick in the commit message

Changes in v2:
- Newly created in v2
- Adds GPT and MBR flash support to fastboot block codes
---
 drivers/fastboot/Kconfig    |  4 +--
 drivers/fastboot/fb_block.c | 82 +++++++++++++++++++++++++++++++++++++++++----
 include/fb_block.h          | 22 ++++++++++++
 3 files changed, 100 insertions(+), 8 deletions(-)

diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index 9a5251d4b60..9099db33907 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -261,7 +261,7 @@ config FASTBOOT_FLASH_BLOCK_DEVICE_ID
 
 config FASTBOOT_GPT_NAME
 	string "Target name for updating GPT"
-	depends on FASTBOOT_FLASH_MMC && EFI_PARTITION
+	depends on (FASTBOOT_FLASH_MMC || FASTBOOT_FLASH_BLOCK) && EFI_PARTITION
 	default "gpt"
 	help
 	  The fastboot "flash" command supports writing the downloaded
@@ -274,7 +274,7 @@ config FASTBOOT_GPT_NAME
 
 config FASTBOOT_MBR_NAME
 	string "Target name for updating MBR"
-	depends on FASTBOOT_FLASH_MMC && DOS_PARTITION
+	depends on (FASTBOOT_FLASH_MMC || FASTBOOT_FLASH_BLOCK) && DOS_PARTITION
 	default "mbr"
 	help
 	  The fastboot "flash" command allows to write the downloaded image
diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index b9fbb81736d..54b16a18fbc 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -28,6 +28,13 @@
  */
 #define FASTBOOT_MAX_BLOCKS_WRITE 65536
 
+#define FB_BLOCK_INTERFACE \
+	CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK, \
+			  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_INTERFACE_NAME)), (NULL))
+#define FB_BLOCK_DEVICE \
+	CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK, \
+			  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_DEVICE_ID)), (-1))
+
 __weak lbaint_t fb_mmc_get_boot_offset(void)
 {
 	return 0;
@@ -130,12 +137,8 @@ int fastboot_block_get_part_info(const char *part_name,
 				 char *response)
 {
 	int ret;
-	const char *interface = CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK,
-						  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_INTERFACE_NAME)),
-						  (NULL));
-	const int device = CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK,
-						     (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_DEVICE_ID)),
-						     (-1));
+	const char *interface = FB_BLOCK_INTERFACE;
+	const int device = FB_BLOCK_DEVICE;
 
 	if (!part_name || !strcmp(part_name, "")) {
 		fastboot_fail("partition not given", response);
@@ -168,6 +171,50 @@ int fastboot_block_get_part_info(const char *part_name,
 	return ret;
 }
 
+int fastboot_block_get_table_dev(const char *interface, int default_dev,
+				 const char *part_name, const char *table_name,
+				 struct blk_desc **dev_desc, char *response)
+{
+	char dev_str[16];
+	const char *sep;
+	size_t len;
+
+	if (!strcmp(part_name, table_name)) {
+		len = 0;
+	} else {
+		sep = strchr(part_name, '#');
+		if (!sep || strcmp(sep + 1, table_name))
+			return 0;
+		len = sep - part_name;
+		if (!len || len >= sizeof(dev_str)) {
+			fastboot_fail("invalid device", response);
+			return -EINVAL;
+		}
+	}
+
+	if (!interface || !strcmp(interface, "")) {
+		fastboot_fail("block interface isn't provided", response);
+		return -EINVAL;
+	}
+
+	if (!len) {
+		*dev_desc = blk_get_dev(interface, default_dev);
+		if (!*dev_desc || (*dev_desc)->type == DEV_TYPE_UNKNOWN) {
+			fastboot_fail("no such device", response);
+			return -ENODEV;
+		}
+		return 1;
+	}
+
+	strlcpy(dev_str, part_name, len + 1);
+	if (blk_get_device_by_str(interface, dev_str, dev_desc) < 0) {
+		fastboot_fail("no such device", response);
+		return -ENODEV;
+	}
+
+	return 1;
+}
+
 void fastboot_block_raw_erase_disk(struct blk_desc *dev_desc, const char *disk_name,
 				   char *response)
 {
@@ -389,6 +436,29 @@ void fastboot_block_flash_write(const char *part_name, void *download_buffer,
 {
 	struct blk_desc *dev_desc;
 	struct disk_partition part_info;
+	int __maybe_unused ret;
+
+#if CONFIG_IS_ENABLED(EFI_PARTITION)
+	ret = fastboot_block_get_table_dev(FB_BLOCK_INTERFACE, FB_BLOCK_DEVICE,
+					   part_name,
+					   CONFIG_VAL(FASTBOOT_GPT_NAME),
+					   &dev_desc, response);
+	if (ret > 0)
+		fastboot_block_flash_gpt(dev_desc, download_buffer, response);
+	if (ret)
+		return;
+#endif
+
+#if CONFIG_IS_ENABLED(DOS_PARTITION)
+	ret = fastboot_block_get_table_dev(FB_BLOCK_INTERFACE, FB_BLOCK_DEVICE,
+					   part_name,
+					   CONFIG_VAL(FASTBOOT_MBR_NAME),
+					   &dev_desc, response);
+	if (ret > 0)
+		fastboot_block_flash_mbr(dev_desc, download_buffer, response);
+	if (ret)
+		return;
+#endif
 
 	if (fastboot_block_get_part_info(part_name, &dev_desc, &part_info, response) < 0)
 		return;
diff --git a/include/fb_block.h b/include/fb_block.h
index 18d396f8cac..1d0cc0e6402 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -29,6 +29,28 @@ int fastboot_block_get_part_info(const char *part_name,
 				 struct disk_partition *part_info,
 				 char *response);
 
+/**
+ * fastboot_block_get_table_dev() - Look up the device for a partition table
+ *
+ * Checks whether @part_name names the partition table target @table_name,
+ * either as "<table>" for the default device or as "<dev>#<table>". The
+ * device is parsed by blk_get_device_by_str(), so it is a hex number with an
+ * optional ".<hwpart>" suffix, as elsewhere in the disk layer. An empty
+ * device, as in "#gpt", is rejected.
+ *
+ * @interface: Block interface name, e.g. "scsi"
+ * @default_dev: Device to use when @part_name has no device prefix
+ * @part_name: Name sent by the host
+ * @table_name: Partition table target name, e.g. "gpt"
+ * @dev_desc: Returns the block device
+ * @response: Pointer to fastboot response buffer, set on error
+ * Return: 1 if @part_name names @table_name and @dev_desc is set, 0 if it
+ *	does not name @table_name, -ve on error
+ */
+int fastboot_block_get_table_dev(const char *interface, int default_dev,
+				 const char *part_name, const char *table_name,
+				 struct blk_desc **dev_desc, char *response);
+
 /**
  * fastboot_block_raw_erase() - Erase raw block device partition
  *

-- 
2.34.1

