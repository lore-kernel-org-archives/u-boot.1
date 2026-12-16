Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B8B606A32D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F3HeJW0V;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkg1u6tE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwOKSHAt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3472982137;
	Wed, 16 Dec 2026 12:20:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F3f6A4NPayKJ; Wed, 16 Dec 2026 12:19:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3DBC1820D2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423599;
	b=BuLp/NdLJHva8yCH00KSa2oWEbg+EjOch1UYlU1x74A9pA1J+JsShlcMIoGqTa8DVRrU
	 ribe40iT6xX3l2ZCaXZF3VZEstBxUthn5nmaVln9OBKveWnBKIhaHvS1uehYvkdiV5g8y
	 OEys41dz0uP5qS+aTLRCA504SsXfBjyh6BGIJtX4Vcy/LQzz7d5orw7RdO/QIij1st+V4
	 9IorsJbSI8WhY36Z16RUiki4OEPhhlVgQJEyIBKFnqWVlcby1R4NGp3NhA7OZLDOh7rKd
	 lhx2lJGJSZJe/RB3YMkyx1YD0ZWP5gSWA5lxeyAbUxxXxbwraMRy2OPi5AndSgMczDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nFlBkyooqobs/tW0yxA5U4NHy9s8gk2sdUFlmVLgl1g=;
	b=lyJnEAsGIaN7wRZ8Y2WFFROagpQ8aCrtJSkfm/vkNt0ytUB970wusuWkH0TbC1aqFIyd
	 cZA2s3wqmTMRk4dHfToLv6/qdvYHPu8jSEmCXSvUIRCm9fg93ENgRsjDx4FFB9rDMEnpE
	 n13cEFugFF60X2wBkt70N6MA1xgWwkjy269dvNLsAyWpHpFOarcUq5m8l4sYiCXHttfEC
	 sr/eN/Phmnl5KSq0hGEPsvGqszzuwjYYiJ3QF1z+aeYH5N0SK22x+u42IGFPbDLFP+sd/
	 cVjSbv6seSytg/jZh28U6gl8gWNv5/BMjpM/EzeQd7LikSFpUzUnOQNLbjmxm2UlBwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423599;
	bh=nFlBkyooqobs/tW0yxA5U4NHy9s8gk2sdUFlmVLgl1g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F3HeJW0VuikLChwaZ6WWCGDY8Y2N8bVdSQ2gg5fAxQ/Gv63MtvOOvDc5Jtedb7RQL
	 nNsjGV/qu05jOlSEiJPBAX79Lbvps8tWBoyrysY4CcSAPW7RG7teLsX6XClHtHpKbu
	 6aFWmCyhiOERVxG8lVDelf33fNRRvGsLdSoHgRqp81Xg0+iTvKo+50RFtQ/TmYrf5B
	 LDIcCr+BF8ZRRKCmSZjsmvZdEh8/93RqmLrNqqRiDokn5YIYDIJgTneC2odoDzjBkQ
	 FnNIItnyp0OV2K/K/E6d5Zp7gaJXA7TBa0WHFJjxT46B9nfbMJaq3IKtTE7bpms0oK
	 IrYdoocb4YlYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DBC1820D2;
	Wed, 16 Dec 2026 12:19:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E9B13372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:19:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CE21340680
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:19:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e9QjgrLMtFQr for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:19:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 138E6401CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkg1u6tE; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QwOKSHAt
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 138E6401CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:19:56 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbM6v2030865
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:19:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nFlBkyooqobs/tW0yxA5U4NHy9s8gk2sdUFlmVLgl1g=; b=mkg1u6tErxpRx8lJ
 B1NX0thIkoOh0YW6U84RBn4KOI9VsrM0mGY7NY2KNCzaubr1HOdWcUVHzFKuLMpY
 65iPqYzirHRLeSpBtOzuVRIw09i8J4tXKwH4k1vnI7TBzMijtovFMDaThYI6S6dN
 fj7Hb0TQgQ3KHNJjh/LMfNb+ZQvh/tiqvLWPypkijZ2ns1vnlwl5LDOcaQQoKlP2
 K4W2t3V+GjaVbMky+wAak92yBwAE5FOBBw0wEbzFDBvpy9LoLqZ4IHkPkOUS6XFo
 tAWMYn1siiLfyNdFr7C+RP38Qvrbr6zqMcU1JPTBRrL3Y+MiwTqfnMCnLGC0AmYF
 rVX5sw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjdxw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:19:55 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b4092b645aso2034275a91.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423595; x=1798028395;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nFlBkyooqobs/tW0yxA5U4NHy9s8gk2sdUFlmVLgl1g=;
 b=QwOKSHAtpEk8FDT+ZX3zjFjWKtR+Nh2OA0vbUhoJuER/WfRqZ/BMLLTMBol91C70ci
 q6zGxJuSLL2ut+5MZUDa2TD1ZfaeU1BNJXpwva3rYG5IQ8xYVCSgeHL/8tAWS10kYbzz
 qR1gX34x8Sr3DSYWQD5wZ6HnyCuLS6taPltur7cO2pbYuVEcwqeLeKjSlGw5GEcniMHB
 q7F2KhUurNBQrwz9WvZwXkG8lrhGJaeYeGVYkr2afGbihtKtO7CnN0ALNsmkrzsqNBZO
 M5g1o2hkGhbDalftOYIt5uuAHVEdyKq6M1+6k1NhJJMbCEE3Ee+UMyxtydZZOidN28VR
 7pwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423595; x=1798028395;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nFlBkyooqobs/tW0yxA5U4NHy9s8gk2sdUFlmVLgl1g=;
 b=WhV05kgGuqgFPxMK4XrAHpQhvP6yY3GsrqD7TiPIK33FkqkFg5HV4p2nlbP0Uqf6Cq
 pFzVbKmUwzsgsqgjkvS1uaYWc1a6Y6Xs2oTAM0eIvU4ANbAG02giUxvEaFw4AKAqauI8
 MP9woG2SNhXGrtTm7kQ87XFXDiHYTWca0QycZpp5sFQXxr61o183KfXgLBrkqZCVoo0a
 2lvDPJ0HvyKJWf44TDh3E9mE8l9OhpuzanRw++ztTfvXDO+dvzykCC0UlNWoB6XA86XR
 OsLizF5lJjyI8QIFdVqYKmQwqMZmUFYRGXU7XS3Ev/OwzSh//p4VSqAX394uEOxuWtUR
 f46w==
X-Forwarded-Encrypted: i=1;
 AL+hErEY7DvgBW898Q1sCDVjPXjyfw3vDiuq8QV3MXflIH036RSoAcUOIRA3ls0RjWTMDdXHH79LnUI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHfw3Tu8p1icxTV+nJpCNOncSUf/6oAqsS7JE4ajwlvVmRbPlJS
 uggOmvixhvSTj7uVr2GSnJuR82pmRy9I3lZo4zPDBzDiwYK4zfbHBQX1ojP7KUr64CDJgvkL03/
 oWyCbZMPxDD9+ajelGgFFHKr8OX2p+BFQ2Z3Zi+1ZTDya+ed2tcBDmVn9Lp/+m3l2+rtbMwM=
X-Gm-Gg: AZFdTZeNJhliD6QKJ0q3KdJtNJ8bMXOC18Mg5LxkqBtFjRGFhLBNB0cCi2F4uI1bdMR
 GCSoeBpnoOD7d0bJdg9rsO6VpwTQ6bJEnNf0J0n7Ex7c2bQZBKv/79fhrPApPO5v2HrVQi/0iTp
 viFn0S70ssOSD8dNwJCQqIBUHAzuAQ7ZapPRxe1ZpU/ijeDNV4qqkb1q0MJzxUW3osmAAL5VsYH
 IUztk4cW858rQA5oCyqDUpidCG/vwCUrYPWiqd4owqxsqItobOW3m1QADck5QcRfWU8WBUGzjjZ
 ZPITK9Hj6x38ASzKMgs+ewSpcBaygmh9zgD9i573Iwc+IsyS8fMdO3coDK57hjBf+smfon4lJ+e
 TS27+7At2c4oaH3gFbC5EftQQTVy4Qki3z9diYdoqRXGueTzJ3+cgk95k2059GgQ535BDbVm8/X
 kuVem/+YIdGoK7R9rCb84=
X-Received: by 2002:a17:90b:4fcd:b0:3b3:a1fc:136e with SMTP id
 98e67ed59e1d1-3b94619665emr2196494a91.58.1797423595058; 
 Wed, 16 Dec 2026 04:19:55 -0800 (PST)
X-Received: by 2002:a17:90b:4fcd:b0:3b3:a1fc:136e with SMTP id
 98e67ed59e1d1-3b94619665emr2196449a91.58.1797423594519; 
 Wed, 16 Dec 2026 04:19:54 -0800 (PST)
Received: from [10.151.41.0] ([202.46.23.19]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b950d5bc7csm3659337a91.10.2026.12.16.04.19.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 04:19:54 -0800 (PST)
Message-ID: <6e675377-6d83-46c9-908a-6374e033277a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:49:46 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/7] fastboot: block: Fix NULL check on blk_get_dev()
 result
To: Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>,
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
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
References: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
 <20261215-fb_gpt-v5-1-7af8fddc07e4@oss.qualcomm.com>
 <xhkdby09qmrwu.fsf@mkorpers-koolstof.csb>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <xhkdby09qmrwu.fsf@mkorpers-koolstof.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6CMoqUOmi86IuWrLFsgGZvFFy1f43kX5
X-Proofpoint-ORIG-GUID: 6CMoqUOmi86IuWrLFsgGZvFFy1f43kX5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfXwAXA5JhnxA2x
 8TW7MOzoCfF3KgKtWcEETqkFyPvsBMeA9AsUYuUBjvhbUxIjZBZN5Q8FLybLx1giXWLJNZoxyCF
 oPkNhHX1XZH/TtT0JayvG+ovXImlEOU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX5BP8++wa4OVQ
 2gvT/j0ISy2mnHpADTc9dcQfWdlZCGlpQQcWBsPC39ZSIqM6RVgB+SAqG0t+39G4FuzE/daz+ZU
 8PTpgK1aKGuaB4v5sRZc3cJ3cvxoRn8O+wTJhZEJhZPGLW70FsY8N/L8/qayDy8QdOx2h7SYM+E
 Cg3j45RF2dAF1J1j8CfFe997yI9LTjAPMzp89sS14trH5QnvTlEoNid5ciOa4cIblawuQ/8edx0
 m2ypkah21UZ70Xp+CSzqfIno+Ofca8zthvzdnXLoGu+m8Du/jMPtDSSUw27YxbIOmosOmJn0Bc3
 nyVJFql1AhFmK70HkHHLNdrQKHjRNN4kfZ3GyQx489JTJb9QpdLguGj3Kc4rzLX4Gx5WPgt2heY
 3RgdFUl8g8OVALV/Ke/N7zqTaZ3LWPPNHbQjXsfoccw5xJL6SZ95RJZqJsHcnHzkic5+a5sR8lF
 4Efqwjs97h+eqinA1fQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2281eb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IpJZQVW2AAAA:8
 a=f9FP_wLKiagnlBWfZQQA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mattijs,

On 12/15/2026 9:56 PM, Mattijs Korpershoek wrote:
> Hi Balaji,
>
> Thank you for the patch.
>
> On Tue, Dec 15, 2026 at 15:17, Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com> wrote:
>
>> fastboot_block_get_part_info() stores the result of blk_get_dev() in
>> *dev_desc but then tests dev_desc, which is the caller's pointer and
>> never NULL. If the configured device does not exist, the error is
>> missed and part_get_info_by_name() is called with a NULL descriptor.
>>
>> Test *dev_desc instead.
>>
>> Fixes: 4bf92b541af6 ("fastboot: blk: introduce fastboot block flashing support")
>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> I already reviewed v3, but the trailer was not applied:
> https://lore.kernel.org/all/179689627552.91736.807913961341694651.b4-review@b4/
>
> Adding it back to make sure it gets tracked:
>
> Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

Added the Reviewed-by tag in v6: 
https://lore.kernel.org/u-boot/20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com/

Regards,

Balaji

>
>
>> ---
>> Changes in v3:
>> - New patch, split out of the device selection patch
>> ---
>>   drivers/fastboot/fb_block.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
>> index 68593244ab9..16b94b8a0b2 100644
>> --- a/drivers/fastboot/fb_block.c
>> +++ b/drivers/fastboot/fb_block.c
>> @@ -147,7 +147,7 @@ int fastboot_block_get_part_info(const char *part_name,
>>   	}
>>   
>>   	*dev_desc = blk_get_dev(interface, device);
>> -	if (!dev_desc) {
>> +	if (!*dev_desc) {
>>   		fastboot_fail("no such device", response);
>>   		return -ENODEV;
>>   	}
>>
>> -- 
>> 2.34.1
