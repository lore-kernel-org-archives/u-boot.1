Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E2A606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HrlS38+w;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W5G/P7Ai;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz1NgH+k
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 93B9C80F5C;
	Mon,  7 Dec 2026 12:37:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s9G7kONaoBPl; Mon,  7 Dec 2026 12:37:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6B68C80F2D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796647068;
	b=q9sgu0cJKTs3rKcqUe/nBbHo2nS1zU/eH9GsijaxfdC3YkbwdiyohwDrjuGPeapM+i43
	 JQIPklqOwUF/SGY2hEi3Tiu06lPLvbx+IaKJtJwvF5Ji7837m0vwE45qhREHziXxoOTKq
	 Xf/aLr1St0EZnBxvkq3HWWY+dTWSH8wSmh0Sta/rpcRXyQ3hN3Jn5TsvPup5mwOSDvAMf
	 08cVpuxVuWQNaiwHkvKWC23Qvzu1EYMzZO1PQxtBahLZL6tx+UpVezhP5+Gv4DeAfnzHm
	 yEg05cZ/ZONh9vnQKcdJ0qOgNReOfNZa3gnYakUZo6LnEzguWzUryjQW3XPS+20ExJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=41/EO2XF1hoEbGlEdXrO7F7hEq5vMNkw+f+LuQ0dHWw=;
	b=rXbhFpdZ3XBM26MNKEMqIRi8XwiIA/s7X5BxYCQzg7dhdNdE485nli+OoCbEBBnWwwVT
	 iB/bOnSM5UycY+0jlBiUCU/DBT8JzWEvU/q+UJTxhYNB5/YUZ73Dlu+g+F6tBIYH8obRb
	 6ukabKyc+hK4Bv14A4A/lx4zmuzt/KbWWcusKmH9bUcFgiP+AD5BIClH20IPFoR3Xw5kY
	 9GjHlAwKeqBWspd2PsKcp24ktqvMtjoUuz07g79rfyUlgj87AJ6qx3tUYVtxfV6Oxi7ve
	 H9Gfxrbx6jaEOyqzMNA3XnH0llFhpFc2zJCYbL9jkzFXuf1P7ZkTu6iadX6Jlt6RFcQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W5G/P7Ai";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz1NgH+k;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796647068;
	bh=41/EO2XF1hoEbGlEdXrO7F7hEq5vMNkw+f+LuQ0dHWw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HrlS38+wk2UoaT7iGSEkYU2woSwK3EgS3B+zG6hXPX01ecDatZGlsMw7rowyRZT1Q
	 pNMkbRZLlEex1oJ4IyL4A4AShcp3CiGCbJ1MPdeKFTCTTc6+eLn8EgK1lTf3hReuIt
	 bO/DyxusF+DX5L2q2RQv7BTHnwvChrj8VxQ8AmI7QjYbFBwSxoEwG2sttk/CZAAZR/
	 2PuUkdhbt8koIZMDWH0o3Unh+ZZS9+QZ0gi6MP52KOSrrVnsvvyOpDCh61YoBiBscW
	 74aZBZ1P7dqCB0mObcG9dAY6BWJQ70q3Tq///u7cOETOC9ekieozv7ZdaJIwgZu10J
	 06e3krHL3txeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B68C80F2D;
	Mon,  7 Dec 2026 12:37:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A3F6158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:37:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5BC9C80F2D
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:37:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mdI9wLneRTEQ for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:37:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4003F80F2B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=badhrinath.s@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=W5G/P7Ai; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Pz1NgH+k
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4003F80F2B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:37:42 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQEEd4162556
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=41/EO2XF1hoEbGlEdXrO7F
 7hEq5vMNkw+f+LuQ0dHWw=; b=W5G/P7AighClFxteFXjapPlF16dD9yCvg6FDgN
 /gv8pPVHaF5qNv7OVyzeYDFbGfwNflwhSs8UhdWLNmiRAZjT2r8RaemlxnlXU08g
 JN0g7XY7179fwK8Ajvm7D0GwkYev2BVHYETw7hnBgt76q5mXFnwC2whz1F1k7AGl
 N6AS1wUVl6e8HZcG9/a7n5WjCCfSm7Sw4fUPhP1SfjHlo449wiwKEgoLLok1uUJ2
 ePXpb1LQgThO2I1ShP8CcbYYykL/Y1T3I09IEiavJRH736G1Slu2VbeuygWybGXR
 W5Wn6PUqGSvsSVR3SZBYHh0m6bWX+tWJZO0/VnmhZeT5y6rA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0m1u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:37:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f04580de55so24820555ad.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647060; x=1797251860;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=41/EO2XF1hoEbGlEdXrO7F7hEq5vMNkw+f+LuQ0dHWw=;
 b=Pz1NgH+k9o3EGp9tV61yGgaPZYLtLrDfUN5t5CxKd/bQC+aFvC6Q6wxonHOQLooZTU
 bebF9OcQ8IgTDiwfYJ/xSBuKM+rfu4ASOAVFbxFyLx/L4b2wXlh9n2ZIUxhU0iR3MLiu
 tOnsWAQ1SFgoMLIrUOYwCdJoRujfyE5IcCRKId57hkBWz1jdsA+AKiL+oitinPEHg3ZP
 AD8dthlbh1yGckWZKNT5lDOyrpRAh/uZyaJm/pc0N1blWpgnMk4RaJldtgWsfX/kSGcN
 Broi2Dzj17oekeJZntR9Cj++PdlU7LHeNxLGvlL5zFNtgONPW4UZaXcY34EfC/pA6EoJ
 NGUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647060; x=1797251860;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=41/EO2XF1hoEbGlEdXrO7F7hEq5vMNkw+f+LuQ0dHWw=;
 b=VCCRfy7hUtNSYJX2QOvkVH8Hu6OaMwt4w6aOggvnYIW5fhH3OPi4mD3Vb3kjGUTPyv
 qHV6Y0q+U6qV+sr4mIJtyRYM6591aKpOEjHr/LhL1NELsXZ0HhuETQk3j5vBFx8YH+sZ
 gNhVimnB0d3xUsAZ7OZmXG81rzHpE51ycjKid0R6GtlAhP3nWgf75uGcfIOQFPCzS6Ia
 13YtTOV4y8ifSwPCVrDudNo9jcScNzahGvWscnwgST2GEPKH5VJOBRulBqHa8hRI83GQ
 W4lpdShSmakLXL3CefIMP6L1+20gSN9gZF4ECGYmOv0wSyWhU+D+i2jRXhoeiXQlejUG
 OkDg==
X-Forwarded-Encrypted: i=1;
 AL+hErEVuIsENaXfaSjF9z6Y52lnF70bYqzf+1LwqFN68gY6EuCykVAYdEroyna4LLILmXOfHuVtyNQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH7puT3IBWc7cP89XWLbnmNzEKaBJpswWl0nn5iu1K0BWL2Xt6h
 BUw77qUGJNUzV7eN4qY4HSVSgtMegniO2fbXLF4BVOLppLx7Ca+mOtGWWBhIKtZpeBBgX59q0UU
 1U1iLby8ob5uZNoI+m0ofrykQhA4okOpjrZg5pl5pdGRMnBl1YFJW3RwuGSw7tX4gHrSzvMs=
X-Gm-Gg: AZFdTZcWNACQQnuZWBA2COlUDWPZCNMBR1LqJsnrTIFKcaFNpkhTPNzSVIX4hWOas86
 5/7GHiP/cXaq3Sjk/cUMU3HuE1lvS8TSOjxLF8bG917geHAaJCat/fCjg4QXfqpNbfw1IY7+tfC
 imf84KjIOvPzvHlz8vh2Wd7qpMbkidzJDLQSYYRAOfox1HrHBmVx7nF627XZKUJRCC79bun07vB
 ebEuVabHR1JGuos5D/XKJCWsHhFr2oSPhviAqZZ5fVBD8pv3zuUqqR4wejwSZS+xMaFIDjDQ9hW
 C2OlVs8EcPrpHLcexmpEAareD4l0YzhzS+mNRg3WBKLqMha11fBNyB+12AXbTDus8Ih123nL7zg
 kFai7EojLiOcRFnKF59pFZcN8vhCK0JKg2PBJ36tWciKSMQ8aZ4P3FJZ0AL2N6aRryxle+BbJtK
 CuB5Kz/jLB1atv7kbaFeFinntSFy77suQ4xtl4viOt5ANmwqsJs6fIGnxwCclpD0vQ4y0lXg==
X-Received: by 2002:a17:902:e810:b0:2e9:6790:212c with SMTP id
 d9443c01a7336-2f1ba185883mr100962155ad.30.1796647060238; 
 Mon, 07 Dec 2026 04:37:40 -0800 (PST)
X-Received: by 2002:a17:902:e810:b0:2e9:6790:212c with SMTP id
 d9443c01a7336-2f1ba185883mr100961845ad.30.1796647059779; 
 Mon, 07 Dec 2026 04:37:39 -0800 (PST)
Received: from hu-badhrina-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e830sm50129815ad.3.2026.12.07.04.37.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:37:39 -0800 (PST)
From: Badhrinath S <badhrinath.s@oss.qualcomm.com>
Subject: [PATCH v10 0/3] clk/pinctrl/config: Add initial IPQ9650 RDP488 support
Date: Mon, 07 Dec 2026 18:07:32 +0530
Message-Id: <20261207-ipq9650-v8-v10-0-29f1e63cb1d7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIyoFmsC/22NQQ6CMBREr0L+2pK2AmldeQ/DAtuP1AiFfmg0h
 LtbcOtmkpnMvFmBMDgkuGQrBIyOnB+SEfyUgema4YHM2RSA5LISglfMjZOuSs6iYi23ZWEL01g
 sIQ3GgK17H7Rb/fO03J9o5p2wNzpHsw+f4y7qvfcXHDXjTJ6t0kKjUqK9eqJ8WpqX8X2fJ4F62
 7YvkXdKcb4AAAA=
X-Change-ID: 20261106-ipq9650-v8-f0d54d4cade5
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org,
 u-boot-qcom@groups.io, Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Biswapriyo Nath <nathbappai@gmail.com>,
 Vitalii Skorkin <nikroks@mainlining.org>,
 Johan Jonker <jbx6244@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Badhrinath S <badhrinath.s@oss.qualcomm.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Erikas Bitovtas <xerikasxx@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647054; l=4380;
 i=badhrinath.s@oss.qualcomm.com; s=20261106; h=from:subject:message-id;
 bh=OchIxU9UypcUKpTTa+Yor58MAiyJbD7pV6/rrSZA9yk=;
 b=Lo80l8ZKobUsEi4QfLWc8Yn+aBNaep2FzWmpeAxjojMzj+pTfPKxJakQrHp74wg+KrDF9ULWb
 1uYTGHLpZTaBHM0nAI10DwzfmnxdZjPDbnp2jZSz7Fuwpv8/bVURYHN
X-Developer-Key: i=badhrinath.s@oss.qualcomm.com; a=ed25519;
 pk=ZJCDwDnSPTkkqcC32xlBRlzhvdSO5FnWlOjVr6IVBGQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX6MseqBs3j1jN
 nrCnUHbZCFGJVHz3d+iwhCUeGM2I5amGbRPIbs00cIQU+Y9/Q+ZIZl8SXv/BGMBKqMK8LR5xqxP
 pGDVeHaFRYAUNTtuvG93UnKx8bHUGYc=
X-Proofpoint-GUID: rnBJCicTagP6YYS3pDSXkRQ4u9CXc5CG
X-Proofpoint-ORIG-GUID: rnBJCicTagP6YYS3pDSXkRQ4u9CXc5CG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX/Pj+DKkVDGYr
 luvNMTCiUF4jnldGhD1/XcBZnh83AAUMxlJetaNO0L2KYkfDzdXbMkgRVXMIsSgWAmexamtGjLv
 YbY1YglHfmGVH5L+shIvH1rhmE6gzaNLyDAnOixWZkk01vhSFFDHXAJihB7nPzxgN45DeX3ROmq
 yz5sL8msPb9p5Jj5scTmGb3PumRSWT9R55QxZ1E2P9+wwLnSPFF6yJzAul2leZAv20PRT86KJgi
 s3YMUYZ9G0QaU4MIm9ati3HN5SgNK+IRHZXMc1Wr5wbXZ96RA14hGEYtVLPslME+raxKFqKmUq4
 FM2XYmA050gJoZzMGLZvsFrnZod4OKAyvPCMkuxp4t5yZ3w8A3zyA6iFEOKbel9ZJn2BQSaPaWi
 u1CadnbqO9AYdBZRWl4HVa01wUK/4LYHYtduLpXcx46QESeD9vH+bVTwyxuWUTShOpYQkcZNx4z
 sQ9i4WTSS0ICstM/gPg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16a895 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gu6fZOg2AAAA:8 a=NEAV23lmAAAA:8
 a=1VxDqnHFAAAA:8 a=yBYpec10AAAA:8 a=k-42gJp3AAAA:8 a=p-LfKV-GAAAA:8
 a=KKAkSRfTAAAA:8 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=8AirrxEcAAAA:8
 a=hD80L64hAAAA:8 a=4UEkeVQeE9TfWKz0HHYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=2RSlZUUhi9gRBrsHwhhZ:22 a=aZ5uHUMKh6B-zo3GvD48:22
 a=zbxmTX4fiVD2UiCe4Dha:22 a=uCSXFHLys93vLW5PjgO_:22 a=97BuGM4RKn6GwmfqMd6i:22
 a=cvBusfyB2V15izCimMoJ:22 a=AKGiAy9iJ-JzxKVHQNES:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds U-Boot support for the Qualcomm IPQ9650 SoC

This series enables:
- Clock control via GCC
- Pin multiplexing via TLMM
- eMMC boot support via SDHCI
- Serial console via GENI UART

The relevant DT files are available in linux-next [1].

Testing:
- Successfully boots to U-Boot prompt on IPQ9650 RDP488 board
- Serial console functional at 115200 baud
- eMMC detection and read/write operations verified

1 - https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/arch/arm64/boot/dts/qcom/ipq9650.dtsi
    https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/arch/arm64/boot/dts/qcom/ipq9650-rdp488.dts
    https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/include/dt-bindings/clock/qcom,ipq9650-gcc.h
    https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/include/dt-bindings/reset/qcom,ipq9650-gcc.h

Signed-off-by: Badhrinath S <badhrinath.s@oss.qualcomm.com>
---
Changes in v2:
- Fix SPDX license identifiers to GPL-2.0-only across multiple patches
- Address review comment from Ferass
- Link to v1 https://lore.kernel.org/u-boot/20260605094801.4130128-1-badhrinath.s@oss.qualcomm.com/

Changes in v3:
- Removed the sdhc node from this patch as requested. The SDHC-related changes will be upstreamed
  separately by the kernel team.
- For the defconfigs, the common IPQ settings have been moved to qcom_ipqdefconfig, while
  qcom_ipq9650_mmc_defconfig contains only board-specific options.
- Link to v2 https://lore.kernel.org/u-boot/20260610053655.2825589-1-badhrinath.s@oss.qualcomm.com/

Changes in v4:
- Renamed qcom_ipqdefconfig to qcom_ipq.config
- Removed optional DEBUG_UART configs
- Link to v3 https://lore.kernel.org/u-boot/20260716062318.4121929-1-badhrina@qti.qualcomm.com/

Changes in v5:
- Replaced deprecated GATE_CLK with GATE_CLK_POLLED in clock driver
- Return qcom_gate_clk_en() result directly in ipq9650_enable()
- Link to v4 https://marc.info/?l=u-boot&m=178471712422519&w=2

no changes in v6, just respin

Changes in V7:
- Rebased to latest top of tree

Changes in V8:
- Updated clock driver
- Link to V7 https://lore.kernel.org/u-boot/20261009122736.1185878-1-badhrinath.s@oss.qualcomm.com/

Changes in v9:
- Carry Reviewed-by from v8 for pinctrl and defconfig patches
- Remove deprecated GATE_CLK, use GATE_CLK_POLLED
- Link to v8: https://lore.kernel.org/u-boot/20261105095821.3009544-1-badhrinath.s@oss.qualcomm.com/

Changes in v10:
- Drop configs/qcom_ipq.config fragment, reuse the existing qcom_defconfig instead
- Fix trailing blank lines in defconfig files
- Carry Reviewed-by from v9 for clock driver
- Ran CI via throwaway PR: https://github.com/u-boot/u-boot/pull/1097/checks
- Link to v9: https://lore.kernel.org/u-boot/20261106-ipq9650-v8-v9-0-23d8919e881f@oss.qualcomm.com/

To: Sumit Garg <sumit.garg@kernel.org>
To: u-boot@lists.u-boot-project.org
To: u-boot-qcom@groups.io
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Lukasz Majewski <lukma@nabladev.com>
Cc: Casey Connolly <casey.connolly@linaro.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Badhrinath S <badhrinath.s@oss.qualcomm.com>
Cc: Vitalii Skorkin <nikroks@mainlining.org>
Cc: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Johan Jonker <jbx6244@gmail.com>
Cc: Erikas Bitovtas <xerikasxx@gmail.com>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Jaehoon Chung <jh80.chung@samsung.com>

---
Badhrinath S (3):
      clk: qcom: Add initial Clock driver for ipq9650
      pinctrl: qcom: Add ipq9650 pinctrl driver
      configs: Add defconfig for ipq9650 RDP488

 configs/qcom_ipq9650_mmc_defconfig     |  15 ++
 drivers/clk/qcom/Kconfig               |   8 +
 drivers/clk/qcom/Makefile              |   1 +
 drivers/clk/qcom/clock-ipq9650.c       | 150 ++++++++++++
 drivers/pinctrl/qcom/Kconfig           |   8 +
 drivers/pinctrl/qcom/Makefile          |   1 +
 drivers/pinctrl/qcom/pinctrl-ipq9650.c | 430 +++++++++++++++++++++++++++++++++
 7 files changed, 613 insertions(+)
---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
change-id: 20261106-ipq9650-v8-f0d54d4cade5

Best regards,
--  
Badhrinath S <badhrinath.s@oss.qualcomm.com>

