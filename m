Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791C6606A32F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QGz3Btuw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Am/uKhC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bm/tCO5Q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 46357608A3;
	Mon, 14 Dec 2026 17:21:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lKDW9foiXJ-8; Mon, 14 Dec 2026 17:21:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C23F605F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268864;
	b=Ov2j2BCyJt5lYDFjLDnemr9pZYuACkdWN6RYa5QFp4gO8vLhWXO9l2RYepnV3A00eYrU
	 EeztyZCm5kHLQtHLgjBjEKn5Ae96IH8JsfU7cmyNq+MitOTM66hHLBHEaqJTCqQNElmVI
	 0oKY7mgh7mpIlc5RQVQ3F92sYgXXlxNT64B8WfpKTT8Zd+pbr/3qbhv1FWqKN1qRvqPik
	 IAIp7L0jwDcETTKVwbN6nDguyvcOM0SkXWEkm9wNLUmLckw1Sgy/QGC9McbxaA6VnSJqb
	 +v8d9EzHpYx3O8FTfkEN5HoTaWQbGOvqXu0TijTggYBiPSyYbhbxf5tpz2MIoKgOyFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268864;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=O3hrsWWqP5eSmqzNJ3Jq56cPXr6F5ZHs1A+OKAldQy8=;
	b=p1jonovWFOiujHFNFN7MUiOcXWsMHur4/zWl0Nlo8Fu17uGs5mYeoU6YzwoaGGGQefCW
	 dre0UY7AqNnUL2aLUE08O7EwtN7XVe2RCNj6taGrB2vLCmtTOCNWksjzxvbbR3ww3CR7d
	 iI3JnHjt11xWqLICHeQdwas4IjQWX/oBeuG8mRj/NLE4jwkMTrQridd+VqVdDTkM3VqbB
	 aTgPzqW9zSNeaFhq+F8lTN8nmZAoB1RxiqyO9GxDN9seaERD2qzAUuh2JOh1oCg5Zuje7
	 kfDzCZBgqntyMca0SIa7J4doa3CZw3ajTiZ+B/EO3GmBwrN01LSAEQjHWNHXjHXX3EQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268864;
	bh=O3hrsWWqP5eSmqzNJ3Jq56cPXr6F5ZHs1A+OKAldQy8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QGz3Btuw3PhzYv5MtLNNKXPPrRx3XscZK/Kf7g9Bf781jLf+PGSZkE17YUtxrx535
	 4gYq8wIH9igP8XsqwpomEzWoStRXOkmOI7lnhTgKJwAGkXOsvC72yx59ECxbjD83FE
	 6USXUlGX1sa44aNoEDR8pmW8V1W6wegVdO2JCX72TQuJ3+ANk2y+f2LA8MXarKPqW/
	 wZ0s+yhqOWPKiICuCYMrcML4Xt9z20u73qe4TRc1NsDhaZjTY6xRTtESmFlCb3gZRB
	 0M6vwhpAZaVvzUdB+/SHg3CJ0niZxc9kd+o/XapE7Wec6Tpu+qsxJHYAd4vKeJhvZd
	 A97/oXNW2r/Hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C23F605F4;
	Mon, 14 Dec 2026 17:21:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C5563D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:21:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B3A2080E05
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:21:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t9wHmmGFeUNL for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:21:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B564C80DFD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Am/uKhC1; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=bm/tCO5Q
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B564C80DFD
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:21:00 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB8PM1865039
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:21:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 O3hrsWWqP5eSmqzNJ3Jq56cPXr6F5ZHs1A+OKAldQy8=; b=Am/uKhC1fY7nClxB
 e7OItjJ7I7Yrd17b6A4/lcM8C6IAc/HIMwVo4duTRZN5T9SoRHoDUJWeaopKxI47
 Ou0zsdmM4cbHSQStDsOKsKBtC3fLFANQpuPfQ8WD1jN09EhvK9iZpf6Cz5QKY70Q
 HuSLyxXnZYSXDK6XQeS5+DL0qgyn03IPN/ZXxrv8tfg5L76tdhQi8EhQWVYM7lEq
 GGVt0dul7PlUR6bGfvSrYavZMahsVbA0/bn9x9O8WpznrYvlvCFLib/xcs14+JWE
 q8cGI/LdoI3QZwRDXZ19N48f/Gqg6jedqJ9RmCvhYQN0/nB7lTi1uI2LQs0aPay2
 k9uIVg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f9hue-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:20:59 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f02c63901aso29947555ad.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268859; x=1797873659;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=O3hrsWWqP5eSmqzNJ3Jq56cPXr6F5ZHs1A+OKAldQy8=;
 b=bm/tCO5QHfZ65gTjBnCjOHbIiLCyhcPkrGrbTfJ2Utx3O+Wu1BVRGu51gu+4aff/S5
 w/sISScaEydKpziPhcS0g4Z8Oz88y1byS4jxOMOArpujwApFiPXlF6fWInDwzk3kpILV
 DqgGakewccknUuN1/T/s/NxUq2n2n8Q3SoJAYMM9XqjXX60GdO/QTKQc0ydXkIeVvMkW
 JZu9UbbYOvHCpntM/oKyNsn49EN8HHA1hKjdZNVT0/At8oBB/vyFIXBx1+GpK2JpjB4E
 OnREx4/3m1eFuk9N2+6CPJASHPBg5VP0SASM9udtY3Is/foV5V1XlnhEmRHSXtJ/9875
 Iibg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268859; x=1797873659;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O3hrsWWqP5eSmqzNJ3Jq56cPXr6F5ZHs1A+OKAldQy8=;
 b=YvF4Z6j7vNDVMIJIc03AkWXX8sACitlLXmZUNIeO8/3AIi4uqIX1SHmiO5ZCZOQUUv
 PFnmOm7V+HXyCys1yVkOmsDxKu5XKMt+PN1bVUVk0sr2I0ancm6d9P0M2DKDw9KFuyry
 9ulkb9mvOqDLoNz9Us4cIeVa4BoJnYonL8PBksCS9BbNvLw9l5g82WN7OaSpN57DZ1+E
 WgWGxqK+DiiaNc5Mm7Fi1VHefz89XVaCWxghmuElDGxalisvvPHxxt9cRZJnNCswPEyk
 P2VL2O5832z5LPX2rCexsFviM6TbLtvUni4GdQ+uy20D/DqedWiI2/EsbJSuXLpGQ141
 NYxA==
X-Forwarded-Encrypted: i=1;
 AL+hErGVrby7jKp2rJr+J2EVJm1rmel26MvKcvmyi/H6bJsasj0HoUDKgzJCwae+xtZMZZ9NRi1F9aA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHdYw4re4SZcHm4NUEcs+t2ZYXj95WtYos76/pWXbGO77frw1nk
 wlytMgmXpjcwaFOTpXIAEZgYu/2sXNWKG3zKFmnc79SeMECELuFUSrI76DPnSMmK8Ci52Q2nVFk
 8ag4UdDgU0pwjB4lV2wNBzCw6Aj/DTSSZ4vfsIJP4MuXvf7xvaIO06ZEVYFVe8WNMeF3KEFc=
X-Gm-Gg: AZFdTZdXEi4MWlhFX0gA2vjcvSIxdLTn1+M3eV/m61oEy8Ic6CRp/OEWQMdG1h0hrrV
 5kUC9lfj2n0cN06HcxKoL4DoJadmlWB7goOuKsz93XxzhP8P7404P35h3fS2zPWHi4q05fzH67w
 pe/w3muoZQBT5zs+azcgMVWPApuNgHaXvBOjhysK8ynK2+MqAp6pR0KrqJNifbCq+HmQD2N68ve
 6/X1Ho7bYiBCCr3ul/lEe0Qg3un6mVEjb3bnmcHqSvL5ClaVMCmP/1iv5QDzEKdDlimfl5i5XDq
 pfkU5EBriS5+O1lcBojytoM1sfagWT2TL/7E5kowSMMxePn7IIzjlBoE90opaS7LvgjaBThdIxj
 TwrQcYDzCm6BvI9yErh2t4REmOUHnbfxBfI6fNBeemayGIw9IX9wITbhGuz2e6WZ3V7r9F0rk2F
 TIZve4J0gT
X-Received: by 2002:a17:902:e543:b0:2f4:9a77:25ca with SMTP id
 d9443c01a7336-2f4a93e42a1mr63377915ad.56.1797268858891; 
 Mon, 14 Dec 2026 09:20:58 -0800 (PST)
X-Received: by 2002:a17:902:e543:b0:2f4:9a77:25ca with SMTP id
 d9443c01a7336-2f4a93e42a1mr63377565ad.56.1797268858231; 
 Mon, 14 Dec 2026 09:20:58 -0800 (PST)
Received: from [192.168.0.6] ([183.82.26.192])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b30b201csm48913795ad.27.2026.12.14.09.20.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 09:20:57 -0800 (PST)
Message-ID: <1a2db8e2-e574-474f-b585-94469bd763ba@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:50:50 +0530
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX6h9eIhD1cPeP
 096e/TcX6Kzvep3TTaXmeqtyfidXzKqrLOl03sqwkF8rgt20EU6E6/2k8Ry6oGLK83n9HcanZJK
 8dNtXHXqieUvkWR7RUjhNtqFBx0e8pSefgoAPCv6DqXl3tR6EhSf56WXi5eAS4dNCOBwx2LrBbp
 KH9oqCtiNkcBgMB6cqPt5LPd/GQ2HnRETISxrm3LpYUcMkIKSVpyRXz/QOHpeeskwqUfdYbh8li
 eACVctf+raEwhi8uFRoQGP1PhF21qWCDs7duBzhCrl6oA8tuWjfMThAO29QWVaNUjvBmwAPetcq
 Ui7N/cZv+PjpD+9jS8H3O3eW/MQVtwi5rzjatH3sdzR3Kw9ZWse7DlmtIYvB4g1CM716Tpi6m5d
 Rc0KGB7pRL+nEDuBMiSTYPQPT4Mx/NCnuDpM2Mi9bxJENZ1wrX5K8YC5AebZUmAxvK7ua7b8M96
 kKtiKrWM4cWdrqeE98Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfXz0ZQKgfoHOmg
 4+RkYfV6gqvD8UHLABgPueADRpv+l0gyokDSPZgicOeWcFWAaLw6cqGxKJ+9o3E+c6DdBQO8fzd
 2zGBgBEkwkp8zLs55ygBBsspreVJx4w=
X-Proofpoint-ORIG-GUID: fCta0guuZO2-mXIn4j96Cw68zrLnCAL0
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20257b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=UbBS40COhCD5w9hEC/+/fQ==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1VxDqnHFAAAA:8
 a=49gZGp-E2B4Fgou5YwkA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=aZ5uHUMKh6B-zo3GvD48:22
X-Proofpoint-GUID: fCta0guuZO2-mXIn4j96Cw68zrLnCAL0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140069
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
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

Please find v4 here with the comments addressed: 
https://lore.kernel.org/u-boot/20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com/

Regards,

Balaji

> This series has received a couple of relevant suggestions from David and
> I see that they did not got any reply.
>
> I expect you to respond to his emails (either ACKnowledging the problem
> or discussing his remarks if you disagree)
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
