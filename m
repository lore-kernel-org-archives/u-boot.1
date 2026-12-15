Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27F9606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ABVQLwVA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIK4pYZc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGN9u2AX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97C0480C42;
	Tue, 15 Dec 2026 09:48:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D78-7Kwl9VVP; Tue, 15 Dec 2026 09:48:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABA1E80C35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328094;
	b=d1ani05OjALbgceVB6Ord8U/RE8zTN9vnsbe43ch9LPR5zi1Nw4lmLoftk3cGsVY4IAw
	 iCq+G3Um3jLukWcWSzCNVZe19CNA9Ivoyugm4gXnunyT0b4PRNV7M6u6UcKGXJ6fiN5HM
	 9F0GV/lqI0oIjgOcHMJF//QVyUOxuRuO6Pset95YhS8eq13XrrSnVTyQhLuSORnUwXHgh
	 RgW75k2s99qYmNgN9qYsIfnQkX7IeNkTHzkQy5xfh2e1qw3i/iWc6gufvRKIzdltfMJ/R
	 TLY/mK/1cKfH6PtK5V+sm3t4xAEPq4QGjc0iZ4UDdgDXsGGBxIMflUQT5kCgK52vJAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328094;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=;
	b=KpgamCbW8H5wwNHOH8zDQ7D0XNkBn3bh2GypCUbHKXmKF7Nc8mNdQo+NcIhAPuzFFNA5
	 6Wt+d5/2skUbEMH1Hcg5OlpaB/7v8lKA6ynF09PdLZH3kgQ3WsSws0460yqmr3w0fET2Z
	 UyMkAxslTJjgnTTM5Ux1i773d21txkmQQ3wZ3sKp+TM8zR+ItITZ6DpEhz++cAIw7ZTGB
	 4+bhHzuuI2+E0PUoZfiKEfeNe1JnAbUjA7ypOW0c5t8BByT0Nm54QxB7ZV3vBxpisL+X8
	 FnoLKCcI6ZibjGyXmeKSFdGTJIEpxmH+dgYptLSn4DPO7YF7LqMm10OZB0r69l1kk9Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328094;
	bh=Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ABVQLwVANsQ2IHHlC1DMVcnrCy0KFLTEwfFBQg4zlgXB6W1MYkry+pRgN1GR/zqV1
	 LbK0rrzzpoR9NUO6SHUpCR+VIUGPgwspMIQSp8PyxS+q6t57VwQZkf0Ce5GA+124jP
	 YbaM/YbRMe/H91uSwDa47RBfBLOBzw9cTRZlLPyq5AelUPPMMI2SsLPNqTxrfT8fjR
	 3Ao4lTXhkRdSn+djT+SmzFDDSGnYyKDVv2c2hLFL3c3VQrsHbdVT4EPuRcUOpKxKKs
	 T8S3CEavhoPlH13ckYi+R3kKAsfzR7pV837ME8jpPnXkZ4p/dRMUS2lODaWErs8bGT
	 jgKWRO0LX/JHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABA1E80C35;
	Tue, 15 Dec 2026 09:48:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 97C1A1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 958CB6079F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WgcukXnHO0r1 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:48:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57BBD6078F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=JIK4pYZc; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=fGN9u2AX
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 57BBD6078F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:10 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF8wFDl3215821
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=; b=JIK4pYZcSY82DRFR
 ibDHWpY3QtSxPl4yrQ/UcomPxt/QoFc7b5p8bMBhR0+1uNJZNhqqtpAtnQORBXnq
 YML0Oc1yQbRuGl6aalDZRECA9ff+odTs01SMFLKteMDD/TvwzAwES3HX6fmJFyKx
 tk9YJNn+3SCCwiVgl6rAe+iiMFwDNZn8+AALxbbDmOst6Ew6AgihWRZBCz7gjyCf
 kxyV2mv6Gd0yWGVLqu8cfUjsqJwS60/4YseSGhZyyVBx5NGeGcLSWZGNcoZKzNQ/
 D90LXWa4nNXIjcY8nwZ8iiyzhD5sciQ/teIWD4MLRJ52joQeDHzI5ovcRIPZN7h+
 I/4Wgg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtjju-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:09 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8dfc23cde93so515745b3a.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328089; x=1797932889;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=;
 b=fGN9u2AXNbEG3oI7GuvuCUQexu/vhMp4ttKoSVe9+bfGloDaE4zb6ufQInDwlngyQq
 knyBu5ULeKbGuIO0TPZdfzGXjbxDrS3NA8ONwSaQsqUBjC8t2TB4Zt2lmB0lQrAhe5ti
 xQ90npAoUl9i22E+PJe0RZpJqxu2GVwvDBsZYLf+t6qBReFtCfXnKIofyW+/Ia3w9mm1
 SagBzwZ5i0FL8jqpejdULFmWpn8QZpLzATXsJ8asx+17Q7dll9hb/O3RKueuEALiTvug
 GGZW5yuMqRqOuTvQW0kmWSPUHSuwaTqiKmE8L5tcrj91zZBaPRL6tu514QA2sV/MNRMT
 0Zhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328089; x=1797932889;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Xba+v1DEhWVwW8BGQeSfufe1tvb5iJgl3ggLBp4TPr0=;
 b=jah00e6Zd+bGtdm5QiOKrZJwZaGjtHc1Qa9hm2acplAKsLxuPlm2S2/puC4VP3m+Z8
 DslpQ4lSuo1Q7zpylFji3tLvwJeKC6oOu89pP1464yF7eIzqr/A3Tosx1YoZBpTta4rb
 dQTRjNZoLDlS3ctmwhpIlnXXnG2My1sDspmOVovjWausc9lJNXI4SiCvKGNKEuDeGpUZ
 WCFAuVNUEZLfABVMFt2CybeAeFqpMYbUY7hooAnytc8Dtg4qXcycYa9KTn9w8aBRu3GG
 f6gGdi5DC6YJ9xtjXag76qnmowGtLaEHJ264Wrm2gSkR5WZIqLvIqfJmzKnLwKEIsn5q
 Nxkg==
X-Forwarded-Encrypted: i=1;
 AL+hErEshxo9qYNYfOgfhCYyUDy6ljGURuQMLddUVJWGivd5mGIsDIY/iWZ5xiZyyuibjDpqJ2h0aLM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFrUD6KQEeZo7nyqTQ0oHoiXQRs4UOSGTqTTDnil2o53mu4umWc
 547jk54F694GoYEzcWP6l8Syec/KYpNtYkASrbQ0kOL9+P8Qvk1p/EQ+VUC0UXamW3xetssB2lT
 75oE0X+9qmVzTCrOvPn8OMWbueJEZ8Dqq3DKpLgG8c1GTSSyUdDoeEO2DeE/3uc6X480sxNA=
X-Gm-Gg: AZFdTZcNN6I9xfMCTGp9EuLnf4SecSrBW7xDpCXeCZMNHaeaJuNSgBKodCESp8+65TC
 29h9XNN4Sa+ewJDaGd2lsvqXP0flDUiL4OMJ9LweKIw1Amml06maf9x6L9Xl8mX/l80gIKvMR/6
 F4Adt4nkTB4vY+L0IsqXJBOS/6XI0MIG7/Y5Uy+CNYaeiE65kXxlUrQuu7I6ZBcdy95gxPoRGc6
 AITNoLFidkdXfSXf0hIz8jyxnEpJUoxcDJu8eeutr1dpiQ9OM4I5FjDy3DWICwFe9tXmUlFBi8x
 WtujWFNDSX2dgLA8k+7ESLZ+Uy7Fpz6ZEYovvUD1cku/4kKsz56tS9PIP8TvCydnEvA9nq23xuk
 UeTrnM9G/ADl6s1TFZ+Kq4CQEc641bEILFFgX+IirOkioKD0XD9TLNYpicgx8Ry1JAT+iOeeMRo
 Bv+53CnNWuhfCLA/MtMSSHPR67d8BP89bOxklVh4WZPMTo6gcsLUY4RYtn0rQYYzQzbBeOpC9UA
 bEt2A==
X-Received: by 2002:a17:90b:5388:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b8ea02cac5mr6877544a91.38.1797328088573; 
 Tue, 15 Dec 2026 01:48:08 -0800 (PST)
X-Received: by 2002:a17:90b:5388:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b8ea02cac5mr6877511a91.38.1797328087818; 
 Tue, 15 Dec 2026 01:48:07 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba5881sm3045967a91.10.2026.12.15.01.48.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:48:07 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:17:45 +0530
Subject: [PATCH v5 2/7] fastboot: block: Add device selection syntax
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fb_gpt-v5-2-7af8fddc07e4@oss.qualcomm.com>
References: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
In-Reply-To: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
To: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797328070; l=6556;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=HBQN7kUjQwnUNGRtn5GJYk1MbX6FL84Bm5W5BpsMEzQ=;
 b=lpHRMfzaQQavtJ/yxIxk3qlO3pQxymgGKu0QRFYzhrs+KS09/jQ3689mqtK6xWRSSq3GHXLPv
 8vAucvFcTszDRtH/poTYq0RCM7yJabi3AtBoYd5Fndso5ud93CDYbtZ
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXyJoNVVdUp1Y5
 sLADaZ1cVzqcEYnLZAxiBKrbB80aihOvBtyqmrw7HbIeYHLqikVUw/P9Xzdzlb+k4crOhKW001A
 KOFd7xrxHEBAtHLiOxys5Y7h9FRhoo4=
X-Proofpoint-ORIG-GUID: R_Wpm01aKcvD5DXR_EZ28fe6JQmYgBy2
X-Proofpoint-GUID: R_Wpm01aKcvD5DXR_EZ28fe6JQmYgBy2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX2weqzu4t14aJ
 aHWTQBN0Z+C3I/2u0lU5WxF+ULJSE3XRIiuWm7S900QcBIKl/vT7G5y0Y/zLdyTZRrrQOYsC6ak
 emMYB/rj/uPR5BtFt+LQDqPup2/udLDP552w0S3YKeNh29v1g3EjXDDJbUC2NAZ/o+A0JO8FsMU
 wivPbFn3/QiBGvdwulhrEb5P3xX/eRBitDUgFlFnLGHAhD4qJ+LRQRK6lfZ8tpAbzFCCumA5GCJ
 9YRjIpkniM1RNdFlgGQ4g3ksX+EOK567j2rr9KGl8Xu3vB+DmhEVrTC6SKYlUHviNyqdsRvlNqL
 65NUdh2OjXd14xxeJJcgelRXiyYe4CcuoPg/FqW08bd1wOsl8eiRC9BazAwCGYWaghyr4lOz5B6
 ov+8FXKzoY5knxeZ12DyOwjiE76SFZTI/aUc/j2Oc6eO3j4ig7XTC5fNvHBPvZr4/IUYC1ng/PE
 SqN08I6iHjUGdfmLd6g==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210cd9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=wEKf5oA8-83sUfceuG0A:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038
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

The block backend can only look up partitions by name on the device
set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
than one device on the configured interface cannot flash or erase
partitions on the others.

Do the same as the MMC backend: look up the name on the default
device first, and if that fails, hand it to
part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
to select a partition by name and "<dev>:<partnum>" to select it by
number, the same syntax used elsewhere in the disk layer. As in the
MMC backend, allow_whole_dev is set, so "<dev>:0" selects the whole
device. Since fastboot_block_get_part_info() is shared by flash, erase
and getvar, all of them accept the new forms.

part_get_info_by_dev_and_name_or_num() prints "** Bad device
specification ... **" for any name that is not a device spec, which
includes every name not found on the default device, such as the
"<name>_a" probed by "getvar has-slot". Add fastboot_is_dev_spec() to
fb_common.c and only parse a name as a device spec if it contains '#'
or ':' or starts with a digit. A device number with a hex letter then
needs the ':' or '#' form, as in "a:1".

Example usage:
  fastboot flash 1#boot boot.img  # partition "boot" on device 1
  fastboot erase 1:3              # partition 3 on device 1
  fastboot erase 1.1:0            # all of hardware partition 1 of device 1
  fastboot flash boot boot.img    # partition "boot" on the default device

Co-developed-by: David Lechner <dlechner@baylibre.com>
Signed-off-by: David Lechner <dlechner@baylibre.com>
Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Drop the switch back to hardware partition 0, as blk_get_dev()
  already selects it
- Only parse a name as a device spec if fastboot_is_dev_spec() allows
  it, so plain names no longer print "Bad device specification"

Changes in v4:
- Switch the default device back to hardware partition 0 before the
  lookup
- Document that "<dev>:0" selects the whole device

Changes in v3:
- Use '#' for name lookup to match the disk layer, instead of ':'
- Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
  as fb_mmc.c does
- Move the NULL check fix to a separate patch
- Mention erase and getvar in the commit message

Changes in v2:
- Newly created in v2
- Has only device selection syntax related changes
---
 drivers/fastboot/fb_block.c  | 17 +++++++++++++----
 drivers/fastboot/fb_common.c |  8 ++++++++
 include/fastboot-internal.h  | 18 ++++++++++++++++++
 include/fb_block.h           |  6 ++++++
 4 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 16b94b8a0b2..79a5e2e4ec3 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -146,13 +146,22 @@ int fastboot_block_get_part_info(const char *part_name,
 		return -EINVAL;
 	}
 
+	/* First try a partition name on the default device */
 	*dev_desc = blk_get_dev(interface, device);
-	if (!*dev_desc) {
-		fastboot_fail("no such device", response);
-		return -ENODEV;
+	if (*dev_desc) {
+		ret = part_get_info_by_name(*dev_desc, part_name, part_info);
+		if (ret >= 0)
+			return ret;
 	}
 
-	ret = part_get_info_by_name(*dev_desc, part_name, part_info);
+	if (!fastboot_is_dev_spec(part_name)) {
+		fastboot_fail("failed to get partition info", response);
+		return -ENOENT;
+	}
+
+	/* Then try <dev>#<partname> or <dev>:<partnum> */
+	ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
+						   dev_desc, part_info, true);
 	if (ret < 0)
 		fastboot_fail("failed to get partition info", response);
 
diff --git a/drivers/fastboot/fb_common.c b/drivers/fastboot/fb_common.c
index 9184bc6346d..24a58646ad1 100644
--- a/drivers/fastboot/fb_common.c
+++ b/drivers/fastboot/fb_common.c
@@ -15,8 +15,11 @@
 #include <cpu_func.h>
 #include <env.h>
 #include <fastboot.h>
+#include <fastboot-internal.h>
 #include <net.h>
 #include <vsprintf.h>
+#include <linux/ctype.h>
+#include <linux/string.h>
 
 /**
  * fastboot_buf_addr - base address of the fastboot download buffer
@@ -80,6 +83,11 @@ void fastboot_okay(const char *reason, char *response)
 		fastboot_response("OKAY", response, NULL);
 }
 
+bool fastboot_is_dev_spec(const char *name)
+{
+	return isdigit(name[0]) || strpbrk(name, "#:");
+}
+
 /**
  * fastboot_set_reboot_flag() - Set flag to indicate reboot-bootloader
  *
diff --git a/include/fastboot-internal.h b/include/fastboot-internal.h
index 610d4f91414..475dfe482e5 100644
--- a/include/fastboot-internal.h
+++ b/include/fastboot-internal.h
@@ -3,6 +3,8 @@
 #ifndef _FASTBOOT_INTERNAL_H_
 #define _FASTBOOT_INTERNAL_H_
 
+#include <linux/types.h>
+
 /**
  * fastboot_buf_addr - base address of the fastboot download buffer
  */
@@ -40,4 +42,20 @@ void fastboot_getvar_all(char *response);
  */
 void fastboot_getvar(char *cmd_parameter, char *response);
 
+/**
+ * fastboot_is_dev_spec() - Check whether a name can be a device spec
+ *
+ * A flash backend may accept a device and partition in place of a
+ * partition name, as "<dev>#<partname>" or "<dev>[.<hwpart>][:<part>]".
+ * Only a name containing '#' or ':' or starting with a decimal digit is
+ * parsed as one. A device number with a hex letter needs the ':' or '#'
+ * form, as in "a:1" or "a#boot". This way a plain name that is not a
+ * partition, such as one probed by "getvar has-slot", fails without
+ * printing a device spec error.
+ *
+ * @name: Name sent by the host
+ * Return: true if @name may be a device spec
+ */
+bool fastboot_is_dev_spec(const char *name);
+
 #endif
diff --git a/include/fb_block.h b/include/fb_block.h
index 189c708e2f0..3b1abf647a9 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -12,6 +12,12 @@ struct disk_partition;
 /**
  * fastboot_block_get_part_info() - Lookup block partition by name
  *
+ * The partition is first looked up by name on the default device. If that
+ * fails and fastboot_is_dev_spec() allows it, @part_name is parsed as
+ * "<dev>#<partname>" or "<dev>:<partnum>", as done by
+ * part_get_info_by_dev_and_name_or_num(). "<dev>:0" selects the whole
+ * device.
+ *
  * @part_name: Named partition to lookup
  * @dev_desc: Pointer to returned blk_desc pointer
  * @part_info: Pointer to returned struct disk_partition

-- 
2.34.1

