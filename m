Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24ECC606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 04:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kLosF7Av;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fJby7D9q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G6FaSJ+J
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D469870EA;
	Thu,  3 Dec 2026 04:07:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ajt7mqzAeAmV; Thu,  3 Dec 2026 04:07:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B046B870E6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796270837;
	b=GznjBgLC5vTl3mtk/t0b28P9ZiV7mHbQvFZfSAgTcaVC+97RmbdUHzweQ8bj1iXsdWIe
	 T3Dpl0QkuYL0du9qxgjvopB1s2IpIRnN7aMkDma6KViX4YkjOkNauKh71RX4GiuXwuF1f
	 qNFqq0xMGK/TtEudYQhf4hPdXAC/pLwZ3LZm1VGOnRXR8cET/L0o1pBjg/RCjULQjvny/
	 5G9E6kv//+9CxQk7Lbq1rnLMFCZjC5ssS8hCoGdcJIAE5ANfFNvayIom1avESKQSkfZ3I
	 lbvit4KRLLw3Cco6uVWyzIiC+LuV0e517zrdgPXS07MN1u0cOi7anPv5/KWlWEJr3TA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796270837;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EvtTTKngg+iKXiPdHksMQ6MBtzuXJB07GYnBLtU6WBM=;
	b=VfHIrGKd/oj8YVegifw8RmJGmGCiaXbhgPZ+2BEYOdJRg1LMg0CrU/WCpqsIKYMyWOZO
	 2abuhs74aFBEnugI36a2rnL349VVTc/+WjV82j87+sJssjIXRwkGi2HLxhdunOchjfwrK
	 6dx5bCsQJrY6mTP6TSYmVl9OKQOfegJbQWr+YbPiCMKi99NXHGijlDtVoifu2/IGjrQ2u
	 uQrV5JRNQhEjJrwcSQ0O0+lIXXCUZk2WBKk60mE/Sprx+due7jEBmh+80SzNUkNV/BMGz
	 dbKZXW+EUOdAdeikYuiM3kYDFV/RmTz0NpPQ+j3FWDvuG+8gFDXSMLOJbB1tI2QzE7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796270837;
	bh=EvtTTKngg+iKXiPdHksMQ6MBtzuXJB07GYnBLtU6WBM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kLosF7AvgKK3noK+ceSLXgiyeVrXpj6PElUGgxIQGc94z8zz6raPNqsJKVswx5GXi
	 I/d37YVoXfO8Lvg3+oXlHI+gzNVXuQeKmQcVpAzOURr0kYc6VsjIqODuX+bu3EieMG
	 drYKS0RbqFPGHJnXibyPgedyHTzhYIO5qyJ0tp+gmUqcIskAQvbF/GeeYf1VpTWPRZ
	 6RXQMvzcA5IecBamh9N/86gzg7cfBlgEXq9+WrE/uzxwLAYKlyyOPQa1YCcMCH4C7g
	 KBAh6RLXEn2gyGo1XEf3PFgSDVc3ZO8JIyE9ZSNp5HkMqZil/f09/F9P73G6BtON6r
	 QFsWvaHlAqQqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B046B870E6;
	Thu,  3 Dec 2026 04:07:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 00EBF2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:07:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E2CF2400DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:07:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wEPUG0M8pxhB for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 04:07:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E51544009D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=fJby7D9q; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=G6FaSJ+J
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E51544009D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 04:07:12 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B335vTj1713161
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 04:07:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EvtTTKngg+iKXiPdHksMQ6MBtzuXJB07GYnBLtU6WBM=; b=fJby7D9qPEPPsASB
 G5S+gY9hxInqUyxl9ql4ftVgVW1n2gMI/Kk4fC8ZikqB4+ieKVRL1dhMFpD0GPqG
 RW/FtpPbdqohWskC8f7Ysdg8Jk3bcmTQ7Khdn1bWG6fXfvcpsyNOuU1oSFQ4rszw
 fAYhvzw9ymdJK8J3KGoY3wS9sf6smd23XXFwvTP0O09zWcBMZbH9l8CgXQ1AN4Em
 9lNsJZwz8We8WsorBG15UH5AdPMywdidSFQayzKtSbE8B2pftNgkzZ6G7ZRfYSZ4
 uYFIgyyOEXovfrP9NxwrshtWKDJS2qoc/qTynO4UeJ16ajg/oDRxCSh/rcCrpXAZ
 kMUe3Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx42rd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 04:07:12 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b592e9841bso15814757c88.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 20:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796270832; x=1796875632;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EvtTTKngg+iKXiPdHksMQ6MBtzuXJB07GYnBLtU6WBM=;
 b=G6FaSJ+JmQd1NZmD0jvkLw8aiYBxEG81/JFTsRqw0pVn9RFu8O4T0KNVTkEi2yLMo/
 /DPq70rYAzy92fL/cUoljQm/9L2i86aaVT4TNQwUCduWP7YJK93L+uXPVAJcdkeJ1/9E
 1trBkJDZ8l6r9Hg08QyeZOG9Y1tiHI8q4p/JZ7y7LPMzlH/SQ3XgOU/nU1w/BLsfGg32
 irGk5x4rnUh6Yl8hyj+8waJRCATiXCzyGQrzP6HhnY1veBCLScHRU49/tlIG41QXwGNQ
 YbyL9abvCpcn02zSg7XV++2sbPeFkJ9Vq6upl0gu2dOvCLPvaPw02HmqQ6Bk0QXUwnfW
 86mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796270832; x=1796875632;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EvtTTKngg+iKXiPdHksMQ6MBtzuXJB07GYnBLtU6WBM=;
 b=WrB4hSSTfHMyOmJSj0VKVXPumPAqBBAWys1yPpVAzPnpoUheK3YTKD1GaZ+lzwqpSH
 ete1Zhf9Z4BwHClno9D0j8pD+29LFyF9mwIhmEN8EFMmf9tpxXsvdSKHQg2sLBI+HmmZ
 b0F/SoWPD3sAXg6s4+I4PFudGhVDCzO4VnqsfnGO797YdUDqurzEhJgSkqrN4KcovyAY
 nPlLHlPc/TJ6TioEk8GxEgqMxLii+CfNZTcoI33og/XWTeLQ8SRnWFCpuMj2ffkoJLmE
 7l89bA8xeP25ypkFE1dP4UKgVjepfjPvbDZwvdssZBKLp2MOqUusRTP9Aw7jlUDPVLq/
 NX0Q==
X-Gm-Message-State: APuU4Z+rIkhyvqrAX8O5wywlzClNAbGZzZsRyP0QxIaTIrfDDFBSO9Sb
 t2U9UbWfKfLQ8Ahriv3TMhR+YuPpnm838Zcz5D5y2cXbADed6mkoRzlOTyVWUXYl9PRfEivDzPC
 RCMDAmvC/wluetpPPNQcTgjP8Lr16MCu0rPlkoH01EBzS1zQRc0YrhIgKTacdSLz6TCDULA4=
X-Gm-Gg: AZFdTZcOu3tt+UbUNEA1bO8K+74OxhGH/ONm6AeGlTdp7eu70X/lB+x5KisUw5u+tYu
 JDhZL0yoL6Af16D4rj69m6bYM2AimQSsgOKEP2qsfD4ZtCgqsoeV1PbjHbwh+dN4bZcHlCiA3kI
 gluFoKJBI5X5O2aI7hbVI0KW6eFgsX9rWz6/1OUkoiLCUylLhbNBMWterJFjA4EAK3G2n+OVs3Y
 UTGtElLvkLtA6g9PwL56oBqr3JqqCWww1kELlhQH3SwxDoesWdmNuXRT72joqyTp56EhzYr0hKK
 Kr5BDKarBnOtVSfyOqq5VRGfOU2VPOxD+GddAzRfaTJIauXOyojRyD3RUneXtpUvkHKc4oiT696
 g1N6JOss932L1IbzrYcdyl5fEbAQypmnpDDWPZuKsx3OtUuzgoTr/ZFE+VP7JpNTWVL9HVgR60T
 LLwphgqwsc
X-Received: by 2002:a05:701b:2902:b0:1b5:8a69:cc65 with SMTP id
 a92af1059eb24-1b58a69efddmr22836501c88.4.1796270831408; 
 Wed, 02 Dec 2026 20:07:11 -0800 (PST)
X-Received: by 2002:a05:701b:2902:b0:1b5:8a69:cc65 with SMTP id
 a92af1059eb24-1b58a69efddmr22836486c88.4.1796270830674; 
 Wed, 02 Dec 2026 20:07:10 -0800 (PST)
Received: from [10.151.41.10] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5567ff27bsm116249363c88.6.2026.12.02.20.07.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 20:07:10 -0800 (PST)
Message-ID: <b1756f55-9608-4e4b-863b-2042b67b9d56@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 09:36:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
To: David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>
References: <20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com>
 <179625002633.3586051.4169591219116489201.b4-reply@b4>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <179625002633.3586051.4169591219116489201.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10eaf0 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Mq-5ixB86bNbmdZs7McA:9 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: SmsdyAQ-fp9_ikWCojyP0zuqJRr-WFLU
X-Proofpoint-ORIG-GUID: SmsdyAQ-fp9_ikWCojyP0zuqJRr-WFLU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxNiBTYWx0ZWRfX/stwf26Wyfsu
 hf4yJ0h+shv/i73oQavlEEmvFV0DTGBkRgwyRlMs5KfZzl3VQVXSTl8MX0i611BTyKBP+bl52LD
 uZ6npMTiTqZt+I7O6fGqp96v76lzR4k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxNiBTYWx0ZWRfX7+upoWnS7eEJ
 pPccqRsukKl0q0hSIL9B1zVUne87t9751FGD8FosjLys9I7MP/5A1o16rPCBQZKkMqkco5nMMuh
 zcZ+u19MV3rp6vxXNAfBmgx/zJP0YrsQcAN6Pf+km5qizIR2aaHbQoBZbYcrPFsUztV9tXzzY7i
 J8BituX+HVF7zKA01Fnty9UjEfrNljEpZOm44/krdJD0i+lsotSS1wvQZDqNc3+30IblQmFaSA8
 YYNUO6MosCC91aNj9m/5SYPlShRrgTgSMIDNzTeC9AcYp6T2NGi8Hncn/MNuCXGCyYptKRTWAjM
 5yM1dqfoYAXZPuZhPfjDuLTtyV9P1XKuUJHeuDaV9GfnQXg9wCZuglIRUuGfFqLjKLKxX1DnhRR
 1zbyixVjkBmHS2M2gUwD41XbidjIlDKal1FJpXFGMPiSZw2KGgPsgNf1HK2223c7ClitgvMcBVG
 c07gjgoS+qzk9hzs0Ww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030016
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 12/3/2026 3:50 AM, David Lechner wrote:
> On 2026-10-19 16:18 +0530, Balaji Selvanathan wrote:
>> On Lemans EVK, XBL hands over to U-Boot SPL, which loads the
>> TFA-OPTEE-U-Boot FIT image from a UFS partition. SPL_UFS
>> currently only works on the RK3576 boards, which load U-Boot from a
>> fixed sector.
>>
>> This series builds the UFS/SCSI core in SPL whenever SPL_UFS is set,
>> adds the Qualcomm UFS host controller and QMP PHY drivers for SPL, and
>> lets the SPL UFS loader find U-Boot by partition name or number.
>>
> Hi Balaji,
>
> Do you plan to resume work on this series soon? We would like to make use of
> the generic SPL UFS patches, and we can't get our work upstream without them.
>
> Just trying to figure out how to proceed so that we aren't blocked indefinitely.
> If you are not able to, perhaps we could make the requested changes and submit
> them for you (keeping you as author, of course)?

Was working on the review comments. Will complete them, verify and post 
v5 by 6th Dec 2026. Hope that is fine.

Regards,

Balaji

>
