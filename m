Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE291606A690
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SNZVbklC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTdu9Gw3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tw/CJVXk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A519240713;
	Mon, 14 Dec 2026 11:15:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pJRI15US6HQs; Mon, 14 Dec 2026 11:15:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EDB524071C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797246958;
	b=EHakHxeX4ZMk4V2BcJk77Q1W3fGJ8Kiw9yQzV57LxR6REzPvBLLCMxnJIiAw0MTLjCgs
	 XSTPOlVxj1bGSJ+ViYRJwlKInm+LEoIOzP7efK3TT8CyPmCeBJlDvX8tecFG+qqJUfoqX
	 rvUGs/fRFvjuK9KnNzauFrW1vXVg6Ypij56jWtl2TX5XWMMwtZPhScM3RjdJzodDHJDHI
	 l85cYklWglQBbGsZiTjv9ny3xV3Y6JYglLUfaDeMOyAKDBlJPcg4FXz5wlEbYYHZl6xZM
	 HO3qWJlx6SjPxiwm8Q7McXBtqBZEtiTVRD6w09oz54E+t27CFfeA1TIHujYwUK/7h2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246958;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8NHnx4/Hbx76Qzcv2Qk5Kgw8M6eu0RW7MPTL0WVkm2M=;
	b=dZUrCrvfvzuF9Xf2PAGJIUrCzQtW59Qr/jgS885o2lz9rlnj3pKS6G8x28vx1psn/yGf
	 ju599GPG6hNO/b+VdOM9fDrp8ceJjeD5nhDs7+xq9r+X8Q8YBOG6aCGkdWFRtWmTfEiPT
	 8lWbcUCrV9bns9C8Uqm7nPVsMKJEGp6BE0LC9uCbL9uimvRwsUpaZ9v2F5BfrwRk95A1k
	 n40V8ulJolBHZteTGQfkSqrwsYfr2VDuaq1g0gxAwQE+Wz2LL/ZXkLLhGbVTQo8nAxyZa
	 NNnHkJWYtvMupMJZJlXsuhhbmAs61yxPKj6vskfO20XV/horvqqkbltN3MfmES5kegA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTdu9Gw3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tw/CJVXk";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797246958;
	bh=8NHnx4/Hbx76Qzcv2Qk5Kgw8M6eu0RW7MPTL0WVkm2M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SNZVbklCUjvn9p6OTb6wX4ktFYkNehzJUwXp8s38ozaI4tjoB338GWbSBpKDZlyuQ
	 qKCrHrv5UtQ91nHaE5lrNGUifIgZ+RpNkWWaLSAVWot8vX2uDKfrrAwET+YRaESETn
	 tnF7hhSVPXZkDnOph2+hHMxaG5Fr7j8pcGXaL7C8+Q0h87GhGFzMcuBHJPsJsKmGoL
	 9Ujpel4XafeEl1TaOk8vHxJgUwwjASF1EEmrNg3P1gS836WG/gg1s8CzCgUKT78O17
	 hEcqrACrB6DP9W7RAaT6ypK/z5HzQ7bZy8mM42lgm2WJqbrhAFQGkOWMH+QXeu/5vi
	 NJ2rO8SOke1xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EDB524071C;
	Mon, 14 Dec 2026 11:15:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 79600111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5E90340713
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5MWcwi788xQ6 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:15:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 979DA406E4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTdu9Gw3; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Tw/CJVXk
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 979DA406E4
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:49 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEAh73L726472
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8NHnx4/Hbx76Qzcv2Qk5Kgw8M6eu0RW7MPTL0WVkm2M=; b=UTdu9Gw331/bhfv/
 dH72/vlffCdfjBcinmFJyZgvyx+Hg6xDOQ/ixS3FknvAolvkwnV4zu2zLmKRdxJg
 LGcPSpafAE57otL7X38zYp3TGtf/DtTyij/DVng8AOkXx8QxxLV/JvNe47QXS2HA
 I4Ww/lKNwwMA7pr/1yXDeimgoEyrERAmrGDSvqDn53LOpqq0wzfWHl8WxKt8jaof
 IPh0gBT4korcnkbGalmvm8En197/LDb6U4p3stgfZY7fqsRh96AkZ6Zd67RPcoiS
 tdinvEBPszyv4s7pewB78iZEMJy/5z7YlGHW5+Bd2iWkqzeK7Z1mXJJTwkqTNDb9
 cVDD6A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgm05-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55effa881b1so16382141cf.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246948; x=1797851748;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8NHnx4/Hbx76Qzcv2Qk5Kgw8M6eu0RW7MPTL0WVkm2M=;
 b=Tw/CJVXkuEgf6TCx1hHSd99H8gTwbgjQ3VErKLBW8nb/MhvGP4J2cjL0VQ0zIcombk
 XibUmfDExStIe0J7DcvyHNKTaOxsF1xi/UrGTP6xeTxiV1iZdVId29PPqaCZCQOp5XW2
 ERRqUyORF78ZCJQFOyXHYE6SAsEems1FMY1WYZjUiECauRdSq8hWItRxCl0iCYLabBIQ
 CDGTD0l9YamjsGGiL/bppcjlZGxnUZml8opGAf8QzoSlYCAb8owOMMhW2kW60QpOdv6F
 0ZmBiEPKU5Obk1p8SFM1zULlfbpayRdJNxvU+ZIktCr2JcbPWLQpkY/bvrXNM5iVW3vL
 s6kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246948; x=1797851748;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8NHnx4/Hbx76Qzcv2Qk5Kgw8M6eu0RW7MPTL0WVkm2M=;
 b=OA9pTCuy9Y7QFBrKJEOmPNPHYnSfTfCbeOVmYbIdPRhrEd8zKQKgmQYzAnphCmVov3
 I8FCkZrSW2zbqSTnI+RwDkTczwopyiqN77zI0EbXd5cl7d1RA7nMoAsqSHKYYgJg7xVQ
 c/M05UV/jl1cXAGotij6eB78VpnOHWjjKcnNlf8w6PohT7JCi7IBbx7e9bnFVKu5KK4c
 FOCbkzAMD9oZ/hGPbXfJWMaKuKPc+vycydwZbHsAMqwio39uKrmGnnl86wWdZmmiEhHD
 U1mPlyxuntroz6U9bOrvMj6KP3muGM5NSqrjefYZWiL2prZG/nm3GtQBajym1eUHiLmT
 tiIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEZp8JDmslmaLuF85ayogNxaB1BcOwZeAYaiFe9Pt7gp66fjXcc8XUOd/bdBWO85bDFCNv1b0s=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9HIEW9y/jny0S0ZTfggPGH1zYiyOiRNPNP0J/lOCr78zbnVcq4
 26pVVI8YJvb1LW7WMQeuA69m5Wmwu4vgbkgp4e+u8YeuFkp1bIqRaH+QuHQb7/T+kSsVMHvcXFW
 z303ok0gZdQ8m8g0unI7CKTRFtXW+TCT7vVu7ONi4LrP2vu8JPD/8ZQlTCRZcMuUOQ6XGxTY=
X-Gm-Gg: AZFdTZd8mBbwgHLH+K+fS+uJcorTjz7I4W8/tYs19rgc4DxrttT8va3of3HFNAQwagm
 8erqWB9dM71OKlwXisxUfauYXt0/p2N4FyjkSumY0OYaZvUyBjfJzzryR2gIFrQZQxHHK2oNvzU
 5vybK2vKQSLoSlMuMK+PmJIQrUCyDwg0MWtN80ZZwAW8Dq7PEMre1Eb68z/88ZQmd0dYES8BI/C
 UvTqF3RRCOjvWUa76ld6wlG9p3RrzfigliUQzCfFYsr/rwAdqAZ4PkfEIQQ25aJgCw0K2LCtRlB
 qkFuQLyyMfDg/eewAAm2et6pIp8aJOnrwjEXM09azLoGbEZwQQB+wWbJPNlMJzo8dcaMrgOo+yy
 9v1iYzzw3TmyKP2hDHU5XnX0nVBrHxBqqbkGjubUxVVbwzH3i/hDkMeKjfMtVfKQnvvCbDO/p4k
 sYHuNudeCuTNpC
X-Received: by 2002:ac8:5705:0:b0:537:c47b:f904 with SMTP id
 d75a77b69052e-55ea9d99560mr113735111cf.29.1797246948018; 
 Mon, 14 Dec 2026 03:15:48 -0800 (PST)
X-Received: by 2002:ac8:5705:0:b0:537:c47b:f904 with SMTP id
 d75a77b69052e-55ea9d99560mr113734651cf.29.1797246947383; 
 Mon, 14 Dec 2026 03:15:47 -0800 (PST)
Received: from [127.0.1.1] (93-159-22-70.cgnat.inetia.pl. [93.159.22.70])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6d35sm170181766b.52.2026.12.14.03.15.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:15:46 -0800 (PST)
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:15:34 +0100
Subject: [PATCH v3 6/6] qcom: bind the RPM nodes to the RPM drivers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-qcom-rpm-glink-v3-6-30ae1820a81f@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX7ee+woysLCqr
 IvpmLfiyZGeiTYlr3B9j2SPbgcURGoIDWvY1tXi4RtTmzOVfPURuZDgLa74olRA4EW703xzYS7s
 fLxDqxb8vm8xFN1IqiGJkPf/8QYWXnLoWZDtp7Q6BRe8U9mvBexPtvqvwj/OimUPOJe99jIvtui
 kxj/8X/JpybyUtnnRx4xF9wiK4TV3/pqp74PUUC6U0NdPSyKzfiahnZWoBtTnpP6ZekAacIR4Aq
 FJ0L5sTpOldY42T0+G9JcnujxOlV5kaWC3jYsJuNwWcVkXwkQHkRzkWt/ohKR2wT3k1PHQrglMD
 zqZcsLiaI4CsUokJHpHUaYgMS4dZaTBVkemINRzMYmc3IzsCPJaHxNRUNAM7C/4ZZrgIKwBWlDq
 KtqKj9gtBYl8H/eYkvbMRH5Xe0RoOjJ4y/4z5iPUKOoNsy0bARLord1OAaJZ5P07N68YZGBCn8H
 KLCtnO6oj0m41LieLaw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fcfe4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=ySe+0nHqNG5yihRO1pIWsw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=bOCJaueoA_1m0_JcfkYA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: Lq4sU62p2zclu4tBac6qoOAuTS4BQhPz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX8IDru2yPlXQ8
 uEMf5w0eRyb19lcXE21i+OGApl6jO+skISefd4KOhu+PDncy6iZfrfLPaSa6Lnwulp0jP7lMxsb
 95h8SmUMq/wWEJcR3xZYkbWcqXNnFHY=
X-Proofpoint-GUID: Lq4sU62p2zclu4tBac6qoOAuTS4BQhPz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044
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

Drop the GLINK RPM nodes from the clock stub's list of NOP parents: the
GLINK RPM transport and the RPM request driver bind those nodes now
and scan their children, so the RPM clock stub below them probes as
before. Both drivers default to y with CLK_STUB, so a configuration
that has the stub keeps a driver on these nodes, an existing .config
included.

Enable the RPM power domain driver in qcom_defconfig.

qcom_dragonboard820c_defconfig is the other clock stub user with a
GLINK RPM node in its device tree; it gets the two drivers through
the defaults. MSM8996 has no RPM consumer in U-Boot, so the link is
never brought up on it.

Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
---
 configs/qcom_defconfig | 1 +
 drivers/clk/clk-stub.c | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
index db399d92c44..7c58ed43c11 100644
--- a/configs/qcom_defconfig
+++ b/configs/qcom_defconfig
@@ -120,6 +120,7 @@ CONFIG_PINCTRL=y
 CONFIG_PINCONF=y
 CONFIG_PINCTRL_QCOM_GENERIC=y
 CONFIG_QCOM_RPMH_POWER_DOMAIN=y
+CONFIG_QCOM_RPM_POWER_DOMAIN=y
 CONFIG_DM_PMIC=y
 CONFIG_PMIC_QCOM=y
 CONFIG_DM_REGULATOR=y
diff --git a/drivers/clk/clk-stub.c b/drivers/clk/clk-stub.c
index 74825f87580..2098bd3e18f 100644
--- a/drivers/clk/clk-stub.c
+++ b/drivers/clk/clk-stub.c
@@ -13,8 +13,6 @@
 /* NOP parent nodes to stub clocks */
 static const struct udevice_id nop_parent_ids[] = {
 	{ .compatible = "qcom,rpm-proc" },
-	{ .compatible = "qcom,glink-rpm" },
-	{ .compatible = "qcom,glink-smd-rpm" },
 	{ }
 };
 

-- 
2.53.0

