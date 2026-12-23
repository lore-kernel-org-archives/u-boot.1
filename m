Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147D3606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I6fYoADG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dg0DgPOw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DplncVzH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E355260AD6;
	Wed, 23 Dec 2026 17:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nMcdbzLWRz-P; Wed, 23 Dec 2026 17:57:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BFFC760B2B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048644;
	b=JMve8gdkVTCZ9erqYSY2PKpyeC+NacnDTjxx3mXNgHwJesvzRJg6Y04Hh6GgpwCKTSg9
	 95TLbG2HLy+HhO7dYsxUodYEjk/fQjgg7b7cRNmDixvVF+SA43PLcW9qCZ+SeYvxffDDF
	 AgCuN2i1pO1lxY37AVqn6O3huJJs5ouiAMypZ5kGCLRn0eOhNR5rDYd5egsyjLvRWEZeS
	 DUnjWq5/WH0Nobk77+6YftpdcWXiTSUkgRCksBPqBEqY4u16j66lU7qtHvgpGBM6dOR0l
	 R4DMwqr5uwr0i5/CpuF6Xu05K5VV6hnZpst6fALmo1icuzkiUiWXsklEa9YC8wSLjsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048644;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+BWiAG69hxiTIWMNtEseM5yu0GnCU0CQ9SV72BqnIAo=;
	b=dyKxvcgB7cDAOxZYH21RrC6juzog8SHhm2YDYzAqzuaSDlYAJpEIoNJh2XQ/isiCFP2P
	 SiVJzBeQ4B3ntRdFLSKvK5YYZAGdrjCExNCvvD+QGoFhMBS9uDuWtyKk5+jtwq/MemVTI
	 rID2r5SGsMPXOxmF3sXfWgUz6CDCM+6BQnYNy8ucKaQXX5kp6F9INGqwnX5DiAW63dOwd
	 IeFsV123feqyyQopm6x5ZngJgBPAgUukvuh1pz5ImklvP2bbYj0Oo56jSoV4Q9L81jk+i
	 uXH/CgSsZJjSwCM4G3uJlXyGQs7ITulwDW1qeRKNbw9RIThlX+Gd0nd6xIJMrAUy8BQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798048644;
	bh=+BWiAG69hxiTIWMNtEseM5yu0GnCU0CQ9SV72BqnIAo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I6fYoADGEoqtQWEJkxgWve0zLcQ4c5cvAZ4yYWSDUSj1+dDlx/ub6h+1UfxcxjSOw
	 Z6n3fEE2nsd4mgZ2++ynbwGQT3JqlKy0gX9UsgkiXnPesADp2YtCCfj3Rwefjo6/kl
	 ur3vPZLPdZ2StruE3A6SsfWjScpNoAp4BtDHzwjf+2vX91f5Fa/jFMe/8UbI8xI/W6
	 PdcChZyGtSOnDMwS2xZc3GA/5hwszWjpCrlsGN44em/it6T1VesGq+A4ppjH7Sm7Z7
	 gyRm2qtKgOpW5BCfIeT94kbchiMdhVyQ976b3O8hWraqEfx3jNDX+hjICX2B8oWjmj
	 YEeGSqTE83X5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFFC760B2B;
	Wed, 23 Dec 2026 17:57:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B562C75
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AE28F80BD2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a9tDxT0tUccg for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D0DDB80AD3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dg0DgPOw; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=DplncVzH
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D0DDB80AD3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:21 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpDag1592060
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=+BWiAG69hxi
 TIWMNtEseM5yu0GnCU0CQ9SV72BqnIAo=; b=Dg0DgPOw94PerCn1fs9jS63qgxI
 1XyT0UWVIz+TEg3MV2CtTV0J51EE44taPjiE6WX/4wa8u5u+gaRu6jdpsdXdVTC2
 oih+4DqsgYTLxK+iHLzYBATt+/84hxOAw3yhVNgWb2Fsw52nkdfmw6BrmHKEhTQv
 CEgG3/aQTiJM6RjpIeW+m6tKSvg92ZRtRodlfc7QgLY5X+1P7EMnL17iqKzInyOl
 8TWb2xDM64d17jEGlQ/KSgR3D6LK9O2TU3H0WSSf/9JvlQdzf6zMFhZrAKgKrMX1
 cY2gXzeMztPFRf0BvOSRgaewFT6QxCgO1mC+a5bOOoaUtmXv7Ikx7JkNbzg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0sfv0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:20 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38aad61c18cso6978106eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798048640; x=1798653440;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+BWiAG69hxiTIWMNtEseM5yu0GnCU0CQ9SV72BqnIAo=;
 b=DplncVzHIYZJx4+HUpezDbVMR6FBby0tcuWvSkPFTUQtkMxVZc8NPNc99K4nSglvyZ
 LB0hmFgG7jLqZgng8iNSOzcMZq3xYNulDOtc/HChTcGwVmpetfefoB35ecGEZgHD99yJ
 do87bhvaMKJmuOQOa6hJ+7/WazS9nEGObc5YJf5d4SllYIelv22PkFczvvw0RN99MUy8
 RJi3+2AWBTGrePySQ0lr0zCKsb4V+xVmuSi33O+t44zFyUxDrsKcFu9kl4Pi4GjL25b0
 bFAsysgJlAb8dvv4tVqgtG7aXK9BpQX8316UWQJZdlBgrv3sz2L7vL6R8ov/W0FVcmkU
 fZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798048640; x=1798653440;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+BWiAG69hxiTIWMNtEseM5yu0GnCU0CQ9SV72BqnIAo=;
 b=11kHt03i6NHNsHmbqZzX6SOAoWX6Wrhy/thmI6JXEE39f+Q4PCZlyD51rGZRSn7e5O
 dKtAY52y+sL6h0oomKqi2gD1p0kbAR2Pky+/Jd2GRLY9UbPYMdDothvVysM0mR83jKjN
 o77xhnaop5WolSD72NypHz4A+WoCkFGpvp4b4USC25cKMQYY+siYOWbX4QaIFL0lDPfw
 3Hj1pzojZjxUEeJP4qG+JQt+uZYiuqy2AzvkKAfYRYbT74FrAMdLx1TJRaUuAkT/ptaJ
 6T3exY5OZunW779VREtMns20mvOOmQ6ciMGsY7WcReP2kSn3DhUYtbHMg0bFczn8jYbs
 1nBg==
X-Forwarded-Encrypted: i=1;
 AL+hErFdB7G+OVy/47gtbj+QnD+EdglWpVu87wc2CM3gPYGqFnEpMkH3J8sEAJhm1BA4qPQGwI+kVQc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH6F/TeZs3wBABTlTuI2h79MTNhEhv9YjaVE0+fieKXYR8FvAUA
 mzaWk2FTUxOr5etUse84q7hHKNzhidJkPpM31+vveUuHDktNuPZpnVP4LHfC5ZFbEFBxcgUv5sf
 PfSgXxTH2L9HyT5Cz69AVuRD4whIXNz1H3Vg9MR/DIEs7dFZJ4pO5825kRg0EXmgAKfrq8GY=
X-Gm-Gg: AZFdTZdcXiTeHf5nRydXh66dyvP5uZbDQM4rdlsHBhZVbOra8gAtXBoRjvlToqBR+Mt
 RoWi2BZWd4loz6sUhZ7o05sPO5W40DljiMOKdXKzedLP3pbbNa5aD3BrbGBEeRjbOHgiDRHv5fJ
 luQAhA79CAqv+0X+BMhvltLDj2Eo+11+BGG+G2dgFdvtro05OWT208Ug/1AJS2FfMuh/SO/ur16
 FG6bGnAsaMWhOSOuYs5xrFhhCiZn1at1Wi+n7oj91jls7An0fDFcicl+Z9q6+QOZRgXyn2zZYLV
 KkIpHD796c7x7HvvMqjaYiM92Err2b0eVAVKOncx8G5Letsbnnl/ggugwZRVrHyRYbrrs9nZ31l
 OfrhP7Ute3dAIH3MRsVHQ20Kf63w1jvBZr1I9leh+WG0tFKy2kUqsNtaR4NQHLi9mVhwiyrSL4L
 YeiIXt6P5bi5CVblbGSGZWqihBlAfRDx6f5Wo44r5lgHe+0wFRh50exQ1nYuzWTrYoQ0JhdThKV
 MGP1/g=
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id
 5a478bee46e88-38b2790ab45mr9235858eec.13.1798048640004; 
 Wed, 23 Dec 2026 09:57:20 -0800 (PST)
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id
 5a478bee46e88-38b2790ab45mr9235820eec.13.1798048639527; 
 Wed, 23 Dec 2026 09:57:19 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38acc1ebbedsm22532321eec.2.2026.12.23.09.57.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:57:19 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 william.bright@imd-tec.com, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v8 9/9] configs: add shikra defconfig,
 MAINTAINERS and doc for IQS board
Date: Wed, 23 Dec 2026 23:25:42 +0530
Message-Id: <20261223175542.2916764-10-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
References: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfXxamfbg8uTTM5
 DsXyNTtTKzLglN/Y7fdG26Bsrh6eXfC+HaOPli4DHJ8i3hEBMv1WN2YLq/tDI39VfswnLRNyoaE
 7L97BpjgfpS/XhoNK4Zig1Tw9Bxus8iDi4U14mzAimf8RlhwnQZWIcheBudj+8B0UnOMGYKL37q
 osZu0Bw+6fWZhkLs3BRMN95Am8b2okmycVxkuoC8xSAiEpykOAcK6N1wSxEkFDKQ8U+WhIi2E49
 lVed85plx1XIBCq6IOEvqMj0q5vG/ujJ4nUJgljGNL/QiRFMHtq02Kq3/CvcMBKR3Hi06KpWK/o
 wqZ02jLnDEDrgiEbUBcyhKYmiVmp+GRm/kjDZU8E9t7rJjaujBv8IqWUqHz7teJDuNyDektOxko
 qslUzh+jTySFJYb1E5sOu316rXBAUGwLKaAwrIAUsBcbKK1gp34FQXg413rVeA8QwVnNtAQwg15
 1Hf+kY8J3LmKtscQrdA==
X-Proofpoint-ORIG-GUID: dT4bilIwEzSOgurJdjTdkz33HFU1qQpy
X-Proofpoint-GUID: dT4bilIwEzSOgurJdjTdkz33HFU1qQpy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfXw80r4TMmiWaF
 ls9CSkuYFAkP0+flNSpw4IFUcJXdvNQCJ6ibfTuHIo5FNpjbXtxsBTe/wqypQfW1M37UyFUSj/8
 aKP+cZWGM1i9n8qMXbZr0MGJrspqhg0=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2c0b80 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=89TKq-WogshHRaIy_BAA:9 a=PxkB5W3o20Ba91AHUih5:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230069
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

Introduce a defconfig for Shikra IQS board, add the corresponding
MAINTAINERS entry, and document the board in dragonwing.rst, folded
into a single patch per review feedback.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 board/qualcomm/MAINTAINERS        |  5 +++++
 configs/qcom_shikra_defconfig     | 28 ++++++++++++++++++++++++++++
 doc/board/qualcomm/dragonwing.rst | 16 ++++++++++++----
 3 files changed, 45 insertions(+), 4 deletions(-)
 create mode 100644 configs/qcom_shikra_defconfig

diff --git a/board/qualcomm/MAINTAINERS b/board/qualcomm/MAINTAINERS
index 3767a2a7949..f8cd20ee60a 100644
--- a/board/qualcomm/MAINTAINERS
+++ b/board/qualcomm/MAINTAINERS
@@ -6,6 +6,11 @@ M:	Aswin Murugan <aswin.murugan@oss.qualcomm.com>
 S:	Maintained
 N:	qcs615
 
+QUALCOMM DRAGONWING SHIKRA
+M:	Aswin Murugan <aswin.murugan@oss.qualcomm.com>
+S:	Maintained
+N:	shikra
+
 # RB3 Gen 2 and similar boards
 QUALCOMM DRAGONWING QCS6490
 M:	Casey Connolly <casey.connolly@linaro.org>
diff --git a/configs/qcom_shikra_defconfig b/configs/qcom_shikra_defconfig
new file mode 100644
index 00000000000..7b6f6d49bad
--- /dev/null
+++ b/configs/qcom_shikra_defconfig
@@ -0,0 +1,28 @@
+# Configuration for building U-Boot in Shikra IQS EVK
+
+#include "qcom_defconfig"
+#include "board/qualcomm/exit-gunyah.config"
+#include "board/qualcomm/tfa-optee.config"
+
+# Otherwise buildman thinks this isn't an ARM platform
+CONFIG_ARM=y
+
+CONFIG_DEFAULT_DEVICE_TREE="qcom/shikra-iqs-evk"
+
+# Address where U-Boot will be loaded on this board
+CONFIG_TEXT_BASE=0x9f400000
+CONFIG_QCOM_GENERATE_MBN=y
+
+# Shikra has eMMC only, not UFS/SCSI - override qcom_defconfig settings
+CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME="mmc"
+CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID=0
+
+# CONFIG_SCSI is not set
+
+# Environment stored in eMMC logfs partition
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_MMC_USE_SW_PARTITION=y
+CONFIG_ENV_MMC_SW_PARTITION="logfs"
+CONFIG_ENV_OFFSET=0x0
+CONFIG_ENV_SIZE=0x4000
+
diff --git a/doc/board/qualcomm/dragonwing.rst b/doc/board/qualcomm/dragonwing.rst
index 42828842da5..f1ded43d9d7 100644
--- a/doc/board/qualcomm/dragonwing.rst
+++ b/doc/board/qualcomm/dragonwing.rst
@@ -6,12 +6,14 @@ Qualcomm DragonWing
 
 Qualcomm DragonWing boards are industrial-grade platforms targeting factory
 and edge applications. They span multiple product families, including
-IQ6, IQ8, IQ9, and Q8, which are based on Qualcomm QCS615, QCS8300 (Monaco),
-QCS9100, and QCS8550 series SoCs respectively
+IQ2, IQ6, IQ8, IQ9, and Q8, which are based on Qualcomm Shikra, QCS615,
+QCS8300 (Monaco), QCS9100, and QCS8550 series SoCs respectively
 
-More information can be found on the `Qualcomm's IQ6 product page`_,
-`Qualcomm's IQ8 product page`_, `Qualcomm's IQ9 product page`_ and `Qualcomm's Q8 product page`_.
+More information can be found on the `Qualcomm's IQ2 product page`_,
+`Qualcomm's IQ6 product page`_, `Qualcomm's IQ8 product page`_,
+`Qualcomm's IQ9 product page`_ and `Qualcomm's Q8 product page`_.
 
+.. _Qualcomm's IQ2 product page: https://www.qualcomm.com/internet-of-things/products/iq2-series/iq-2390
 .. _Qualcomm's IQ6 product page: https://docs.qualcomm.com/bundle/publicresource/87-83838-1_REV_A_Qualcomm_IQ6_Series_Product_Brief.pdf
 .. _Qualcomm's IQ8 product page: https://docs.qualcomm.com/bundle/publicresource/87-83839-1_REV_A_Qualcomm_IQ8_Series_Product_Brief________.pdf
 .. _Qualcomm's IQ9 product page: https://docs.qualcomm.com/bundle/publicresource/87-83840-1_REV_A_Qualcomm_IQ9_Series_Product_Brief.pdf
@@ -36,6 +38,12 @@ Configure the build for desired platform. This command creates the required
 configuration files in the .output directory. Following gives command for each
 platform (choose based on your platform):
 
+Generate the default configuration for the IQ-2 platform:
+
+.. code-block:: bash
+
+  $ make O=.output qcom_shikra_defconfig
+
 Generate the default configuration for the IQ-615 platform:
 
 .. code-block:: bash
-- 
2.34.1

