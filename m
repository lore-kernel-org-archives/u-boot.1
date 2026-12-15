Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32C3606A32C
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H1OkWbou;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvEThBfq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLMQ1FO7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 35F0380897;
	Tue, 15 Dec 2026 09:56:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w8vDshgHdX85; Tue, 15 Dec 2026 09:56:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 152FA8083A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328611;
	b=e5iV1Mccs5qIHQu4UnD7bLPhWGPNd1mJ+E3UEDKNU7dyvi+UFv6U30Pzgb89p8f7uyST
	 p6sbvva0azVzZaJI80P14ry0QVzgzb5kyAaNlvk/+eSjNlydFhGMp78kKALOEAu/afCIy
	 aTBjq+jAPrSDg60nbc3advNHe2Io8BDX334XW7ioLOtuA0i5AB8oBTHP8bwDYXuUu0wSs
	 GUWNcUjtKXVIwfZpKeJG1autNByX7L6+2lUwbMXQ7d9Q1Pde9pLtX0OYpHsjFrebG1c3t
	 KCj6rpUtlFKMLdM0GXli9cXJkHjI0SSjsEIHPr3M2TEWWLcglfi7JEBQcokwK2xrL6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328611;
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
	bh=yptetCzJdfMEDccHWkSdISXg1XUMvCOl6Xu+5Urlhc8=;
	b=VBmFcEZ8FDxRYsTKiPWGJi01a7gheC1TLU7FznPUbDIDArYRI+/dig7B6u8eVUVg/7/I
	 PEaBODetaX8Tnw+M18ndg5pFZMaD20bfm6gfQWLnwdUvaaCO5fF1lqTlfbfEsZiwjhS1l
	 I1+idGmNljfwy4hzHeDlERFYfpSZe+Zk6zww/dOXL5zc+N71SilmlGNnrhsxOsSJgoopg
	 QAtt3Lkpg/OaBLzhetSEmH4RWsdYO4I7nhZpxkg3HHsbK8gFawCHzlkxstKVZgdlLbf5y
	 GfWXoWsV+FvpMqR2Cp1QZdgWgcalf3tijj21/MCN9mY8oJtpzO4yp4CUMNzk4WnJXyw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328611;
	bh=yptetCzJdfMEDccHWkSdISXg1XUMvCOl6Xu+5Urlhc8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H1OkWbousiX8nQlE0IJMqAwZiy1WtOgzE/WHHnL/TRKmCP/PYNRDKgQkNFi6wmSu0
	 z1FKA3vCKXL6ZpD3wlyWB0WC2yMuzsgLAk+VIUnoTn6fBzRl9IpFKuWBnpVl3Ulsx4
	 ycQJxmD/NFZ7lbIY8qAZOj6ymdSXQbiqCyYa1F3Ahlsb5nYfI4ovBGOInwwAPs6J5+
	 oGfG+ssUztVKO/StI6j1lhBwclzPmxxW8YowUB0DMlFLjkKCi0ul7YgEAyIiIadzdx
	 0dmVWmh/WgmilS89LPAVC9mzDKGrG0m6FceAlkvagFKg19RWR8HXfFRcU+IQr57sfR
	 EVQApqaq6cxbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 152FA8083A;
	Tue, 15 Dec 2026 09:56:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 55B60D3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:56:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3BF5C40680
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:56:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MiTp6YlTx9se for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:56:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 44D2240663
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvEThBfq; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=TLMQ1FO7
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 44D2240663
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:56:47 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF9NwfT3215851
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yptetCzJdfMEDccHWkSdISXg1XUMvCOl6Xu+5Urlhc8=; b=QvEThBfqbcqv4h70
 1sdHgc5O4pWDSNSMZH22DU+u2uvGSUswlpr3YvcdS7obBf3J948udvHfyev9lhUC
 obu+jzEuXVKnMcT1OvUMGJQWgFvvbm1CZ+oaDzg5PY8RoVTLmdorlx1fgwBNntY0
 NqHw739ANeW70MGIYB32fPfm6sqQ0kGdTURS+J5A5Qjpe7seGbMwLLM3VK3VJC1N
 zyrD3mK4jjjkUqepm+83PbJ/c56ohskKPYEddWLsjZeGNNEon4hZORbgNw9rWt8y
 x+i9CbcrZQ/ZWl0XQIOpNaWwO0imjcVFgn/fd17HiA57TyNlDoTe/K9t4GtmHtGA
 U1uNzQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtm41-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:56:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b4139b7abcso548938a91.3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328607; x=1797933407;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yptetCzJdfMEDccHWkSdISXg1XUMvCOl6Xu+5Urlhc8=;
 b=TLMQ1FO7Af5AXa9sprS5+87gwR1lUYQc3XcRqpLK+rCSjOdW58SUG0BIgjF+BSmfqO
 Pdrp5Mbxk5yF+v9sT+8mIp2DJuy9kpFxb3k5E2/YRZsI7AilmyNO3p9b4bFrYE+hXWY7
 kOYJz19XAWXl8zewaqCymiptKvpMaXZH0jjmN1tRsAbCy0OrAtui0RxiM3GescI9+wRD
 qCIqMUQt5zX5yfqXaB/RLXrjyXcy19l444GMv1sIv6r4QCWQOGJl0hdSYdvRmL3Djzxx
 jfL6R4mlgHppzRpigYbfv+5V3nFWbpdNtQPyIfHcNb8oXNIM3wEmYHT8xncc59s+fbPl
 E3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328607; x=1797933407;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yptetCzJdfMEDccHWkSdISXg1XUMvCOl6Xu+5Urlhc8=;
 b=b1Qc5j/XxNRMbFXfYaVJqGeLOs1dUhjtVEuA+caqf0VAJHOeWtUzYuj3B04JXAZwHl
 wDga2XY1kxO+nK6LX06opc1VQruRfisNj9Is7KWq8Wod3HXt0UmWxQKWqtrE18HplAZx
 g73SD7eC1e/w52rxhcXsQhdg9iT130BUx5LdKIY9JwnsDyLvhetK04A5Z0qvFSJGpTfF
 YY3xUb6zKZTFb4jcbsNG/mO2Ag8K21gdlbk1f3I05c1VKRnZVsMaEYQvT0mvun7zQkrA
 QTzH0hv6Yj9JGXWbE2JZifOiwgaJ6sKw8jtBGFQLjeuqHw/L4WvqOSoQ1k7asROqfjl6
 1EHA==
X-Forwarded-Encrypted: i=1;
 AL+hErECmSxIuM2udE22h4A+zRr08+iEcuzuMEgcVx6RJhcfeNDXftwar5Ot3dtY5BppgLHTmDwj2nY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGGHbhZ7VUj2qJ0n6ig6et8uR0Nv72dcK+hN4ChYxOrbiZNpBL3
 LQsrGb6i+kgx5hKLiTtNlKZ9qmdspPguf4nxzRt5LjlhlWmksvNlAsg2btZibZoYY6dHvfTk8Ye
 oJn+RwthfktbN+F4udHaMbefKWrOQCVCAyeEs7pG55hCQjP77ah+DAODDzvOh5g+NCRfMcPA=
X-Gm-Gg: AZFdTZdrm2vcKQERzQOLFWc5fLXZGVsOeQ8u7DyGhKzvW8frEru1WlNwu5m3aFO9+Pw
 KdV2OePGdJaHpOCdP5ZI79IgO5xwCkqJVBYaPZswST3w5BHcZN6QqI7IV0KjqAgIE74prSWOuTm
 N435SKVOkDXfyERD+iFgjQYH+m/OzGYWejEYI0I3Tx8DeGrVFsTw0WRAfr5SenXXlCbJYzu8Tsq
 2q3SsCznxjdYhdiTWFBzvzh+XVN+GyG/pJEHiirigWAm2tlHGoO+Q4IMJF/W3V0UKl2aPU402FH
 DcHnTPPfM9CpyZMUXdU/iOpS5i2hNMg4ihAqtQxtigG8pvo7Wh5DdgfdpFupzrkSXL4y1R/4vza
 HPk7Zk5/FXw5tc7md0urBL4iSzDHWt+UxUR6XJfY0rFV+/57R/KEmKhGVFoYVwlpdK08THBoI7o
 CucSfMaPtz
X-Received: by 2002:a17:90b:44:b0:3a7:250:333e with SMTP id
 98e67ed59e1d1-3b931359fb8mr1547213a91.11.1797328606489; 
 Tue, 15 Dec 2026 01:56:46 -0800 (PST)
X-Received: by 2002:a17:90b:44:b0:3a7:250:333e with SMTP id
 98e67ed59e1d1-3b931359fb8mr1547183a91.11.1797328605916; 
 Tue, 15 Dec 2026 01:56:45 -0800 (PST)
Received: from [10.151.41.0] ([202.46.23.19]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8ac8sm1539503b3a.23.2026.12.15.01.56.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:56:45 -0800 (PST)
Message-ID: <5cda2c01-3e01-42a8-a854-b2202120e2f0@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:26:37 +0530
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
 <3c638623-bae5-4578-9396-ec1b8bd1e539@oss.qualcomm.com>
 <192aa4d3-24c8-46fc-bebe-28061c2e3ef3@baylibre.com>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <192aa4d3-24c8-46fc-bebe-28061c2e3ef3@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX7fT4HHIFsf1V
 YRCnRIdnyftMlgXKnKhvN6kkl9qI29YuI1H450WQXXuJ9Rlc6UV4T5cmYuC5OpwtmK0mvqDNst0
 HOB9JveUmZSV7bf1yY59AQojbb9PReQ=
X-Proofpoint-ORIG-GUID: reC9nY5OUucwAmrORgFiKGBFQU6rG073
X-Proofpoint-GUID: reC9nY5OUucwAmrORgFiKGBFQU6rG073
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX+IUclauwmu1p
 yrsBI1epDe7yBKu5wB5tDco6V+pDUU++ICmcRDnt9TbizLzu3r87Ie8W4Cucf4NPBjYIg8iEsWb
 sYhRSpAfwjBgs/skn19IgEpGmlEnMGPOBbivjlgNvtodNzFkz3niHtriD3ortdYisyoaXhaMl+0
 3iYRJOU/+AtAAEzeu9lAbN/mewtzO3kIJZZW1mRZNRxtSu5QTQMmQAw6NeXHTyvQ1CZLATiQetA
 nineSK9xOlafDs+hTSXMjHmxZ1/U4ZHPsV7vVnYJBVSDwobIMqUuLluv0j/i33OSYKK3oSZGb8H
 2ufzSUNwm7RcJ5Z4iG1joGpQ4b2hXRxuWepCH27z7GACjYQHkI5XXMNmWvII6wohcTfa4PIzYMr
 jKU87+jmRRW97Ej5nbWTioGVtyVfa1pOQzAoJCvn/fDg662sXPXn8NkkP8wKXtWvcX+HHnrZnim
 acFpNV6GLOtF3zABcoQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210edf cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=yU71rrodZy3RFoMF9l8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=IawgGOuG5U0WyFbmm1f5:22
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

On 12/15/2026 3:08 AM, David Lechner wrote:
> On 12/14/26 11:13 AM, Balaji Selvanathan wrote:
>> Hi David,
>>
>> On 12/9/2026 10:29 PM, David Lechner wrote:
>>> On 2026-11-19 11:01 -0600, David Lechner wrote:
>>>>> The block backend can only look up partitions by name on the device
>>>>> set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
>>>>> than one device on the configured interface cannot flash or erase
>>>>> partitions on the others.
>>>>>
>>>>> Do the same as the MMC backend: look up the name on the default
>>>>> device first, and if that fails, hand it to
>>>>> part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
>>>>> to select a partition by name and "<dev>:<partnum>" to select it by
>>>>> number, the same syntax used elsewhere in the disk layer. Since
>>>>> fastboot_block_get_part_info() is shared by flash, erase and getvar,
>>>>> all of them accept the new forms.
>>>>>
>>>>> Example usage:
>>>>>     fastboot flash 1#boot boot.img  # partition "boot" on device 1
>>>>>     fastboot erase 1:3              # partition 3 on device 1
>>>>>     fastboot flash boot boot.img    # partition "boot" on the default device
>>>>>
>>>>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>>>>> ---
>>>>> Changes in v3:
>>>>> - Use '#' for name lookup to match the disk layer, instead of ':'
>>>>> - Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
>>>>>     as fb_mmc.c does
>>>>> - Move the NULL check fix to a separate patch
>>>>> - Mention erase and getvar in the commit message
>>>>>
>>>>> Changes in v2:
>>>>> - Newly created in v2
>>>>> - Has only device selection syntax related changes
>>>>> ---
>>>>>    drivers/fastboot/fb_block.c | 12 ++++++++----
>>>>>    include/fb_block.h          |  4 ++++
>>>>>    2 files changed, 12 insertions(+), 4 deletions(-)
>>>>>
>>>>> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
>>>>> index 16b94b8a0b2..fb0face0429 100644
>>>>> --- a/drivers/fastboot/fb_block.c
>>>>> +++ b/drivers/fastboot/fb_block.c
>>>>> @@ -146,13 +146,17 @@ int fastboot_block_get_part_info(const char *part_name,
>>>>>            return -EINVAL;
>>>>>        }
>>>>>    +    /* First try a partition name on the default device */
>>>>>        *dev_desc = blk_get_dev(interface, device);
>>>>> -    if (!*dev_desc) {
>>>>> -        fastboot_fail("no such device", response);
>>>>> -        return -ENODEV;
>>>>> +    if (*dev_desc) {
>>>>> +        ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>>>>> +        if (ret >= 0)
>>>>> +            return ret;
>>>>>        }
>>>>>    -    ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>>>>> +    /* Then try <dev>#<partname> or <dev>:<partnum> */
>>>>> +    ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
>>>>> +                           dev_desc, part_info, true);
>>>> I have been using this patch for some work I am doing and it is quite noisy.
>>>> part_get_info_by_dev_and_name_or_num() prints for every partition:
>>>>
>>>>     ** Bad device specification scsi foo_a **
>>>>     ** Bad device specification scsi foo_a **
>>>>     Couldn't find partition scsi foo_a
>>>>
>>>> even though everything works fine. Should we only be calling this if e.g. the
>>>> name contains '#' or ':' to avoid the irrelevant error messages?
>>>>
>>>>
>>>> And second point on the same line of code. Passing true for allow_whole_dev
>>>> means that "<dev>:0" selects the whole device, not just the first partition.
>>>> None of the commit message, documentation (patch 6), or code comments mention
>>>> this. I assume this was intentional so should just be documented.
>>>>
>>>> -- 
>>>> David Lechner <dlechner@baylibre.com>
>>>>
>>> I forgot I had made this comment and that this is still outstanding, so I sent a
>>> patch to "fix" it already. :-)
>>>
>>> https://lore.kernel.org/u-boot/20261207-fastboot-multiple-flash-backends-v1-8-611b03ff70e5@baylibre.com/
>> Sorry, was not able to address the comments for this series and now able to address it.
>>
>> Yes, it makes sense to call part_get_info_by_dev_and_name_or_num only when the name contains ":" or "#". Went through your patch and it does the job.
>>
>> Thanks,
>>
>> Balaji
>>
>
> I should have been more clear with my last reply. I meant that you should
> fix up your patch so that my patch is not needed on top of it.

Understood, pls find v5 here which incorporates fastboot_is_dev_spec: 
https://lore.kernel.org/u-boot/20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com/;

I left fb_mmc.c alone. The MMC noise was there before this series, and 
your patch also changes MMC behaviour: "-" no longer selects 
$bootdevice, and a device like "a" or "a.1" needs a ':'. I think that is 
better explained in your series. With v5, your patch only needs the 
fb_mmc.c hunk and its test, using the helper as is. If you'd rather I 
took the MMC part as well, I can add it as a separate patch.

Regards,

Balaji

