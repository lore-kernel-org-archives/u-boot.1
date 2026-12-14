Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D86606A32C
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HOgM8znn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anZoyrJy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OmUp+e18
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5FEF6072B;
	Mon, 14 Dec 2026 11:15:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RHy6fq1NE8l0; Mon, 14 Dec 2026 11:15:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C077C60724
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797246949;
	b=FSMETCRT6wEeFHEgZUtGjcADqW2mk6DiusDbS9HChgcN5pLyR2YgAR14/TrWlx5qNmgY
	 KIGPtGiznjPAAI8PTZ0t2Ye/OrkERrP3L9pr6iLNP8PAa8asV4jkQgawXUkubGgoklrvq
	 P59jAMS+JzIAR0P8CQt1TMqTGdLZyFeZ7bnJQ89bb82QdrYtwIZMvjEGIWYnz4i6s80YH
	 K3PojqScLsDMAKLWDrNPXLVZneu+Ch2D3LWmMDy0a3d4pXkCpsBUpcCWIKYWX5ycNNM7n
	 4HewFKxUgRKBU726LBWnMd8cZlvYFydmTWfW9q6/8aJe71j2bEzYr50E45zgGM2krAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Yn+f5j2Gl3gStboA9zINPMGgnMdCuCHbmMe7BWsprTA=;
	b=C/Ysf8vGh151uK75v3dKDgDhPke+AwwUg3zQw5vws/89mXZ9vuJ5vB5F5ctKPXUzJItM
	 IuJia0EeQi6xYTAuMHk9lLG5weeQZmeYegDlfeIIRdQK4jtt5vPpuUtqpbqB1PljOS4Rf
	 v4rs7wQaLtVkKvLqmH60F6xLtbvhKK3368ZgfUNupD1GyXhbFjzorkqmLK8fxxzRDlszk
	 W+2gVf1gbFRN1MGDJgIRTCCP1azHD2F96/DUBbvTLMJF/9YzRL3JF5rGVbG/3k95to7qi
	 s0ibljJJDWCMYCoPuScaFIn3zUQd/8aWu2mB9E/+gERx5nEKVKduAeT55tUJUpJb2qg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797246948;
	bh=Yn+f5j2Gl3gStboA9zINPMGgnMdCuCHbmMe7BWsprTA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HOgM8znnM/bIGKw/qH0ncQHk+nCD4dGAJNWJt3SPSSWIERqFs5fCZJTuii8T6xHaW
	 91vtpTMOpeIHk7tvGi2do3fQy8Yu3qRxSNQ0RHwvBeprtkMse8NAcGklvhJdQosPyL
	 dK2WEr93zDzo3xe6l3e5nJLJjUYsbx3YNONKiAz9nxdBFkTqlk/GI4oV8CxAhKJskY
	 mD3eyoqGXsO3YaOAPtKX88oafC8TByAMmgTJElm0o0nBdrmCfPjrxn8GUJCBIH2Z5V
	 63S7V0Kk/QhTpZ8PaIhZOoB8tYtCbSH7nnFB6HdSgBmvoVEXEVnvOqJ4Z+xpoKvT2b
	 IIxCudCNLsFyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C077C60724;
	Mon, 14 Dec 2026 11:15:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27C124AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 24F90401D5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6MHyTeqJ_blG for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:15:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B9300401CC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=anZoyrJy; 
 dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=OmUp+e18
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B9300401CC
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:43 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEAhBBJ554671
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Yn+f5j2Gl3gStboA9zINPMGgnMdCuCHbmMe7BWsprTA=; b=anZoyrJyPDaUVo11
 xLIIz50PB5Fm/vPxZMrzK1jQGpO2hyjprAPEnfy2l9gsIDWyFRATTgbYSVi1ea7K
 YJe0W33iPU+YTJV7+mT3ZXfaE5JC7owcjBT1OPX3eKrehaUKFacCZKp5g6Q9/CB1
 hvcnMgKxfSxJx8gUZWMJzbgAng9HS1YRZWGEr5yX1U0NFCl91XITQzDtQkkocDXM
 SaEtQCnT7HKjOtYI1+IYDfR0TG7gdWIlct1iYvxGTWr9rU97/SxhjHDB5Fkz3/oy
 SCp9ms4V3u8FvLjus2NAJnQi3aF5HS8Z9/OurPapMPCxuycdTXuF+33JrcrXGCZt
 azDuqQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshx04-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55e6eed6e76so99013371cf.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246942; x=1797851742;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yn+f5j2Gl3gStboA9zINPMGgnMdCuCHbmMe7BWsprTA=;
 b=OmUp+e18pm77m6ytXIaQJ0RByNSzgoUAHbxSUWBL1fM7E/0odmstVCQZh8KeMhu7Y0
 pccgvHBBWZ0d7mXU9w6R9Y/ItPC2E7S5pJdVLj6YQawNdqPzI9VL7rZa05W1bqWESjqF
 2NWZMgYV2RhgKlgkly2zVkbWrQvH1LI6XH1jnvRJ3YlgiDZLNO5YkedvapYQiS/c14hN
 FAJt3c73i+EkW+VznJuU5lgeim4IV/5GC/nwaViEgTL1TSWBiYGKsUHpy9A1DssdrXsG
 nmezpAzx4W4xM/SA/pwNgWW+m+kBVxN50xB7wzkQCrlHzNvBt575YPo8V06M6KlHu1Ob
 mubw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246942; x=1797851742;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yn+f5j2Gl3gStboA9zINPMGgnMdCuCHbmMe7BWsprTA=;
 b=Ei6aDQgJFOAbZtLQ/jW6ZC63dyAWd3i0/iAGS95+d2Wla54z1E04/AEYBgeohEGtE6
 OM43U3zOKsQlDHIZNeTyngSGPmcAl00Uhhu0sx0rK58ZqgWmA8wDTBj8OaIr/Bx6TxeX
 s0Z8ZmpVFPfq9EIWg/mlxH2WClY+TxMD+epXcL0RmHzmEdQSVaMxiCBydjGh1eQIDE1z
 MGi7+i6laUIEdBVovq4Zcyud7HT0VW5HiT/dcv1TiPAp5xc0W7RczCoHX0v7kIuWrqpO
 kZryIBYjZOY0xoh9yfYfXJP7+15r/RHMQdkYzpeQT2UMP5xJZndcrX47PT3Lh6Sj93bg
 SfYA==
X-Forwarded-Encrypted: i=1;
 AL+hErFIyaMB5nyIOaZpzFCe+QidepE8sM6vJfFQZxH56pAWi6ka/3o5A5RNVuyxHkaiexaEMVK+Pbg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8DTh8DS/HZfFULscng6ECGC5Mm5ZkON4wql0L4Xgb3lAO0LzOU
 gEhJcEqlAGbY4Ovr5+Yhh9cEJmDiI1EMcGG9hk4yOP8jPt2Hi6xK2egyYNoel5EcGP2VSdzIZ9Z
 8bOd9teymPTSfsXXpetd3VqwQ84ZRnBamGmW6p8w/QPKOESAqLqbJ4qHzISQTpyIpLlfpQOA=
X-Gm-Gg: AZFdTZesd/gfQL2D2we4v4LKKUeiTTdaLLA8Zulo3zhVbXbfG0BMrWfOjZfd8ZwIZa9
 ezipi6u2y8OOifZUKrnm4xe+RJVIjiRsP0VLptI64pGR2ySFvqGUbBCaekfC36TvrI7kWDRrzQp
 eS+T1HQR0Rd1ieeSFt8Y2M8czVIDfBpL4ZX7dpW8u586y7TN9b8nmcaspXKMvAYTNMPxQwhO5wN
 DYh2S3JzHRBgRoqlsB6LDamGLfHDBZKTFHuxExsb+zVj6X/cCmWAxJsqdOC69AlXwShOcZe+k+7
 MLK7pxq5RpfSlGd70WUBtI2Luc3gRMraLTYrtw7vNZlS1Dp5uDc7dlLCfhalipBtG7X6Zhsl/Xw
 6gTIE9WIbzHuHPOAO+hXuZuxfiF5Jvr5+GdhKbG5MrlfTh0djR0FRWYa5qn8FXD/KqmLnuVM16L
 DIZu+6TPQ1E4ei
X-Received: by 2002:ac8:5a07:0:b0:55d:34f7:3d19 with SMTP id
 d75a77b69052e-55ea9d9fb5fmr122965301cf.56.1797246941232; 
 Mon, 14 Dec 2026 03:15:41 -0800 (PST)
X-Received: by 2002:ac8:5a07:0:b0:55d:34f7:3d19 with SMTP id
 d75a77b69052e-55ea9d9fb5fmr122964651cf.56.1797246940495; 
 Mon, 14 Dec 2026 03:15:40 -0800 (PST)
Received: from [127.0.1.1] (93-159-22-70.cgnat.inetia.pl. [93.159.22.70])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6d35sm170181766b.52.2026.12.14.03.15.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:15:39 -0800 (PST)
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:15:30 +0100
Subject: [PATCH v3 2/6] soc: qcom: add the GLINK protocol
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-qcom-rpm-glink-v3-2-30ae1820a81f@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX4+xtxOnh6pHe
 3UF5x4dc8EeXI5Y8JqoSKMCTXnrbJk7c/BCJxHdeJ0PdA6OYPjgMXcE41ppbbE8VfFRkiNqF2XH
 om8015rTlFx68JcLEkVdhxBaeBrjkTo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX92+cCqSczadQ
 7RBC3StWa6d+4qVo5HQa0z1XC9Oq6mFQmTzcKOjUNw9CCHFr7fAsoqYhsqkKyaEHTSBdwESEz/0
 Mg3a1NKEwVl5OHi9ht0mCwplOeEFXX09F73JJ22KfkF2PEEkFCNdZSrgXe0rl8Jys3Tn25Ejrnj
 wb/l+753DuyW8FBt38QSiYO59xzUjbCzC/aX0ecJfuIjoo8cCxSBVuKzyCWaSeDbHwEnDpnmxxP
 zYswJB9r0GDXmaxcmkkntWVwc84D1E6Pu/tPgSjcJyF0hM8d34GXbhOAkhmiJmcSCs71ofgtEQV
 4EJfb3kdNqyXqnhGbd32766dmF0dfGIePtKq0UPB0VeLJxHOHh+OxiXJcqF9npnu5fI7b5Or9p4
 ifktNLyH4OrFADpDTbibgaBQv6MEI98IxGYdypolDCzci3tDhUQsGlWB6K0WxZDDC4MXOp4wHbH
 V8n9Rako8XFYF0bJ+Sw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fcfde cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=ySe+0nHqNG5yihRO1pIWsw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=B91chKVHo-igwG2YxloA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: gZdKGuWCpFraAVIOEV7--iwKSQwhllda
X-Proofpoint-GUID: gZdKGuWCpFraAVIOEV7--iwKSQwhllda
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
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

GLINK multiplexes named channels over a pair of FIFOs shared with a
remote processor. Add the protocol on its own: the version handshake,
opening channels and passing messages. The FIFOs and the doorbell
belong to the transport (GLINK RPM, GLINK SMEM), which passes them in
as pipe operations, so another transport can reuse it.

Only what the RPM needs is implemented: no intents, messages of up to
256 bytes, a polled receive FIFO.

Based on the Linux qcom_glink_native driver.

Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
---
 drivers/soc/qcom/Kconfig      |   3 +
 drivers/soc/qcom/Makefile     |   1 +
 drivers/soc/qcom/qcom_glink.c | 458 ++++++++++++++++++++++++++++++++++++++++++
 drivers/soc/qcom/qcom_glink.h | 118 +++++++++++
 4 files changed, 580 insertions(+)

diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index cdd9e30f43e..a2da9a9c163 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -25,6 +25,9 @@ config QCOM_RPMH
 	  Say y here to support the Qualcomm RPMh (resource peripheral manager)
 	  if you need to control regulators on Qualcomm platforms, say y here.
 
+config QCOM_GLINK
+	bool
+
 config QCOM_SMEM
 	bool "Qualcomm SMEM support"
 	help
diff --git a/drivers/soc/qcom/Makefile b/drivers/soc/qcom/Makefile
index f4102f9155a..186998d1bc7 100644
--- a/drivers/soc/qcom/Makefile
+++ b/drivers/soc/qcom/Makefile
@@ -2,4 +2,5 @@
 
 obj-$(CONFIG_QCOM_COMMAND_DB) += cmd-db.o
 obj-$(CONFIG_QCOM_RPMH) += rpmh-rsc.o rpmh.o
+obj-$(CONFIG_QCOM_GLINK) += qcom_glink.o
 obj-$(CONFIG_QCOM_SMEM) += smem.o
diff --git a/drivers/soc/qcom/qcom_glink.c b/drivers/soc/qcom/qcom_glink.c
new file mode 100644
index 00000000000..0b14b17a9de
--- /dev/null
+++ b/drivers/soc/qcom/qcom_glink.c
@@ -0,0 +1,458 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm GLINK protocol.
+ *
+ * GLINK multiplexes named channels over a pair of FIFOs shared with a
+ * remote processor. This is the protocol itself: the version handshake,
+ * opening channels and passing messages. The FIFOs and the way the remote
+ * processor is signalled belong to the transport (GLINK RPM, GLINK SMEM),
+ * which hands them in as pipe operations. U-Boot has no interrupts, so the
+ * receive FIFO is polled.
+ *
+ * Only what the RPM needs is implemented: intents are not used and a
+ * message is limited to QCOM_GLINK_MAX_MSG_SIZE bytes.
+ *
+ * Based on the Linux qcom_glink_native driver:
+ * Copyright (c) 2016-2017, Linaro Ltd
+ */
+
+#include <time.h>
+#include <dm/device.h>
+#include <dm/device_compat.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/string.h>
+
+#include "qcom_glink.h"
+
+#define GLINK_VERSION_1			1
+
+#define GLINK_CMD_VERSION		0
+#define GLINK_CMD_VERSION_ACK		1
+#define GLINK_CMD_OPEN			2
+#define GLINK_CMD_CLOSE			3
+#define GLINK_CMD_OPEN_ACK		4
+#define GLINK_CMD_INTENT		5
+#define GLINK_CMD_RX_DONE		6
+#define GLINK_CMD_RX_INTENT_REQ		7
+#define GLINK_CMD_RX_INTENT_REQ_ACK	8
+#define GLINK_CMD_TX_DATA		9
+#define GLINK_CMD_CLOSE_ACK		11
+#define GLINK_CMD_TX_DATA_CONT		12
+#define GLINK_CMD_READ_NOTIF		13
+#define GLINK_CMD_RX_DONE_W_REUSE	14
+#define GLINK_CMD_SIGNALS		15
+
+#define GLINK_INTENT_PAIR_SIZE		8
+#define GLINK_TIMEOUT_US		(5 * 1000 * 1000)
+
+struct glink_msg {
+	__le16 cmd;
+	__le16 param1;
+	__le32 param2;
+} __packed;
+
+struct glink_data_hdr {
+	struct glink_msg msg;
+	__le32 chunk_size;
+	__le32 left_size;
+} __packed;
+
+static struct qcom_glink_channel *glink_find(struct qcom_glink *glink,
+					     const char *name, bool alloc)
+{
+	struct qcom_glink_channel *chan;
+	int i;
+
+	for (i = 0; i < QCOM_GLINK_MAX_CHANNELS; i++) {
+		chan = &glink->channels[i];
+		if (chan->lcid && !strcmp(chan->name, name))
+			return chan;
+	}
+
+	if (!alloc)
+		return NULL;
+
+	for (i = 0; i < QCOM_GLINK_MAX_CHANNELS; i++) {
+		chan = &glink->channels[i];
+		if (!chan->lcid) {
+			strlcpy(chan->name, name, sizeof(chan->name));
+			chan->lcid = i + 1;
+			return chan;
+		}
+	}
+
+	return NULL;
+}
+
+static struct qcom_glink_channel *glink_find_rcid(struct qcom_glink *glink,
+						  u16 rcid)
+{
+	int i;
+
+	for (i = 0; rcid && i < QCOM_GLINK_MAX_CHANNELS; i++) {
+		if (glink->channels[i].rcid == rcid)
+			return &glink->channels[i];
+	}
+
+	return NULL;
+}
+
+static int glink_tx(struct qcom_glink *glink, const void *hdr, u32 hlen,
+		    const void *data, u32 dlen)
+{
+	u8 buf[sizeof(struct glink_data_hdr) + QCOM_GLINK_MAX_MSG_SIZE];
+	u32 len = ALIGN(hlen + dlen, 8);
+	ulong start = timer_get_us();
+
+	if (len > sizeof(buf))
+		return -EINVAL;
+
+	memset(buf, 0, len);
+	memcpy(buf, hdr, hlen);
+	if (dlen)
+		memcpy(buf + hlen, data, dlen);
+
+	/* Never fill the FIFO completely: head == tail means empty */
+	while (glink->ops->tx_avail(glink->dev) <= len) {
+		if (timer_get_us() - start > GLINK_TIMEOUT_US)
+			return -ETIMEDOUT;
+		udelay(10);
+	}
+
+	glink->ops->tx_write(glink->dev, buf, len);
+
+	return glink->ops->kick(glink->dev);
+}
+
+static int glink_send_cmd(struct qcom_glink *glink, u16 cmd, u16 param1,
+			  u32 param2)
+{
+	struct glink_msg msg = {
+		.cmd = cpu_to_le16(cmd),
+		.param1 = cpu_to_le16(param1),
+		.param2 = cpu_to_le32(param2),
+	};
+
+	return glink_tx(glink, &msg, sizeof(msg), NULL, 0);
+}
+
+static int glink_rx_data(struct qcom_glink *glink, u32 avail)
+{
+	const struct qcom_glink_pipe_ops *ops = glink->ops;
+	struct qcom_glink_channel *chan;
+	struct glink_data_hdr hdr;
+	u32 chunk, left;
+	u16 cmd;
+
+	if (avail < sizeof(hdr))
+		return -EAGAIN;
+
+	ops->rx_peek(glink->dev, 0, &hdr, sizeof(hdr));
+	cmd = le16_to_cpu(hdr.msg.cmd);
+	chunk = le32_to_cpu(hdr.chunk_size);
+	left = le32_to_cpu(hdr.left_size);
+
+	if (avail < sizeof(hdr) + chunk)
+		return -EAGAIN;
+
+	chan = glink_find_rcid(glink, le16_to_cpu(hdr.msg.param1));
+	if (chan) {
+		if (cmd == GLINK_CMD_TX_DATA)
+			chan->msg_len = 0;
+
+		if (chan->msg_len + chunk > sizeof(chan->msg)) {
+			dev_err(glink->dev, "%s: message too long, dropped\n",
+				chan->name);
+			chan->msg_len = 0;
+		} else {
+			ops->rx_peek(glink->dev, sizeof(hdr),
+				     chan->msg + chan->msg_len, chunk);
+			chan->msg_len += chunk;
+			if (!left)
+				chan->msg_ready = true;
+		}
+	}
+
+	ops->rx_advance(glink->dev, ALIGN(sizeof(hdr) + chunk, 8));
+
+	return 0;
+}
+
+/* Handle everything the remote processor has sent so far */
+static int glink_rx(struct qcom_glink *glink)
+{
+	const struct qcom_glink_pipe_ops *ops = glink->ops;
+	struct udevice *dev = glink->dev;
+	struct qcom_glink_channel *chan;
+	char name[QCOM_GLINK_NAME_SIZE];
+	struct glink_msg msg;
+	u32 avail, extra, param2;
+	u16 cmd, param1;
+	int ret;
+
+	for (;;) {
+		avail = ops->rx_avail(dev);
+		if (avail < sizeof(msg))
+			return 0;
+
+		ops->rx_peek(dev, 0, &msg, sizeof(msg));
+		cmd = le16_to_cpu(msg.cmd);
+		param1 = le16_to_cpu(msg.param1);
+		param2 = le32_to_cpu(msg.param2);
+
+		switch (cmd) {
+		case GLINK_CMD_VERSION:
+			ops->rx_advance(dev, sizeof(msg));
+			if (param1 == GLINK_VERSION_1)
+				glink->features &= param2;
+			if (param1) {
+				ret = glink_send_cmd(glink, GLINK_CMD_VERSION_ACK,
+						     GLINK_VERSION_1,
+						     glink->features);
+				if (ret)
+					return ret;
+			}
+			break;
+		case GLINK_CMD_VERSION_ACK:
+			ops->rx_advance(dev, sizeof(msg));
+			if (!param1 || (param1 == GLINK_VERSION_1 &&
+					param2 == glink->features))
+				break;
+			if (param1 == GLINK_VERSION_1)
+				glink->features &= param2;
+			ret = glink_send_cmd(glink, GLINK_CMD_VERSION,
+					     GLINK_VERSION_1, glink->features);
+			if (ret)
+				return ret;
+			break;
+		case GLINK_CMD_OPEN:
+			/* the upper 16 bits of param2 are the priority */
+			extra = ALIGN(param2 & 0xffff, 8);
+			if (avail < sizeof(msg) + extra)
+				return 0;
+			memset(name, 0, sizeof(name));
+			ops->rx_peek(dev, sizeof(msg), name,
+				     min_t(u32, extra, sizeof(name) - 1));
+			ops->rx_advance(dev, sizeof(msg) + extra);
+			/* only the channels somebody reserved are kept */
+			chan = glink_find(glink, name, false);
+			if (chan) {
+				chan->rcid = param1;
+				chan->remote_open = true;
+			} else {
+				dev_dbg(dev, "ignoring channel %s\n", name);
+			}
+			break;
+		case GLINK_CMD_OPEN_ACK:
+			ops->rx_advance(dev, sizeof(msg));
+			if (param1 && param1 <= QCOM_GLINK_MAX_CHANNELS)
+				glink->channels[param1 - 1].open_acked = true;
+			break;
+		case GLINK_CMD_CLOSE:
+			ops->rx_advance(dev, sizeof(msg));
+			chan = glink_find_rcid(glink, param1);
+			if (chan) {
+				/* refuse further requests instead of timing out */
+				if (chan->open_acked)
+					chan->err = -ENOTCONN;
+				chan->remote_open = false;
+				chan->open_acked = false;
+				chan->rcid = 0;
+			}
+			ret = glink_send_cmd(glink, GLINK_CMD_CLOSE_ACK, param1,
+					     0);
+			if (ret)
+				return ret;
+			break;
+		case GLINK_CMD_INTENT:
+			extra = param2 * GLINK_INTENT_PAIR_SIZE;
+			if (avail < sizeof(msg) + extra)
+				return 0;
+			ops->rx_advance(dev, ALIGN(sizeof(msg) + extra, 8));
+			break;
+		case GLINK_CMD_READ_NOTIF:
+			ops->rx_advance(dev, sizeof(msg));
+			ret = ops->kick(dev);
+			if (ret)
+				return ret;
+			break;
+		case GLINK_CMD_CLOSE_ACK:
+		case GLINK_CMD_RX_DONE:
+		case GLINK_CMD_RX_DONE_W_REUSE:
+		case GLINK_CMD_RX_INTENT_REQ:
+		case GLINK_CMD_RX_INTENT_REQ_ACK:
+		case GLINK_CMD_SIGNALS:
+			ops->rx_advance(dev, sizeof(msg));
+			break;
+		case GLINK_CMD_TX_DATA:
+		case GLINK_CMD_TX_DATA_CONT:
+			ret = glink_rx_data(glink, avail);
+			if (ret == -EAGAIN)
+				return 0;
+			break;
+		default:
+			dev_err(dev, "unhandled GLINK command %u\n", cmd);
+			return -EPROTO;
+		}
+	}
+}
+
+static int glink_wait(struct qcom_glink *glink, const bool *done)
+{
+	ulong start = timer_get_us();
+	int ret;
+
+	for (;;) {
+		ret = glink_rx(glink);
+		if (ret)
+			return ret;
+		if (*done)
+			return 0;
+		if (timer_get_us() - start > GLINK_TIMEOUT_US)
+			return -ETIMEDOUT;
+		udelay(10);
+	}
+}
+
+void qcom_glink_init(struct qcom_glink *glink, struct udevice *dev,
+		     const struct qcom_glink_pipe_ops *ops, int err)
+{
+	glink->dev = dev;
+	glink->ops = ops;
+	glink->link_err = err;
+}
+
+int qcom_glink_reserve(struct qcom_glink *glink, const char *name)
+{
+	if (strlen(name) >= QCOM_GLINK_NAME_SIZE)
+		return -EINVAL;
+
+	return glink_find(glink, name, true) ? 0 : -ENOSPC;
+}
+
+int qcom_glink_open(struct qcom_glink *glink, const char *name,
+		    struct qcom_glink_channel **chanp)
+{
+	struct qcom_glink_channel *chan;
+	struct {
+		struct glink_msg msg;
+		char name[QCOM_GLINK_NAME_SIZE];
+	} req;
+	u32 name_len = strlen(name) + 1;
+	int ret;
+
+	if (glink->link_err)
+		return glink->link_err;
+	if (name_len > QCOM_GLINK_NAME_SIZE)
+		return -EINVAL;
+
+	chan = glink_find(glink, name, true);
+	if (!chan)
+		return -ENOSPC;
+	if (chan->err)
+		return chan->err;
+	if (chan->open_acked)
+		goto out;
+
+	if (!glink->started) {
+		glink->started = true;
+		if (glink->ops->reset)
+			glink->ops->reset(glink->dev);
+		ret = glink_send_cmd(glink, GLINK_CMD_VERSION, GLINK_VERSION_1,
+				     glink->features);
+		if (ret)
+			goto err;
+	}
+
+	/*
+	 * The remote processor opens its channels once the versions are
+	 * agreed on. Acknowledge that and open our end.
+	 */
+	ret = glink_wait(glink, &chan->remote_open);
+	if (ret)
+		goto err;
+
+	ret = glink_send_cmd(glink, GLINK_CMD_OPEN_ACK, chan->rcid, 0);
+	if (ret)
+		goto err;
+
+	memset(&req, 0, sizeof(req));
+	req.msg.cmd = cpu_to_le16(GLINK_CMD_OPEN);
+	req.msg.param1 = cpu_to_le16(chan->lcid);
+	req.msg.param2 = cpu_to_le32(name_len);
+	strlcpy(req.name, name, sizeof(req.name));
+
+	ret = glink_tx(glink, &req, ALIGN(sizeof(req.msg) + name_len, 8),
+		       NULL, 0);
+	if (ret)
+		goto err;
+
+	ret = glink_wait(glink, &chan->open_acked);
+	if (ret)
+		goto err;
+
+out:
+	*chanp = chan;
+
+	return 0;
+
+err:
+	/* the link itself may be fine: only this channel is given up */
+	chan->err = ret;
+	dev_err(glink->dev, "channel %s did not open: %d\n", name, ret);
+
+	return ret;
+}
+
+int qcom_glink_send(struct qcom_glink *glink, struct qcom_glink_channel *chan,
+		    const void *data, u32 len)
+{
+	struct glink_data_hdr hdr;
+
+	if (glink->link_err)
+		return glink->link_err;
+	if (chan->err)
+		return chan->err;
+	if (len > QCOM_GLINK_MAX_MSG_SIZE)
+		return -EINVAL;
+
+	hdr.msg.cmd = cpu_to_le16(GLINK_CMD_TX_DATA);
+	hdr.msg.param1 = cpu_to_le16(chan->lcid);
+	hdr.msg.param2 = 0;
+	hdr.chunk_size = cpu_to_le32(len);
+	hdr.left_size = 0;
+
+	chan->msg_ready = false;
+
+	return glink_tx(glink, &hdr, sizeof(hdr), data, len);
+}
+
+int qcom_glink_recv(struct qcom_glink *glink, struct qcom_glink_channel *chan,
+		    const void **data, u32 *len)
+{
+	int ret;
+
+	ret = glink_wait(glink, &chan->msg_ready);
+	if (ret)
+		return ret;
+
+	chan->msg_ready = false;
+	*data = chan->msg;
+	*len = chan->msg_len;
+
+	return 0;
+}
+
+bool qcom_glink_started(struct qcom_glink *glink)
+{
+	return glink->started;
+}
+
+bool qcom_glink_announced(struct qcom_glink *glink, const char *name)
+{
+	struct qcom_glink_channel *chan = glink_find(glink, name, false);
+
+	return chan && chan->remote_open;
+}
diff --git a/drivers/soc/qcom/qcom_glink.h b/drivers/soc/qcom/qcom_glink.h
new file mode 100644
index 00000000000..a6933c50a82
--- /dev/null
+++ b/drivers/soc/qcom/qcom_glink.h
@@ -0,0 +1,118 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Qualcomm GLINK protocol, shared by the GLINK transports.
+ */
+#ifndef __QCOM_GLINK_H__
+#define __QCOM_GLINK_H__
+
+#include <linux/types.h>
+
+struct udevice;
+
+/* The largest message a channel carries; the RPM does not exceed it */
+#define QCOM_GLINK_MAX_MSG_SIZE		256
+#define QCOM_GLINK_MAX_CHANNELS		4
+#define QCOM_GLINK_NAME_SIZE		32
+
+/**
+ * struct qcom_glink_pipe_ops - the FIFOs of a GLINK transport
+ *
+ * @rx_avail:	number of bytes in the receive FIFO
+ * @rx_peek:	copy @count bytes at @offset of the receive FIFO, without
+ *		consuming them
+ * @rx_advance:	consume @count bytes of the receive FIFO
+ * @tx_avail:	free space in the transmit FIFO
+ * @tx_write:	append @count bytes to the transmit FIFO
+ * @kick:	signal the remote processor
+ * @reset:	prepare the FIFOs for a new link (optional)
+ */
+struct qcom_glink_pipe_ops {
+	u32 (*rx_avail)(struct udevice *dev);
+	void (*rx_peek)(struct udevice *dev, u32 offset, void *data,
+			u32 count);
+	void (*rx_advance)(struct udevice *dev, u32 count);
+	u32 (*tx_avail)(struct udevice *dev);
+	void (*tx_write)(struct udevice *dev, const void *data, u32 count);
+	int (*kick)(struct udevice *dev);
+	void (*reset)(struct udevice *dev);
+};
+
+struct qcom_glink_channel {
+	char name[QCOM_GLINK_NAME_SIZE];
+	u16 lcid;
+	u16 rcid;
+	bool remote_open;
+	bool open_acked;
+	bool msg_ready;
+	int err;
+	u32 msg_len;
+	u8 msg[QCOM_GLINK_MAX_MSG_SIZE];
+};
+
+struct qcom_glink {
+	struct udevice *dev;
+	const struct qcom_glink_pipe_ops *ops;
+	int link_err;
+	bool started;
+	u32 features;
+	struct qcom_glink_channel channels[QCOM_GLINK_MAX_CHANNELS];
+};
+
+/**
+ * qcom_glink_init() - set up the state of a link
+ *
+ * @glink:	link state, zeroed
+ * @dev:	transport device, passed to the pipe operations
+ * @ops:	pipe operations of the transport
+ * @err:	0, or the reason the transport cannot be used; it is then
+ *		returned to whoever opens a channel
+ */
+void qcom_glink_init(struct qcom_glink *glink, struct udevice *dev,
+		     const struct qcom_glink_pipe_ops *ops, int err);
+
+/**
+ * qcom_glink_reserve() - keep a channel slot for @name
+ *
+ * The remote processor announces its channels when the link comes up, and
+ * only the announcements of known channels are kept. A transport reserves
+ * the channels it opens later on, so that their announcement is not missed
+ * and other channels cannot take their slot. qcom_glink_open() reserves
+ * the channel it opens.
+ *
+ * Return: 0, or -ENOSPC when all QCOM_GLINK_MAX_CHANNELS slots are taken.
+ */
+int qcom_glink_reserve(struct qcom_glink *glink, const char *name);
+
+/**
+ * qcom_glink_open() - open a channel, bringing the link up on first use
+ *
+ * The remote processor announces its channels once the versions are agreed
+ * on; this waits for the announcement of @name and opens the local end.
+ *
+ * Return: 0 with the channel in @chanp, a negative errno otherwise. A
+ * failure is remembered for this channel and returned to later callers
+ * without waiting again; other channels of the link can still be opened.
+ */
+int qcom_glink_open(struct qcom_glink *glink, const char *name,
+		    struct qcom_glink_channel **chanp);
+
+/** qcom_glink_send() - send one message on an open channel */
+int qcom_glink_send(struct qcom_glink *glink, struct qcom_glink_channel *chan,
+		    const void *data, u32 len);
+
+/**
+ * qcom_glink_recv() - wait for the next message on an open channel
+ *
+ * There are no interrupts, so the receive FIFO is polled. @data points into
+ * the channel and is valid until the next call for it.
+ */
+int qcom_glink_recv(struct qcom_glink *glink, struct qcom_glink_channel *chan,
+		    const void **data, u32 *len);
+
+/** qcom_glink_started() - has the link been used since the boot */
+bool qcom_glink_started(struct qcom_glink *glink);
+
+/** qcom_glink_announced() - has the remote processor announced @name */
+bool qcom_glink_announced(struct qcom_glink *glink, const char *name);
+
+#endif /* __QCOM_GLINK_H__ */

-- 
2.53.0

