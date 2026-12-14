Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0314F606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uViTjeF8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mwqmst/c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArnnVaTG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E71840BBA;
	Mon, 14 Dec 2026 06:17:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZW74Ckd224MW; Mon, 14 Dec 2026 06:17:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 131B140B8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797229028;
	b=hB2DZc1I1wZfqz1jA5+dudI1d2zs9XQ9t6ErDcTvEOpN3Lx7NwbhHBs16hrSc8Pb/anP
	 7xtuSXxth+gIs3XyB7MxS3PxmhhaRTrI1ANBEzSeMpIHXTikIbYsAWxQ2GkTkBcVImXd8
	 w95hyrvlOp0hsdHbbiVDlT1l6IBJr1tQHWZIJpIpJ41O8UdEZ6Lzr2pCOm2Xn2qSnSUUP
	 +/dgwts7806fvv05iGvWeZvdrX95hR86cX9+3b0VIWMD68rgyt+WX2jF4DeDv+TA/a4vl
	 KrZjJiodHmuopTUQ56L7lc5/D9k1xIOus1vSUvZsejKOsBea7AATj4jOAf/YnXD8tcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797229028;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qt3SMIwTeig08mr0BMfc9FVd1D9XmsGlmfIPPBb26OA=;
	b=VUBKXSaIrxWTjyInCcKxoaUrHUYLYLkIdp6F5rg5cvsLQvWKfO6yiXnlW1VP5SnuFXTF
	 2dWsmW/1a9s2m/F2x+LPb2t27uEelgPDmLVl2GEStrMGLaJWAwtl7v5Wx350Ab+Cwb1Rb
	 KFTdj3x63SwWp82PYyRpdXavHMAJ65GiANXIKukEjLJzE7p5xsFW97AZch207dyKEjkrD
	 10/E/qaLYSFZHppSsrGYIiAmZlJFzdcrf+u4UDwK7Vck/JBvOpZZmGLs0a036Bq428ay9
	 pnpPs/Nf6euGmPCEKuRE+u1cItUsdEAEvSIQ7ur3GgkFa5HFaQa/X6LJQi+2GbGW2pw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Mwqmst/c";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArnnVaTG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797229028;
	bh=qt3SMIwTeig08mr0BMfc9FVd1D9XmsGlmfIPPBb26OA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uViTjeF8JVJhlB6ATonIxDtzW83JH7Wdhp15ovfAZyKUsOVCUnyw66ubTlgENicH1
	 vnnDd5QVevdvFSwNDJbLy3m4e471LidjcEWitsWshL0sQkIrz4UyaeyZpC3PMVKshl
	 nPxAiV49cM8CHQhsbH2wx/l3ApjxA6SGIRURDR8iUiMGFc6ZGGApblBLe6CnnnkbJG
	 A4RS7d/X/kf5dUi20f3/4YHHablt1B3oy+0uk8MBZAhxMEUJ4rxrOXwzRLRHEea4pT
	 Dm7QBLdrqeqNBkuRpKb/EDs3J+tYEArTgODveqokrSy0sqaInE5s71tQTat+7Q+aBA
	 H2aZl9hScgXOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 131B140B8F;
	Mon, 14 Dec 2026 06:17:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 914E1372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8EA2E40B7B
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AV0GI--sb9Bi for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 06:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3126540A77
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mwqmst/c; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ArnnVaTG
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3126540A77
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:17:04 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3etsk555622
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:17:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qt3SMIwTeig08mr0BMfc9FVd1D9XmsGlmfIPPBb26OA=; b=Mwqmst/cneW+SaBD
 v8BF8Jz6dZQmDqBgxHixkK4L308YFjgJ10lj8Zz8CZAaMmnai8+nGcJoXqoXpTCh
 I0T2MCQ747MImsKmz7+3rerSsTulWA93IRdq+sOyFb7eLFHA3EBCNBTSHLlIadQI
 26N/QKzFgrwX4aBa/u9HuDJ5B79i2x+LPk3OGp8fPao05mDA9kMteT8PO5rNR1i8
 7Yzqd/3Srs6+Nd8JW+5Ro9nwpxPmqYQVMJD81hxqAikthyp5SkAqUX9iMrADpb5A
 HcZF0lhhfKhq6bRctkE2CpNPweVYOUVbo/GUk2/yKMnzjoaAnBzCE8x54ZeeA4E0
 AXrjPA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt4n3s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:17:04 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8b930598cf0so5796327b3a.1
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 22:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797229024; x=1797833824;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qt3SMIwTeig08mr0BMfc9FVd1D9XmsGlmfIPPBb26OA=;
 b=ArnnVaTGk0NqgrpjWK8RZu3shRCgTLhZePp90wSiAReUcFNm4XbXnhgfaNV16omY0K
 qetpSChAgZoF9pert7d9IJkeaDl0ar4dg3V1KkX2gShoI7S5zz65LyglhJt/bf10Q4Vr
 F7BmFxAT1NuKiIlhBC5ZZ6GsI1jxi0v05trnuoQvmKtGCO6cIniQFPVXEpqGATXfWf95
 zeqUrAfxuFoqVYU3U36QFz8fLKJeYsud25aSlMQgcsy1MYJDme613+p2dNbQWqfsl+01
 IhydzaxJTmGsMwELVZgXlM0FwPFsmT6XSzCDJ9TUy2Lo5TGUwgAaL69Swik8ZbTiPPqC
 jFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229024; x=1797833824;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qt3SMIwTeig08mr0BMfc9FVd1D9XmsGlmfIPPBb26OA=;
 b=XPed5YAkS+vZGkSFSGc4kB95pVkNgFjFEJDW3+Y+55w6PUiqOyevX3m4RxcQuoW0Oy
 DNO8EAUIaDNW5PGbjniyzjoo9uZ8+5bhtvXhWog320uVYtKUpYLE7GFBchphHKlPXUio
 h2Y0UK/0hCbgbOOS9MZyATec9gOtkvcytoCI4WjitfhNxumKM8EhZQ+49YH/A/V9YJyG
 ZhmMAz/5qsEREOWJlS+V0tEe0xgDg+0Uiu8QrpPCZcqH1wrrvL1pDAxLd0qLVyNUqRFS
 pgJjA/oWQJDtq3IPq3hulQBgGfRrBUcuuxXJABBBdlquIpt0tXPBgYNfNxbX61LMaVT/
 JPhA==
X-Forwarded-Encrypted: i=1;
 AL+hErHW+7gwbxpDb2N/FuhksQmdmfZXk4sCqBxjv/bfn2o3ol5/sxaNILzE+CH/ZiIFUpGyCt2hULM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHubAT4Pem5FkkH6IScSlhQimo9KMA2QGLqMkj89n9fUE3Mr6xp
 rWn96nJ1GWFfklCrq/gCl3re232C/1NIAQMalYkWFfTZSDp2pIjfXobVZ1PJ/M3q3GQAt2Axub2
 jVkGbv9y/AqjpByB+jMYfXCMD2jVI+6MYejyPchVu1N9AdK7Ncdzw07VIHSWITJxND4F1pBEV7i
 r+yC4=
X-Gm-Gg: AZFdTZcGEisEGuh4hEcmDhfBf0fYWh4Gqt4DnWMr/nWPd5F6kDVHPW8V/4a6rOTDTAq
 Dssm3vLsrpCLslDhKHk4YGf2D/dECZKJiAyE/03EOXitsiYJPILvMNNwbRcArC/bdsMpMXUfD7c
 KkEuUbb5WesjLG3s4yrreDHSlTb9xfawd4ROePL0RZzDzoN96jsh1Z+EL3Fp3rYYoPLIEq11uA+
 J0ScmX8qE0VemFarnogZrE/m7oJK2DVhoLUOVql9g4nrwEGe7o6yiswlBCBWc9PdefjvIArfHfk
 KtSlMojcRMf/AYsQom/mlYrsgyLH3RnptYU1k2Y5sSUMq6144E3u/Na11RW0eP/5TFfVbtyXDvA
 zraIpm1vtP8SsVZBApQ2Z4KYiBjoTuzfuMLwNb5gyHcqSQG76Fsck007DeK/h7swcLVBtKdbZhh
 6Epczsxen+
X-Received: by 2002:a17:90b:5247:b0:3b8:a704:782d with SMTP id
 98e67ed59e1d1-3b8ea002e02mr3819812a91.34.1797229023446; 
 Sun, 13 Dec 2026 22:17:03 -0800 (PST)
X-Received: by 2002:a17:90b:5247:b0:3b8:a704:782d with SMTP id
 98e67ed59e1d1-3b8ea002e02mr3819794a91.34.1797229022854; 
 Sun, 13 Dec 2026 22:17:02 -0800 (PST)
Received: from [10.151.41.0] ([202.46.23.19]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b30b4b05sm31816925ad.37.2026.12.13.22.16.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 22:17:02 -0800 (PST)
Message-ID: <05c66c52-073e-49f0-bfd7-8741ccda6a73@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:46:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] efi_loader: firmware: track last attempt status for
 ESRT reporting
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Tom Rini
 <trini@konsulko.com>, =?UTF-8?Q?Vincent_Stehl=C3=A9?=
 <vincent.stehle@arm.com>, Aristo Chen <aristo.chen@canonical.com>,
 u-boot@lists.u-boot-project.org
References: <20261114-efi-esrt-last-attempt-v2-1-f47a430a6917@oss.qualcomm.com>
 <497e4011-3533-477b-8911-479c8909b269@gmx.de>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <497e4011-3533-477b-8911-479c8909b269@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1f89e0 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nq9WJrEXd1rintPK4ocA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX2svLRmbgNKAL
 VezMGE0DPTpV3lDgwp+a4qax984Kh0u1Bm1pJZqXHcyVIZzW61RJ/PLQDhDEUjxpE4MZkvJytMy
 +7wJLKtlAx6CdZJCroXeHeWGLUzOCpAGA6l0mxFkhGp5QWlbdRK534SvczHQg8cHM/GcE+IfL2d
 ySRpjMOLI5b4+1poRvfavTYdI9Qy/fZBr6rbxfrJ4IiCW5zwhUIs+BQrWUOtkF21tMixfht/MES
 t/mL++0u0XxKZh+BzpIVWGIOFb/3RdwUqp8bjIxFE6GSCvuAXzBNrsFB0n4oIMWAdEbJDMr3BTR
 f89gjpmKAcBlPgFehMy8bBIBYs3Ov7qSJ4RKMhotJejXh/eBDtehfeYEn88kIQZPM6u1HBjfkkL
 0eOkV/fyCg/w8oFc02wQJV57vsa27QFs3f3hNP/4+ndGRszliQ7w+d2WcP4a43h5Wm5cogYjPvM
 HVJoqNn/aD+5wz41eNw==
X-Proofpoint-GUID: q4MFFUaORR_UyEF2trJvAxPabodoNf2Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX3j9m6OuS8o8H
 qY+PEGDDyzxia5UB86du0wKOtCzPHi9zVnyICT1R3QvtyGzXE6t4fV0Uhcos95R4tWbzp8yf9C9
 iXnMJllCdD3JvbGZJj1umaQY98Lk59M=
X-Proofpoint-ORIG-GUID: q4MFFUaORR_UyEF2trJvAxPabodoNf2Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140024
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

Hi Heinrich,

On 12/13/2026 5:24 PM, Heinrich Schuchardt wrote:
> On 11/14/26 10:02, Balaji Selvanathan wrote:
>> The last_attempt_version and last_attempt_status fields in struct
>> fmp_state are never populated, so the ESRT last-attempt
>> information exposed to the OS stayed at its boot-time defaults
>> regardless of what happened during an update.
>>
>> Add efi_firmware_set_last_attempt() function to record the last
>> attempted version and status. And add efi_firmware_record_attempt()
>> function, which uses efi_firmware_set_last_attempt to record the last
>> attempt version and status and then calls
>> efi_firmware_set_fmp_state_var to set FmpState variable with
>> recorded values.
>>
>> Call efi_firmware_record_attempt() in efi_firmware_raw_set_image() and
>> efi_firmware_fit_set_image() at every point where the update can fail
>> and on success. A query of ESRT then reflects the outcome of the last
>> attempt instead of stale boot-time values.
>>
>> Also, fw_version is now only advanced on a successful update so a failed
>> attempt does not overwrite the recorded good version.
>>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> Hello Balaji,
>
> Unfortunately this patch does neither apply to origin/master nor to 
> origin/next cleanly. Could you, please, rebase it on origin/next as we 
> are quite late in the cycle.

Yes, pls find rebased v3: 
https://lore.kernel.org/u-boot/20261214-efi-esrt-last-attempt-v3-1-27cc5a9d0382@oss.qualcomm.com/

Regards,

Balaji

>
> Best regards
>
> Heinrich
>
>> ---
>> Changes in v2:
>> - Describe the last_attempt_version/last_attempt_status fields and the
>>    efi_firmware_set_last_attempt() parameters
>> - Track last attempt for FIT capsules as well as RAW ones, via a new
>>    efi_firmware_record_attempt() function
>> - Merge "track last attempt status for ESRT reporting" and "add last
>>    attempt tracking for RAW capsules" into a single patch
>> - Move "Extract FW version even on authentication failure" and
>>    "efidebug capsule images" out into separate standalone series
>> - Link to v1: 
>> https://lore.kernel.org/r/20260813-efi-esrt-last-attempt-v1-0-3be172f47d9d@oss.qualcomm.com
>> ---
>>   lib/efi_loader/efi_firmware.c | 146 
>> +++++++++++++++++++++++++++++++++++-------
>>   1 file changed, 123 insertions(+), 23 deletions(-)
>>
>> diff --git a/lib/efi_loader/efi_firmware.c 
>> b/lib/efi_loader/efi_firmware.c
>> index b41969c70fd..887acf453d7 100644
>> --- a/lib/efi_loader/efi_firmware.c
>> +++ b/lib/efi_loader/efi_firmware.c
>> @@ -47,14 +47,17 @@ struct fmp_payload_header {
>>    *
>>    * @fw_version:            Firmware versions used
>>    * @lowest_supported_version:    Lowest supported version
>> - * @last_attempt_version:    Last attempt version
>> - * @last_attempt_status:    Last attempt status
>> + * @last_attempt_version:    Firmware version of the last attempted 
>> capsule
>> + *                update
>> + * @last_attempt_status:    Result of the last attempted capsule 
>> update, one
>> + *                of the LAST_ATTEMPT_STATUS_* values defined in
>> + *                include/efi_api.h
>>    */
>>   struct fmp_state {
>>       u32 fw_version;
>>       u32 lowest_supported_version; /* not used */
>> -    u32 last_attempt_version; /* not used */
>> -    u32 last_attempt_status; /* not used */
>> +    u32 last_attempt_version;
>> +    u32 last_attempt_status;
>>   };
>>     /**
>> @@ -190,6 +193,50 @@ static void efi_firmware_get_lsv_from_dtb(u8 
>> image_index,
>>       }
>>   }
>>   +/**
>> + * efi_firmware_set_last_attempt - set last attempt information
>> + * @state:        Pointer to fmp state
>> + * @attempt_version:    Firmware version of the last attempted 
>> capsule update
>> + * @attempt_status:    Result of the attempt, one of the 
>> LAST_ATTEMPT_STATUS_*
>> + *            values defined in include/efi_api.h
>> + *
>> + * Set the last attempt version and status in the fmp_state structure.
>> + */
>> +static void efi_firmware_set_last_attempt(struct fmp_state *state,
>> +                      u32 attempt_version,
>> +                      u32 attempt_status)
>> +{
>> +    state->last_attempt_version = attempt_version;
>> +    state->last_attempt_status = attempt_status;
>> +}
>> +
>> +/**
>> + * efi_firmware_map_error_to_status - map internal errors to UEFI 
>> status codes
>> + * @error:    Internal error code
>> + *
>> + * Map U-Boot internal error codes to UEFI-compliant last attempt 
>> status codes.
>> + *
>> + * Return: UEFI last attempt status code
>> + */
>> +static u32 efi_firmware_map_error_to_status(efi_status_t error)
>> +{
>> +    switch (error) {
>> +    case EFI_SUCCESS:
>> +        return LAST_ATTEMPT_STATUS_SUCCESS;
>> +    case EFI_OUT_OF_RESOURCES:
>> +        return LAST_ATTEMPT_STATUS_ERROR_INSUFFICIENT_RESOURCES;
>> +    case EFI_INVALID_PARAMETER:
>> +        return LAST_ATTEMPT_STATUS_ERROR_INCORRECT_VERSION;
>> +    case EFI_SECURITY_VIOLATION:
>> +        return LAST_ATTEMPT_STATUS_ERROR_AUTH_ERROR;
>> +    case EFI_UNSUPPORTED:
>> +        return LAST_ATTEMPT_STATUS_ERROR_INVALID_FORMAT;
>> +    case EFI_DEVICE_ERROR:
>> +    default:
>> +        return LAST_ATTEMPT_STATUS_ERROR_UNSUCCESSFUL;
>> +    }
>> +}
>> +
>>   /**
>>    * efi_firmware_fill_version_info - fill the version information
>>    * @image_info:        Image information
>> @@ -237,8 +284,15 @@ void efi_firmware_fill_version_info(struct 
>> efi_firmware_image_descriptor *image_
>>         ret = efi_get_variable_int(varname, &fw_array->image_type_id,
>>                      NULL, &size, var_state, NULL);
>> -    if (ret == EFI_SUCCESS && expected_size == size)
>> +    if (ret == EFI_SUCCESS && expected_size == size) {
>>           image_info->version = var_state[active_index].fw_version;
>> +        image_info->last_attempt_version = 
>> var_state[active_index].last_attempt_version;
>> +        image_info->last_attempt_status = 
>> var_state[active_index].last_attempt_status;
>> +    } else {
>> +        /* Default values if no previous state exists */
>> +        image_info->last_attempt_version = 0;
>> +        image_info->last_attempt_status = LAST_ATTEMPT_STATUS_SUCCESS;
>> +    }
>>         free(var_state);
>>   }
>> @@ -427,6 +481,10 @@ efi_status_t 
>> efi_firmware_capsule_authenticate(const void **p_image,
>>    * @image_index:    image index
>>    *
>>    * Update the FmpStateXXXX variable with the firmware update state.
>> + * On successful update (last_attempt_status == 
>> LAST_ATTEMPT_STATUS_SUCCESS),
>> + * updates fw_version to the new version.
>> + * On failed update, preserves the old fw_version.
>> + * Always updates last_attempt_version and last_attempt_status.
>>    *
>>    * Return:        status code
>>    */
>> @@ -471,11 +529,19 @@ efi_status_t 
>> efi_firmware_set_fmp_state_var(struct fmp_state *state, u8 image_in
>>           memset(var_state, 0, num_banks * sizeof(*var_state));
>>         /*
>> -     * Only the fw_version is set here.
>> +     * Set fw_version and last attempt information.
>>        * lowest_supported_version in FmpState variable is ignored since
>>        * it can be tampered if the file based EFI variable storage is 
>> used.
>> +     *
>> +     * Only update fw_version if the update succeeded.
>> +     * On failure, preserve the old fw_version to maintain accurate 
>> ESRT state.
>>        */
>> -    var_state[update_bank].fw_version = state->fw_version;
>> +    if (state->last_attempt_status == LAST_ATTEMPT_STATUS_SUCCESS)
>> +        var_state[update_bank].fw_version = state->fw_version;
>> +    /* else: keep existing fw_version (don't update on failure) */
>> +
>> +    var_state[update_bank].last_attempt_version = 
>> state->last_attempt_version;
>> +    var_state[update_bank].last_attempt_status = 
>> state->last_attempt_status;
>>         size = num_banks * sizeof(*var_state);
>>       ret = efi_set_variable_int(varname, image_type_id,
>> @@ -490,6 +556,28 @@ efi_status_t 
>> efi_firmware_set_fmp_state_var(struct fmp_state *state, u8 image_in
>>       return ret;
>>   }
>>   +/**
>> + * efi_firmware_record_attempt - record the outcome of a capsule 
>> update attempt
>> + * @state:        Pointer to fmp state
>> + * @image_index:    Image index
>> + * @status:        Result of the update attempt
>> + *
>> + * Map @status to a LAST_ATTEMPT_STATUS_* value, store it in @state 
>> together
>> + * with the attempted firmware version and update the FmpStateXXXX 
>> variable.
>> + *
>> + * Return:        @status, so that callers can return it directly
>> + */
>> +static efi_status_t efi_firmware_record_attempt(struct fmp_state 
>> *state,
>> +                        u8 image_index,
>> +                        efi_status_t status)
>> +{
>> +    efi_firmware_set_last_attempt(state, state->fw_version,
>> + efi_firmware_map_error_to_status(status));
>> +    efi_firmware_set_fmp_state_var(state, image_index);
>> +
>> +    return status;
>> +}
>> +
>>   /**
>>    * efi_firmware_get_fw_version - get fw_version from FMP payload 
>> header
>>    * @p_image:        Pointer to new image
>> @@ -662,27 +750,33 @@ efi_status_t EFIAPI efi_firmware_fit_set_image(
>>       status = efi_firmware_verify_image(&image, &image_size, 
>> image_index,
>>                          &state);
>>       if (status != EFI_SUCCESS)
>> -        return EFI_EXIT(status);
>> +        return EFI_EXIT(efi_firmware_record_attempt(&state, 
>> image_index,
>> +                                status));
>>         orig_dfu_env = env_get("dfu_alt_info");
>>       if (orig_dfu_env) {
>>           orig_dfu_env = strdup(orig_dfu_env);
>>           if (!orig_dfu_env) {
>>               log_err("strdup() failed!\n");
>> -            return EFI_EXIT(EFI_OUT_OF_RESOURCES);
>> +            return EFI_EXIT(efi_firmware_record_attempt(&state,
>> +                                    image_index,
>> +                                    EFI_OUT_OF_RESOURCES));
>>           }
>>       }
>>       if (env_set("dfu_alt_info", update_info.dfu_string)) {
>>           log_err("Unable to set env variable \"dfu_alt_info\"!\n");
>>           free(orig_dfu_env);
>> -        return EFI_EXIT(EFI_DEVICE_ERROR);
>> +        return EFI_EXIT(efi_firmware_record_attempt(&state, 
>> image_index,
>> +                                EFI_DEVICE_ERROR));
>>       }
>>         /* Make sure the update fitImage is properly aligned to 
>> 8-bytes */
>>       if (!IS_ALIGNED((uintptr_t)image, 8)) {
>>           img = memalign(8, image_size);
>>           if (!img)
>> -            return EFI_EXIT(EFI_BAD_BUFFER_SIZE);
>> +            return EFI_EXIT(efi_firmware_record_attempt(&state,
>> +                                    image_index,
>> +                                    EFI_BAD_BUFFER_SIZE));
>>           memcpy(img, image, image_size);
>>       } else {
>>           img = (void *)image;
>> @@ -699,11 +793,11 @@ efi_status_t EFIAPI efi_firmware_fit_set_image(
>>       free(orig_dfu_env);
>>         if (ret)
>> -        return EFI_EXIT(EFI_DEVICE_ERROR);
>> -
>> -    efi_firmware_set_fmp_state_var(&state, image_index);
>> +        return EFI_EXIT(efi_firmware_record_attempt(&state, 
>> image_index,
>> +                                EFI_DEVICE_ERROR));
>>   -    return EFI_EXIT(EFI_SUCCESS);
>> +    return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
>> +                            EFI_SUCCESS));
>>   }
>>     const struct efi_firmware_management_protocol efi_fmp_fit = {
>> @@ -763,7 +857,8 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
>>       status = efi_firmware_verify_image(&image, &image_size, 
>> image_index,
>>                          &state);
>>       if (status != EFI_SUCCESS)
>> -        return EFI_EXIT(status);
>> +        return EFI_EXIT(efi_firmware_record_attempt(&state, 
>> image_index,
>> +                                status));
>>         /*
>>        * dfu_alt_num is assigned from 0 while image_index starts from 1.
>> @@ -779,7 +874,9 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
>>           ret = fwu_get_dfu_alt_num(image_index, &dfu_alt_num);
>>           if (ret) {
>>               log_debug("Unable to get FWU image_index\n");
>> -            return EFI_EXIT(EFI_DEVICE_ERROR);
>> +            return EFI_EXIT(efi_firmware_record_attempt(&state,
>> +                                    image_index,
>> +                                    EFI_DEVICE_ERROR));
>>           }
>>       }
>>   @@ -788,13 +885,16 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
>>           orig_dfu_env = strdup(orig_dfu_env);
>>           if (!orig_dfu_env) {
>>               log_err("strdup() failed!\n");
>> -            return EFI_EXIT(EFI_OUT_OF_RESOURCES);
>> +            return EFI_EXIT(efi_firmware_record_attempt(&state,
>> +                                    image_index,
>> +                                    EFI_OUT_OF_RESOURCES));
>>           }
>>       }
>>       if (env_set("dfu_alt_info", update_info.dfu_string)) {
>>           log_err("Unable to set env variable \"dfu_alt_info\"!\n");
>>           free(orig_dfu_env);
>> -        return EFI_EXIT(EFI_DEVICE_ERROR);
>> +        return EFI_EXIT(efi_firmware_record_attempt(&state, 
>> image_index,
>> +                                EFI_DEVICE_ERROR));
>>       }
>>         ret = dfu_write_by_alt(dfu_alt_num, (void *)image, image_size,
>> @@ -806,11 +906,11 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
>>       free(orig_dfu_env);
>>         if (ret)
>> -        return EFI_EXIT(EFI_DEVICE_ERROR);
>> -
>> -    efi_firmware_set_fmp_state_var(&state, image_index);
>> +        return EFI_EXIT(efi_firmware_record_attempt(&state, 
>> image_index,
>> +                                EFI_DEVICE_ERROR));
>>   -    return EFI_EXIT(EFI_SUCCESS);
>> +    return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
>> +                            EFI_SUCCESS));
>>   }
>>     const struct efi_firmware_management_protocol efi_fmp_raw = {
>>
>> ---
>> base-commit: 36c377b9859ffb53eb1e39ea31e8d96d1e0fe1e5
>> change-id: 20260811-efi-esrt-last-attempt-62a10e7807f2
>>
>> Best regards,
>
