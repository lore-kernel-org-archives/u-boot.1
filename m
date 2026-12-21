Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D504606DA4D
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 17:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yD8moQUb;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E4TFTy6J;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=byDUCZ1D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 53E074052C;
	Mon, 21 Dec 2026 17:59:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lfUvHRj4uhJe; Mon, 21 Dec 2026 17:59:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7078040514
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797875977;
	b=WvjlZoPQzPHNdiwOpzF7ATCN5yhjWdsYosDS0Sdpelbu/kZFuJ25f+lholdxQEu/PQi7
	 I2R2UE+775odeu82ZhtSeVfsyqUgS7Qx7EoEWFmmEpjiwT6LheYQBaA4Ic/gpnA1ndZrk
	 YaaVR0W44tVpmkQR2b6nBNKZ5XvcYwcbG5y4WVqqdG1mcJowd2IoPX7L3O3HLc8Y4baYh
	 flnVHnAC55MZRHtDQAZNNqF6n9gpRg9GUq1MEo5zCZ5HGqXjMMjsCMvP8V3kkuRTw5kRo
	 frufxyk3GiSJ0RA70YfkEbdJS4WcDo6qz4H/YH+ASmb8OMq87omDe/se0GU03E89UPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797875977;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PyS89C0REQ+6v3q7Uo5r9Jn+eWe1H6+K3LY1zF7otc8=;
	b=b+HQVxFesLSL0Nf7aoXugYD1rjtOa9+gzr3MpbrL1XFXOVITe8GHtOXx9M+cnRHrrtaS
	 HsgC7ihFE/HcllJPbdAOW6hdNIpub0GI6w+3IxfKcVvEn734Tj/KUcEUGSrJ4UFuXpKd0
	 SbS7FcD/onklD4rRWuRzrAQcED1f708XQL1h98v27OvwQFdaTT/xcZ2cpub1Hpro8p9YG
	 U9xAK8PoTj25dcPB3ZVvmXCKH+jK9GJFYxGtA5nzGcnnWIj7kfb8jZTFii7zi2AdVugDb
	 4nQMz0wHegP1bq52AYZ5akIaNH8hJCi/vhwSSJZLLjCB2gaX8OeyNXjTB1116uVaQqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797875977;
	bh=PyS89C0REQ+6v3q7Uo5r9Jn+eWe1H6+K3LY1zF7otc8=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yD8moQUbLG7Ku6JQxoexiEtGJlvu10ueZWyLo5u198L/dkRMquxDomM4XbNJ/MNyL
	 X5ikG/VmhxGVb2CgXqbCTK0b8vUMOpoHKKNSG31jGzg4tq9+SDS2rb3XWQf3n5Ocel
	 2RTDT0M7WytGZKgpHgxAIdppMu+U/4V7TDLe44037XXzItHe2noeuFWswA/XX5ItFY
	 aggHmUmpn/fSUK8BMgcAQRk0rF1kFBp83sUSmzni10+/zblo/c3VFjK9NETgBbyFZx
	 IA40bQ59nuUEpHL5ikX0f2NXwA0og8r8DdPruA3BNhOeC4/0pJ+p7SUfr6wD8QzbUo
	 c86osdmt7hNuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7078040514;
	Mon, 21 Dec 2026 17:59:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 63B6D6C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 17:59:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4906440150
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 17:59:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rABj0FX1VizX for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 17:59:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B16D24008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=E4TFTy6J; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=byDUCZ1D
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B16D24008E
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 17:59:33 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQs20937929
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 17:59:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PyS89C0REQ+6v3q7Uo5r9Jn+eWe1H6+K3LY1zF7otc8=; b=E4TFTy6JWyrkOEEt
 WJitMh0c8l/p8POQ8OGFy+rf5SvsX1u/UK6WWR7pAfGArP5amH67iOj5woyVwLVn
 akzGSYuw/y1/WQLhpusqe8qhwUxaFPNqNzHPpRbL6ZzLdQPpe7XeaPgUlkvemicN
 wUbDdG+EEyfBPOlzHJt8F4qc1IS6XyyRD4JAOtF39+z1Naj26cgs81e62wg4k0aL
 6MHoexcNb3Go9nHBMlmzGQafBgmaytb5KaOqnSMDUNXbukxUaZ8sy7Jaqs42LXR+
 goPNzQJBimtlLUZONayk/TisGRtPVfcz2cXjElp0UpnNbeHv9c2S3TMNEr5SDMRR
 IFVmYg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge9b8u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 17:59:32 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b7f8421792so3331074a91.2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 09:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797875972; x=1798480772;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PyS89C0REQ+6v3q7Uo5r9Jn+eWe1H6+K3LY1zF7otc8=;
 b=byDUCZ1DXazH+fXZdhHdBmEgA0RViAr4YHgqoYqT2/V8UP0gALcOpocFjaT8yzpv/M
 UCtP/O9hGr1aHu/rS7fWXJHUHSjsAYCa6lfPsZy5a2j4S0ZdFZJ3wlmv1P+5yPcT2trb
 YMseGpkfZI1qhdleHXb79GqTX0ImLuQ6Ur5piLwyvKd0s+C13m6Fq2d9wUFTqmsLqX7K
 Jo53mx5R+SiM4lL1OZ93e/h2mBWxJdeTiIkjtCm5uqrErfeOyckBwXwjyYkBkDWTb7UV
 Ndj9BUaR/I7re69aEsEOsxKBvR3pSbmk4e18tsrARqLHWSYNLr+xkmfkRbDIe9cv4266
 Rb8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797875972; x=1798480772;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PyS89C0REQ+6v3q7Uo5r9Jn+eWe1H6+K3LY1zF7otc8=;
 b=s7o6UcpoutattuQPbDQVu35qCQTxxxezPGvAN8XiVGU4yS4g7aGeH2RJgrYnyXdRrP
 flFZtn65NqHGck9jsxAXrQrYK/cMlujv5vq3RrXtgCODHKRmQsQk2Cb84NBs3LtWcEdj
 g6EPM+O4B3Ec0HV/477v8UQK8kh7KV3D2NAClHC0AcCzziY5ebT5u69Sl/+xGPp8uuxb
 JbXoAIYvLFGPRsHhwlBFv8XxdLuAelYauQEoC9zphbR10p2E685McI/2pdr/BGkU19F5
 TSY+Ls/6ANZhFrS3/8651RCmpDA56b+lx+M5o5VNoXGDoemjHUdgM3KI1mjnovRMQRKV
 4SPw==
X-Forwarded-Encrypted: i=1;
 AL+hErGZiUD5R5nfapA2aYHVIzjCUXBhvJ53FinmBfkjOp4Osiv4YExoHvvILHxtyfH5el82C9qMKnc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEwTeNGeCozgpb4lEat9hBtANlov6zBliBHqRAbNdiy2AMhSswg
 LittV5k5HAP9e5LMPyrsTUc6mQh9QhMDtr9SUbPRHjIfvJHxiY7z2/trwUhm2Mn7uj8L7T4IhSY
 8pVfznq2HLAdMYvq3GQJqUy4Qfu9WWCq4NsYMkSTzK71ViOYL1U5qp01xSFMMiPe1guL4ZLE=
X-Gm-Gg: AZFdTZdPPko/07/lmS+94aH1mO1gOhSIRFMCnJzTbtjVOWYFTnkGPBJP2mrX4RSm9Op
 H+zGuLvdvs7UtR+H0uN1NVLTcFOifTy8neAvKBHrZ7+a/lmjpRCygX8wAjihK5jHzZy34WDqJUs
 2I+YYgIJE8IlgYcv3csYxcs1mHwqjIZ/aR+nqnf/1bJImNw9yrWvNgXMzvuKKRPE8kHZSP0VV5l
 RwjoTnHj5C4AiYCHxx44ZFJt3tHvBkJ4LnBt92jxqwJEWuej5H7uGnx0T6CN6OdE4UzF0DTszwm
 IqNARcUQ12Eel0cs8NIJJq85t6UXfHeaq4LrbdpY2CKbqLBcFDF9trlEpLkAE06yiJYEbtpTMrG
 ziSa+GmbyKVwchTdWQe2V3qiBE4sC80pGrS/QY+tgUn6zaDPhqB9WTgpyn3OPetOXKkfrEwicDQ
 tavW4IaNbBa68R9rNB
X-Received: by 2002:a17:90b:1c05:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b9b696c57emr5899456a91.53.1797875971899; 
 Mon, 21 Dec 2026 09:59:31 -0800 (PST)
X-Received: by 2002:a17:90b:1c05:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b9b696c57emr5899444a91.53.1797875971388; 
 Mon, 21 Dec 2026 09:59:31 -0800 (PST)
Received: from [192.168.1.10] ([106.222.221.132])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb971ad0c3sm2072206a91.1.2026.12.21.09.59.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 09:59:30 -0800 (PST)
Message-ID: <37c6e32e-86a0-48ff-bd75-ea3a7e01c693@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:29:23 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/2] serial: msm_geni: Skip UART TX when no cable is
 connected
To: Casey Connolly <casey.connolly@linaro.org>, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 varadarajan.narayanan@oss.qualcomm.com, quentin.schulz@cherry.de,
 stefan.roese@mailbox.org, xypron.glpk@gmx.de, jbx6244@gmail.com,
 hehongbo918@gmail.com, quic_timple@quicinc.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
References: <20260827073436.4113558-1-aswin.murugan@oss.qualcomm.com>
 <20260827073436.4113558-2-aswin.murugan@oss.qualcomm.com>
 <d16f8cba-4c57-4195-8f5f-787f587cb8b1@linaro.org>
Content-Language: en-US
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <d16f8cba-4c57-4195-8f5f-787f587cb8b1@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Q65GocFIm_p2-SZuZEcHR6RhPg3ffS1Z
X-Proofpoint-GUID: Q65GocFIm_p2-SZuZEcHR6RhPg3ffS1Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX87fZHT0L5chS
 JrkQRBkowfg5IsFyaW3IPwL7gRYmOHcojs6bpy+oAPfgCIHu9wJwuI3A+xzBFnymkhpDHKzUcyT
 QpxdGK5FVGUeU4sDfDAVvSnKvJv9pXzYmzWK+gCAIAyFttfbZ4Ny4XNqGEAiXQ+Xz0kWgO5+KLz
 sSmhyGyh8UWAJWaV3xPZo7+arpnZBOqpC1tDD2UXrBPO1CC7bb8nOKDEDB5ugkVAUMNQ0XGTHIK
 P2S6K2FEKWfvc5VwY0Q2GUqWbHjdfdGbq0Z6u5AmTVwmP2OsprDgxR1BRNoWdf+n+Wo7GWz8o2F
 s7EoCXA10k9lIUS/By3Fc6B/ihv0RyHjfhP6SjVBjz9LVmmnjAsZNRyCR5qr/UEPxRNXybsjHL1
 PCNAUL4JhNL4dylA943LnWwgTu0MDXURwRrZ8TChnNHCzlA0ne7Qe3bQyFBmH1UvJyDFxsEtzDy
 BODJ/Gxv5jXM5ye4pnQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b296904 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=dg+5sGv0S7wytfelXMefGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=7h7dEnnKKtdVNqkMRh4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX+Jb+ELWv8wxb
 CHrWJ8lRfjZXdaLUG8pXseIgASqF84VBrTBB4Oqabv9Z94esPnWsuMxd7wi+YufUg88yddSP5o4
 t8rLwzmhwnCt53QjixQ4aQJgH9iV1Ws=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041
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

Hi Casey,

On 8/27/2026 3:33 PM, Casey Connolly wrote:
> Hi Aswin,
>
> On 27/08/2026 09:34, Aswin Murugan wrote:
>> Add MSM_GENI_SERIAL_CABLE_DETECT Kconfig option and detect a
>> persistent RX-line BREAK condition (no S_GP_IRQ_3 after
>> S_GP_IRQ_2) to identify a disconnected debug UART cable, and
>> suppress TX output in that case to avoid driving an
>> unterminated line.
>>
>> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>> ---
>>   drivers/serial/Kconfig           |  9 +++++++
>>   drivers/serial/serial_msm_geni.c | 41 ++++++++++++++++++++++++++++++++
>>   2 files changed, 50 insertions(+)
>>
>> diff --git a/drivers/serial/Kconfig b/drivers/serial/Kconfig
>> index ffc58d663ff..326088c7027 100644
>> --- a/drivers/serial/Kconfig
>> +++ b/drivers/serial/Kconfig
>> @@ -1020,6 +1020,15 @@ config MSM_GENI_SERIAL
>>   	  Driver works in FIFO mode.
>>   	  Multiple baudrates supported.
>>   
>> +config MSM_GENI_SERIAL_CABLE_DETECT
>> +	bool "Disable GENI UART TX when no cable/console is connected"
>> +	depends on MSM_GENI_SERIAL
>> +	default n
> Please explain in the commit message why it's desirable to suppress UART
> TX in this case, if it's purely for optimising boot time I'd suggest
> something like
>
> 	default y if CONFIG_LOGLEVEL < 6
> 	default n
>
> Then no need to set it in the defconfig.

Thanks for the suggestion. While the primary motivation is boot-time 
optimization, we would still like to preserve UART logs whenever a debug 
cable is connected, regardless of CONFIG_LOGLEVEL.

Since UART TX serves no useful purpose without a connected debug cable, 
we intend to suppress it only in that case. Hence, it would be 
preferable to keep cable detection independent of the configured log level.

Thanks,
Aswin


>
>> +	help
>> +	  Detect a UART RX-line BREAK condition, which indicates that no
>> +	  cable is connected to the debug UART port, and suppress UART TX
>> +	  output.
>> +
>>   config MXS_AUART_SERIAL
>>   	bool "MXS AUART"
>>   	depends on DM_SERIAL
>> diff --git a/drivers/serial/serial_msm_geni.c b/drivers/serial/serial_msm_geni.c
>> index ff91e0018fa..8bf5f6eea26 100644
>> --- a/drivers/serial/serial_msm_geni.c
>> +++ b/drivers/serial/serial_msm_geni.c
>> @@ -98,6 +98,7 @@ struct msm_serial_data {
>>   	u32 baud;
>>   	u32 oversampling;
>>   	struct clk *se;
>> +	bool cable_connected;
>>   };
>>   
>>   unsigned long root_freq[] = {7372800,  14745600, 19200000, 29491200,
>> @@ -298,6 +299,28 @@ static u32 qcom_geni_serial_tx_empty(u64 base)
>>   	return !readl(base + SE_GENI_TX_FIFO_STATUS);
>>   }
>>   
>> +/**
>> + * qcom_geni_serial_is_cable_connected() - Check UART RX-line BREAK condition.
>> + * @base:	Pointer to the concerned serial engine.
>> + *
>> + * A serial cable that is not connected leaves the RX line in a state that
>> + * the UART hardware reports as a BREAK condition that never ends, i.e.
>> + * S_GP_IRQ_2 (RX_BREAK_START) gets set without a following S_GP_IRQ_3
>> + * (RX_BREAK_END). This function checks the secondary sequencer IRQ status
>> + * for that pattern.
>> + *
>> + * Return: false, if no cable is connected, true otherwise.
>> + */
>> +static bool qcom_geni_serial_is_cable_connected(u64 base)
>> +{
>> +	u32 s_irq_status = readl(base + SE_GENI_S_IRQ_STATUS);
>> +
>> +	if ((s_irq_status & S_GP_IRQ_2_EN) && !(s_irq_status & S_GP_IRQ_3_EN))
>> +		return false;
>> +
>> +	return true;
>> +}
>> +
>>   /**
>>    * geni_se_setup_s_cmd() - Setup the secondary sequencer
>>    * @se:		Pointer to the concerned serial engine.
>> @@ -384,6 +407,10 @@ static int msm_serial_putc(struct udevice *dev, const char ch)
>>   {
>>   	struct msm_serial_data *priv = dev_get_priv(dev);
>>   
>> +	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT) &&
>> +	    !priv->cable_connected)
>> +		return 0;
>> +
>>   	writel(DEF_TX_WM, priv->base + SE_GENI_TX_WATERMARK_REG);
>>   	qcom_geni_serial_setup_tx(priv->base, 1);
>>   
>> @@ -565,6 +592,11 @@ static int msm_serial_probe(struct udevice *dev)
>>   	qcom_geni_serial_start_rx(dev);
>>   	qcom_geni_serial_start_tx(priv->base);
>>   
>> +	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT))
>> +		priv->cable_connected = qcom_geni_serial_is_cable_connected(priv->base);
>> +	else
>> +		priv->cable_connected = true;
>> +
>>   	return 0;
>>   }
>>   
>> @@ -615,6 +647,8 @@ static struct udevice init_dev = {
>>   #error Clocks cannot be set at early debug. Change CONFIG_BAUDRATE
>>   #endif
>>   
>> +static bool debug_uart_cable_connected = true;
>> +
>>   static inline void _debug_uart_init(void)
>>   {
>>   	phys_addr_t base = CONFIG_VAL(DEBUG_UART_BASE);
>> @@ -623,12 +657,19 @@ static inline void _debug_uart_init(void)
>>   	writel(DEF_RX_WM, base + SE_GENI_RX_WATERMARK_REG);
>>   	geni_serial_baud(base, CLK_DIV, CONFIG_BAUDRATE);
>>   	qcom_geni_serial_start_tx(base);
>> +
>> +	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT))
>> +		debug_uart_cable_connected = qcom_geni_serial_is_cable_connected(base);
>>   }
>>   
>>   static inline void _debug_uart_putc(int ch)
>>   {
>>   	phys_addr_t base = CONFIG_VAL(DEBUG_UART_BASE);
>>   
>> +	if (CONFIG_IS_ENABLED(MSM_GENI_SERIAL_CABLE_DETECT) &&
>> +	    !debug_uart_cable_connected)
>> +		return;
>> +
>>   	writel(DEF_TX_WM, base + SE_GENI_TX_WATERMARK_REG);
>>   	qcom_geni_serial_setup_tx(base, 1);
>>   	qcom_geni_serial_poll_bit(&init_dev, SE_GENI_M_IRQ_STATUS,
