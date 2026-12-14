Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAD3606A329
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Xdarzu31;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJe7AHDU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N0xwRVY+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5233060743;
	Mon, 14 Dec 2026 11:15:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id scM9NAJ2Esgs; Mon, 14 Dec 2026 11:15:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB89060786
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797246956;
	b=OGVGrxYJvj3+8oLUyIuKUV+X+1XKbNK+foyyEFCtyG7Sgt0i3YUXVN0U3QmlheRQSDFE
	 v9v0pm3K28HuSPMmttJ3K07NpHK5fkOtWzHzxOASqTYpZNtQmN5aHidkiNg9BIhpXoCE2
	 pswcqAFevG9NPRhwbWTxUf2ZxLCcyiygT3xhR2nKqFHONMRh1EdBcvoSV0eGVlMvQMu36
	 2rvAE4SDccRGaRfOqeVgFqpQcBUZxM5Pqc9cQv9mWOzjiD9r1CjaZrZS6wXu6KKW2NO9M
	 XgEz0RfJutVS4z2FzTyLabv38XwCFrDlOHjt373mzMlf9T3uAHVHGtjsyziN/Ejatdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246956;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7ld+Ji+MLGSdXt0kTlmXm4EosDkc9p0//HrGVhCm2pA=;
	b=GokSBGgNcxhiA0Ly3jl8ZluvQW6/JWgQKa3TQiYKfwdBmGN5yuLCmhfBSWhtApFFbaGY
	 Adx9u/pPP393BdWkj1f9x9PTj3vfIWI79GSaSj+KX19kA3iW7eCPuFd7jnfSCuVXLaZNx
	 nv5qxcy3vBpA18OK8udE25Abwuvxf+uOBxrXQMXSmQF5010KbzshMJt+1GprO90D3F3Yy
	 jeISErKB3SOqWSd//IDhKlObAuQxHe6fmXP3s8cYG4Mochpr+MQKHkoWCW5aMsGtveagC
	 h8Hj6nGmeNOYq+lC6jUJsOS/UsQgvHSnlRrdqxWKYVZHRFfpWkMAczE91j1HkPXZw2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797246956;
	bh=7ld+Ji+MLGSdXt0kTlmXm4EosDkc9p0//HrGVhCm2pA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xdarzu31n0bVLLE23kGp7nUHqYt1bJD4IqcYNKTkSqd5aYsASE2ceYOHs7oQwiHKT
	 0wj6hsIOM/8iu8bOPZPggG0ZHyjBKcS7fsMMfRxRXkrwjGlaFuPzoD613zmdnTNKLK
	 X6mPCGDk7i+BSDnAtDIycs4r2tiM7aumKZ59B4TdJHm6131RDuv1aoirlO1LJv/odD
	 wU5rDX+Pv9VkpClOy+bHOCAoozKVoXrtYMBMn6lbiZI+iXcbGMU0HqU3ZDwXgFQhB+
	 LXXnURjlrDxG6nLiUonGV4FA8ADUUcYWzD2efynON7R1WYTJJQBgNI3udfTTq1Mtb6
	 9WlPN447eIScA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB89060786;
	Mon, 14 Dec 2026 11:15:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A460778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F032C40712
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XXJUgPEH3cqN for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:15:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F3033406E1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJe7AHDU; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=N0xwRVY+
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F3033406E1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:48 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEAhD0a2707107
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7ld+Ji+MLGSdXt0kTlmXm4EosDkc9p0//HrGVhCm2pA=; b=DJe7AHDUx5EjSaEa
 aM1KujsFD99rPJkTqgF9zDTL0Xv+DfaW7Ewf/AsTxG9YMvh2JiEK4wD+yY8qcXLf
 IO5JCcXJw6e30RJOGBOwb9xMqlplchyzbwR6thdn/Y5B05pu0MRNYB3xzQmEtvAC
 CyGkFYYpItUY3e23TfZzItsO7EBdHyTds9u7Nle46mL3lOyyjwwPyoFYPoQzwVzU
 kcSuQ1K1K5e/dDstOCmY603DJxyXKlWmpOvWe2bY4fkcKLv3wANgdIz6zebQ5vik
 wU+80XjLjv3fCgIWosszqtI3mNLrx2GVvzy9JfF3A1yTmCrJ+mHTNqVdLQW3znVy
 wsFTTg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs8u8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:47 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5602a8d7ca4so1821461cf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246947; x=1797851747;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7ld+Ji+MLGSdXt0kTlmXm4EosDkc9p0//HrGVhCm2pA=;
 b=N0xwRVY+F88Fou8I7Djt68U6HmTn0b7jQD3LSBU441/eqMPR9sIbOuSAatz7K1qrN0
 Ll4M83lfJtt0IlWKUlz3GFNZi2jsS/afgHF44F4tvpSqV5uyuPWqoT3jhwkRwvXgMJmz
 5ZrMaFQpXSOP/79yFQnG5MNjHBnutpi1iT5hLeo2p/QyRyrcqGxcJe+HBor4YskaHydN
 uCQROXg16cEheUPw2JBp7iD+Nof72rqshgW08YI7pWt2nADJoAX95w74b5jCAwWtMpre
 cLwGt/wUBdlBJ12xxGQurgd7V8ddGP5AZOdgJtEQxqCp+zRg0nFA1nhKY3LIBrnT75SE
 hycg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246947; x=1797851747;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7ld+Ji+MLGSdXt0kTlmXm4EosDkc9p0//HrGVhCm2pA=;
 b=IpfbkrWKrgaNeYcG46PjD6E7jMUX+vdGDRqc0iHFgBFsmOeZBQ4uK6gg+0ih7o8Tlc
 nLZNJaG3E2fTo+Gv0yyMDMADe7XG2dqO74B6qNOQUpK8aPX/4aHMdm/PQ5FQO5uIlhaV
 q7BosMNGKMfVun+7ElHUsBIy7w4C+eWeNJ6ADE6IX9dJZTOPbYWxn34EmhVHqymH390r
 xzQFqLrgatkAd2uqjITfD9KInbA+VuZNnF2xg6UoCwk3m3yROIuHGpMbYaSLiqjFMduk
 3sJzuHo/lq8GSh0tMdfmySiSyLlvV8q97Re+N7/r7PYXRfqbOxlVfZRQFx7W8nX8+c1Q
 G0dA==
X-Forwarded-Encrypted: i=1;
 AL+hErFgSxGH78i80oYOuzZr84R/S9PzCiJ0yrCL6tJGDsGStqYdL6f6gc+QDUOv5leVGD28dK1k/zs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8aVK7XmPRoZaujwDWwsy0fz2kSSCUqYu10Hz64Fn7BFbR6Ge3p
 YdMOehkjPmCP7bI0807qoyOPRJcm+Ves3Gu0xZF2qDwfvAy8hHusYxEWlQVW9v+YnZRjHzxOoY7
 DVn1RqWMkC+BxtGJHTuMrq+i90K441QnK63esb36QnixO8NhlPOB0b4BiIu2gskqix9Z6okSNEe
 3hubY=
X-Gm-Gg: AZFdTZeYKfkQL1T+vZ7CFEViCmozkb1kD0j1UeWQJ2Ct2NlOZuDYx4kp8DZEJnwDGpS
 t3WeNo+bI9zYKXuIUjOCz0ao38+pzayafDM7FFf41i9sNmys2V99DOn+BuQD/SMP3zJVsvT1Jlf
 XRlyKzuEVWNuCPI13J/wXrKJpfpz5VKZ3/EMW463eQ43JJ29xW8btmVgyRse9e1kKZ/7r7g28Xi
 tc4YQDEOlpO7BpKtlcMMRfVBot8MaCGNrmKaK8nWju9jdUqfXc02il7We48oYfSIlWTs3aBlmfe
 Dj3jWX4qnYevcrePF0mRcwSu2aQVcX14Hoz7Xd3JO9ovG1lC2fZ8ckasz6Ernl7KBsOGSPGL6zh
 Xe2BnZmc06NE91sBT3JbmNebnitUC0+oHujTotvD2/s43Yk23emmzCvUWfGiq1yfIddJlpqTduC
 DddbzKY/xVcAry
X-Received: by 2002:a05:622a:190e:b0:55e:2ca9:478f with SMTP id
 d75a77b69052e-55eab5c48f9mr117080131cf.56.1797246946354; 
 Mon, 14 Dec 2026 03:15:46 -0800 (PST)
X-Received: by 2002:a05:622a:190e:b0:55e:2ca9:478f with SMTP id
 d75a77b69052e-55eab5c48f9mr117079501cf.56.1797246945670; 
 Mon, 14 Dec 2026 03:15:45 -0800 (PST)
Received: from [127.0.1.1] (93-159-22-70.cgnat.inetia.pl. [93.159.22.70])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6d35sm170181766b.52.2026.12.14.03.15.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:15:45 -0800 (PST)
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:15:33 +0100
Subject: [PATCH v3 5/6] power: domain: add the Qualcomm RPM power domain driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-qcom-rpm-glink-v3-5-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
In-Reply-To: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Biswapriyo Nath <nathbappai@gmail.com>,
 Stephan Gerhold <stephan.gerhold@linaro.org>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX7xcMXfMbDpz8
 cL9rBJ5S+WdlmAW6Y4QbWyrwxI7uBAPTcLhYblCzAOZQcw66tZz0Z73rU3ao8eDBhUR3iNKbwGO
 5dDuqXlVIDDF43uEEt/U8dBtWN1yNdDcItqkXwfgpbOomoYqiPHxmgCKJUlBo8vZ6IYh9O/yRY6
 LhkDUSZpRNpvL/10ZPFBYV43X8IqSzjJZpmjPiy7gipdT/Ocb7zBS0n8W5grIRubkS+sPRMlK/n
 vdkIs4M2sJDNb1ZsaBqgmbchMqCi23IySvkAtX9foDUGQquoeEhzc6vKZd4CbsPXg6hmPS9sf2i
 Mv4Kt0rW1O/0epbTH6vOSiStrzNnGzQjtlnnUZBbnGbXe8OdICLYld9bwJxnqEfOJoYhHk2A0PZ
 gI0FTkFdcKgUqn3Tmx9ncUPLJASE0mjeZ6tqIAsLwfldCfsaSBnuYqpIzwIz0IQRS2SHKtk01EY
 swa9dI9ISgtKldIlr8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX2C9Bcs/OVOqL
 qrzRRY/LSlBRaguKxho1LdVFvVw2W0xxHG+nxMmZuEjbLyl2F3J5pDAdaoExWrGbWsCNSUA1taY
 i6NZcrZUu4Cx7+MHNlZC8hpxvgQw8gU=
X-Proofpoint-ORIG-GUID: ySKpaj4OlR-T6pOpX6_I7wTvFyRRjSOe
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fcfe3 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=ySe+0nHqNG5yihRO1pIWsw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=8h4KQf4pH4XkToucUegA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: ySKpaj4OlR-T6pOpX6_I7wTvFyRRjSOe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a power domain driver for the CX/MX rails of RPM-based SoCs, with
the QCM2290 and Shikra tables of Linux's rpmpd.

Powering on sends only the "swen" enable vote, like Linux's
rpmpd_power_on() without a performance state, so the level voted by
the boot firmware stays. Powering off keeps the vote: dropping CX or MX
before the kernel starts would take the buses down. Without a usable
RPM link the probe fails with -ENODEV and consumers carry on as before.

Tested-by: Biswapriyo Nath <nathbappai@gmail.com>
Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
---
 drivers/power/domain/Kconfig      |   7 ++
 drivers/power/domain/Makefile     |   1 +
 drivers/power/domain/qcom-rpmpd.c | 169 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 177 insertions(+)

diff --git a/drivers/power/domain/Kconfig b/drivers/power/domain/Kconfig
index 13a661ce04f..7a469468298 100644
--- a/drivers/power/domain/Kconfig
+++ b/drivers/power/domain/Kconfig
@@ -102,6 +102,13 @@ config QCOM_RPMH_POWER_DOMAIN
 	  The RPMH power domain driver is responsible for managing power
 	  domains on Qualcomm SoCs.
 
+config QCOM_RPM_POWER_DOMAIN
+	bool "Enable the QCOM RPM power domain driver"
+	depends on POWER_DOMAIN && QCOM_SMD_RPM
+	help
+	  Power domains (CX, MX) of Qualcomm SoCs with an RPM, such as
+	  QCM2290, voted over SMD RPM.
+
 config RENESAS_R8A78000_POWER_DOMAIN
 	bool "Enable the Renesas R-Car MDLC Power domain and reset driver"
 	depends on POWER_DOMAIN && ARCH_RENESAS
diff --git a/drivers/power/domain/Makefile b/drivers/power/domain/Makefile
index 3b816ed3bed..b57fe297d44 100644
--- a/drivers/power/domain/Makefile
+++ b/drivers/power/domain/Makefile
@@ -25,6 +25,7 @@ obj-$(CONFIG_TARGET_MT8365) += mt8365-power-domain.o
 obj-$(CONFIG_TARGET_MT8366) += mt8366-power-domain.o
 endif
 obj-$(CONFIG_QCOM_RPMH_POWER_DOMAIN) += qcom-rpmhpd.o
+obj-$(CONFIG_QCOM_RPM_POWER_DOMAIN) += qcom-rpmpd.o
 obj-$(CONFIG_RENESAS_R8A78000_POWER_DOMAIN) += renesas-r8a78000-power-domain.o
 obj-$(CONFIG_SANDBOX_POWER_DOMAIN) += sandbox-power-domain.o
 obj-$(CONFIG_SANDBOX_POWER_DOMAIN) += sandbox-power-domain-test.o
diff --git a/drivers/power/domain/qcom-rpmpd.c b/drivers/power/domain/qcom-rpmpd.c
new file mode 100644
index 00000000000..59910d0a84a
--- /dev/null
+++ b/drivers/power/domain/qcom-rpmpd.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm RPM power domains (CX, MX and friends) voted over SMD RPM.
+ *
+ * Powering a domain on sends the enable vote only, as Linux does until a
+ * consumer sets a performance state: the level the boot firmware voted
+ * stays in place, and U-Boot neither raises it nor clobbers the sleep set
+ * an always-on peer shares with the domain.
+ *
+ * Based on the Linux rpmpd driver:
+ * Copyright (c) 2017-2018, The Linux Foundation. All rights reserved.
+ */
+
+#include <dm.h>
+#include <power-domain-uclass.h>
+#include <dm/device_compat.h>
+#include <dt-bindings/power/qcom-rpmpd.h>
+#include <linux/errno.h>
+#include <soc/qcom/smd-rpm.h>
+
+#define RPMPD_RWCX	0x78637772
+#define RPMPD_RWMX	0x786d7772
+#define RPMPD_RWLC	0x636c7772
+#define RPMPD_RWLM	0x6d6c7772
+
+#define KEY_ENABLE		0x6e657773 /* swen */
+
+struct rpmpd_req {
+	__le32 key;
+	__le32 nbytes;
+	__le32 value;
+};
+
+/*
+ * The AO and VFL variants of a domain vote different keys or sets of the
+ * same resource; for the enable vote they are all the same resource.
+ */
+struct rpmpd {
+	u32 res_type;
+	u32 res_id;
+};
+
+struct rpmpd_desc {
+	const struct rpmpd *rpmpds;
+	unsigned int num_pds;
+};
+
+struct rpmpd_priv {
+	const struct rpmpd_desc *desc;
+	unsigned long enabled;
+};
+
+#define RPMPD(_type, _id)		{ .res_type = _type, .res_id = _id }
+
+static const struct rpmpd qcm2290_rpmpds[] = {
+	[QCM2290_VDDCX] =	RPMPD(RPMPD_RWCX, 0),
+	[QCM2290_VDDCX_AO] =	RPMPD(RPMPD_RWCX, 0),
+	[QCM2290_VDDCX_VFL] =	RPMPD(RPMPD_RWCX, 0),
+	[QCM2290_VDDMX] =	RPMPD(RPMPD_RWMX, 0),
+	[QCM2290_VDDMX_AO] =	RPMPD(RPMPD_RWMX, 0),
+	[QCM2290_VDDMX_VFL] =	RPMPD(RPMPD_RWMX, 0),
+	[QCM2290_VDD_LPI_CX] =	RPMPD(RPMPD_RWLC, 0),
+	[QCM2290_VDD_LPI_MX] =	RPMPD(RPMPD_RWLM, 0),
+};
+
+static const struct rpmpd_desc qcm2290_desc = {
+	.rpmpds = qcm2290_rpmpds,
+	.num_pds = ARRAY_SIZE(qcm2290_rpmpds),
+};
+
+static const struct rpmpd sm6125_rpmpds[] = {
+	[RPMPD_VDDCX] =		RPMPD(RPMPD_RWCX, 0),
+	[RPMPD_VDDCX_AO] =	RPMPD(RPMPD_RWCX, 0),
+	[RPMPD_VDDCX_VFL] =	RPMPD(RPMPD_RWCX, 0),
+	[RPMPD_VDDMX] =		RPMPD(RPMPD_RWMX, 0),
+	[RPMPD_VDDMX_AO] =	RPMPD(RPMPD_RWMX, 0),
+	[RPMPD_VDDMX_VFL] =	RPMPD(RPMPD_RWMX, 0),
+};
+
+static const struct rpmpd_desc shikra_desc = {
+	.rpmpds = sm6125_rpmpds,
+	.num_pds = ARRAY_SIZE(sm6125_rpmpds),
+};
+
+static int rpmpd_request(struct power_domain *power_domain)
+{
+	struct rpmpd_priv *priv = dev_get_priv(power_domain->dev);
+
+	if (power_domain->id >= priv->desc->num_pds ||
+	    !priv->desc->rpmpds[power_domain->id].res_type)
+		return -EINVAL;
+
+	return 0;
+}
+
+/* As Linux's rpmpd_power_on() with no performance state set */
+static int rpmpd_on(struct power_domain *power_domain)
+{
+	struct udevice *dev = power_domain->dev;
+	struct rpmpd_priv *priv = dev_get_priv(dev);
+	const struct rpmpd *pd = &priv->desc->rpmpds[power_domain->id];
+	struct rpmpd_req req = {
+		.key = cpu_to_le32(KEY_ENABLE),
+		.nbytes = cpu_to_le32(sizeof(u32)),
+		.value = cpu_to_le32(1),
+	};
+	int ret;
+
+	if (priv->enabled & BIT(power_domain->id))
+		return 0;
+
+	ret = qcom_rpm_smd_write(dev_get_parent(dev), QCOM_SMD_RPM_ACTIVE_STATE,
+				 pd->res_type, pd->res_id, &req, sizeof(req));
+	if (ret) {
+		dev_err(dev, "failed to enable domain %lu: %d\n",
+			power_domain->id, ret);
+		return ret;
+	}
+
+	priv->enabled |= BIT(power_domain->id);
+
+	return 0;
+}
+
+/*
+ * Keep the vote, unlike Linux's rpmpd_power_off(): U-Boot switches its
+ * devices off before the OS starts, and the RPM holds the last vote until
+ * the kernel's driver sends its own. Dropping CX or MX in between would
+ * take the buses down under the booting kernel.
+ */
+static int rpmpd_off(struct power_domain *power_domain)
+{
+	return 0;
+}
+
+static int rpmpd_probe(struct udevice *dev)
+{
+	struct rpmpd_priv *priv = dev_get_priv(dev);
+
+	priv->desc = (const struct rpmpd_desc *)dev_get_driver_data(dev);
+
+	/*
+	 * Without a link to the RPM report "no driver", so that consumers
+	 * carry on with the votes the boot firmware left.
+	 */
+	return qcom_rpm_smd_ready(dev_get_parent(dev)) ? -ENODEV : 0;
+}
+
+static const struct power_domain_ops rpmpd_ops = {
+	.request = rpmpd_request,
+	.on = rpmpd_on,
+	.off = rpmpd_off,
+};
+
+static const struct udevice_id rpmpd_ids[] = {
+	{ .compatible = "qcom,qcm2290-rpmpd", .data = (ulong)&qcm2290_desc },
+	{ .compatible = "qcom,shikra-rpmpd", .data = (ulong)&shikra_desc },
+	{ }
+};
+
+U_BOOT_DRIVER(qcom_rpmpd) = {
+	.name = "qcom_rpmpd",
+	.id = UCLASS_POWER_DOMAIN,
+	.of_match = rpmpd_ids,
+	.probe = rpmpd_probe,
+	.priv_auto = sizeof(struct rpmpd_priv),
+	.ops = &rpmpd_ops,
+	.flags = DM_FLAG_DEFAULT_PD_CTRL_OFF,
+};

-- 
2.53.0

