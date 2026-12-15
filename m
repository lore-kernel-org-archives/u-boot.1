Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F258C606A33C
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e7BBZSz7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldsggH3n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuezCenM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9535608C6;
	Tue, 15 Dec 2026 09:59:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BK03L6wLz31d; Tue, 15 Dec 2026 09:59:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 52B446078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328749;
	b=d3GdFOimmlHtp6MS8GYeHPy1fmA15zj+GFIqCg+RiUco87zWBW+GCeHE6v6FhVzn+nu8
	 y2FDqUGQuDUQpNFVLc5vnmkFT3mfMsVU0XsKI2l/AxFtc9uICd8b/HQmR01EhtqoXflFP
	 NgGUZu6ObPLChyT0V661TCeNSqmz+HGmY4DTQ3Uk0AGod86lgM58uTd29U+kSR8DMfLqd
	 xQuwuE0cdcYYA1vRnYF3tYLcHN4HeVA8P+/lsi8YYhka9WioEeJFJyYNNVGuX053J1tLG
	 v1QO9vM4rHA9qZKAT117LTwlGRKyL1CqLVWwvsVkhUWWFI3c7nE7FS7dagHK+DNGbnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Y2NiM8zIcrsRzUtpQZOYYJ1FneRNs6fAnoCxwMV2lCo=;
	b=ej4ZDJnasR07nzGRyld7ntq4r9wFN0NysvMs1EDcixrL/NFgGTdJstEaQ9QdiwFV9N6S
	 +7Yd8OPCFAhfU0ak/x87YRGuYEvQsPi3qPZfenzbfXIiSUfRtaSwLmnizYsrKMfZx/Ep7
	 2sBOig/RqJjGRaHGP/grjDwmcjUSXEZQg86KylYGLHZVRASA/MGG6+c0V0ogURTuJ+Ejt
	 vhlqo5d7wCSjZcnqacWLN3QKkX1Jjw3egFCg5fDMWMbxXfaed0BLI+RmWQLtKe1BgqJOr
	 gWFQGh60xNhmnJAGxh2yxRaNIN3EZwh1D+l+TMRAHpo7aWMv/eodiTQaTlUtoy7bcog==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328749;
	bh=Y2NiM8zIcrsRzUtpQZOYYJ1FneRNs6fAnoCxwMV2lCo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e7BBZSz73fNyCTK0XbJyUFum4WsjsQLeaOIiZE2cNy3hKpmM3YIAxwXOsfF0Q6NYy
	 v3/E6RsMPz36p8yuN1mkT9eHBO8nKbJEkN2e3jCERr9QJtf5KRUjC9J8vSpx0ZBK/u
	 Jh2mWegF5nuw8iVfzxO0X535UtnuDkPxDMp4yrSq/IoSkskYbvUe5kB1z6hUU2jFQX
	 DFWffq+z90lTgr8OsIe8gDczyvHxjkz0VabZAC5wr6XIexCG4eLZ1FF9GsUEA6Q0h9
	 wOrAUJo8/OlyBErZfUVxubG5HXYXJhu9rDaDnChnOuZ6nnPV9/YttBOCOwjX/SL4cH
	 UmpedPSML1Sng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52B446078F;
	Tue, 15 Dec 2026 09:59:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4305A25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:59:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3DB6D4052C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:58:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yw8Hn2N_DKBr for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:58:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4BBAA40547
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldsggH3n; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=EuezCenM
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4BBAA40547
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:58:40 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF8wFGC3215821
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:58:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Y2NiM8zIcrsRzUtpQZOYYJ1FneRNs6fAnoCxwMV2lCo=; b=ldsggH3nEYl1Wq4m
 9sLRcs00AsIXc2MMd1wMWJ2xNR5QagO8emNXDrj1+s1byXEbD+uRhLHPD7JAVzLB
 8RMrWLetUSScdr4M0XzvXGSc4haDJYv4umxkPHf5ACc1juHQ89jGS/ioBLsnvgQe
 DCiP+fVKNHGkIS1Ztpygns4BmpLI6BDP3kf8cTqBspSoGV5iKToBCXGQdtbGsL1X
 H3cocHy5nualEzR0pr5Q7pXv6z4Cl+leuDzHkBpQUxVKkXzKnSsgVEj6O96zqXKS
 cSvqrYN8BPDCdM2jBtC8VTJuLs6yOQz8SnoqDP7iqHood5pB/bdJKTfsNQVfXXTy
 nVdP+g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtmef-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:58:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b4092b645aso615368a91.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328720; x=1797933520;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Y2NiM8zIcrsRzUtpQZOYYJ1FneRNs6fAnoCxwMV2lCo=;
 b=EuezCenMfN9Ar+8/h/s18ahn4NfYocxUmSqzMxaoQlzuUc+PmZSaxoRxRh5cuf+Mfh
 e1v1XH2wj5aBXTmMJRLqfJZg3pnYpkNLV2z6rY5p1J/r82tbJ5eKEdJoU9VZxcS8/kIE
 63HWsnfyphVNml/ynUgW6ayLVyWWuOVQ/N5MeTWX/zj9izAIcm6mXZWzDY8rad2RZMJ/
 /818tr6MELMLQm08dbEy/fLhHKrSXlPd3HMjtba4R3BgTNWc/alAbo7vNFIpAUHL9YZY
 MLzjVo5nc+cn7ABFvtne+RyU8+fPyv2jsWa+YZUv7iscr/ATTeb/f8WqQd/CXp4qZFof
 Dtqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328720; x=1797933520;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y2NiM8zIcrsRzUtpQZOYYJ1FneRNs6fAnoCxwMV2lCo=;
 b=A//QsBBwQClJHJMWrk3NwFf3P86ze19Y/CodKZQY4y3DueOvYEs48ZB1UJBJeGZeBD
 tetyJaym0YCQOQX2ujM7O7856prx7SyRaOBB2AR1ECD/aTsDYxzuvrFLzmopkpskK9o8
 ab4vF5vVfeuqMe8cCxdOb9MILO15MWHuZk7PdZ1lB/lpCrL/FFT5H6wGOjjOdvRPX6Ga
 IvFqKSDwjTnFNJms9HfV0XiW8tKq5MrwByCMGuwNjsKvoL5n2YtsE85goIAKgagP1L1m
 I/40TilCG/8eRd0e8YopprgTRHEil5bOSvMbbTOZ2hAZMnspaQGJpnNKcrrGiUlzy3wh
 vzFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGld/KglM+wLzfxw7h26cNwaEp3cYzmUFzRS0JIsaRTrbxvlbj4FKOiopLA7xy8xbzBD2BwxdM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF8Yrfdo49p9BblDbspGRA9zCPCdhhP3NyzRCDCvBpMpRZjoyVD
 /g1RjlAnzRKmyo/cIgRruBkFgTrqvUdnk+taToRg3zyFKPLvk0eIFSEbIawAd3HVrHrChvBVhnO
 iai4GAZNLlD95kxSCoLv94D7rxggz/qbW2b9QgU0GS08lCaEn0UD8uKIVyYt9PJRJfxDOCUU=
X-Gm-Gg: AZFdTZezZ2zci2uLXQDnuOGohzNB6UPmJqkf8oIDcyfjTcPxCsHs1dWL68fVtt7EE2t
 ngry05+5ZEwLH8P4Gd1rfDP+mwr7XuSQ5Of8Y5uMNATDIZ6ZCLi3GtUCFOGtJ5UknajglEsmxqj
 0V0hEqYDvEnrLvEq6whbGVNro7eDehbhitFeqeXHo3EBygnldMdKRDD5hvmRoe8tXbtPiWKEAyV
 4csBhnRRrUXB/8mkAZtrygQGzwyDOp+0/D18DSthaHAfahMpz4T+uRHlAEBgv7xuf3zQJy4EJvC
 Exl68kFlrBGqHCVym1dTvNgr/wmv2TZ/zaFVcY+03LqD7BqUvfEsNg7Ecq1Fsb1jhu86m1ea7S/
 X3/pdnF41N3Aeegbqiq/OlpuYwkw/k4gTOqZzdYKKldamWI2v5It5GiYDAY9oP1wmGbkuJsD0rK
 D9hEdIoX79
X-Received: by 2002:a17:90b:4c8b:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b93139a6d1mr1645014a91.37.1797328719629; 
 Tue, 15 Dec 2026 01:58:39 -0800 (PST)
X-Received: by 2002:a17:90b:4c8b:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b93139a6d1mr1644992a91.37.1797328719029; 
 Tue, 15 Dec 2026 01:58:39 -0800 (PST)
Received: from [10.151.41.0] ([202.46.23.19]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b93531975csm3027767a91.15.2026.12.15.01.58.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:58:38 -0800 (PST)
Message-ID: <5312b6ed-d809-4d27-9d2f-5189a2f0cc9f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:28:31 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/7] fastboot: block: Add device selection syntax
To: David Lechner <dlechner@baylibre.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Simon Glass
 <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 Pengpeng Hou <pengpeng@iscas.ac.cn>
References: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
 <20261214-fb_gpt-v4-2-645c4b448c2b@oss.qualcomm.com>
 <71b7463e-9319-44c1-8c3d-d70573d9b0a0@baylibre.com>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <71b7463e-9319-44c1-8c3d-d70573d9b0a0@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX2l2TpApb5Ile
 tjb6wCb3roDDU4Wh0rhOKbrZOhVuzsN+lEp8Z00SQZ9O6v4ZrsIPRx9mNT1d2P0+Qyw4vJ5yx1u
 ApLTh39El1HDX1Ht3DH6KhJuXnhVODo=
X-Proofpoint-ORIG-GUID: jXPj1xn_DPZ92FNnhBA01vCO1S2E73LQ
X-Proofpoint-GUID: jXPj1xn_DPZ92FNnhBA01vCO1S2E73LQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX/d9jF/iuYdi+
 q2nXyt4K5pigUkcx+7IXb1gd6fUb6Gecwz0cAEh9rdqnBfdcyKtO4YRvqAohbieECs2tp2fa5Ob
 6KDt9FbdNrGFlum+M2yGXhMhjen+rXC+5pHrSDmgHQW+6QwAp8Z9c9A4xHPS7YwOqQCqiYLjLNr
 qpZ6081riLhod4jILSIklqid1xz1JxLOTeWOQoB1poULaxF2cMm+brus/oLrp0tdWs6EjNM2v3z
 ykkJkQkmRxTK7xtaJMED2g/22ymdOT9HGjXmDDWuCwzBYE0HkMI2z4ZrFj3x03HslnR/9J64MSf
 gljePU9yCc7TtfzgQc61sop7SdH+yf/SE5CvckBi2W+gTMwEZ6Y3qCW6h3g1RwA2f3Lowp9ezos
 ZG6xqzAHIDAuAY+YdiEHFV1OYPlH5aLuehriCuAM8fg6/d8/ojf3QlKNEi+zRNbbzYY6CwuYINf
 SiYYhEJjyd3bNS7A06A==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210f50 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IpJZQVW2AAAA:8
 a=6kSOunBDa_m1Ha4EMAQA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150039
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 12/15/2026 4:52 AM, David Lechner wrote:
> On 12/14/26 11:07 AM, Balaji Selvanathan wrote:
>> The block backend can only look up partitions by name on the device
>> set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
>> than one device on the configured interface cannot flash or erase
>> partitions on the others.
>>
>> Do the same as the MMC backend: look up the name on the default
>> device first, and if that fails, hand it to
>> part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
>> to select a partition by name and "<dev>:<partnum>" to select it by
>> number, the same syntax used elsewhere in the disk layer. As in the
>> MMC backend, allow_whole_dev is set, so "<dev>:0" selects the whole
>> device. Since fastboot_block_get_part_info() is shared by flash, erase
>> and getvar, all of them accept the new forms.
>>
>> A "<dev>.<hwpart>" name leaves the device on that hardware partition.
>> Switch the default device back to hardware partition 0 before using it,
>> so that a later plain name is not looked up on an eMMC boot partition
>> selected by an earlier command.
>>
>> Example usage:
>>    fastboot flash 1#boot boot.img  # partition "boot" on device 1
>>    fastboot erase 1:3              # partition 3 on device 1
>>    fastboot erase 1.1:0            # all of hardware partition 1 of device 1
>>    fastboot flash boot boot.img    # partition "boot" on the default device
>>
>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - Switch the default device back to hardware partition 0 before the
>>    lookup
>> - Document that "<dev>:0" selects the whole device
>>
>> Changes in v3:
>> - Use '#' for name lookup to match the disk layer, instead of ':'
>> - Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
>>    as fb_mmc.c does
>> - Move the NULL check fix to a separate patch
>> - Mention erase and getvar in the commit message
>>
>> Changes in v2:
>> - Newly created in v2
>> - Has only device selection syntax related changes
>> ---
>>   drivers/fastboot/fb_block.c | 38 +++++++++++++++++++++++++++++++++-----
>>   include/fb_block.h          |  6 ++++++
>>   2 files changed, 39 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
>> index 16b94b8a0b2..9607bbfee65 100644
>> --- a/drivers/fastboot/fb_block.c
>> +++ b/drivers/fastboot/fb_block.c
>> @@ -124,6 +124,30 @@ static lbaint_t fb_block_sparse_reserve(struct sparse_storage *info,
>>   	return blkcnt;
>>   }
>>   
>> +/**
>> + * fb_block_get_default_dev() - Get the default device on hardware partition 0
>> + *
>> + * A "<dev>.<hwpart>" name leaves the device on that hardware partition, so
>> + * switch back to hardware partition 0 before using the default device.
>> + *
>> + * @interface: Block interface name
>> + * @device: Device number
>> + * Return: block device, or NULL on error
>> + */
>> +static struct blk_desc *fb_block_get_default_dev(const char *interface,
>> +						 int device)
>> +{
>> +	struct blk_desc *desc = blk_get_dev(interface, device);
>> +
>> +	if (desc && desc->hwpart) {
>> +		if (blk_dselect_hwpart(desc, 0))
>> +			return NULL;
>> +		part_init(desc);
>> +	}
>> +
>> +	return desc;
>> +}
>> +
>>   int fastboot_block_get_part_info(const char *part_name,
>>   				 struct blk_desc **dev_desc,
>>   				 struct disk_partition *part_info,
>> @@ -146,13 +170,17 @@ int fastboot_block_get_part_info(const char *part_name,
>>   		return -EINVAL;
>>   	}
>>   
>> -	*dev_desc = blk_get_dev(interface, device);
>> -	if (!*dev_desc) {
>> -		fastboot_fail("no such device", response);
>> -		return -ENODEV;
>> +	/* First try a partition name on the default device */
>> +	*dev_desc = fb_block_get_default_dev(interface, device);
> Sorry, I think my v3 comment about hwpart was wrong after looking at this
> again. blk_get_dev() already selects hardware partition 0 (it calls
> get_dev_hwpart(ifname, dev, 0)), so the default device is never left on a
> boot partition, and the desc->hwpart branch in fb_block_get_default_dev()
> can never run. Please double-check this and if correct, we can drop
> fb_block_get_default_dev() and the commit message paragraph about it, and
> use blk_get_dev() directly here and in patch 5.

Checked it, blk_get_dev() already selects hardware partition 0. So 
reverted to using blk_get_dev() in v5: 
http://lore.kernel.org/u-boot/20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com/

Regards,

Balaji

>
>
>> +	if (*dev_desc) {
>> +		ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>> +		if (ret >= 0)
>> +			return ret;
>>   	}
>>   
>> -	ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>> +	/* Then try <dev>#<partname> or <dev>:<partnum> */
>> +	ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
>> +						   dev_desc, part_info, true);
>>   	if (ret < 0)
>>   		fastboot_fail("failed to get partition info", response);
>>   
>> diff --git a/include/fb_block.h b/include/fb_block.h
>> index 189c708e2f0..8bbe58d4ff9 100644
>> --- a/include/fb_block.h
>> +++ b/include/fb_block.h
>> @@ -12,6 +12,12 @@ struct disk_partition;
>>   /**
>>    * fastboot_block_get_part_info() - Lookup block partition by name
>>    *
>> + * The partition is first looked up by name on the default device. If that
>> + * fails, @part_name is parsed as "<dev>#<partname>" or "<dev>:<partnum>",
>> + * as done by part_get_info_by_dev_and_name_or_num(). "<dev>:0" selects the
>> + * whole device. The default device is switched back to hardware partition 0
>> + * before the lookup.
>> + *
>>    * @part_name: Named partition to lookup
>>    * @dev_desc: Pointer to returned blk_desc pointer
>>    * @part_info: Pointer to returned struct disk_partition
>>
