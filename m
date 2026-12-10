Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2CA606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sao6SlIu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2MSiXEE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+Vkdc5R
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB655605A9;
	Thu, 10 Dec 2026 12:37:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jMJ_4x7t4BG5; Thu, 10 Dec 2026 12:37:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC21260616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796906267;
	b=FbztIwSFRkZWhCLzq7PlHYuE4ixh2Ai8jpzPrA2MgYtjtLW1FPmVQD6eSFswu7lVpWMs
	 4mL9MgRXoK+mu4k1anckZWDiivMDpv8zhGdg+pf5OKRLbIrZg3wYRSQPl9k6Oj3GJbDbU
	 na7GZaFEjnhyOAcONsFnAxlxO1ccZDWp6c6YwjZFbt4hOE2PQnu7Yj2VnUNIoiFH8ngac
	 MFB5a5MYoaMIL/C0+q8nFIohnarmmuX5bmOo7vrunTEbr+J3FIRTJ+hH/sMG9Bs/6SG4G
	 qishVyEd3k/WMbc4I+ksNP1B0tUpMsiMBOBSf1bc1SmzvYH/jMtfB6MBVk0a345dWiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906267;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GjVEEZnaujJZqCpo5Dt1HaIHJMY46auiAkEraerPGnI=;
	b=K6/n7RsE4e3WNPzhEQb7/1SUxVmVs4cB/2rSMm/fcHDPa0PqUJO9glUoL+dsiBYAA0Si
	 dB5joCbba69Gk8inPgciVOyOsM5UsK+28mr07+WmB8LbP48sRaBxbLj6QNRiiwfF97mLd
	 8D0M4zMnkJoEYz5GKsYDUCrXUYxiVejSjdyIn4wGgcrmsEPcEw6U7WybLf/ceUwT1RmyT
	 bwH6o1HGCH5kF1A82dM3UtXSgvkB7v9OEaXoOzSn1MkTi/YGHmmzRRjhv6nLbu7Aj1Zfy
	 sxnBTvZDkRBN/eJWYtUthYZTlmH6fGkdu472210yT3YtKx2QOqoYvY+kRVwU4+iJPGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796906267;
	bh=GjVEEZnaujJZqCpo5Dt1HaIHJMY46auiAkEraerPGnI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sao6SlIuBlqfgTjkFyZjr3EnZt5mC5guzkG8tWh8C3dsKXeskdDwAFfmU9HctDD4B
	 9QaxESNvvrYnuufCt6O3PUOdC1NoKvTHLUXOed6G6kw7Sr7K9BMfYnLh0nphI4HKh4
	 RX6cnwudkgs4Bu5cSNUkfmD/xxI2akfq/kMR7KUbjSWV6O0vJ5Wt3qjLxLFrp/0X/e
	 WNkQdVwkO6LvU6Vb/Oyk4mNZLTkX9KCduV7sUK00pmmvGorbARDZjbxdncyrXFQsIO
	 2JKYY09hThkZYwjwTE0j4tHxF1yK5XPbFkXoT5IqeP1tFXTSdM4QtLELhNX5n/1WyH
	 EfUgFdgjIVP7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC21260616;
	Thu, 10 Dec 2026 12:37:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A31A176E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:37:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9EE3A40081
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:37:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XRuyJjl77UMr for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 12:37:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A3AE540071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2MSiXEE; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Z+Vkdc5R
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A3AE540071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:37:43 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAASflS2397350
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GjVEEZnaujJZqCpo5Dt1HaIHJMY46auiAkEraerPGnI=; b=J2MSiXEE8SWfbfx3
 ObmWMFZNj556Ay6Hx5ozK7bbH5GR+M7yZp7oXinAUm4RPQVC/XYTmebRQ0BeVI6T
 xzvadxxUWt8yJxs6dBzv8rCWrTfGa4UOGp8gI0+rj+ckhxqveBc10yMjOTxvrdwv
 AS/6wcAc92Fw1CSlv02flze15e3d41gMhPkmaTGarm0gQkbW0EEvrdC6/XTHAvZ5
 L+cevsdAAzbXdSunf7Ek/UH7obSG0+JfOY2K+joKScAgUNL8oviOUrz7/oAz/rad
 ycRtfbScj5Tc/GHJHSHDtArkBRn/iC0FC7ffTSNPgybQBGnO0MnOBzofJ0j0WVkt
 DFQFtg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9pdb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:37:42 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5fdc87860so2589085c88.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 04:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796906262; x=1797511062;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GjVEEZnaujJZqCpo5Dt1HaIHJMY46auiAkEraerPGnI=;
 b=Z+Vkdc5RTkkCgd2VARYpKSv777Nlkut6pL8O+0r6bHWpfKwftHqIfJnWWr/FJyzdvm
 f7NcGyN6LK1qD6ooZ4m/Nx8VRtzQ82O07CC0K70N3FpwyZs5ogbM9Op9+WCZFdLVWSeZ
 aSi0sS9rUmwFvFEmJGSPHdN5HUUdBpCk3lDyb16QaP/I28ZkTcteFDCGLH/7bDrELP3h
 LDe+PuUwuv+F6jWCc2c8Uq6BVbiypZI+C41OOtSKY5OL7rvzkcP8hItzO3uxa8JuaBts
 tuuEE1z92BbavlQnrwczCOyFex0VXw+HuN5oyhmZgSqhdynKqBPqjAKlbSDH+neQEUpf
 cK3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906262; x=1797511062;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GjVEEZnaujJZqCpo5Dt1HaIHJMY46auiAkEraerPGnI=;
 b=s3KUSpKKfhEaUgwpCml/1YMv1LObOpFBZyH1i9gYkofUwj8yVOlyzp16JdUK02RP94
 zOviGhJpEIC3mzp+qaYtS3mGvN3RTkDVU22Jhmk0NUOd6vDTRntlDelm25wgWvSBsxka
 pdRci6dNq9mzPinU+OjqRsS0e0JQzOnJcwsB/D3fGan4VZb1oWt+G06d3FmDUQ2a+p3L
 eyYM9Ob3byc0+p++Xme4c4TiBI/VLMjx9QXfiyX0q9TA0yPNDri5bdbxc9AqOd9I1cra
 BdqupukgMGzKjRhtkJBi0tlEyB0o9QDIDW+QAX+Zm8mkmZd8WMbCfUMJOlSzc1qNUDte
 uhrA==
X-Forwarded-Encrypted: i=1;
 AL+hErHc447Ue1sRDeY92LpETtOSAaJR6OPg/fo/+lKT5KWRg4mArcOdqavDhFdcEgRXeJjVB/6ihC0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z93BAvqM+kljSAnMCnEz86UCbOnQlNRXalLiEcBozWk3QXN8Z1t
 Qwkc7CeLCBvlWjZxu3jK3USmhElh1QYMKAnpbAJIPPvppnKigzOeYKraESsT4xZ93SDGMDopZE8
 91l5l4ioEc9E+BUAIJiPT+DPl50zsC7q9OpjWX/7LMrJ9cAP6EW8kv0leZHvKvSakqTaEqfNqMx
 s4kjRW2g==
X-Gm-Gg: AZFdTZf9SlOaFvlfJsjd6w6kUc5/8kAUtNIKbnrXc4lhgp+iEOT9G0iQjwSGiHwbYe6
 +8lpbDHeUJvZZs89n1l4N+Y0VJKxhUm2vYvHdfw5jgTfXb5zLTVsHVX6xKw1ON49tbTxxvwpdVp
 1QUpTwwGcX+tjuBmuZyYt/jT6n1feUtbM2rFQnGEL4hLNplpxCf5raqW9Dqye6USnpYVca+IA/z
 FNjuHcyFSDQb10EiBRTmo8vTxwPVOFQCfGSi75j37fGb8/+9FV2wLPLs0TaOyPnXR3nIHy3fdxd
 6IDQcpFrnIrkQw0wHeBkOoF7skn+SP89ssUgD9GKXPjylfBhUyQ7odBVhLvEi2eVDvFbR56fv6C
 jn+OerB983R0/wtt0OAS88znCKTLiuUgMNnsAxFFrtCKXUUfDJx/QDJFoL7a9CzAn3ihSCmU6mY
 dth0H5XeWfP04=
X-Received: by 2002:a05:7022:b143:20b0:1b5:c472:7e83 with SMTP id
 a92af1059eb24-1b5fe8085e0mr4602473c88.11.1796906261830; 
 Thu, 10 Dec 2026 04:37:41 -0800 (PST)
X-Received: by 2002:a05:7022:b143:20b0:1b5:c472:7e83 with SMTP id
 a92af1059eb24-1b5fe8085e0mr4602446c88.11.1796906261368; 
 Thu, 10 Dec 2026 04:37:41 -0800 (PST)
Received: from [10.152.203.87] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef24ca3sm17217412eec.8.2026.12.10.04.37.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 04:37:41 -0800 (PST)
Message-ID: <0a2822e8-157d-4b1b-9352-b826bc04fb5e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:07:32 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/6] fastboot: block: Add GPT/MBR and device selection
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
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
 <179683308711.91736.8089634728213753502.b4-reply@b4>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <179683308711.91736.8089634728213753502.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfX2AeAZQesy2yj
 dt5sh8pYnkmAiRAbgkkMWD7jH2gj2CdkIt78A5lUWnpq5ggu970zcRloTQNLMt5ILbPVKjUvXam
 cok2lgKprt52I9AkHBpUbHQ+jL9n5JzmwrPOuWByPAMqolhRZt6ivPgfLHPfNJmt0oYud4ZGqvX
 GRB51z8qjKdd1Gpyx704GO2QmC7rYqi/u5D28ihwT0ShY7T7TqZ68V+gFhXXsTISwvcp00IA9a2
 LkkVCEsV4lhzAyahwLVZhvyYBUUXv2q5AQvDjsV6gBA1/ME8/zuHGN9PIxC8Z1Lh9W526/PFhNd
 VSlX7riKQt01CdIizxGS85eauW0sSXmKMN+ImMuQLFAYOzog8yTBR6IGxsydv/K1Fxynw8dAIDz
 MvtTgSAeZjPKauraHWQMLX1sQbcIZd3S/8OJIKMpDUHQKOpx6Yf+KSkjRcxSI80J0+LbdwcwpSl
 SAXrhKU8r3E1iKcGpmg==
X-Proofpoint-ORIG-GUID: o5YK5ueyKNSqcpQfveTTwDf7i7BR21eX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfXwIgID16YVxqV
 lc+7Lbr9Al3cIhG9CppqWxOyFlmhcEPT87Qeddybm0L2aVwMzwIXHELyqM5w/F3t+imFJ0Jczsg
 jfZf0aW0x4YR8jonDynnEZEGcLhVsyU=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a9d16 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=1VxDqnHFAAAA:8 a=EUspDBNiAAAA:8
 a=49gZGp-E2B4Fgou5YwkA:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
 a=aZ5uHUMKh6B-zo3GvD48:22
X-Proofpoint-GUID: o5YK5ueyKNSqcpQfveTTwDf7i7BR21eX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100050
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mattijs,

On 12/9/2026 9:48 PM, Mattijs Korpershoek wrote:
> Hi Balaji,
>
> Thank you for the series.
>
> On 2026-11-15 16:35 +0530, Balaji Selvanathan wrote:
>> This series adds GPT and MBR partition table flashing to the fastboot
>> block backend and lets the host select which device on the configured
>> interface to use. For example, with FASTBOOT_FLASH_BLOCK:
>>
>>    fastboot flash gpt gpt.img        # GPT on the default device
>>    fastboot flash 1#gpt gpt.img      # GPT on device 1
>>    fastboot flash 1#mbr mbr.img      # MBR on device 1
>>    fastboot flash 1#boot boot.img    # partition "boot" on device 1
>>    fastboot erase 1:3                # partition 3 on device 1
>>
>> A name without a device prefix, such as "fastboot flash boot boot.img",
>> works as before with CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID.
>>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> I'm interested into picking this up.
> This series has received a couple of relevant suggestions from David and
> I see that they did not got any reply.
Will address the comments and respin by this weekend.
>
> I expect you to respond to his emails (either ACKnowledging the problem
> or discussing his remarks if you disagree)

Sure, will reply regularly going forward.

Regards,

Balaji

>
> See:
> https://www.kernel.org/doc/html/latest/process/submitting-patches.html#respond-to-review-comments
>
> (Which is linked from
> https://docs.u-boot-project.org/en/latest/develop/process.html)
>
> Thanks,
> Mattijs
>
