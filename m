Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1CE606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kMczpFQl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR9eKMqj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjQeieFX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C95360879;
	Mon, 14 Dec 2026 17:14:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EJiI5s8SrvtL; Mon, 14 Dec 2026 17:14:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 14EDA605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268443;
	b=eicC9M2OAOgz17Nl2yW0UtIeENffxDEajjxwEnLoYEV2nmSe/OQl6ELq6u3yVZAiWVox
	 iBMorxUJCEiq3F00yBlMD8GqBtxmgSisfUenLX1Ihlx1TQRfdm9LvvlERdSNmpHX32ovC
	 htFiGbkON9nNah9WsM/yNum9Dj0OeQQcOO508FDwsWbuvmSTClcueNANFhhj4N9v9Evcn
	 ZS4mtxwH/HYRedYziWjGrbNGkaIzOQ3OZXtbSzYJXNfQWZc/JrJJUR/k3nhQiShgGCFq8
	 ztisBiJcNxfEk1cRh0KisXzWsGSIluY/wbfw4N5CNhEsmOrnHuZFhZGVFdG2IwaW+PA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268443;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xKGqPXQwGAfdLw75nLUZJRPmF0FOyp/hmOjtue5I8mY=;
	b=H9EVnPKIrAVQb2EDmhiHbT+smNt96zph7IiJ5Fl2RT4g+9nC9zaBCSZVrN+CsF+1JeLa
	 m0CHcaJ4kOWvxelNwK6aDoPDjUlXEO/H+vnnaUrlCGE8/tUdmodvBtaI300prF4AUjEfd
	 YyIEMgHzUblRRQ6YhRhO6XvoAolu1+vcmL2TgFpZRTZhxe0gFSFeHpypQXmC7x1RZ7NVs
	 WQTMtxwwci1hFNzoJGNyW6s57iArjnuQ4u9BpDgDbQNUNQsdMPjw00ZrpvATewAocbgfe
	 ULNNzgZus8gl8iuanY/sDdGJx42lzWKeYKzkE99zHc3Eyxe5NOiea7npM7Hvb1zKJyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268443;
	bh=xKGqPXQwGAfdLw75nLUZJRPmF0FOyp/hmOjtue5I8mY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kMczpFQlT+YUOsps5TdoUjfpf0QclV4++UomysniLfuKZDIh9IUYZwVl1dA59oPcf
	 rPgtyOQEninVCnYn8ceBEq8pKRQ25VxscPeZ9N03Zrga3dWcgVhubbUEHehdLzvkpm
	 I9cVFqFz7CZgWxXuhrfcN4NJWCkSwjLhmSeESS4tUc1ukil0G1eiiuDtZ8dxMwTuqc
	 a0r17iQMYaF2AvgPrjB5e+JtwUaOHIzr1Wtt7Kfci+aBn7l1gB5lXPx/3M+ZNl5aA6
	 A75i/wmIMXQ14eiWleqMS8Yr+Avea73Wh5Derp8lyF+zmcSENq5VcC3iDNrxYSjWGu
	 s2pocfNOMSl7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 14EDA605F8;
	Mon, 14 Dec 2026 17:14:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 75787D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:14:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7120280DEE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:14:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OFOU_qdAyEOD for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:14:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 81E2F80D35
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR9eKMqj; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cjQeieFX
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 81E2F80D35
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:13:59 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBFQV1298057
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:13:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xKGqPXQwGAfdLw75nLUZJRPmF0FOyp/hmOjtue5I8mY=; b=cR9eKMqjYf3XkQ+S
 i7TeP/9wIDiE+edSHHGxdPbuBZUTpZ7yXZFCjdPb14eCcyLadgy29gw43drcAwwr
 mPIeEglYPu8TQHzTtzD1PuurLT890mpSGspWSI40/epoRVTAqDDy1IACeeNYCCXp
 4xBISgz/x7T6b/+OJ1Q1P9zm1TCmWfvjFT2U5R/FO0L+Emd0l6NK+2FJAdYDozet
 Ifl//ORXff2ZXt/+ptn/x+URtQzCaXUILB2IL0lLJdCRFnMfvT0jQ4F7RFYuKBUi
 l0MQz6xmjTB4oq+5ormRFHmnopTSKutk7iZW/NlggCMYk1a8vPRUC3QPC0H+MRMB
 i7+D/Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vskdfy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:13:58 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e2baaf7599so4489991b3a.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268438; x=1797873238;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xKGqPXQwGAfdLw75nLUZJRPmF0FOyp/hmOjtue5I8mY=;
 b=cjQeieFXIFIsuszt/4f3B5+oE4+qgO7bNCL/p+zXhPseH2MVSIseX4E9Qb4qrtUyeh
 mpfH91J5Xa5fxJG8vcOb/8OBfawsZ4tNS2VHGmXzc0EJcOEhOuRtzMab0fHZ3WdrmPIN
 LsidHFxKmuHx2ctN1Mzcyp4iEpufplkflON0RLlGUpstcacSgWO5r99BgG28cBKwrBWc
 dK9e59IjzdXCmsyOUCRs+BzrX+ODIrpMZEi73OgSbZa3atzkAww7rnRUHk56e2sdVBet
 Aht3Tt8R2m1Z5HOT86Y4y4wE+XeNDKD4YzUVLIgSuYE67uFzYXp/4V9+5t3mrHqZCW/W
 UXew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268438; x=1797873238;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xKGqPXQwGAfdLw75nLUZJRPmF0FOyp/hmOjtue5I8mY=;
 b=1N4agpXRoStlb+ko7qnzY8RwBn2fsqFciiAaR2+RyQVnYt6zudnWTxH6zSU2b3MPPi
 NtKvqcFvGRruHI2SEChgzPhmX2RljZANKogq/5FASQ4yN/1M6FRzY/YBV9P9+0ZNe4sZ
 IRX1kktIf8Ji+H6NltziKmSqcJGTBGKr3pCVR7PTn4L0z8vNtMwDlkhGx7PASeiA/hGf
 B3F1bkW8VZoumQwijxIQji7iFEBlfTLEDC5A3228+qHk+FQRFiog3hQzn9BMFLS00lBO
 8Z4YI0pa3i74nh/GgVVAySR4IoxIt7/XB5UroWPFtVW/7EBs3/JiFQ3rxd3qaYLJief1
 L0Kw==
X-Forwarded-Encrypted: i=1;
 AL+hErGNVuPMOLHBE19Pn6/FJ5Ka7jyQlEzRfaFL/beLLHvI32BFs9XtyI6pEEzz0xy4Rlb+B1mqbd0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9tPzn4N3H8sPg9tZO3i6G2OumQwHWIgdgXAKszPXecYNNNDu0U
 g9uysXZpWEHgh8pdqRHfaK/sCbZybeW0V3HNFj/QM+QoC8g4wyStd3nD7RooJKrvG78/vxgprjK
 LNs0crkV8W939d5Iz8bwRuQpehJsr2/nJt5gLw/LnQp2o9bVcdqNvBc5BN3G7/EB2aF3rJIM=
X-Gm-Gg: AZFdTZcfgQzWCBBmuUvcKKJdPohJznkWytbSclclTyM6tfzPBEyqWRK8SLXDv93HB2B
 aUVHUfkz1cM9WxRMnlEeI9LsyNw63DSqPYXmm9qNcwppMYIXa8j/Oqbpdy2sPb2XVns96d+H0m3
 OqE57cAj2mPCf1iX02Gj2SgnDoEW5+NRmoF7eHghuNz+tIpd+v942hxjer68NH08dq7swjPx1pe
 Bdrj6xKARogsssZeyqRZ/0QJ+hzob41+DsMo8GCQEZZGwL3Qpmjepd1hLw6vVX/OZxpbyIBdljy
 kqNA6TBIwz4aRJRdyZV4GehAFBLm+msbFMxSHuvq67DSqMdjfwy6tcOfDtsdPwwDYe1TqudNWck
 fJxcY4aMiT8gUzqT0FZdG8+kscouPAyXVoAveCrVkIOdhEv0Ae0WeflvFKnv5P5Wmpk6L1iZgRs
 v7iBOsP/za
X-Received: by 2002:a05:6a00:a15:b0:8e0:24ac:6e90 with SMTP id
 d2e1a72fcca58-8e98385e0dfmr5988045b3a.16.1797268437810; 
 Mon, 14 Dec 2026 09:13:57 -0800 (PST)
X-Received: by 2002:a05:6a00:a15:b0:8e0:24ac:6e90 with SMTP id
 d2e1a72fcca58-8e98385e0dfmr5988012b3a.16.1797268437256; 
 Mon, 14 Dec 2026 09:13:57 -0800 (PST)
Received: from [192.168.0.6] ([183.82.26.192])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea44c9e6besm4077942b3a.27.2026.12.14.09.13.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 09:13:56 -0800 (PST)
Message-ID: <3c638623-bae5-4578-9396-ec1b8bd1e539@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:43:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/6] fastboot: block: Add device selection syntax
To: David Lechner <dlechner@baylibre.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Tom Rini
 <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Simon Glass
 <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>
References: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
 <20261115-fb_gpt-v3-2-7ddd7ef832f6@oss.qualcomm.com>
 <179510771079.2216103.5715688744743238662.b4-review@b4>
 <179683557608.2113561.5985311394595006790.b4-reply@b4>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <179683557608.2113561.5985311394595006790.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX+NVjMh0bXKVH
 xzH2uZPagQtV56J2pdE0sRDpsBiOSjjzCA5FhrVz/6ATUi9MkbcgusW2HQMees99D/w5tBf1LC7
 cVIF04aIyxdvc1R/2FIfp/g3x7Rcz1E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX4gF/fZ5/Oxx2
 pTOicQkT2BbdngdMk1Jaay9gpgKYPKGwzlghmryO0cf7/2Zq7Eay2LYoDWJgUt5JGGzOdFAnxkT
 w7czTo4FUxfXZYGbb+PRDfMyg6PnOwq6YjzFBP2AyMKJnFWu+TSatRwilGdHYfP0EhLaCIhzPEu
 f/SJHoSq4X2rNgYqI6B/E0JsO8sk+HjdGnUSebM3Yia6JPn4Z3tojJGczoQB4bMev4yBArI3PdW
 p7lggrqneaDxHSqUQzKfok7gGRa4YgdyWp1AQ4NysuXCSqEYtftbnp5vvhNC9MeO0Al0R6i7Atw
 zuH0sAaBPg0LEYJF1HcPMtZ5RVOfxL5u2jBOFaty9bH3HO5Qqtrr52KoXyNcAOx/zBiAfK/g8wG
 FJzRB001Sxwz6wiRyxPOIddXld5UemoHcLY240/Ld9Ghxv07570DzhpumNB8cQARhDUdMvvq2uj
 WAtww2+4AEP6CjTbcTg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2023d6 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=UbBS40COhCD5w9hEC/+/fQ==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=ftQZIgGQcdClNAgTsU8A:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: ZhiVD-xq1L3kbzH7MiZbweiJso6LGYNM
X-Proofpoint-GUID: ZhiVD-xq1L3kbzH7MiZbweiJso6LGYNM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140068
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 12/9/2026 10:29 PM, David Lechner wrote:
> On 2026-11-19 11:01 -0600, David Lechner wrote:
>>> The block backend can only look up partitions by name on the device
>>> set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
>>> than one device on the configured interface cannot flash or erase
>>> partitions on the others.
>>>
>>> Do the same as the MMC backend: look up the name on the default
>>> device first, and if that fails, hand it to
>>> part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
>>> to select a partition by name and "<dev>:<partnum>" to select it by
>>> number, the same syntax used elsewhere in the disk layer. Since
>>> fastboot_block_get_part_info() is shared by flash, erase and getvar,
>>> all of them accept the new forms.
>>>
>>> Example usage:
>>>    fastboot flash 1#boot boot.img  # partition "boot" on device 1
>>>    fastboot erase 1:3              # partition 3 on device 1
>>>    fastboot flash boot boot.img    # partition "boot" on the default device
>>>
>>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>>> ---
>>> Changes in v3:
>>> - Use '#' for name lookup to match the disk layer, instead of ':'
>>> - Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
>>>    as fb_mmc.c does
>>> - Move the NULL check fix to a separate patch
>>> - Mention erase and getvar in the commit message
>>>
>>> Changes in v2:
>>> - Newly created in v2
>>> - Has only device selection syntax related changes
>>> ---
>>>   drivers/fastboot/fb_block.c | 12 ++++++++----
>>>   include/fb_block.h          |  4 ++++
>>>   2 files changed, 12 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
>>> index 16b94b8a0b2..fb0face0429 100644
>>> --- a/drivers/fastboot/fb_block.c
>>> +++ b/drivers/fastboot/fb_block.c
>>> @@ -146,13 +146,17 @@ int fastboot_block_get_part_info(const char *part_name,
>>>   		return -EINVAL;
>>>   	}
>>>   
>>> +	/* First try a partition name on the default device */
>>>   	*dev_desc = blk_get_dev(interface, device);
>>> -	if (!*dev_desc) {
>>> -		fastboot_fail("no such device", response);
>>> -		return -ENODEV;
>>> +	if (*dev_desc) {
>>> +		ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>>> +		if (ret >= 0)
>>> +			return ret;
>>>   	}
>>>   
>>> -	ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>>> +	/* Then try <dev>#<partname> or <dev>:<partnum> */
>>> +	ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
>>> +						   dev_desc, part_info, true);
>> I have been using this patch for some work I am doing and it is quite noisy.
>> part_get_info_by_dev_and_name_or_num() prints for every partition:
>>
>>    ** Bad device specification scsi foo_a **
>>    ** Bad device specification scsi foo_a **
>>    Couldn't find partition scsi foo_a
>>
>> even though everything works fine. Should we only be calling this if e.g. the
>> name contains '#' or ':' to avoid the irrelevant error messages?
>>
>>
>> And second point on the same line of code. Passing true for allow_whole_dev
>> means that "<dev>:0" selects the whole device, not just the first partition.
>> None of the commit message, documentation (patch 6), or code comments mention
>> this. I assume this was intentional so should just be documented.
>>
>> -- 
>> David Lechner <dlechner@baylibre.com>
>>
> I forgot I had made this comment and that this is still outstanding, so I sent a
> patch to "fix" it already. :-)
>
> https://lore.kernel.org/u-boot/20261207-fastboot-multiple-flash-backends-v1-8-611b03ff70e5@baylibre.com/

Sorry, was not able to address the comments for this series and now able 
to address it.

Yes, it makes sense to call part_get_info_by_dev_and_name_or_num only 
when the name contains ":" or "#". Went through your patch and it does 
the job.

Thanks,

Balaji

>
