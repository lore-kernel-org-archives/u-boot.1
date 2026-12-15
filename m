Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FE5606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eF9lQGaD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B9XuwttB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=biJ49foD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCE8760B26;
	Tue, 15 Dec 2026 09:48:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TR0I8xqR-trO; Tue, 15 Dec 2026 09:48:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 18C3C60B67
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328122;
	b=pV3Asb/2egWaTeOujzxjuTVmPYibfppluv4WGqBXgNUQKJED9d+8oMrgEkUCdrJjuc6Q
	 F1ISvrhW8GaVleYM/BFeakWxfOVccRWjB5OwxQCnNE+ilz5ejceEixiJTLlrIuun+FwQw
	 FWYQXm+0WMD3HgS8pknCU1D85qGDlLSCNjtIaVKxhg6b0fFhet/4yhLNIUeVUGi1mgEXl
	 lKDCzkEHzrwl+HDckwkEHMsX7wxmiP8+Ytgqas1L89VRtWNgiEkpSvE6ySgCtnDJXX2e3
	 1R50RW1N8Ou72zwIMS5Em2hhuTzdwDv9/PVvhfnTCIUVjiskyhnSET2J2uZ+0i3S4xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328122;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=;
	b=Gf6iQe2Eu2KMv5NIQF3xd09LGbco1OM8vHnfGMkNghd2wg/1iElk3QJs99qZFSA5/XUb
	 KvdEBfHXmaXugFkBXyhJY/Xc5AkVJjYsMUE0UKs1gGxGhq/JhN3xM6T3pvvQyuRs0X1dc
	 u8XiM40bbcY6U6xRL1SDA1IVVyYdsP5TkF3QSj13BVgzyzmY96i5aNDDME6qtzdlNLSGv
	 269g6vuCRWZWj7JgBO9vbzP+bTEkQ9/ABSgFICDhDGJdznGWbSVYxDwJmmjEeLrO1cgnB
	 wSkg4BVqQv7pNwbi6wkAYGnYbWmOa9nuUNlITFwmQoUrZdJZzvFoRjbX969S/twYrBw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328122;
	bh=XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eF9lQGaDlMNsi8KST9zzeWr6a/r4Rzu3JxmUF0o8f60tNjtnPceDSru34+2UgQfg0
	 uepYLzWtQ8Okk8WfT+lDzIGW6logugHUh8+5j+P8aj3e2C5T5DoGDdfOul+uoL66uB
	 vD0tMacEQDWOPFbVt2XoR+LDLMHckxm/AYEG8GO7WbdggYiQMzf32nQVKsKNuyZR5S
	 bj5yXuGCsBeavwxenXQCfgR+0uAXjCp78k8lESGnyw4MlsmP6M7JKrB5BKjIgvLiKh
	 5h7070xqurBOctbRJbHw1Qw9DIWtJneubPPLRYjdAzL4Mf3xqdKOclSqrH4aSX+STC
	 LX+nM/JKdVssw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 18C3C60B67;
	Tue, 15 Dec 2026 09:48:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F24F1BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2C909404EB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z4wkGTvFteWd for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:48:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5617D4050C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=B9XuwttB; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=biJ49foD
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5617D4050C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:40 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF9LrdT726373
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=; b=B9XuwttBJP2FX/Dw
 +o3NFMeUM8/vdbMYXFhYiGtfSGf7s3ObG9gh6O8EcaoAU0dyqawYxnTV/qqv2cBo
 H4bzma87OrQ18ewq6ZaexZyTj7ji/14ZTqelWZ1reHK/noovjjOo8a8ekTkoanJe
 0Hom95qMZP6tn3un+YGJUv3pcTG4oGwvJjV7PIrkZx4Px4DFkdlAnhw0YxH4N+4+
 JDCHWBX+9LYG8CdY7hPY3sqygL3c2R7Nq4sHsfMrTfaffcuS46LPu1XSXHGIPsb/
 b2U1WS9OpkZE7B8beR/OzNDUctuOUMOAAB2tUOpJEKaSfCT/Q3ChPd124tRFYnlI
 kRBgFg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht0s6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b7f8421792so433139a91.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328118; x=1797932918;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=;
 b=biJ49foDWXv3/BQg8XRmuJoMybeEjIkq2493OOVsNKnq6c5XiG+lP38p8EkZfRHzXZ
 66ELNIga1A3bO8y6+FRd6AiCBRa0voMxeSvZ5jnPPosQaPEvTqOfqwfswVgFDeyCCzPi
 +bQE+idE7vKTEAp7+Y4ktKadToiM7tYhCCm7JrbKojmqOpZdjmSh8/IxStHJJoi3PjWe
 33Wydz2mDm+DhhCAAxtVb4HcQxZ0/+v03iG8eBtQc97ax0X3k+bJ6fPnOV6jDpcSykEe
 hGKP8TdiMsiyJIdK6koxypiCOfvI4fNFl5diHNJ5GUOon7U6I75Mc1gJg40CS/Vcu1li
 nxuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328118; x=1797932918;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=;
 b=vzBi6sYxdRqgWtmZ07oEcN14XXUb0XQQ4MvrdUrkfMNtqR3zOgmtTvL3D9bYF4JvDT
 XURn0tl0aGRPkY1mLRRbzu+HvV/MaZPr3sNbXTtmIYpALheyZnmJhl6uV2UZn7U8ZcQA
 nputi/L8QW4pMH9Um5UsD/lCKEAG9A/gtJjlVhNk1qTNoMM7bZJWtNrnnZFcYhcMZNK4
 UbnW1K1P6zDMboLPPZY/n4IqE2GOJGnYpnCPUNUtwWddJwLCBFp+jiFm48zwO2nbFXsJ
 gSqbbIqQgo37/gMhPLL8PU/vRkJNR+rkSyHf4i7LfL368rPQOYDQZaiPXoOyyMlZ7DQ9
 2r2w==
X-Forwarded-Encrypted: i=1;
 AL+hErFlFlgEDOb3Ww/iuVYTtOrR5Kx1qxFDgLof3qocCPDHV7sHzeA+upSDfQ68d3J/O8UQDVYEj1I=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHTPtSP4D6GHlJRLSDUENYhZWhNYbffukQRSb/q8UOFhjjk9a7j
 c4Mp3lAvIwDohhOTtQ4JBYHMuVfh7ZBa7s8hBUXD0rBU4byqkAahUw+xcXhYbo10r9Tibkr2Nlf
 4Hqi1r4qqORCjKmFPd5gX9sg0k913RRFkY9ovsqkCjki1KGMpot6qpRejn3dzR5+mKdPpqF0=
X-Gm-Gg: AZFdTZdvmIEwXbFs9yS0cC3Y2Hk2ZUgTIJo+P0+JiOWPA5wFT8QpH7zDSg+ARn82iAV
 YiyKtFjsDv6jUFRxlL6SulP7WdQJqjzJmfTaNCkt8uTwgwNZUpv29fNc7dKBPwo3YMvH+qL01I9
 2eH2HXmMk3w07dLY3NOqlffENPM/fBDsMqAdzV+buNziOkzuXtJ3JMRjGV2oGFE+0mJXnqe3pE3
 anPEMfanHYQvjpXHFHCzhS7C2m6HU84Y87J/PfXRP16TaCuIyaG/c8Y567nzIPFtsFsrCjoYSYh
 EohGmeNe4bttL8M5AW9nPo4z8kEaJX9zbXwe6BDxNhxcJ2HEXQm7X5A03DxkDKQtatY2xX3HhAs
 GeQMqR8x3UOYnpPk4GLxlfLFXDCPKRwqeUVnLflKs9WmL03rk7hUp25+Vy4HJoIr34rXghjD8Cr
 e2n60EgKdKXScoSp6mEKP+Ybr/FMjpJ1TuOgKYHtImvyTgDvcDBtP+fTKSn13sDoaKRNc0SZHlR
 AbEXg==
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b8ea00f5c0mr6393261a91.10.1797328117834; 
 Tue, 15 Dec 2026 01:48:37 -0800 (PST)
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b8ea00f5c0mr6393238a91.10.1797328117309; 
 Tue, 15 Dec 2026 01:48:37 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba5881sm3045967a91.10.2026.12.15.01.48.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:48:37 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:17:50 +0530
Subject: [PATCH v5 7/7] doc: fastboot: Document block device selection syntax
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-fb_gpt-v5-7-7af8fddc07e4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797328070; l=4264;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=jxY1Nh90vF3TuuBsNE3anLWdUT3mmZO/SnjMB0fjCvs=;
 b=a6KIPt89/ZH0OIVADVF5mntTxNNkJhlPIrWUlUsUDzLGUucAY1KBUOHHmY+Yubs+DCiMT4Gro
 qdGyHL6y8coAD/Id7D+fmfW8YwSq+W14cdQSkAjSd/FSzRmSBIFzQmN
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX7bOcQJp50KMj
 NwGMmGKqwVuN2gcKIVuWYZ+A8RyxPM+HOUx6h1Tmrh7XJP1olFmJteVxsvk/8ZZfWynTugiDELe
 idwjNeg2WwFL3Ce/PQNee0Q6AySAzu1lhvYa7Qe2iPUwWLQnVat1jSLAUlv6ANIc8ATpNQ/SIV6
 Y9uz/e1s1a0P4JH0I2iy7hjvrY6blI6NCe/YqjOEcS93+0/epDn6kjmCqGr3g3zivhUcvwj7wuH
 nQ24Xje4QXA6KVXKIDFlLAyT66WA3onrNEJQgtbsC2RGySDTZXzYdrTzZmtCkGiyzb/vDVyehfb
 3cY5PZtm9kMM0Yl/BfnqvR3ynR1CdSEtfWm97YGecxe2qKirFyF7UGVuwZoR5AMNnlz/V9T+IQF
 qbBVbMi76rFwGlWWQoesak/SqHffZfglWLsZLAQaPTKbXO1U5jtN/hCWenSFm595ka29VRoh/5b
 96LGplj40Zx7kgFkCCA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b210cf7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=Wbz6-y2k-5iVeM-TiKsA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: Q2ijcQJZusrh23BBdWjDoTRdS81XjLdd
X-Proofpoint-GUID: Q2ijcQJZusrh23BBdWjDoTRdS81XjLdd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX3QzR0qn1XqdV
 2W1BSuHQTAR4Bt8tpe0IxdWHjrENb6ALZAJExq93YnRJO0Z/iRa3/azRGDIpiEVNJXD3Z+92Wlo
 apzqhPYWgZnOH3lM+zIV9nRqYZjA0Vk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

Document how the block backend selects a device: a partition name is
looked up on CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID first, then parsed
as "<dev>#<partname>" or "<dev>:<partnum>". Add examples for flash and
erase, and note that "<dev>#gpt" and "<dev>#mbr" select the device for
partition table updates.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Say that a name starting with a letter needs '#' or ':' to be parsed
  as a device

Changes in v4:
- Say that the hardware partition and partition numbers are
  hexadecimal too
- Document that partition 0 selects the whole device and that a name
  without a prefix uses hardware partition 0
- Replace "The interface is always mmc" with the interface each
  backend uses

Changes in v3:
- Document "<dev>#<partname>" and "<dev>:<partnum>" instead of
  "<dev>:<partname>"
- Use sentence case for the new headings
- Cut the duplicated GPT/MBR text down to one "1#gpt" example
- Mention erase and the partition-size variable, which use the same
  lookup
- Drop Mattijs's Reviewed-by since the documented syntax changed

Changes in v2:
- No changes
---
 doc/android/fastboot.rst | 41 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
index 8e15f287f9b..23436fcaab7 100644
--- a/doc/android/fastboot.rst
+++ b/doc/android/fastboot.rst
@@ -195,6 +195,39 @@ The Fastboot implementation in U-Boot allows to write images into disk
 partitions. Target partitions are referred on the host computer by
 their names.
 
+Device selection for block devices
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+When using ``FASTBOOT_FLASH_BLOCK``, a partition is first looked up by name on
+the device set by ``CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID``. If it is not found
+there, the name is parsed in the same way as by other U-Boot disk commands::
+
+    <dev>#<partition name>      # partition selected by name
+    <dev>:<partition number>    # partition selected by number
+
+``<dev>`` is the device number on the interface set by
+``CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME``. It can be followed by
+``.<hwpart>`` to select a hardware partition, e.g. an eMMC boot partition. A
+name without a device prefix always uses hardware partition 0 of the default
+device. As in other disk commands, the device, hardware partition and partition
+numbers are parsed as hexadecimal, so ``10`` is 16. Partition number ``0``
+selects the whole device, or the whole hardware partition. A name that starts
+with a letter is only parsed this way if it contains ``#`` or ``:``, e.g.
+``a:1`` for partition 1 on device 10.
+
+Examples::
+
+    fastboot flash boot boot.img          # partition "boot" on the default device
+    fastboot flash 1#boot boot.img        # partition "boot" on device 1
+    fastboot erase 1:3                    # partition 3 on device 1
+    fastboot erase 1.1:0                  # all of hardware partition 1 on device 1
+
+The same syntax applies to ``flash``, ``erase`` and the ``partition-size``
+variable.
+
+Partition name formats
+^^^^^^^^^^^^^^^^^^^^^^
+
 For GPT/EFI the respective partition name is used.
 
 For MBR the partitions are referred by generic names according to the
@@ -219,7 +252,8 @@ from ``1`` and describes the partition number on the particular device.
 
 Alternatively, partition types may be specified using :ref:`U-Boot's partition
 syntax <partitions>`. This allows specifying partitions like ``0.1``,
-``0#boot``, or ``:3``. The interface is always ``mmc``.
+``0#boot``, or ``:3``. The interface is ``mmc`` for the MMC backend. The
+block backend uses ``CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME``.
 
 Writing Partition Table
 -----------------------
@@ -234,6 +268,11 @@ configuration options:
    CONFIG_FASTBOOT_GPT_NAME
    CONFIG_FASTBOOT_MBR_NAME
 
+When using ``FASTBOOT_FLASH_BLOCK``, the table can be written to a device other
+than the default by prefixing it with ``<dev>#``, e.g.
+``fastboot flash 1#gpt gpt.img``. ``<dev>`` is the same as in
+`Device selection for block devices`_.
+
 In Action
 ---------
 

-- 
2.34.1

