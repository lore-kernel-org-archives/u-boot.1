Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFE9606A31F
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 05:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pmi3FsPr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqwJ/wV/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OuddYL0u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59AB040CB3;
	Thu, 24 Dec 2026 05:45:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fbj73ewHi4uT; Thu, 24 Dec 2026 05:45:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5314640C92
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798091126;
	b=HJ7nApItU85/JKYlaWwXhxtk2XqjD0qepHaPDVsRylsV2gcOvMxImwrf44rU0hElmNbj
	 byx6/2iKaG3kUf4tvS/7vacHHBG3t67tSEoqpf3wNzLjBvIGgM6TE0en7+AEpKeUAEbS0
	 A6dWTPq5MEHAcoIiq3J3lUfdgeIq3kdco5JBwZdv8NNumNDBv8E5UJn8btM5Y3u0kRatJ
	 ivUYpCcfYcJIDfmoJpQ5eGtZXTRNzTa6Ytjgl+rAk5EqEAg/C/5PwCYazy7DKfxWhMUlF
	 eq3fqDeiAPHAW+S8pGCZ1RrmjMUDJy3BNu7V7xlsZzuKkj2qyHnH2DSg2Fhb90u6Whg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798091126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tHnMIuh1WwXwirZv4YFygfbM159BtggDJBXMCqtA2r4=;
	b=V77myWk2OCbq6NA25zbEoGCUgLEv4OHyzY1/JxFIrBuJCUFpUOc4ZbsLy/Ietjj5bRPw
	 Ix/w85nbZzB6iKt8YMM5LyPTH621bI0wpv7BHTY4OdnxU3S1akbH7Ma3ZGE1VXotPJAgn
	 gF7EAc27Zv58QTNs+UIruPHaEW+T2VEJKjXJ2ijgkiIaLBARBzZfFRa86skqq3pekyv7z
	 xvzciApX54BDzaNTU81YLDCf8B11E6Ejjp79Jp9HVquZ9KlwBFB0msp2J48CwP2HrJuCS
	 Bb/YOiep663jxw+OEjaFfoAsED01r+XH/2ppNdUM8jZoxOeUvgrBxfJbxbL7OX9kcig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798091126;
	bh=tHnMIuh1WwXwirZv4YFygfbM159BtggDJBXMCqtA2r4=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pmi3FsPr9gg1BPerqI81ZpL1Fg+5zhj72fPxCR+H7fqYPRayZxRkqYf/GzOjGiG4v
	 wUHGn4nXR79T+KmG1ZcKJj1X/PL2DexpiK6zL+yjP0rywfAQvRMqXKytopECxQWSym
	 +2p2WVJMnBnyWT6jzUSbSI6Uq7eCG3Tea8Yai9I34v5KeyEsbI6QHAkUZHo/uK7vyh
	 gZuF9iYhnGs3OQ7o+BnySE1QkwRpts/b3n4st0ao+B8By7V+yKluRf7Y3kdaV5kUHu
	 80k8Yq6F/Jmkz0/rrZrAkB7YkAa7RCmz9H07bFWKr2770tDmXN5DfAWjTTY3d4hbzU
	 4wkWf/ZcoOOfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5314640C92;
	Thu, 24 Dec 2026 05:45:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 413BC3A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 05:45:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 255CB8101F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 05:45:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BaOiPoN4zTZp for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 05:45:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4B71381005
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=KqwJ/wV/; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=OuddYL0u
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4B71381005
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 05:45:21 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SMgj2769584
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 05:45:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tHnMIuh1WwXwirZv4YFygfbM159BtggDJBXMCqtA2r4=; b=KqwJ/wV/xnbPZWja
 /jYketsCTrlSxHnc9De0NSpMH5waJDFLcgBTY5kK/YyHR3qByb77soSvgTb3EWZf
 l5M46tkqg9Som5KXUDR0mK/eU+Ke0bxd8dKKRAJL+BGKMQ7NzRbjdl1khWufPjEG
 Rxk2VYJpLKF8/A8nKQpMg9j+8RPmNZnByftUNf/1+RJYH6Y6X2QH413XBMc6IBkX
 Dfkw72FuxhZ1A9N0p/t1pqWaClIU7WdqhO1yiiw7FQjb8pPCF/n4BZYB01vCLBOi
 RrWx0xV6T58+EFB2LjGdecKGlHokujWfaPUU3DitOdMFw8ttXqiGcRfnKEYWqXgg
 cdRIBQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4btyqq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 05:45:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3425098ae4bso3474383eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 21:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798091120; x=1798695920;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tHnMIuh1WwXwirZv4YFygfbM159BtggDJBXMCqtA2r4=;
 b=OuddYL0uz/d7bDCmqfpd/tlMKlNkOkCJJjGrGuXnmzucN4Rmiwug3GEyyPJUmFyBWX
 L+CuEDqloTrmQor7lBvS/k1+7dDOTxpbm15Bo/rcQaGTm+Rt8EaqUQNp3Qpx9hEy4ujJ
 2dpotIZuVHi2bZz4nLZbR3LwyHBHNUjuCXkGglzkoGmGJ1P+vImkifx3+p1mr5RaPydY
 LG+Leb9rLkCuSMgaMrnD0J/eYASKLUjjFuDslG5Z4Y6qoIOPZpnjh1UAMRNsHdbp1PC1
 ew+8p3ZSZVY1UHfjRjjYLT6MvXFPiYWJDIsH2YUzqCNe7yIen+Cm8zK4Iiuu+b/1AWe4
 arQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091120; x=1798695920;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tHnMIuh1WwXwirZv4YFygfbM159BtggDJBXMCqtA2r4=;
 b=c+8o4Ve2EzUMA3zIoMpBy5PmN+5zCU9VSLk+V6DO/jiqwmwewht1lyVJUd4jnIoefh
 VoLsU5wqYL8ofLsJyvrn8pa4Iy2wlP5puxqFNEbbXgyng/23LjB1+fyPc6D+Mik9x2Ph
 SSBvHHLpKeOAcCtZTBn0ZCILOWVZXLwom8GCCgUUsoNU0MJ3+63Bn3rhJHtbUfcx3Io+
 KhBB34zzikZea0isP3rX4ePrrWDj1/qKr9XGrxMQQmy7JrAopOhO9bZa6Mp+2Jw7X9tq
 3vA6gi1rQHYLacg2J57ZZBXjANr7iWEmDIN0vNSP2vo4QgmTw1x8jxoitWumnGRDdlk6
 rMiw==
X-Forwarded-Encrypted: i=1;
 AL+hErEpVh2dcg1pzz3HC3y//j5TaIRAQ4fVTKSly5MwOOEerZXIqI20S2XGpoikWTG8cVamcGCqYn4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFf4R8HR4cLZVfnIb0waCMt5gNrviC6zwnVe0NJT9L64f9qr7Jm
 PFgNHj3wHdLVIpHUkKw+NFOLt2x0Gg2ltxJktJWJ+Z7nbPGIWoOO9k3p8vWblq/njqh7dvjRas2
 iy8gCajZ7eR76VYWDTpIxSWY3v3dCVels1/AiDZfUS3/9oQQ1/FeNpYQsXClRp0HbmS5+qU8=
X-Gm-Gg: AZFdTZc3p01EJY5K5lCglhRRAYchxooQBYRKJG/hnXj4lQO5lO5tsfubbyP4OVzj/lv
 PoGJvR8+VyTv+NE6uoSmhYwSnj9bDjcoiS+FqCUiDg3o8NMLRvrWMWHeNOj2AeESOL9/vg68yVf
 +9Qo2l/VG77/bW7dwVOKFEuDd3Ir7A0UzsH0H6+gLwf8SC0DOlM0MfmCNJkc4i04XF7q55LcJQs
 FkzjdPsx9lr2TEyJT6fPmUaMlZFcbbRUZiblg4+1w4bAcORPAVxDCC6lSH102bhVNe2qvIxdcQ+
 SaVNV1DZehR7a0GSJrnRyST6JPlndM/+3vvGerBIL+Jhho+6MrA8+Dp5Ig3ntj8q0IkH06R7Q73
 EP5Jr/s+7D75zWELIAngyd8gl9jLdRLailllemG7cnKzG7GaFbF14DFSJmQTxI300AX0+XvTbZe
 5J+oyZu3a9Kpv7rFAx
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr11132096eec.5.1798091119864; 
 Wed, 23 Dec 2026 21:45:19 -0800 (PST)
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr11132079eec.5.1798091119357; 
 Wed, 23 Dec 2026 21:45:19 -0800 (PST)
Received: from [10.152.202.155] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm51068763eec.9.2026.12.23.21.45.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 21:45:18 -0800 (PST)
Message-ID: <72a73967-332e-4143-a985-e412e3efc50a@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:15:13 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] arm: mach-snapdragon: Add runtime U-Boot multi-DTB
 support
To: trini@konsulko.com, ilias.apalodimas@linaro.org, casey.connolly@linaro.org,
 neil.armstrong@linaro.org, sumit.garg@kernel.org,
 Michael.Srba@seznam.cz, balaji.selvanathan@oss.qualcomm.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
References: <20261223180412.2920129-1-aswin.murugan@oss.qualcomm.com>
Content-Language: en-US
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <20261223180412.2920129-1-aswin.murugan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: b54MGsIjrmacaSEZ7_BXNsrwOD57tziY
X-Proofpoint-GUID: b54MGsIjrmacaSEZ7_BXNsrwOD57tziY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMiBTYWx0ZWRfX/47W0St/TBFs
 asy8OZp60UMP0pGc+Y9Wa1QVv92xWut8weRzCdVACiR4T9zdrbR1N5gULd/lsSipIc0d3p6PtP2
 K9C+ykR4FF0iCfuIpOmcbiVhBvYXguw=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2cb170 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q8AJAvmxmxNwo3i0jMIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMiBTYWx0ZWRfX3uuWncz/kY/J
 eVWUnwkJQ66W4uE18q7FvvO5Z4kr1kuapYTXTLiwy9vR4GKRntV9P+U9lvi8R5cbXhwFm4+1/2G
 jcfQxcOIJBkKpAxPaPAauXRRIHMProNJ+pEQtJj/fGGp4RjW+lGk4y5NZreqmVkutjouQXs4Ad4
 5blYY2fzgRvsYv91MbMzNLu5fh7q8uQYrj9I0UMwC1ydB429wEQwrjhCwT4K605JQfb9D0Le/EF
 u6lfsC5C7nikGeZUkmT3jGqxE2WKxgtDdnrnTQnSyMGReWD9fT7nyG4K4l9lxezTs5iN0iLUWto
 VVWLh1jzpEvMTRdNOVT3UUHp8vp6EPh3NfXrN+3NVudD0XVroHL4S+/rNGq2sH1M8FmIyci6mgV
 +zgU/IBH6PHQibB2xculgNOSn+db5njOKMSdKv7YYU2l0ids6w6vOsg+c/zbxq+ejA3TYhRXQPT
 CXs7hDYsJltP7Ggrw4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240022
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/23/2026 11:34 PM, Aswin Murugan wrote:
> This series adds runtime multi-DTB selection support for Qualcomm
> platforms, allowing a single U-Boot image to boot multiple hardware
> variants by selecting the appropriate DTB based on the SMEM chip_id.
>
> Since the chip_id is not available during the initial DTB selection,
> the selection is repeated once SMEM becomes accessible. Reloading the
> DTB unbinds and rebinds devices, including the serial console, so
> serial_init() is called to refresh the active console device.
>
> The series also enables MULTI_DTB_FIT and QCOM_DTB_SELECT for Shikra,
> allowing a single U-Boot image to support both IQS and CQS variants.
>
> Dependencies:
>
> This series depends on the following patches:
> - Shikra soc support patch series [1]
> - Smem driver fix [2]
>
> [1] https://lore.kernel.org/u-boot/20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com/
> [2] https://lore.kernel.org/u-boot/20261223174507.2908306-1-aswin.murugan@oss.qualcomm.com/
>
> Aswin Murugan (2):
>    arm: mach-snapdragon: add runtime multi-DTB selection support
>    configs: qcom_shikra: enable multi-DTB support for IQS/CQS variants
>
>   arch/arm/mach-snapdragon/Kconfig           |   9 ++
>   arch/arm/mach-snapdragon/Makefile          |   1 +
>   arch/arm/mach-snapdragon/board.c           |  21 ++++
>   arch/arm/mach-snapdragon/qcom_dtb_select.c | 112 +++++++++++++++++++++
>   configs/qcom_shikra_defconfig              |   5 +
>   5 files changed, 148 insertions(+)
>   create mode 100644 arch/arm/mach-snapdragon/qcom_dtb_select.c

Apologies, this is the initial version (v1) of the patch series, but it 
was accidentally sent as v2. Please treat this submission as v1.

Thanks,
Aswin


