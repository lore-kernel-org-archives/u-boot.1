Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C49606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 21:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nnGQhKGJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WZYNcbQG;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcCdeelS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC8916170A;
	Thu,  3 Dec 2026 21:20:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fgufyQENih7E; Thu,  3 Dec 2026 21:20:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C740F60D7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796332829;
	b=gC1UsOW9TgVdF8img+koVVm0oskC4J4z9GlAnfbne+L3tsx5wvc+qvhLyjKFbP1ecaOZ
	 8Hc2hT00wRisuR4UniTawkoFbPW7NgIBTsYxj6w9v6lmvghx+JtUWKUZDA9tiVgg/HsQ3
	 IdYZNpdWfAHq2+rT5gl8saK5/7KAdbGWpYbEFJzjh283LL2BGqtO1kTyPveJJ5+9JjBMb
	 xGdkPZr/s8ta6Z2+AAM6mXweidQ4oUIqmUN/sSsKUvHKH3Re/kiZr5bgKgkbAOx1+OFBb
	 wLyjG5x9hisAgPBsNTGdY0HyA1CgIaEdccUSRRSXBoPlGI2jwm36JRQKw81IHC3sijQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796332829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=U3krF25uvNBLl8lhtk1xT31F1NYgems6UWFiPNPHBME=;
	b=kAHSE8/4dSt4fFZakWrzrjGKw/xHsT4nzNg98sXmicb6/wy0eQO+LFWwkIMsxRLcKSY4
	 4OZmmuF/99itbpvjLYb9loSFNv818fWNk2re23thGHV5ItN3QEQXizd5e7RSqETHX8o22
	 rfxJvIGezX/RO/s3sIKu0fjusDxtmWrSKecD09twmD6VqPyG1Kb4YLBSLuroujb/lz68t
	 ltr0zd7izfAug3NbngBlc8xd+Hf/hspmVhgyHEWFunTgJVei5RoovbcFhi5EqIy1Bm3fR
	 d2CoLKFmwZfLB1agN4zC8T+A3YTeGG2CInyp0ttjG02NxaYNu2sv2IRY5dlyeBBvi5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796332828;
	bh=U3krF25uvNBLl8lhtk1xT31F1NYgems6UWFiPNPHBME=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nnGQhKGJ4V3zOciVYws9UdObJQfv5yLgXlxCoYBuWiSnFooG/oZHars97knoBqhzj
	 l86zGjm2Lp0jRtE3lStWddDos0JCfJBAOQPlKgUDmCedYmfPiO0nZ5d/+bUwddVoJN
	 EaW/7EuzzN1bsTEx6txQddnUlTBgyGGX6nlMXhPpsTwH60F0VFbK98/8vCg1h9s52L
	 fSGafCAJfFGTbz986zOjS/Paao4msTDFYVd0mFj7VhHeyGVZQx9xc6jstqIgVH6Qin
	 Gn6gboN1mhZW3l3oqeA1kusshGUU9n8AnY6y7zGmZeX2RJyVLQ+1JAFxsQVNkL9T1Z
	 PEOYcwjf3uPCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C740F60D7C;
	Thu,  3 Dec 2026 21:20:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 66996932
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:20:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4D4C740D21
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:20:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NQ64yZc6LuiH for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 21:20:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A50FC40CEE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=tyler.baker@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=WZYNcbQG; 
 dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=gcCdeelS
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A50FC40CEE
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:20:23 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3L6Leu989197
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 21:20:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=U3krF25uvNBLl8lhtk1xT31F1NYgems6UWF
 iPNPHBME=; b=WZYNcbQGUUt9t3dl0O4+zD9hZIWpzFbvslm2Gs3oXFZccKev21x
 AjyOvUFMSV2HpVB3mNaeXzl1AG0qN9eW+5OgzOrWpHo+XunCIGF0CAdLw6JDKz9r
 wv1b0Ags4y8sWYe4WU0KeCdM+8BW+nn5v68G8hERvk0uYRFtU2J4GNMkzAxGxRcE
 voOSi2pd0fl65G4+ywOQCjVCB7myAsQjM1CwCIe50r4r8rnu8b2hALsjZx+xjiM+
 WVOvUR3o1GQDaASyQzQRCxNuskEePhZCT5PXdYLA7XJvU+qENyM9obgxlE84DJOW
 p0RO+fxr0tGmHAl7SWnXw3yoWVTNIuHGJWQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20r1k7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 21:20:22 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id
 956f58d0204a3-67dcb5f084cso469241d50.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 13:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796332822; x=1796937622;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U3krF25uvNBLl8lhtk1xT31F1NYgems6UWFiPNPHBME=;
 b=gcCdeelS/+pK4+MQ+8mzyrIqrtyFZ8ZwxHlgRMxyEagWVq5OsHNApQEnAxtSsK+82B
 6nJkJgJUiUOfUWZkThXEG9d5txTvvPOuNcZitpgRJn0J7ZO/91hsVoIahKk0dR/slR8r
 DO9OVMBKs2PE4y/TwCzF5aVWyJc2y0dEnHVpigLmF6zIBuO9y5Jq9+Xk8LiHU9+bEFQb
 lTmC61fGvgl88rEYA5JODEBoJXn6U/dFjrDZ3O+d8CtAKs9vcV8RO/Eu1a9koJuvn9ib
 eQBon7GGH0Y97DOtbAmNUs4ABL4+lnJQ1zz5ojmdmXsuW1T1qQnSevaFi8beRJf26Tvs
 A5KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332822; x=1796937622;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U3krF25uvNBLl8lhtk1xT31F1NYgems6UWFiPNPHBME=;
 b=m2nZI0gyMe86UYTsl40uFd30ZfvVCt+nCrzQQcD70+6VW+Wi5lMR7qsQCxttNedKJ0
 E7YlALmxVtM6fFQh/GTQhsvNQkshBDyisyQNwxzrsvmlzglozXvp1vrxCgaCyctVfc9n
 wlMqmtXGgTMczAj9KOZRUY+n6BmSEta5sFgcBZ1C8KHzMQ3JG8UTgMfsKXgjmBL9ptio
 yXQNH4K68Z0noWAhw1CSZE0R350jzN+ztn31UDIxUtXSbY/m46YTAtk0608BmRNOffiL
 XohG0SOwuPmoewDH9WuTcCqX0kQlfGZlLKmwweH6Pv9eoxmiAraIB1BpAfIC85030N8F
 9S0w==
X-Gm-Message-State: APuU4Z/4rP00whYj0gljSn1ybYqmRTADr49SpQ3cTbNPeztLWZG6jkL8
 veg0tP0QNTvN555vMwVmt2UpHGigxftoJJ7n8OmPfngMhER/nTQMyaJSk8ZM+Oycq0/X1ZPB9gd
 /BDK5hoHt3ut6mQ6+0L9p5KmxYmp7nUSuXLGUqd/SyBWjckk+hLB3HeSfkY8ObZoNvdfZjkX9c5
 6vUC8=
X-Gm-Gg: AZFdTZfCCxxfnt++97XIJpgxSpQqJLfqeupwrfFTOYAAF8Wk1Veth6kndpIV5ME08QJ
 6jLvQWP/euf8dZbCOZY7A+Zw4fwSRsh8wx6Ofw6tW9E//GMLeDX6fMcLpjDWnC8oBjj8JSfkxe1
 UOB+jJ/+LDTbtd9lE60XNLGnp6X4JKMmV3+AgNJmc4tS/al6LlgYv0LWS7iycfl4khPdtnwRwPO
 jpdjq21sjOeSi32ZerveParE+bb6xNuIZ7NAzcp0bo6D40RBHFVOp5ZK5l4Alp1m2S+0aqjIfCD
 nnCGppzVdGf0+K2Fq3bHuyRCPeHx1HI/L16uQVWq/YRwpSQCIRWf8B/p5FemiVpwUNR7m/eEjRl
 nzkkUlUFQj88GaF1m3lAi6SJe/E6BxEF3cvpyLqaREsCDW9wMBmBF8VSJNItpgzVD2XaQ0YGRvd
 ztfpxo+UC7jrvFk5CSK3hA8e5yjDArLSmj5w==
X-Received: by 2002:a05:690e:43c3:b0:679:a4ee:84c3 with SMTP id
 956f58d0204a3-67df445911dmr10146531d50.99.1796332822027; 
 Thu, 03 Dec 2026 13:20:22 -0800 (PST)
X-Received: by 2002:a05:690e:43c3:b0:679:a4ee:84c3 with SMTP id
 956f58d0204a3-67df445911dmr10146519d50.99.1796332821337; 
 Thu, 03 Dec 2026 13:20:21 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net.
 [108.208.224.205]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67f0c08875bsm158358d50.5.2026.12.03.13.20.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:20:20 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH] soc: qcom: smem: check mmu_status before mapping regions
Date: Thu,  3 Dec 2026 16:20:19 -0500
Message-ID: <20261203212019.1628891-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=YYIodARf c=1 sm=1 tr=0 ts=6b11dd16 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=0_UV9VoaAAcPzooO4CUA:9 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-GUID: kz6f-X-BrRKGwjFfEuCdw-QVMpJXWrT_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NCBTYWx0ZWRfX4dNHC39brD+L
 QPvVOORrZukOty8Jn2d/0auUgHDf9Q8qgo6JQSjdZd/Xygwo/oEZCfWM/ear6Hz3IC9SsNIENTM
 TZ6kDy0dyyaieokmhacnO7UQKDo1yLI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NCBTYWx0ZWRfX5c0Da022wZnW
 5MZjMWpmKJqpqOCf4by6hh0T8FUoUoZsyCoi/rhPm/IM93Uo9cQa+3TAtdEu9gZSOT5Yt+Cq0GS
 2OaAOWIXtEOayA4fbOjiQbKUksqh6o8RJmauFAMZ2+AsYqLMv/QmU+r8H6mFi8JgWNsi9y6AWR4
 J5PlOL6+RAyB1yENXCYP8tQ/fiFpHEAOGYWiJvQguY6lTvJA/p6wWc72+wuNw/wr7jkx1qmUkl2
 JcRJe9lKpa0hNGHp5KKr3BkTNkupZPoe000cRtcHSkqsJ7+3zaCgo6zViEA1m/JxL0mylRLv4Q3
 8r16hesLvkDj7ndSuKvUhfOhtCcrf5V6EDpkigywVmqyg7ftKCNhwCtXMeqtJw4hl68CwXaTw3b
 OSnGZnNLlhj1SOoL6VCXNYFWCXBigr9ibW9wnKiUNFVdHSDAemuT05tvdIsCGUG4MKeBFU2/sJm
 pHqwojrk0kHve9YzzMA==
X-Proofpoint-ORIG-GUID: kz6f-X-BrRKGwjFfEuCdw-QVMpJXWrT_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030084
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcom_smem_init and qcom_smem_map_toc use dcache_status to decide if
mmu_map_region is safe. dcache_status only reads SCTLR.C, which an
earlier boot stage can leave set with the MMU off. Before relocation
there are no page tables yet, so mmu_map_region walks an unset
gd->arch.tlb_addr and hangs.

This shows up when U-Boot is entered at EL2 from the Gunyah exit and
the board reads SMEM from fdtdec_setup to size RAM. qcs9100-ride does
both since commit b0f80cb42ff9 ("dts: qcom: remove hardcoded memory
maps"), and now hangs right after XBL. At EL1 SCTLR.C is clear, which
is why it has gone unnoticed.

Use mmu_status instead, as Aswin suggested when the driver was posted.

Fixes: b429ef216098 ("soc: qcom: smem: adjust for U-Boot")
Suggested-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Link: https://lore.kernel.org/u-boot/6ce5b9ab-d6b3-47d2-81f9-56b4ee1edc67@oss.qualcomm.com/
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index e20523e2c..fe3d75059 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -973,7 +973,7 @@ static int qcom_smem_map_toc(struct qcom_smem *smem, struct smem_region *region)
 	if (!region->virt_base || !smem->ptable)
 		return -ENOMEM;
 
-	if (dcache_status())
+	if (mmu_status())
 		mmu_map_region(region->aux_base, region->size, false);
 
 	return 0;
@@ -1029,7 +1029,7 @@ int qcom_smem_init(void)
 	int ret;
 	int i;
 
-	if (dcache_status() && smem)
+	if (mmu_status() && smem)
 		mmu_map_region(smem->regions[0].aux_base, smem->regions[0].size, false);
 
 	if (smem)

base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
-- 
2.47.3

