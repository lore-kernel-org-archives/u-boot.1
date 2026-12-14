Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B32606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cEAQoRrk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=frZZPac7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DGA3bZZB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDA5060A3C;
	Mon, 14 Dec 2026 17:07:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UpORdw4AYown; Mon, 14 Dec 2026 17:07:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ACCB460A5E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268068;
	b=AtN/iHAlVAVCWCTdzbY+9RNSofYapNFwOb+SUl7zSfcn/epT7gwZKl70Oj1PNERtpLy9
	 U/LPXVITdLObC2qAEHcp6xxw388iT0XbMa3+qyo5TC4kNJBSFnSpXvc8eTH8MoCjSJ/pL
	 fJYOaUWYQZ8MK5+DlJnKbfO3xn0rwR+9+cZZ/1ACWX2RzsKakrLEDYTzZf8uQ8iT/WfCC
	 OKLOkCQWYKY7LtpKVwRhm4AYY7k+APxYUx942pEHrN+5uJwjQVi+scW8Ujz7CGvHCDlWf
	 7EWoXy+fuCzjRs288fN7DA6+d/iDyEHh+pA38+2lAgo9ADiWs1Jr00G0cB/k+q6PQ/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xG5XMypBLsaXuVHavFntDtalNUbB+0t1Zt+bpkXpF4Q=;
	b=s9ktI58UYaraSzP8ZDfaV90oZ572N4aN99lrCEJlk2yt1jIYZZvWsQzAQBuAUR82rqD9
	 pvVhqfLnU5YQs0tuQzF6+m6rRPj4uoL37K2HoPm8nViFeYUEXHrZ8UFoVYVTH+c4+4p7Z
	 T5OkYFI6N1dLTTI2l2zxHo7Da4SeIVdoLDXf6l0mXsnGnLT/2wlLiqa+BZfvAwoNfHI9l
	 m7U/TS4wWrxC2qHf1E4C3VUKH90/2eYFn7l/oOTS8Mqc0xW/0ub8zTgIwx5JLG1dLJY2w
	 nxKmZ4Zzv5eZckpy44AeYdkElosRBFXmAdFvDwKHwx6CxXAn0iI6yb/BTw1eE3O1p4A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268068;
	bh=xG5XMypBLsaXuVHavFntDtalNUbB+0t1Zt+bpkXpF4Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cEAQoRrksLDrMTgnCo1qTN8w9cZyZtpi7pl09CN73i3GB6kUlU45mjPyfb2ESWM4F
	 YJJM4p+av8FHxEFd/8k2dXVFtnJbWIC77plog9YHth6GsEWyqFsSzcopyWYKw5yAzO
	 w86RqmYyiMRIBahkXj/BHy92S/JXrRo29EQeq6aWQbZeLQgvUUg1Vbq6X3ejmZNtbp
	 /BWaC8GhGf7WINMh8fjJsBMGa4zserAGQDFkmANWOHnQDBiHXbtoXX7ImOLsXVLcHd
	 EQkNJFji2U7Vhx8+2X7lKr5a3+uhBDkqSDQlbTWHPqTWfuxvUYugb12nB8d1MzLM4g
	 mcvvFlDSy0bvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ACCB460A5E;
	Mon, 14 Dec 2026 17:07:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6ED1025C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6C576406CB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9h6uuno7yVYa for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:07:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 31793406F2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=frZZPac7; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=DGA3bZZB
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 31793406F2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:45 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBNXX3451118
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xG5XMypBLsaXuVHavFntDtalNUbB+0t1Zt+bpkXpF4Q=; b=frZZPac7ohA56pqb
 NzSbcs3EL+W6TCGlM/9+Ul++SW9mZMIbdjzFIkFBFECBmb950NY5p2OEa4XIBxvk
 w7ZIC5DpdxzRb3CZznEygHFJN0Ml/tLfsX1aCnAjHFdlNPz+LAo6EVC2AMQxb1RA
 rVIoK6DloUM7Lj6s6bOLoFxw0xeUXhDBdKSe6tIknVzkCLarLQLZ5jGZnmFKg7zC
 axcb9+7RihP1kJ6XCiRq1pgBZPC5ZxbfaVtkzEUxH1YpmpNtzUGmSU/BKN07N2v7
 Na5cs8KIHsbB/5Jg2eTUwW4mfBhKPYLIE1QjlXSvTa69HVvqOj+RenWEaKUU6rdK
 OQCApA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfh4er-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso2171893a91.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268064; x=1797872864;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xG5XMypBLsaXuVHavFntDtalNUbB+0t1Zt+bpkXpF4Q=;
 b=DGA3bZZBxfP4YANB7cJM9wPLypKs2rqLZefjG36+w9dXglzaDQPbuTZYFyEJFnWIXf
 11thYQJF/i+nHoE9Pqh8W3zwX7vsxCjOhS5zID0aJG/JIh7STXiPpXyWIMXuarEtgrMx
 OIO7Mlk7wUzCFst3nfqcGny8GEmYrXMn4pCFksPmTvI2AKppquDbS42Vi4C5I2vT64F1
 /q9jXya12dGxm8Vt3GiJL7E4bd5VNXEz4kOOVx6KEsnmuPaX4ZAeATADU4LEWjacin06
 6hc7d5ZFzlDJhOQF1XfNZ5q8KPDCCare3K57TvOjg6HlJkRhbDhPms3tBxB4NEM2gZWh
 ZKmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268064; x=1797872864;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xG5XMypBLsaXuVHavFntDtalNUbB+0t1Zt+bpkXpF4Q=;
 b=tAOFRLD73C2tSr7LOtRD7mekSSSegZuy7uzb0hugFabLAEGaVb4oq9yQtDl5qsCx14
 MLQRXk/Jr2TvnPFFexjcPcf6pliTqLO6sU6eqUARVX/fILiivP4XX+0JOyKkHdhWzYJr
 TH0TpX7rLByNwb9GSvmuZoxW7rN3UOHaKXHXvqq/zApABE1J8sIUWRVR40FAyD7ZheEB
 M+kAOlnOhF+BhST/lkpUN+PVQYsRquW8FdPQeZpL36mj7ENW7O2S2CG7T2MWBoxobS8R
 +Rt5MCRDmp1rKuoa0d0O/kD8sNvTqaM1r2ZaGTxdEJya6S60TNc5CsBbIERxZnqjCoX7
 HWZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF2kmHDN1g11nygtDxA2712OKdBnESvXqEOIzlK1Vt7EozKJ+kJwrEg7uB+vJm97mjlmYqT9ss=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG23MhDkxOGcUmrUWlyQdplwGhO8E0/fJe7MyQlaGiEycEME8AY
 UMK2DRfX7sqMcHDP83dSooH45e8iOdUD8FnotQYsT48U/MGWqGtgaaCVU1iUdWTjzoAv10QTmNe
 6/zJ7lKXnYWt3WwrOHcHMqbyYmmmeiPCgEqgMRNZTocDqxe8atQPbUmxNHDxqXz9e9Q5Sfe4=
X-Gm-Gg: AZFdTZfX85maKSnrOo78V8ma/hVe1tU7bbntUqz73vSmFVzWg3MGf5lRz4Skn4l6eyu
 93w15fqanSbigSaSdJ5izDKgsVV6NtlyJteASX0ZMt37oQgs2A9yEaqcaoZNBsulDVyxQqYK4JG
 qONfPjrjvNClyey0BXzfNZ3lTzoipmMCMiavMwzSvbcXHftf1rWuE2Sz+EcNBnIwMi2wckvungx
 Vw69AqlzC9zDogqR/QE4DUlU9ViLF1R0+IT9ff28uL5Va/Gn67PI+SIeX9C3nqeNQIRUm4e4Zd8
 MvrOYm3vvslSxlPAE1d5FOMfgbkuY469ZQdzuQd6jV9i/RvLZmzqHQWYQmhorkashwL36zHpNep
 KDj0IWEWKd0KGe14RdDmfja0pcAoetAGlbzvHcK4YeLHiG+2X/BkpfPFR1+8EohFBGBCvkcPJVY
 mKsqgGrg5K7sljTM3G2Xq+IG2rvPBGjed+XN+bEIzT9XQgZ2u6+nTMJ3ZWNsU6reg+XabcxLp0x
 qWs
X-Received: by 2002:a17:90b:1642:b0:3b8:23d1:bb48 with SMTP id
 98e67ed59e1d1-3b8ea0309b0mr5360555a91.49.1797268063509; 
 Mon, 14 Dec 2026 09:07:43 -0800 (PST)
X-Received: by 2002:a17:90b:1642:b0:3b8:23d1:bb48 with SMTP id
 98e67ed59e1d1-3b8ea0309b0mr5360523a91.49.1797268063014; 
 Mon, 14 Dec 2026 09:07:43 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5e5543sm822691a91.3.2026.12.14.09.07.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:07:42 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:37:14 +0530
Subject: [PATCH v4 4/7] fastboot: block: Share the GPT and MBR flashing
 code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fb_gpt-v4-4-645c4b448c2b@oss.qualcomm.com>
References: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
In-Reply-To: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268033; l=4569;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=wyjAPVQMg8aCD9dNaE0paKweUtyhYvKsG12G7BDQ7ZY=;
 b=TgJ3qaoFgeNyZxYoXS53NBo0oEf/1O0FMCGa3IDxZXSCnbqRHhmjVLHodLA9Yp5KX5XB/E1Bn
 /r93zEy6ntQDAuTfU0t/EzhKR4rqAyXSuLVjxXpvW/SSwkswiEAPCwv
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: x7AuHR2FqPRADjQdhaLfhlnnyKAte0Ws
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX6pBiSVeGhrEl
 w0m3wxfB7liLMhc+jHM6GIqhZcuTVLSAjQEsmBpOVH3muu/MjBvb8QW+Y4P7xWCcTa3lrLmM9vv
 hpFGWPEfCPhf8KVt4qayO4qLOrt6qyH1Rtvls9a3zUrUigM6CPIErLGzIzCx0ya5a0BfzlCr0Gi
 mwOwZ5h+jGwe1qmCEQFpW8SKtZ9eamGY2MC48n/zZIL/v5igILU0BKVbNsR6sWgDXqZGMd1PyeM
 9ol9XQYX3PbjBVr6iLC2dMeOvH2hD/VGYno6N19fKGHXTFMrt5U204IjkT8m+K04bfOLmeXrVZS
 1XOJiSutzuajq2Bb0JzdYmDZsNslAhMl59jZHmL48K7CiVNk4DihQ8bZyFF57j6VMY+rwBPViq1
 lJJkT0NNRLbAKL8RUuDg53nhvuuwJUTlcxBxfeI2icH69kJGdzh+8OEkC/9sK+0xwi/iYswbOGs
 bTx/R/bWG7hMUHm9i5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX9HfufjP8UTwG
 OLZeC7pRzD5sGrkvgae9ZY5bfgYSwNFWQZk40tshoof/72et/kEluClk5Narr4kSc6yPcXhUoZL
 oA0bUakWSURFwv89Bvts5Tb7/NyRBPM=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b202260 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=qX4otdTdsYy3sYxKiHsA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: x7AuHR2FqPRADjQdhaLfhlnnyKAte0Ws
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140068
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

fastboot_block_flash_gpt() and fastboot_block_flash_mbr() only differ
in how the image is checked and written. Move the rest into
fb_block_flash_part_table() and pass it the validate and write
functions.

The messages are built from the table type, which changes some of
them:
- "updating MBR, Primary and Backup GPT(s)" and "updating MBR" become
  "updating GPT on device <n>" and "updating MBR on device <n>". The
  device number matters once the block backend can select the device.
- The response for a failed write becomes "writing GPT failed" or
  "writing MBR failed" instead of "writing GPT partitions failed" or
  "writing MBR partition failed". The console message changes the same
  way.

The "invalid GPT partition" and "invalid MBR partition" responses are
unchanged.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- New patch, split out of the previous one
---
 drivers/fastboot/fb_block.c | 72 +++++++++++++++++++++++++++++----------------
 1 file changed, 46 insertions(+), 26 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index c8f80c86995..8f76dfe40df 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -339,47 +339,67 @@ void fastboot_block_write_sparse_image(struct blk_desc *dev_desc, struct disk_pa
 		fastboot_okay(NULL, response);
 }
 
-#if CONFIG_IS_ENABLED(EFI_PARTITION)
-void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
-			      char *response)
+#if CONFIG_IS_ENABLED(EFI_PARTITION) || CONFIG_IS_ENABLED(DOS_PARTITION)
+/**
+ * fb_block_flash_part_table() - Validate and write a partition table
+ *
+ * @dev_desc: Block device to write to
+ * @type: Partition table type, used in messages
+ * @validate: Checks that @buffer holds a valid partition table
+ * @write: Writes the partition table in @buffer to @dev_desc
+ * @buffer: Downloaded partition table image
+ * @response: Pointer to fastboot response buffer
+ */
+static void fb_block_flash_part_table(struct blk_desc *dev_desc,
+				      const char *type,
+				      int (*validate)(struct blk_desc *, void *),
+				      int (*write)(struct blk_desc *, void *),
+				      void *buffer, char *response)
 {
-	printf("%s: updating MBR, Primary and Backup GPT(s)\n", __func__);
-	if (is_valid_gpt_buf(dev_desc, buffer)) {
-		printf("%s: invalid GPT - refusing to write to flash\n",
-		       __func__);
-		fastboot_fail("invalid GPT partition", response);
+	printf("%s: updating %s on device %d\n", __func__, type,
+	       dev_desc->devnum);
+
+	if (validate(dev_desc, buffer)) {
+		printf("%s: invalid %s - refusing to write to flash\n",
+		       __func__, type);
+		fastboot_response("FAIL", response, "invalid %s partition",
+				  type);
 		return;
 	}
-	if (write_mbr_and_gpt_partitions(dev_desc, buffer)) {
-		printf("%s: writing GPT partitions failed\n", __func__);
-		fastboot_fail("writing GPT partitions failed", response);
+
+	if (write(dev_desc, buffer)) {
+		printf("%s: writing %s failed\n", __func__, type);
+		fastboot_response("FAIL", response, "writing %s failed", type);
 		return;
 	}
+
 	part_init(dev_desc);
 	printf("........ success\n");
 	fastboot_okay(NULL, response);
 }
 #endif
 
+#if CONFIG_IS_ENABLED(EFI_PARTITION)
+void fastboot_block_flash_gpt(struct blk_desc *dev_desc, void *buffer,
+			      char *response)
+{
+	fb_block_flash_part_table(dev_desc, "GPT", is_valid_gpt_buf,
+				  write_mbr_and_gpt_partitions, buffer,
+				  response);
+}
+#endif
+
 #if CONFIG_IS_ENABLED(DOS_PARTITION)
+static int fb_block_valid_mbr(struct blk_desc *dev_desc, void *buffer)
+{
+	return is_valid_dos_buf(buffer);
+}
+
 void fastboot_block_flash_mbr(struct blk_desc *dev_desc, void *buffer,
 			      char *response)
 {
-	printf("%s: updating MBR\n", __func__);
-	if (is_valid_dos_buf(buffer)) {
-		printf("%s: invalid MBR - refusing to write to flash\n",
-		       __func__);
-		fastboot_fail("invalid MBR partition", response);
-		return;
-	}
-	if (write_mbr_sector(dev_desc, buffer)) {
-		printf("%s: writing MBR partition failed\n", __func__);
-		fastboot_fail("writing MBR partition failed", response);
-		return;
-	}
-	part_init(dev_desc);
-	printf("........ success\n");
-	fastboot_okay(NULL, response);
+	fb_block_flash_part_table(dev_desc, "MBR", fb_block_valid_mbr,
+				  write_mbr_sector, buffer, response);
 }
 #endif
 

-- 
2.34.1

