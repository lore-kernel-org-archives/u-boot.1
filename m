Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB58D606A33A
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 06:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RPp3nzq/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLGoiRj2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNBqavc2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2ADE40AA3;
	Thu,  3 Dec 2026 06:24:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kVJefCMhm3CX; Thu,  3 Dec 2026 06:24:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAF4F40AB3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796279042;
	b=VbRLdyoyX9I95QLu13W5qqp0Vp/NIlXU+g9svx+S68+poczdkoAc6oDoXGf8R9BUjb1K
	 +hj6KLXqAkuFf361EXU8z7geLO+2gHJgqtvmCQvvjaMhcq/rIKpb1XSVbpweKdtHBgOr/
	 03JdmloNX9fbAijRZ9bHIrmOxpqxWot7OeErPIL2Pgved5LM2eiCaBam2ln1Jgh9pUqve
	 RndfimSMFUB3n7ISaZ3CY/wRYWWd88UWLk0xzhXnXMi1qICYbyMx6v0QFelI17WxH1TL7
	 cxadNKLae4A+mZFWmJM5a83vVoVPBHZg/QL3E4Uqqp/NUnropGkxImjKRMa1RoMozNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796279042;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FV5zuj5gnVNDiyVKH3tixnXWTCu4CR1hnWmt8vbcqmY=;
	b=J/eHwv4AqSk2iDdohbzaMNELXajXSlwocDFdLiL24g2dRTYOnB402Izxls2/FK5bd/71
	 JCkLVlSUJfWK5ztOpI6EY/UyqngnXdi9eEoDB1MRbK7DxIl4KtyU6NTjP3Ib/sgzgnoC3
	 kZ17ADJf3Wp2LHq7vQibgMnDA9b/L2plXdL2SlZQZoYGcRH/K4UQc3OF/Xz3th3hgvjQb
	 c7RnkV1mzNvvH8b8jZ7PrjJvL3JFUqTCDzdtOYHe5t2tuQn6TETUtA8tuz5I4qmBP+7s7
	 txAzn3361kpe28sA1kGZMXTlr77K1kONo57xbZZ9C3siUaZhXlWQXLO0BUF3HX8Ebng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLGoiRj2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNBqavc2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796279042;
	bh=FV5zuj5gnVNDiyVKH3tixnXWTCu4CR1hnWmt8vbcqmY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RPp3nzq/vatI4QJtObeMS+L22Y3w4IqFE85tv7MwAt6fBzOhLot9j3xgSybHd5EkK
	 t8vrKqc+5aVLvxxM7bu00wZDb6wOmufosGXQv++eD/YniDGRmYxyPIf7a5HgQ32Lp9
	 6uP7E6zfpiyaHUaF+RqxeI74UlKtpRhXzXIXSzHKl4l6i1x4Ttt0TOrXEAow0orXWP
	 XQUIsvqtkigu+MXQnIFsa/ij1L/EXGT31ABvLB0ZqeZzedY360f6PcZ/pwPEnOXmDa
	 qZlPqdjAvUFDnkBZB+G4YDPm2IS2CBj1rTTcADrB0V9q/H0zO/90R6sdEXs1Snzgbc
	 xtoXNLN3Ae06Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAF4F40AB3;
	Thu,  3 Dec 2026 06:24:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A12C333E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 87E1140A51
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vDH7Q8nJ7wgA for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 06:23:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BBFDC40A50
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=tyler.baker@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLGoiRj2; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=WNBqavc2
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BBFDC40A50
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:23:56 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3367N0707844
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 06:23:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FV5zuj5gnVNDiyVKH3tixnXWTCu4CR1hnWmt8vbcqmY=; b=dLGoiRj2CimgiRDN
 goQDJQ10j1MCEQgngCdrjOqd2lFV2KKpvSHdfdyB9/mpv5P6mOcN7JAjap60LMpj
 7c2hAU6MpVKd5DK2DJSR3aFu13pXTFl6DOwRju3t4J9vLY6S6ub3EEVqsRvr3099
 oZd7oeZdM0qoEoQT5QXoxkn0rsdiE9olnn3yuEYAHWdQ1lP8swtUyjuBaQefsfgE
 SOzNrf2SXt4PDsmmn35lwSU6qfVZbPAqxQzQl22VltjXxkUQOWvwIY8FVUSAiM2s
 dtSdvD+St6reAynCt/hu9Yvp31/3862taGcK1a+OCRmo2MUcDDJFSmFJarHIKhya
 yLedVg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtar8q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 06:23:55 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id
 956f58d0204a3-67ecf333318so474965d50.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 22:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796279035; x=1796883835;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FV5zuj5gnVNDiyVKH3tixnXWTCu4CR1hnWmt8vbcqmY=;
 b=WNBqavc2lbLhnN8+yRgRqCP/Z0rco3yvvDyK1rXZ6vRwNlVq2eKyEnhkCOvVdJPILb
 +oQOoYt/Kr5LaKwoLHXFAYPHoIF3WFgq3zp2eo/UcvYnS3RO1G1hvNc3lw3owU5qlmgQ
 5+uKuCSR12HVmdxyRgO6zFYDkJvLjYVeVAlyBdUGGdlENhftoN0gaL1+pRteufSfKUTU
 bhM7tsct3P9kucY3YVqB1lGILvA6t7Qcwq+iUOmBvGIxvHbK7PFWJ7bMeB7544ngEi0r
 /h5qh83Vb8BlytUdo/eraj/c/R4xI/RPOsLB+r3AWsSnKXjyMrWlaDpylgcks4s0D2tD
 i70A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796279035; x=1796883835;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FV5zuj5gnVNDiyVKH3tixnXWTCu4CR1hnWmt8vbcqmY=;
 b=oze8+eexbODhQ+7jW2h0/YHf7ZsEmlO6cP57FeOxGz9Lgk1vhIJoR7lkzw95OkbFXK
 CrMFwW13e3PQWmdEekdvkpElYbVTOidk71ebc4LTG4v/D1l5Cia0idoEQnfHBq6sGkJ5
 UhzDk5ZbUwFu7vQLQjtyTR2Qptj2sFZdP5H/1bHmsjwXuhfrlSsNbc7ftN00O7h1v5OI
 RYokuZfYt1hZaQWBXjT+mqFaHoxX12eeYoS++TDAKq2gIDtt/23QokARtXJuQ/o/zUmP
 P4lwsrE/ltHFdpNp6xzzooI9/vFhJTj2qv5IOCfyt6uEKfgu++iUuSSMF2Ii+sDEhOiQ
 spnA==
X-Forwarded-Encrypted: i=1;
 AL+hErHlRId+zoc3okd7+JtWcFieu2A5FaMX+2lGzrUwl7CiXuxC8zywxnOArY+T7sgIMfw0mQYOHVQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/CrbpDhfMZDVe4GL3FG0XCvchB6Py/lqEl8H2V9dVcJEomFucN
 oPrFueKySxaMYuZYu6i0zCdOrP2IgIbGF2g3Y3I6g9DJ3MS5MNF+vqejeNskRNcIHkv7tuYeFMy
 9TNTKPN+w759pl1nsa4X/sZLcwkU2LOYCEuxXQOu3pApYthvCoUNY8deB6AUudJHisuLSZCE=
X-Gm-Gg: AZFdTZe7iIXyiV7Shr7mBj24GgZqu1Pw1pDP2AGghmrX5+ZbTzR/r5lbgxzEAzMRgQG
 4A+hX18Y9kOuXfdrZRrN4HS+oVM5vK7Vawe6OQyWwt5m65p9/Zyl/Itku6sg29hQcWgZigXnT5S
 LMaZjeIwfNOY2QTT1ZlnYqwmE1VnVA3uIx4hgz6wtTuARwCm4H06zGPI9Nv3A3MhiR/Mdk+XweB
 H7ccQ5bZXPe37Jg/qKaEBf256J/Dakt4TR2vmSO8StzSVKlvDeYPKCz/GczzxuWZci/gdc3I5z4
 e7ua6wt6Tu81QBy9QIx9mbtLC4R6Z2NYQG/hW/dB1+UJoBmSDA/WzC7IAw6oW1n51fKon+VYVzx
 2gu0jC/qeoEXnTbW3yW0qt4q/uwMQIDSnGJvGXH0PbijPYoC8q5kuEhebrT0koaPNXoWryOOY9x
 3K2gORNdDa7YlouO4+KpGMBc1DyZhwNOjCyTmkTZbA7VEm
X-Received: by 2002:a05:690e:813:20b0:67a:82b2:2044 with SMTP id
 956f58d0204a3-67df4454ad9mr10713908d50.95.1796279034721; 
 Wed, 02 Dec 2026 22:23:54 -0800 (PST)
X-Received: by 2002:a05:690e:813:20b0:67a:82b2:2044 with SMTP id
 956f58d0204a3-67df4454ad9mr10713896d50.95.1796279034129; 
 Wed, 02 Dec 2026 22:23:54 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df3378f59sm18391790d50.14.2026.12.02.22.23.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 22:23:53 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 01:23:51 -0500
Subject: [PATCH v3 2/3] mach-snapdragon: allow selecting the boot CPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-monaco-ventuno-q-v3-2-a244055e5e5d@oss.qualcomm.com>
References: <20261203-monaco-ventuno-q-v3-0-a244055e5e5d@oss.qualcomm.com>
In-Reply-To: <20261203-monaco-ventuno-q-v3-0-a244055e5e5d@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Pavan Kondeti <pavan.kondeti@oss.qualcomm.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 0ifORWjezzVir6K6wjV7o7KxOeH3LCEO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfXz3/5Yf4BQ9Wk
 VYA6B/yU7H194kXMJ0gLleI2ehqELFdWcITYxXq17/5nttcF5rv1Iegl4Cwg+JAa9BCDXgvUbBt
 yOmKrUE9NS1q8M0QVj207fHrU4w7kvo=
X-Proofpoint-ORIG-GUID: 0ifORWjezzVir6K6wjV7o7KxOeH3LCEO
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b110afb cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RxCwNDrfnF6pM0HBjC4A:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNSBTYWx0ZWRfX+w8poHZtC/Ht
 +dWuXJ23JDb8FhhdKT9qcSp8cPhR55LBkPVws6X+nEJrJGscpBPWydFpqztFtumhWIUZroonprO
 BrmGIv83vpuyz0S6hRPgI8SR/P6LxZpbjIMnMjm2QZ26r4daJoXsHxEI4ayjyeJD+4EIZjFIgrs
 wpGBY/AGkH5E/mxMmH3l7DHBsj1JQ/qw9iNnczUuuH2lb6QpPaClFNrzkZwQhwvw4zo081gQmhz
 JcZo0AMPuYhDEax3lz4Y+I4j6dN79aHh3jSkDYOE9MxlV3sW6khqXjORfcWByQYLDCGYyqcSHof
 7q07MZt+wu3tgAgGwPAY9p4zH5tck/Xjeeq+n0TXM5zMWLxci44wMMVRzULUtAhtuwKwoRu7RcS
 4hV06eoPsWZSuD7cX2Z+IPyBvuBmYxnVRZM0qPWAoyGhfK1ntdwzpHst97jPEiE0I4rw0s/QjpJ
 x4JFoGxNm49SQHa7Fvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030025
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On QCS8275 the Cortex-A78C cores implement pointer authentication and
the Cortex-A55 cores do not. Linux enables the feature when its boot
CPU has it and then refuses the CPUs that lack it, so a kernel entered
at EL2 on a Cortex-A78C brings up four of the eight cores:

  CPU features: CPU4: Detected conflict for capability 5 ((null)), System: 1, CPU: 0
  CPU4: failed to come online
  smp: Brought up 1 node, 4 CPUs

The stock boot chain also enters Linux on a Cortex-A78C, but its
hypervisor hides pointer authentication from the kernel, or its EL2
configuration passes arm64.nopauth. U-Boot after TF-A has no
hypervisor and does not own the command line of an EFI boot.

Add a boot0 hook that starts the selected CPU at the U-Boot entry point
with PSCI CPU_ON and turns the entering CPU off, so Linux boots on a
Cortex-A55. The CPU is a build-time MPIDR: the hook runs before U-Boot
has a device tree. As a member of the boot0.h choice it excludes
QCOM_EL2_GUNYAH_EXIT_SUPPORT; the TF-A chain has no Gunyah to exit.

Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 arch/arm/mach-snapdragon/Kconfig                   | 21 +++++++++++++++
 arch/arm/mach-snapdragon/include/mach/boot0.h      |  2 ++
 .../mach-snapdragon/include/mach/boot_cpu_boot0.h  | 30 ++++++++++++++++++++++
 3 files changed, 53 insertions(+)

diff --git a/arch/arm/mach-snapdragon/Kconfig b/arch/arm/mach-snapdragon/Kconfig
index 2c182c7b974..6631bfea02c 100644
--- a/arch/arm/mach-snapdragon/Kconfig
+++ b/arch/arm/mach-snapdragon/Kconfig
@@ -88,6 +88,27 @@ config QCOM_EL2_GUNYAH_EXIT_SUPPORT
 	  register configuration in start.S so that U-Boot can run properly
 	  at EL2 to support hypervisors requiring EL2 privilege level.
 
+config BOOT0_QCOM_BOOT_CPU
+	bool "boot0.h hook to run U-Boot on a selected CPU"
+	select ENABLE_ARM_SOC_BOOT0_HOOK
+	help
+	  If U-Boot is entered on a CPU other than QCOM_BOOT_CPU_MPIDR, start
+	  that CPU at the U-Boot entry point with PSCI CPU_ON and turn the
+	  entering CPU off. PSCI must be available through SMC.
+
+	  On QCS8275, a kernel with pointer authentication enabled cannot
+	  bring up the Cortex-A55 cores when booted on a Cortex-A78C.
+
+	  The hook replaces the Linux kernel image header, so ABL cannot load
+	  such a build.
+
 endchoice
 
+config QCOM_BOOT_CPU_MPIDR
+	hex "MPIDR affinity of the CPU to run U-Boot on"
+	depends on BOOT0_QCOM_BOOT_CPU
+	default 0x0
+	help
+	  Aff3..Aff0 fields of the target CPU's MPIDR, set by the board.
+
 endif
diff --git a/arch/arm/mach-snapdragon/include/mach/boot0.h b/arch/arm/mach-snapdragon/include/mach/boot0.h
index c34627cf62c..e434535fa52 100644
--- a/arch/arm/mach-snapdragon/include/mach/boot0.h
+++ b/arch/arm/mach-snapdragon/include/mach/boot0.h
@@ -10,6 +10,8 @@
 #include "msm8916_boot0.h"
 #elif defined(CONFIG_QCOM_EL2_GUNYAH_EXIT_SUPPORT)
 #include "gunyah_exit_boot0.h"
+#elif defined(CONFIG_BOOT0_QCOM_BOOT_CPU)
+#include "boot_cpu_boot0.h"
 #else
 	b	reset
 #endif
diff --git a/arch/arm/mach-snapdragon/include/mach/boot_cpu_boot0.h b/arch/arm/mach-snapdragon/include/mach/boot_cpu_boot0.h
new file mode 100644
index 00000000000..f278360d0b3
--- /dev/null
+++ b/arch/arm/mach-snapdragon/include/mach/boot_cpu_boot0.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Move to the CPU selected by CONFIG_QCOM_BOOT_CPU_MPIDR: start it at _start
+ * with PSCI CPU_ON, passing x0 as the context ID, then turn this CPU off.
+ */
+#include <asm/psci.h>
+
+	mrs	x9, mpidr_el1
+	ldr	x10, =0xff00ffffff		/* Aff3..Aff0 */
+	and	x9, x9, x10
+	ldr	x1, =CONFIG_QCOM_BOOT_CPU_MPIDR
+	cmp	x9, x1
+	b.eq	reset
+
+	mov	x19, x0				/* preserved across SMC */
+	adr	x2, _start
+	mov	x3, x19
+	ldr	x0, =ARM_PSCI_0_2_FN64_CPU_ON
+	smc	#0
+	cbnz	x0, 2f
+
+	ldr	x0, =ARM_PSCI_0_2_FN_CPU_OFF
+	smc	#0
+1:	wfi
+	b	1b
+
+	/* CPU_ON failed: stay on this CPU. */
+2:	mov	x0, x19
+	b	reset
+	.ltorg

-- 
2.47.3

