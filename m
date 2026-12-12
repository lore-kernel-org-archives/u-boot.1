Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E3C606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 02:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=okf0UTYc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKQBzsET;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G/5F115P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CE3660B97;
	Sat, 12 Dec 2026 02:59:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mSTIN9R06DJ5; Sat, 12 Dec 2026 02:59:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B860660B7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797044340;
	b=UqGMPCSv6Cy72+GjxHODMVYsOyojK82J3k0F0TasP7fLcESmZLJIbrUUwdAbx96nQALG
	 PK/N+vt8IyHSmb5rjnW8XfH7X/+xN1rS7eeLa/y+9XWDyFUsa3prBHtJpp4KasrIDeMgZ
	 nmL54SNgoW2ndDSGmrMjBpNE8bVyI22VxZFmb7PC5IZYLtfAVAoUEDJ4uF/NJ5BUM7BnU
	 kkooMKqxEDU8qkm4Of7EM5x41mIFTGOWCRRwz+xnF5trtGN6DN41HFW1ql4kQh66HEnaw
	 tsedygkTS57Im4aJBaGSw5Onuen5Qmhk8JA7QRA2oQMiDisJtocyDVpyRg4ergtOCxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797044340;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qoMWyA2DQ3/DqXTGiBiwUcbJJqB0RcYLR4TVAvu8yb4=;
	b=U5ti85qFi62tjcYbK5kzyZE8+ZZhU6HSviRT3DzTv3HEK45Wx61nx0e1QZ/ParUogOGB
	 GniFE09pET3CUrHd3HuIi5HNkDmhYbo8VXLrDML6UZxo65mExKE2jO35FiWlpjVO2OP7X
	 oRF6HcpS737Vmfxd+gRtdHhDKQW2vmAckYdDsidjN0Zz9oMy816mw+FuzMBVI8p4MiSXY
	 VpnSMuPw/Fr5KfahBL7MHgdjRy6p/wH4qgAokUG1uc42E+e2LpDQtj2hQ+k7EAgbSZsFj
	 QEVDRarNL4BNJl0oqCQ9YkFFHfqT7zDWt745FMXP38B7p0CH8EkKJZ0LKhp78gciAbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797044339;
	bh=qoMWyA2DQ3/DqXTGiBiwUcbJJqB0RcYLR4TVAvu8yb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=okf0UTYcYqE77BUMVZHenIunCC+mZnahNMLn9sEx3SVJkq114cos7T2dkboTqCkzd
	 Ew4zFc3NKsarbSbzZcCtV50TsG/xuaarAltKx4GsruuliZa9crq7u1Zwib/TOh4bkK
	 xBYjWF4DYBGVw1Af5OUBR7YUXtrrHm8CbKon+HjZr7pY0X9y7f9IeTzX0SDSibxa40
	 +h4gKRUGhNs1V2DLbPd7nDoEoMvqIr1laqHKPJLLEwh3k19ma1lq+DGBcW3YSwNO12
	 JRpPD4AfuwIzRT/l1jycSyJrzSt9xOcSrZAOyhjcZKkDZtfzE7rhRSbU/KnaWvG+pU
	 qmUm+TaEjQf9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B860660B7C;
	Sat, 12 Dec 2026 02:58:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F91A36A
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 411464007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Odbq6lziZwnf for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 02:58:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1C91E400A0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=urvashi.sharma@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKQBzsET; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=G/5F115P
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C91E400A0
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:51 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC1SowU1668068
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=qoMWyA2DQ3/
 DqXTGiBiwUcbJJqB0RcYLR4TVAvu8yb4=; b=lKQBzsET3B9e4vKCFkLZwlNnTSk
 TP4WWhwAmHA9fXCWXe8OxlSKZz0nQd42lJ8dn1U68vjp3E6tTT+BeovoxzWyZhBA
 dm16ZYuL6QLyKpCOrA9GFAbJ/kX6OzjOEQwaCNLf5F8KUb6FSJpVVWRn6+QG9jig
 K28R/EiXLzFswkRS1dkwzu/XiF0EQ6oiHJngwkZuZJLp3Lq+xGU7tg6D9y+iUr7c
 rf8DdML6U6FZswSVOhK+s4C6Ki0IblXo+fP4LhoB7TnSuRZAh0s9oMJ9q2sn2yZ4
 9Utg6zNGBGtxg/uz4adlBLqnzh8odDg6Hxkjv9w3DB+FBOutRU0RxgD+dmQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6bsk07-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:50 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386c3309469so2542010eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 18:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797044329; x=1797649129;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qoMWyA2DQ3/DqXTGiBiwUcbJJqB0RcYLR4TVAvu8yb4=;
 b=G/5F115PlRphmhmqrzf1nrjokixIQ+cbX64UayuSrMBFF+ToWikHr7FeLNNppyN7dl
 hNm4swpB5hZVaBAEtBlrxWzM2XWIO5lu/osYRIGyX9jfbhvnksbous4TLJUzppZs5XvZ
 syIE7txYkObqvK3tSht+Hwo0NsAWryZWex5TT/2TFnHvwR9pJXtv56/V0BQdG8yrJ3wQ
 zjBhFXT08HISgl4a2kiBNPyRnuxfQd3aArLsc/Eq7T5I09QQp0lnKbmQViaNrTXVRBjG
 sAsJWz9lqi42Vs0VY52HFq7EBTZ9cTsBSY/23TctKwpHBYkhDfq4KDATzHsIptNnFtMm
 w6HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797044329; x=1797649129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qoMWyA2DQ3/DqXTGiBiwUcbJJqB0RcYLR4TVAvu8yb4=;
 b=YhjJEzGkzEE+y3Z/H0RojHI4y4CDpA4vYJR60H9XADx8O2c4dXQNaPk2n1fHKPhEA8
 5ro81RkZ8mK0IvOTJ3piuxtHyT4VtbRkpVaLhnxYrYpbjWeETrc3f7WSCx+UmgpvgQjJ
 jFNtLRTjQs3TDhG7FRfGwulSgosaWqxsxEB9PoDzbzOPb+p4JSucQIhPMPxikjZQxWQ/
 eN6z5HXTa8JRoFxStz6GS93+NpPKPFiZe350bE4Ug6JDfDYAeH55kWll6lCKSN0nvRrc
 Ht4690BAuZjZiY3O1+2bORdo6+/SBcIqv8fbcruVnMhWpPt0IJ1ABB0iCHEdS8SO4yMH
 Wo6A==
X-Gm-Message-State: AB4q+uFI6YbXiSvVeNx/y7+ZQenTua67WgVl5vQr4SET+/o7Q5lxzJzh
 DHwJl+V51K7OwLlXJM1JytNjLmS8H5ZeUbNLfV/JzqSH2y180DCfl/sgh+SwqWcJVMdQx7a7yO0
 NpjrOdnpxphVKgtKCVgn37GnJQXK9Xj+1vRPms5jp///fJn3I8tRXjWf4NxoXXPZdPHUXP9l0qb
 xUdms=
X-Gm-Gg: AZFdTZdnJHPaOyCdZdOF+DamOKQlSkecV4p4cFjm4ia+yJfakHDO3q0B4iGSvdhD/cC
 TAqvi5ZTBYQNnLGZXnIdJfy2K8HR+l/2SKarZzSmNjfF8H1NrxMU3SKHuUDczm2/rYeKm9jBhQm
 gmTlHD0FjUxjJ9+BKuWBQiXnZxFDbBAhiqVPEFWwRSCJKEWjLTSDiA2CUTyJD83tMNPnZ6nY34t
 D9abTx5LxeJP1FZ3cekUhn9bQTOpc3o9DSkExnj6pIuXWkaTCoWmjvAwvtqx60yXAroqRfWNztW
 D3RMkrZFU7uCBa3LnVja7NSABxYwNZg3Jfi8Advu1FbyoQ0/BobCE0NoehnYvgbvLg5ty1o4F6/
 wz0URhxTL4xTEeIQbGVvpDPRhb0k1J9JEfW9iY7WRDq1q9H8OJWvR8ulJHz98ttfe8BtV6XxTsB
 88sFSS+ZOJ91ON8YGhTBs719m1jxzvyg==
X-Received: by 2002:a05:7301:3f18:b0:386:240c:19dd with SMTP id
 5a478bee46e88-389f6314a20mr632809eec.9.1797044329480; 
 Fri, 11 Dec 2026 18:58:49 -0800 (PST)
X-Received: by 2002:a05:7301:3f18:b0:386:240c:19dd with SMTP id
 5a478bee46e88-389f6314a20mr632801eec.9.1797044328932; 
 Fri, 11 Dec 2026 18:58:48 -0800 (PST)
Received: from hu-urvashis-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770a967sm2104213eec.26.2026.12.11.18.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 18:58:48 -0800 (PST)
From: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Digant Shah <digant.shah@oss.qualcomm.com>
Subject: [RFC PATCH 2/3] spl: Try the ELF loader in _spl_load()
Date: Fri, 11 Dec 2026 18:58:44 -0800
Message-Id: <20261212025845.817597-3-urvashi.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212025845.817597-1-urvashi.sharma@oss.qualcomm.com>
References: <20261212025845.817597-1-urvashi.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1cb86a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=keUwYVzVAr0Xp49bbXIA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfXzNncBd4UFkS6
 wrx+QCzkyxuQdvTtiiHMKuhLiajaaLu+yK1P7P/tIvpHEqPoAS8hWMzg1sewuMzWzOr5Ldo+799
 l6/c8zVcB6Ct41HKrda7zAj0nipnLi+r2EuF+4nOE3ejbolsqyu4izsRiN53yVaP8v915pmDLhX
 UMEOb/iUogFPgyXO3NmGu718ybjSy4Rccv643j/4lryqv88ZB58EVs6zAbS8G9PfAi6WjNVoGkZ
 JXv4qIWvsUcnlj3uYzrVJ5ycbpod80JoQgLf1edQsT/UjZf4v1zcbW/Me5m5PIsIIpbZhVV1sCU
 NnmSquqvbhR3sWUYuJgOAlyHilUYW8xlzxoJ6/FWwIXi1yRm4dnfAF1kMuvbJh/u8gGPGM8R/n1
 DPc349XP6FS2xG/Fx8K4OneES4AxW6USDzGIS4mlGCHa3uelD+aUjPNbZR2BaIXWwneJJhTCSM+
 9bnHvHX3qVMxELK3Ulw==
X-Proofpoint-GUID: zhXd115rfHjrS_3uaFYU4SBZcW7qN0u8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX7lSVK7eWNbD2
 sKDfElaN9UqjJlt2v8zThepQ1gvFLoyGTNKxzPKNIZF/G2txpTHTllA+3zF/omWa0gBoMgxuWny
 7dRk5X0l2YpNrNX8KJZxUbHXHPs1lD0=
X-Proofpoint-ORIG-GUID: zhXd115rfHjrS_3uaFYU4SBZcW7qN0u8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120011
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

Detect the ELF magic in _spl_load() and pass the image to
spl_load_elf(), so that ELF images work with every SPL load method which
uses _spl_load().

The check sits after the legacy and i.MX container handling and before
the generic header parse. It is compiled out unless CONFIG_SPL_LOAD_ELF
is enabled.

Signed-off-by: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
---
 include/spl_load.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/spl_load.h b/include/spl_load.h
index e50a6dcf1cf..b26d85087d7 100644
--- a/include/spl_load.h
+++ b/include/spl_load.h
@@ -5,6 +5,7 @@
 #ifndef	_SPL_LOAD_H_
 #define	_SPL_LOAD_H_
 
+#include <elf.h>
 #include <image.h>
 #include <imx_container.h>
 #include <mapmem.h>
@@ -74,6 +75,9 @@ static inline int _spl_load(struct spl_image_info *spl_image,
 		return spl_load_legacy_lzma(spl_image, info, offset);
 	}
 
+	if (CONFIG_IS_ENABLED(LOAD_ELF) && !memcmp(header, ELFMAG, SELFMAG))
+		return spl_load_elf(spl_image, info, size, offset, header);
+
 	ret = spl_parse_image_header_size(spl_image, bootdev, header, size);
 	if (ret)
 		return ret;
-- 
2.34.1

