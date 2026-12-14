Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428B7606A32D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j28V3pFR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8OazCuD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aZ1gUvdp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DCC560A78;
	Mon, 14 Dec 2026 17:08:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZpK4Gom0bbl; Mon, 14 Dec 2026 17:08:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 04338608A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268080;
	b=PZT5HW9tddvqokyUYzDFK2kMlsvYGAXdrVsUT/bIQtBxcNL8iAaFmC78jnV6Tfi5QOLG
	 FSlhAtAUbgNBzyKmcZTuIz+pissCMqjd4TO/YWn8sAm4cM9o5aTBQ4DVMn23X7HRQVThj
	 Bu9B46CSN12NBOJPxAt2L9IdW7haUgCfCx+7e7/KTUg0PLDV1Mk3pUAjX/Avc3HSi+WWN
	 Rnsw7IWIaxcQ+07+Uow+QAUy42BAYmEbCHdDIc0rCDckQ890tLtiEyQOcc/BIMW+2oeWX
	 7tyNMkaONYMBG/1w+zQtTiR71jkg/n2/O7xduhPslphPUyMw2/Pt9GKl1zUFIUUu3iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7Z7Zb+bNRs8VN1lwAj+40J/HyVTDSHQDsZ9jmdq6YmA=;
	b=LipXqt6EqLYA4h6ihAUOy6bqH0ZObBH3FlXeGasPspSE/wFNsaQM/BLAd/eLCqXJoplX
	 mFBxEI4+6H7+ZM8UeNqhehI3t/3hhjJJplV09bD1XtfPucz1sGMeb2PXTg/WRsXiw7xay
	 6oQP5st/4oCrx4a/09a8o7vKUxT2gsT/aVVULjy8HOd7l36Gm2cb6lOAMsJZJyAFaeT6p
	 XMLTwXT6t1eRYfwVIFK3ElfA/JixihcrYa4xdCK/tm25n5fJl/LhP1Gh7A/v897r6XV6z
	 9nLHrce8wmwVyGLIgFxmbka0Zpd3F0jvBZaRtU6pRFzPerIGPpoX3vCLHzxh/Nv2PDw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8OazCuD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aZ1gUvdp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268080;
	bh=7Z7Zb+bNRs8VN1lwAj+40J/HyVTDSHQDsZ9jmdq6YmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j28V3pFR7IXrVcf/yTZKH43nNSPDlTQEnVbWRZQbL0XJtXvAd8xV81sG1uOc71jdM
	 FotXJu2YAaSvnOPbeyEzVP4PjMFTWp2rRGp4o1VXEIAK//BJnKHFrxbP0TgIs5rCHy
	 M93QsTfP01+XLUp4Q1h58gV5alM65P58ed5L1j2hzL+R7P7fXQOmc5aWOCh/xn6Nby
	 fL/dUy/HdXCNpDLGapCLBGX/VNZqT+cu3FWjYuAUF0VaCQKqyZm5imS/H3KP0PelQo
	 wQIjN/nRnv7QkmWWqSnf0g0etMISFLekeRmfvzO5a8Zl7klmUr0aLu2ZdEqtxAvG2o
	 EMZbAhBM80U9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04338608A3;
	Mon, 14 Dec 2026 17:08:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 54780372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3A760608A3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5aabt_g5Hytz for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:07:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5AB7660613
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=m8OazCuD; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=aZ1gUvdp
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5AB7660613
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:57 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB7Fn2633766
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7Z7Zb+bNRs8VN1lwAj+40J/HyVTDSHQDsZ9jmdq6YmA=; b=m8OazCuD6ampyflY
 CEXP+jSqt+IqPWxsmGMNPW9bZBpmcsIwtFEoL2LcBuMBxWZimEFrxOmgaDjIKJcQ
 oXj19ibz64upskeIwMHMYCjk5bAyPv5wLc6FF8ffOrBWHELMdxNTt9vaWwH1Cl3d
 h/F6Na4eum/JNqvFtaMXAHPCrKqjY9VVSUMTOc51zwqsB9XHrl1H5Yagrps4jvNI
 JlCeLQp1uhq1SoNMGBOTr++4GscRB2mEPXxw0+EjVOBpfbWRZ6n/t12fNRdhRiZg
 Pnf98NCDS9B4iYroG/s2wpEl8MMgf+KT7mJ752K9HRZk4B/4ivi7ojo793un5U8P
 8aMBBg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9wav-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b8b92e8480so2126040a91.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268076; x=1797872876;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7Z7Zb+bNRs8VN1lwAj+40J/HyVTDSHQDsZ9jmdq6YmA=;
 b=aZ1gUvdp3GPu03cFVpPHi+sY1TJM8md7XXfQ4MEbcq3OL5049WzfzXOX3JkwC43fSs
 gC4SAajSDEfyS9BOoz9wO++Vw55prySavlzecEK1uY2vFnSc5CCpWXnNcrLowcLm9XGw
 3XP5WonmfM9mnqz8G4+xdT3koPDi/N1aLkRqV9EknL5Z3Z9m+QFqbjCQmC2Tau7kgvzD
 OjojBwsffSGKSq98bpDWHdHpr3d5z/tGmJ0dYPop5LVLGxl9RabTe8k606S6nFA5XzZA
 AWYE+oE9HZLVq/9WQtcDX5R/6Nrojm3oAS6PT3Kqy05x12pFpxKU58JY02Oto/vMXci+
 56pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268076; x=1797872876;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7Z7Zb+bNRs8VN1lwAj+40J/HyVTDSHQDsZ9jmdq6YmA=;
 b=gtG31vbc23FpvmmNGt0jZn39vrkkDpJ9NbE1arc7qK/iKCwdQ1FaC9pgROFDjfmMJl
 jmeh5+/OPxneaFYrUo2TPLHf5qEcNgUYv03bfPcqtM4Uz2yd1aCH083wajYqdgbV7dFW
 UaoqAFZjVG8gLdyQ+rWuW0DWMYo96HQhHB0g3QU1GSLtcFZPzHV+YukoJtBCX3YpMCM2
 M7pYTo7arJdNjgc8kH9i0PQ4ugsexjdJFOl28KgDNQpprhK1fotRb0FKFqemLhxarxf4
 ZRYCse67AUZ84hOHDy2sFVVPfh1fWazxpn9+slO9yZ9HJZ+CbeBscvLunAqaczeWLwyq
 HW8g==
X-Forwarded-Encrypted: i=1;
 AL+hErHTScuU3wffJFDlgXLuXQKy3P42y6hlOzFPUv3VEZGiThtQid6GBfAJup6tHogbYeXDpZ0fJBk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH+1FhPZ6lIeXP26ZyYQoJYLnARCof0y+89B0svIBsv+4mg9HK9
 Y1iNwXhl52k7SavQ3BWLzSmnxrLfTMRjuhYsKYFsD3SXoG2aLZ2IvuJkpjvn0tnpqFXUyoYhQAJ
 DJ/rccXTwpQ5xQlPC5oPfeMkVXlS0ekl7KBCAF7G53uzohIY1oq+mi1pzcycz0eUZ87kUoC0=
X-Gm-Gg: AZFdTZeFz3kEDVO0Q7oVsHuW2w5EKV+KRxv9XfG/wrRc1Jc+KnppFs5pkGxyUpi9P1v
 JQ1sNPF0h2sd9FB2Wm9twTmPnukwamjIOnSqLMl0CCvpYxTRydWpPwaNVF2R8RGMJp7CGBVBMw0
 pGm8cYRYv+lWvMnCfJaUh8E6i+fWornA24+S0rdRRPAuC3JXR9tgLg0Vf9+7gJLSfODn5PlGPkp
 c1qk1yiijrkBHBo0b2OkZcdwl6od5EDVl5cKxmyRwEi3jJ+5HeinQVz4bhfApXAI7QktiAJp/mc
 ye7ZJRygDyl2Bg5s0grFx1Gg0lhzTsq1m4MeLuqVdAKMAaY7XXmBYyDVI7ys8JjxgiebhA1Tu7C
 aQn56gCF1Ot1IF2RTuPCs2192HPFrL6XdQdHEZSXesdWhcQ8aiT5s54LjMVzWVr4jDRPT6FIejo
 KCVpnrdJmeVrdHOObene9NAh7kFKVV4JLq9bSiztTo8yybapTH/v9XqR8BLmXZK7pfJ++y3rTwT
 V+3
X-Received: by 2002:a17:90b:5748:b0:3b4:f92:ade8 with SMTP id
 98e67ed59e1d1-3b8e03ed6f6mr6274245a91.7.1797268075663; 
 Mon, 14 Dec 2026 09:07:55 -0800 (PST)
X-Received: by 2002:a17:90b:5748:b0:3b4:f92:ade8 with SMTP id
 98e67ed59e1d1-3b8e03ed6f6mr6274207a91.7.1797268074917; 
 Mon, 14 Dec 2026 09:07:54 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5e5543sm822691a91.3.2026.12.14.09.07.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:07:54 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:37:16 +0530
Subject: [PATCH v4 6/7] test: fastboot: Add test for block partition table
 targets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fb_gpt-v4-6-645c4b448c2b@oss.qualcomm.com>
References: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
In-Reply-To: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268033; l=3728;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=tTHiBqT2ixAIdkiMQdToSKepQk4+H0Y3nqg0tMTxAPs=;
 b=kW6KsfAfyyl48pS1sdXVqwrdv8tNqdP8SM9RoZbFhONcYDuKqpwrB7kOI2+RzxgKGvH3JZE0j
 JfAYTLPQomhB/gguDRDmF8dZd7Ncb9X0Fn5q0ppf/iWeRb9PzvhNOtW
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXyebPpfQAB7F6
 GInpRhvjnJ/EDskkuDOUN5bR3cChj+WpRl8np3uUKUBEPiOleuajRefGviOws+tTcpuTFiWt89z
 Qi0f0THth5dWTCCWe7nW6m92lXmVZChreRYsTqhlk2Mz9Hn7Mz0yWFN272PXjTVqGSy7sb4lN4x
 fEe8XAakK/euJ4Dx23LuXVRloWSmxcTkxOnyVeXHexcoL/m6dmnggEGMMRmwYromtFCefuzAHD4
 lpTxv87ZlNi/U9yvcl83hjVOOclU/8sKb0mexNrJQmLqr736W9eyLmO6o4J6obLxMmhCmE0uA6n
 Q/aoz/v7ycdDRtmR3jtuVW7ctx4sN5LA+fZ0eh2rV1Bus5XKC3dLZeQOsw0O2p08+l2RZEkAg/K
 Erq2esBxvCOKN3xIyi21zID1ekH4X3bizuiBx1ggJhI36lyONXr8UqwABR3ioMnQkuGCCwxUp7f
 n/+JD6d5C7Kre0X17lw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b20226c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=8LGuhJddHssPv-lh_2YA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 59AEsg4874a2xf-zM2uBZ0FdT1gBvsjR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX74gnNM8lo0+g
 q6ORk8xGM1WaR55q6/xIusFlVuBodGgY8Sho4q67EROJW9YW0Jv0vntq0zYHkAoYUzhGQ8zLp6x
 KWpxVfY3N04iOHRp6osiWQ0m8ghQ7Wk=
X-Proofpoint-GUID: 59AEsg4874a2xf-zM2uBZ0FdT1gBvsjR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140068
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

Add a test for fastboot_block_get_table_dev(), covering the default
device, an explicit "<dev>#" prefix, names that are not a partition
table target, an empty or invalid device prefix and a missing
interface name.

Sandbox uses the MMC backend, so the block backend cannot be tested
through fastboot_block_flash_write() there. The test calls the lookup
function directly with the "mmc" interface. Lookup of ordinary
partitions with "<dev>#<partname>" goes through
part_get_info_by_dev_and_name_or_num(), which is already covered by
dm_test_fastboot_mmc_part().

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v3:
- New patch
---
 test/dm/fastboot.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/test/dm/fastboot.c b/test/dm/fastboot.c
index 5b51b6bf9dd..6c008d20df6 100644
--- a/test/dm/fastboot.c
+++ b/test/dm/fastboot.c
@@ -6,6 +6,7 @@
 #include <dm.h>
 #include <env.h>
 #include <fastboot.h>
+#include <fb_block.h>
 #include <fb_mmc.h>
 #include <mmc.h>
 #include <part.h>
@@ -93,3 +94,63 @@ static int dm_test_fastboot_mmc_part(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_fastboot_mmc_part, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+static int dm_test_fastboot_block_table_dev(struct unit_test_state *uts)
+{
+	char response[FASTBOOT_RESPONSE_LEN] = {0};
+	struct blk_desc *desc;
+
+	/* No device prefix selects the default device */
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 0, "gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(0, desc->devnum);
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 2, "gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(2, desc->devnum);
+
+	/* An explicit device overrides the default */
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 0, "2#gpt", "gpt",
+						    &desc, response));
+	ut_asserteq(2, desc->devnum);
+	ut_asserteq(1, fastboot_block_get_table_dev("mmc", 2, "0#mbr", "mbr",
+						    &desc, response));
+	ut_asserteq(0, desc->devnum);
+
+	/* Names which are not the table target are left to the caller */
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "boot", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "0#boot", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "gpt2", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "0#gpt2", "gpt",
+						    &desc, response));
+	ut_asserteq(0, fastboot_block_get_table_dev("mmc", 0, "mbr", "gpt",
+						    &desc, response));
+
+	/* Bad or missing device prefix */
+	ut_asserteq(-EINVAL, fastboot_block_get_table_dev("mmc", 0, "#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq_str("FAILinvalid device", response);
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0, "foo#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq_str("FAILno such device", response);
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0, "ff#gpt",
+							  "gpt", &desc,
+							  response));
+	ut_asserteq(-ENODEV, fastboot_block_get_table_dev("mmc", 0xff, "gpt",
+							  "gpt", &desc,
+							  response));
+
+	/* Missing interface name */
+	ut_asserteq(-EINVAL, fastboot_block_get_table_dev("", 0, "gpt", "gpt",
+							  &desc, response));
+	ut_asserteq_str("FAILblock interface isn't provided", response);
+	ut_asserteq(0, fastboot_block_get_table_dev("", 0, "boot", "gpt",
+						    &desc, response));
+
+	return 0;
+}
+DM_TEST(dm_test_fastboot_block_table_dev, UTF_SCAN_PDATA | UTF_SCAN_FDT);

-- 
2.34.1

