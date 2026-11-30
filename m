Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628D1606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 10:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qg+Aar3x;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pE50kl5p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hNY3hzf7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4118D6071F;
	Mon, 30 Nov 2026 10:05:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zI7yREzr35JD; Mon, 30 Nov 2026 10:05:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B7C1606D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033117;
	b=SB5EcKXAP+waVMvuNpDKtFJMyuWkUC1ZA29ypiRWtpieQsDk7n4aXm6WrnYkitDtK5e6
	 i5swn6XYPfhzLzbsIWI08MIvPpvUIkHPnM6MNCDST3MfHwYFHDv2+UHVhnlaCPFwRfbTf
	 KS0Ejcnh1od6k952MuRG3R5VIhBPItHZuK9vEiXXGwJQgUCoS3Axn9vLPg156EZeSsVw0
	 QQzfHKciMk1ZB7eaQXpoFVBqSkAMkWdnSbEf5CqPmqJx+UJ/yYszM5v763wg6oZKD8FlA
	 Yy72czsbKg4BCZZtyKLhRBXOFCAhgALqy4wvn/qX8KXwdfyoW9wE3VA3D0ybdfYcSZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZCT0FToZIJs919hXufuTzKPlwSZSr6ABOcziNBiDfLo=;
	b=B6iVjuDlvJPqJA7/37gdg59Ykc3g6mARKORyO3XUTv5gY+LuSe8dy5/GdFQpX5mB67d4
	 KBRawjJimV5Kq7yeyMvX2NY8jpCaw5IR9alMwsMHmytNDoZF+VvsRsjp+38lDwrNZWOKb
	 PDUmHrXc1MN0OqqPRd7ULlEzInDqM5ZkMNyZkpxOi7dFZTRcjkbzb4CSzMpN9JIdaYVzn
	 OLk4z11DQ24IETw5aOFhI87/wGS0LUO3porZ2nGmvznRlAaUTCDgmFJrS3lQSizQKVZZi
	 yV5Z8qnwbz+Z8tiWuC9VezdVCMJYpgUCxAO1xoOsn1KXsQM5GX1rjeD4OC3ibn1P6rg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pE50kl5p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hNY3hzf7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796033117;
	bh=ZCT0FToZIJs919hXufuTzKPlwSZSr6ABOcziNBiDfLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qg+Aar3xNYqn6/I8fKP2YTag9vXdFxN4EVHdQ5hbp1SZOeu9SD6G8vs2ITjAxeB9x
	 x9CUGLd9k9sqA6p1QltxRelzHGuegTE9bDEl5emApiVYadt8XnvVgotaL8S/hGeGb6
	 oj98otBQajlsoxKeOLiaq3VqxSv1h9T8lznLF+rQnubtrR9QvvKgxkFrkXU2efIsac
	 t/2IF/9vpHfOlU7GGbkO/KLRAtdez6RUcOf/Z6BsQ6mcK1ODR1RCN6BIeB817Bisgi
	 3JF0nli6BH4o1oyvSKQ0R8pLsREFD6kra8W8U4oNEtG6QjJ0BMCR/52YxyvfOGr5f9
	 IbgNqzDLmD3PQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B7C1606D3;
	Mon, 30 Nov 2026 10:05:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CD754373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C8029606D3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C7HiCMVKWpiI for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 10:05:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D93DB606B8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=pE50kl5p; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hNY3hzf7
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D93DB606B8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:12 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9UqBl2375737
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZCT0FToZIJs919hXufuTzKPlwSZSr6ABOcziNBiDfLo=; b=pE50kl5pMjIi5vXZ
 Mw8wFhfJZ6JDJO+zAAAHobiOGVO0mr7sCoNrpJVNEPItSD5RjA2AE+Q5y/hJTyQy
 Z/9dgv3et0A/UNj5nXQQo4ChX2NPDqCTMnohtfRO3xj6r7VyL1IGyL/lJyg47WHM
 7na3dhS7V2W/3rroTrb5LtFVbrKERQszq3Ry9H9MBtu4aZ8sIKgH0IqsBgI5c163
 p5ckCdrZCm4zWRVCK88zj3Nh/gGNGnyuFzJYaUlzgR/Y9NYwUtiWvmY5Z7EMzye6
 UEaon9hooV6zDg8ZWsq5fpg43SCKhkl9FGad/+jlz589NhsFvplcrEk/56JMv7DC
 L5y5BA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r6xx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso12227264eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796033110; x=1796637910;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZCT0FToZIJs919hXufuTzKPlwSZSr6ABOcziNBiDfLo=;
 b=hNY3hzf7S/7VKvuEDGm9m0bf72JQeBQrA1iX2Dhf7+lhk77ox4UJB4LXAAHuaYarFL
 J6SeV/pD8+Xu+5X59VdYhKE86YOuHy//ktifFk/2LIYzzPMlKuWkmz1rlUHWYtIm+Nbb
 xb96g9wr1YaLDUSREZhwGMO72fB8EyTfS+RZj/SLw1pZCOlxeBoRsCKBGPdDnbYl0WEr
 FLY0Htx3RGrZu3pTaRZJzQDZAbDIbhB9yu4Yiu8uS20Ly26vK911VsJfI2X2iqYNiZds
 rqwMV7dFSzTpZsZmU4lIKOaLSqmQwu1p2IzJmWIP8U4npXI8mY4ptHrMasJXMSXl57ew
 gBaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033110; x=1796637910;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZCT0FToZIJs919hXufuTzKPlwSZSr6ABOcziNBiDfLo=;
 b=VwuQ5CuixCZ4jcXYoPeLVOigWqyhRJ7aeo3SK8NuNZt30tqlb0QMkI1nEqaBqZ/HVl
 dWJoLlYZk+OrQh3mHIAsgwBwLzhEv7cPt3qIz/wnR7psnnSEes4kvaQA1fZkG9AwX7J2
 iah9lP3sWVSbduV5vGCwMYSPm4x+ko1Gsa89VUVkPqzMqOkYwZunakwWQCqX5A7IQYqP
 3k++f0BHYK+HowwqsupvYgkCOgb/K88nlvzufp33oR1lWIXgoZK+qMv/dnKKlHD0YkaY
 4vuuC7dRcRkUWl1vZ9dwUyBFgo88S5P937OEOExkBbb1NVtgx4Tw3LNVWxiNtFPMCBXT
 ws5w==
X-Gm-Message-State: APuU4Z/emYETQhV43aFE+KoDSjSYDynwmCoWVeddFdXAO9ScucdwIOP0
 zcRI28zh50B0rwk74GaZh51rbthlcT0B9RgueA78NyowNm0XleXmydtqShJGjwGRQEzfE/wP6A4
 hQELBIqBmUXKD2uCBL4R+cZsCB60XmTL/5jtVY8hsdZVfkKF1kXrsoV92Xtna7TRZv+V+T2s=
X-Gm-Gg: AZFdTZdLn97mzdt327swaLlofT7+SGaF+Nhv8OVpQTMFfTKJgnBGi5V29XSM4nWDNom
 T5iKt6DxhYJkvV6cp9qhHvpcvcRon2zTpKmd7sKkLJkwtfAOUcejiMul95AiBL5KETiFhnR1l50
 PuP5sqEMSX5DEd19FjG7REIcLelwWXTgUKpoVI2kPbxRfBSK2BEd02DCfB11tMjmH0/MrlP3zN5
 LeXGlfhc06mOdqEgY8rpZI7qv4xfURdyDpm4eHVElSHohDL+E8umk3oROeXfg2Q9kJQYAvvD/gW
 uwr+cBEenUPVtpka+m/GxEhNpzlOL23m13Di6ZG67ATtXp7eB3qpncW8L0Z98EZCe4ur1NUJZtF
 zgoZCnbQhlHoO4pKHUy3IZla9zsQv88WL277Ih6RdtJo+dWls1sGLI0zMNBWq4P19dds0cSRIVo
 HDsVu94BRtglf3fMmvioPs6as9jMdnQBmUorUoYZhtd+bqTlJVlj2sUuVljkC0CPZshRjyqnctU
 jfyuA==
X-Received: by 2002:a05:7300:c00e:20b0:386:c3ab:ab7d with SMTP id
 5a478bee46e88-386c3abaf3dmr4665274eec.3.1796033110312; 
 Mon, 30 Nov 2026 02:05:10 -0800 (PST)
X-Received: by 2002:a05:7300:c00e:20b0:386:c3ab:ab7d with SMTP id
 5a478bee46e88-386c3abaf3dmr4665239eec.3.1796033109732; 
 Mon, 30 Nov 2026 02:05:09 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38707b612cbsm22660137eec.4.2026.11.30.02.05.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:05:09 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:34:48 +0530
Subject: [PATCH 2/2] test: lib: Check writing a GPT image made for another
 disk size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-gpt-fit-image-to-disk-v1-2-9de516d88948@oss.qualcomm.com>
References: <20261130-gpt-fit-image-to-disk-v1-0-9de516d88948@oss.qualcomm.com>
In-Reply-To: <20261130-gpt-fit-image-to-disk-v1-0-9de516d88948@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Denis Mukhin <dmukhin@ford.com>, Carlo Caione <ccaione@baylibre.com>,
 Peng Fan <peng.fan@nxp.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796033098; l=8843;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=9PnzRJNV9c0HvngGLFdVGZDIchmfeZNFWtkOczO3bgo=;
 b=gb1aZpRfD8Gglz1Exb/tDPIeHHHxU7I8lG5hk0tSKBHqCqYIvNvnQ8Wr0sTqsmT5zEf2dlZNU
 RPxfodwCq1wDbddzgbS9NBo5wpDi1fZJT3Q5nS00lbsDwsbFyepxq1U
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: QtOtsByUzDCBFyeLR835HXtuSE0dsA_Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXwch1sr4L5g+B
 airNevK8DjmrzFgEvgOar7gdnfzfDaWChNZGqLg7tFNBIt8Y+aeI51kJcqtGp4vjShVTixghXXN
 PYrpi+YW7IjJYvTVvmC3k/kEO1z6Mqg=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4a57 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rCMPnrQNKBc0uA0o3DgA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXyHn6i8cdnc+V
 JqPFs6q9LR1aizfNcGBJ4Ks86HX5hEDWyKk+bN6dKgiGs888hZLyisYRvM1srdngdCe/ojpQdxn
 HenLxl6t2YroZgqzJrD98kAViZHwfSSerD0JNhXYIbaA/cI9ZLWOg5nSv9nN2QGI9zeNsAPvypW
 uQrw0VxPOdXw2kpxm6v80OoC/5S99lW+IvCrppzhE3sJJyiXkayuFHtVcmY+SQ7FF5+H8oWNdRj
 NPx7Cyv1pI5KGyGTPKB5LCxA5vR9XPTMjLYrQrXTFUjPclmTZy8ZhXVYaZqWyHUYiH8mmthSCl2
 FSOadd3HzdB0FFeRG7yBWcYbLI+oi0/l34MbihyBWVw31AzOj3O/0t/Rqo1T+55lbaWZfBNRlbz
 Ok2egbgwCaHXTIS1IJAIvDLTaTJClcetYZdalA/GidpLuBpNKXnnX0XRTplAx3ujUd8jqrAjmQN
 QYNjQfN1gtc2RCsBXrQ==
X-Proofpoint-ORIG-GUID: QtOtsByUzDCBFyeLR835HXtuSE0dsA_Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Generate GPT images for a disk half the size of a blkmap device and
write them with write_mbr_and_gpt_partitions(), as "fastboot flash gpt"
does. Check that the backup GPT ends up in the last block with the
partitions left as they are, and that an image whose partitions do not
fit is refused without anything being written.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
 test/lib/part_efi.c | 237 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 237 insertions(+)

diff --git a/test/lib/part_efi.c b/test/lib/part_efi.c
index 82153fdabfd..a78c8290b52 100644
--- a/test/lib/part_efi.c
+++ b/test/lib/part_efi.c
@@ -12,6 +12,7 @@
 #include <part.h>
 #include <part_efi.h>
 #include <asm/byteorder.h>
+#include <u-boot/crc.h>
 #include <test/lib.h>
 #include <test/test.h>
 #include <test/ut.h>
@@ -280,4 +281,240 @@ static int lib_test_gpt_blkmap(struct unit_test_state *uts)
 }
 LIB_TEST(lib_test_gpt_blkmap, 0);
 
+/* the disk the image is flashed to, and the one it was generated for */
+#define GPT_FIT_DISK_LBA	0x400
+#define GPT_FIT_IMG_LBA		0x200
+/* room for the MBR and the primary GPT */
+#define GPT_FIT_IMG_BLKS	64
+/* number of entries compared after a write */
+#define GPT_FIT_PARTS		2
+
+/**
+ * gpt_fit_make_image() - generate a GPT image for a disk of another size
+ *
+ * @uts:	test state
+ * @desc:	disk to generate the image on
+ * @disk:	memory backing @desc
+ * @parts:	partitions to put in the image
+ * @count:	number of entries in @parts
+ * @img:	buffer of GPT_FIT_IMG_BLKS blocks to put the image in
+ *
+ * Produce what a host tool would for a disk of GPT_FIT_IMG_LBA blocks: the
+ * MBR and the primary GPT, with the backup header at the end of that smaller
+ * disk. @desc is wiped again afterwards.
+ *
+ * Return: 0 if OK, other value on error
+ */
+static int gpt_fit_make_image(struct unit_test_state *uts,
+			      struct blk_desc *desc, void *disk,
+			      struct disk_partition *parts, int count,
+			      void *img)
+{
+	char str_disk_guid[UUID_STR_LEN + 1] =
+		"8d60b397-1bb6-4d33-80ee-b1587d24c2f8";
+	struct blk_desc img_desc = *desc;
+	gpt_header *gpt_h;
+	u64 blks;
+
+	img_desc.lba = GPT_FIT_IMG_LBA;
+	ut_assertok(gpt_restore(&img_desc, str_disk_guid, parts, count));
+
+	gpt_h = disk + desc->blksz;
+	blks = le64_to_cpu(gpt_h->first_usable_lba);
+	ut_assert(blks <= GPT_FIT_IMG_BLKS);
+	memcpy(img, disk, blks * desc->blksz);
+	memset(disk, 0xa5, desc->lba * desc->blksz);
+
+	return 0;
+}
+
+/**
+ * gpt_fit_edit_image() - change a GPT image and fix up its checksums
+ *
+ * @img:	image from gpt_fit_make_image()
+ * @blksz:	block size of the image
+ * @part:	index of the entry to change
+ * @end:	new ending_lba for entry @part
+ * @alternate:	new alternate_lba
+ * @last_usable: new last_usable_lba
+ */
+static void gpt_fit_edit_image(void *img, unsigned long blksz, int part,
+			       u64 end, u64 alternate, u64 last_usable)
+{
+	gpt_header *gpt_h = img + blksz;
+	gpt_entry *gpt_e = img + le64_to_cpu(gpt_h->partition_entry_lba) *
+			   blksz;
+	u32 crc;
+
+	gpt_e[part].ending_lba = cpu_to_le64(end);
+	gpt_h->alternate_lba = cpu_to_le64(alternate);
+	gpt_h->last_usable_lba = cpu_to_le64(last_usable);
+
+	crc = crc32(0, (void *)gpt_e,
+		    le32_to_cpu(gpt_h->num_partition_entries) *
+		    le32_to_cpu(gpt_h->sizeof_partition_entry));
+	gpt_h->partition_entry_array_crc32 = cpu_to_le32(crc);
+	gpt_h->header_crc32 = 0;
+	crc = crc32(0, (void *)gpt_h, le32_to_cpu(gpt_h->header_size));
+	gpt_h->header_crc32 = cpu_to_le32(crc);
+}
+
+/**
+ * gpt_fit_write() - flash a GPT image and check the table that results
+ *
+ * @uts:	test state
+ * @desc:	disk to write to
+ * @img:	image from gpt_fit_make_image()
+ * @gpt_head:	buffer for one GPT header, padded to the block size
+ * Return: 0 if OK, other value on error
+ */
+static int gpt_fit_write(struct unit_test_state *uts, struct blk_desc *desc,
+			 void *img, gpt_header *gpt_head)
+{
+	gpt_header *img_h = img + desc->blksz;
+	gpt_entry *img_e = img + le64_to_cpu(img_h->partition_entry_lba) *
+			   desc->blksz;
+	u64 start[GPT_FIT_PARTS], end[GPT_FIT_PARTS], last_usable;
+	struct disk_partition info;
+	gpt_entry *gpt_pte;
+	int i;
+
+	/* the write updates the image in place, so take a copy first */
+	for (i = 0; i < GPT_FIT_PARTS; i++) {
+		start[i] = le64_to_cpu(img_e[i].starting_lba);
+		end[i] = le64_to_cpu(img_e[i].ending_lba);
+	}
+
+	ut_assertok(write_mbr_and_gpt_partitions(desc, img));
+
+	/*
+	 * Both copies have to be valid with the backup in the last block.
+	 * On success gpt_head holds the backup header, and gpt_pte the
+	 * backup entries.
+	 */
+	gpt_pte = NULL;
+	ut_assertok(gpt_verify_headers(desc, gpt_head, &gpt_pte));
+	ut_asserteq_64(desc->lba - 1, le64_to_cpu(gpt_head->my_lba));
+
+	/*
+	 * 128 entries take 32 blocks of 512 bytes, so this is the layout
+	 * gpt_restore() would have used for the disk
+	 */
+	last_usable = desc->lba - 34;
+	ut_asserteq_64(last_usable, le64_to_cpu(gpt_head->last_usable_lba));
+
+	for (i = 0; i < GPT_FIT_PARTS; i++) {
+		ut_asserteq_64(start[i], le64_to_cpu(gpt_pte[i].starting_lba));
+		ut_asserteq_64(end[i], le64_to_cpu(gpt_pte[i].ending_lba));
+	}
+	free(gpt_pte);
+
+	/* and the primary copy is what part_get_info() sees */
+	desc->part_type = PART_TYPE_UNKNOWN;
+	part_init(desc);
+	ut_asserteq(PART_TYPE_EFI, desc->part_type);
+	ut_assertok(part_get_info(desc, 1, &info));
+	ut_asserteq_64(start[0], info.start);
+	ut_asserteq_64(end[0] - start[0] + 1, info.size);
+
+	return 0;
+}
+
+/**
+ * gpt_fit_check() - flash GPT images made for a disk of another size
+ *
+ * @uts:	test state
+ * @dev:	blkmap device with nothing mapped yet
+ * @disk:	memory to back the device with, GPT_FIT_DISK_LBA blocks
+ * @img:	buffer of GPT_FIT_IMG_BLKS blocks for the image
+ * @gpt_head:	buffer for one GPT header, padded to the block size
+ * Return: 0 if OK, other value on error
+ */
+static int gpt_fit_check(struct unit_test_state *uts, struct udevice *dev,
+			 void *disk, void *img, gpt_header *gpt_head)
+{
+	struct disk_partition parts[GPT_FIT_PARTS];
+	struct blk_desc *desc;
+	struct udevice *blk;
+	u64 bigger;
+	int i;
+
+	ut_assertok(blkmap_map_mem(dev, 0, GPT_FIT_DISK_LBA, disk));
+	ut_assertok(blk_get_from_parent(dev, &blk));
+	desc = dev_get_uclass_plat(blk);
+	ut_asserteq(DEFAULT_BLKSZ, desc->blksz);
+
+	memset(parts, '\0', sizeof(parts));
+	for (i = 0; i < GPT_FIT_PARTS; i++) {
+		snprintf((char *)parts[i].name, sizeof(parts[i].name),
+			 "part%d", i + 1);
+		parts[i].size = 0x40;
+	}
+	disk_partition_set_uuid(&parts[0],
+				"a2a0d0eb-e5b9-3344-87c0-68b6b72699c7");
+	disk_partition_set_uuid(&parts[1],
+				"a2a0d0eb-e5b9-3344-87c0-68b6b72699c8");
+
+	/* the backup GPT moves to the end, the partitions stay as they are */
+	ut_assertok(gpt_fit_make_image(uts, desc, disk, parts, GPT_FIT_PARTS,
+				       img));
+	ut_assertok(gpt_fit_write(uts, desc, img, gpt_head));
+
+	/*
+	 * An image made for a slightly bigger disk, with a last partition
+	 * that does not fit on this one, is refused and nothing is written
+	 */
+	ut_assertok(gpt_fit_make_image(uts, desc, disk, parts, GPT_FIT_PARTS,
+				       img));
+	bigger = GPT_FIT_DISK_LBA + 0x10;
+	gpt_fit_edit_image(img, desc->blksz, 1, bigger - 34, bigger - 1,
+			   bigger - 34);
+	ut_assert(write_mbr_and_gpt_partitions(desc, img));
+	for (i = 0; i < GPT_FIT_DISK_LBA * desc->blksz; i++)
+		ut_asserteq(0xa5, ((u8 *)disk)[i]);
+
+	return 0;
+}
+
+/*
+ * Flash GPT images the way "fastboot flash gpt" does, with images generated
+ * for a disk of a different size than the one they are written to
+ */
+static int lib_test_gpt_fit(struct unit_test_state *uts)
+{
+	gpt_header *gpt_head;
+	struct udevice *dev;
+	void *disk, *img;
+	int ret, err;
+
+	disk = memalign(ARCH_DMA_MINALIGN, GPT_FIT_DISK_LBA * DEFAULT_BLKSZ);
+	img = malloc_cache_aligned(GPT_FIT_IMG_BLKS * DEFAULT_BLKSZ);
+	gpt_head = malloc_cache_aligned(roundup(sizeof(gpt_header),
+						DEFAULT_BLKSZ));
+	ret = disk && img && gpt_head ? 0 : -ENOMEM;
+	if (!ret) {
+		memset(disk, 0xa5, GPT_FIT_DISK_LBA * DEFAULT_BLKSZ);
+		ret = blkmap_create(GPT_TEST_LABEL, &dev);
+	}
+	if (ret) {
+		free(gpt_head);
+		free(img);
+		free(disk);
+		ut_assertok(ret);
+	}
+
+	/* clean up here for the same reason as lib_test_gpt_blkmap() */
+	ret = gpt_fit_check(uts, dev, disk, img, gpt_head);
+	err = blkmap_destroy(dev);
+	free(gpt_head);
+	free(img);
+	free(disk);
+	if (ret)
+		return ret;
+	ut_assertok(err);
+
+	return 0;
+}
+LIB_TEST(lib_test_gpt_fit, 0);
+
 #endif /* BLKMAP */

-- 
2.34.1

