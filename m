Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FDE606A338
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vVeKjs78;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFndwCqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MKWkTpPv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3309940ED4;
	Wed, 16 Dec 2026 12:18:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e7aU-G8C-dQV; Wed, 16 Dec 2026 12:18:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 671A140ED8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423524;
	b=DypAnuJZlHRC1xTypkfAa0GWoUAXtU6GEFkTEWqJoqyGxY9yqMCncwwHT2hfuWhLqgNQ
	 ACImYq79Ef5RNMydG5zpD7Rr39lP4AOFIo7x/Hq2QOxH95kT7eOAoBAR+PXBQ7COsyZmu
	 KxvvPKALkrvXHiUvaJQIz1JeKA5rDveekFB/lyRb6IpNYSISVdGREyz2dW0ESLQVBVZUo
	 BSHw7KsuigEYWU2w/1vj2qgKtis6cBWGItPThfOqTjATrAxzOlvO31jqCZ7c3e1yBUdSD
	 5uyGymoKne1RcpVr5ajUuxuUf/wK2js5Zq5dSXdGDtsUksnul/oTDLRGMrWoQcXW5Xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=;
	b=F6uRck1Ny72qc9gG5GMdHfk0JF1ZazUJp0u4Ctgrqsy6ip5lSzh2sUNwSnW7QC7qdQ3M
	 XBk7l3qf+NTsUEiSnRxPSNlVAy2HqsJq8HjSEWMzY757QTlofyaxSSc/0N1L7pYP2BRLw
	 XG/0sOAMFfLu3vm5/74fwm6S7SvbX8cqEk5G7E9YHvxha4sKIVWdBUenNIfr1ID3rHFvh
	 dGwdtMpbVOREdx5YrvJcS4HBGIM0aBrIEpZYyaUq7xPCS1C2TwJ2Yp54TRo1QQdc27GHS
	 B6SmNtcH/sONuHcRu9+8CWkPcIi+fD66NDwVBFThm41ZdnuLNVSuaQ8vR2jBc2VediQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423524;
	bh=XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vVeKjs78TEqpBms416jJ3lREsJ0PbCtLavvnmdjm1DDpHuj6uVtAK47E+ObxmkSiz
	 LmWEAVQUP+xoUGs4BUedFx+IVEOs4VJyEmPVPQSsC+X9sHpG0lJRxRN9UOsScUINyQ
	 SCGBK1SKiZInLPzmRiQX2cyW9np7wZ0SaNr7qi3gz3npd5lqVcK7bH1Kj0gk8ZZ9Mj
	 WyrUguMKbITy8yFNvZ9Kf/XzfGglUD6nCG+e2PDe9qBhEzGS8a9atetFon0wwEvi6a
	 M9WfDTGNsJYZViAACqn0l322SKYWY0/+3EV6ww4Jo6ei9wTQwKaAmz+qd6kGEicqk6
	 tY+6mgzjfbUYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 671A140ED8;
	Wed, 16 Dec 2026 12:18:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A88C21A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9A69960880
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lz-bvXkl_vsc for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:18:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 905B560671
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFndwCqE; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MKWkTpPv
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 905B560671
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:40 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb6mc2935476
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=; b=ZFndwCqEPF3VxNal
 hQi4g8L4S/1la0awvldV8yhbhrrayxpQflLzZtCxFpemby48eXLve1YXY01N520a
 MwcdKaK+pNuZkRkX2GwMLM07T0ELY2ewUn8iwzE+x8XG8tKvHLleSb2zlbCoPZ38
 EYwgbz/ope2s7NDM7awCfrnhroUQN/dfW6O/unwHrxTonQDCrJb/CIbX/rS8fg+L
 ONVwe5sDxQ5FL2kn2FXUzUKW11f23UU5mo0+SvYBWE5ivcwmiPWx/JORWWCSErcC
 ZuQv1KykbYREjtEGm8ZrkP0VYZIF9in3Y0ovdXDt0G4WYegk9RuiDxc4F/kaRJK8
 e0EAFw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gtgx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b4ca90ed93so1961609a91.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423519; x=1798028319;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=;
 b=MKWkTpPv1NLz+VygmzSV7+I4SHTseJ2wF8thSChjZgfxj0DoUsDk4xSWISqZJ+/EfP
 gEywMNYza4JiyZI9BbmDKxLboCyztD/EudrEoAJ132wLANrv/5M7xta5dS/nSbKfTxjz
 NBM+eC6LWlpgpNpUNr8yK9gPoK53rh4DXlcrB2ExgoYGE72J2syXnJzUpWsiVNZ8Tp0K
 cYjJM27HHhl0yeIrIdjRTV07LyRo/18UsC8c63s8ynOqbst1z0choS3kLnt3G0L+Jy84
 PAkcQxWw7tb6lkWUKUVUDIYWGNgPJQyouaLqfk1MWYPIVPilKGh1Yy0kulMUTYaAyXAk
 KWkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423519; x=1798028319;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XXnFpdfvWkQvcKwo5YSTs+5/FtmTcwKQmM2h/yUIptc=;
 b=qbcRVT3zHNCtU4TMWkLgBD/bT7Vif4bvWRPTk9wO0aUuN6qNMKsNeooIxqzutRMiRn
 kzdNaiwg9nH8TUhCSBbD3yRYvkZqUX6mRO5wD0sX9bIWM3wl2Es+05uD7yndHDp+wymi
 uHafUCZrJlcXi+y50FyiqWzOLwjgLJBjeGZLY52X/SKy46vHsYuuiaaZlaHhLBcnY4RW
 VyU+8nyQcd62wSFu3tJoCI71oy/6PxCrdRndB5o5XnBTyG4UAZ+zbA00foEUx/w6/6Bo
 wdUcxppQFebYGT/8ZxOLIgujAfnZJcVMRd7L0E9qMJEIK2v+RxLaNyUE7BajIE9aWKWE
 kFiw==
X-Forwarded-Encrypted: i=1;
 AL+hErFiAB1yY1PA8qw5IQRn5Wy/h0S5QXASAL+dJFdS1XLS6tViFc6zIP2QakkLx3meqRBmOonjK9I=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH6NcpYFVg2CL0SJOHIBxLpiOip48Ljr7VhpC1wvJ7cPbGwNUDr
 1RzXpwiS361h+of+LhIcvKJi86fLfrdd6H5AQJTRSs9n4m7OAgVxDbQBPKiLGvWSb1IrvM8BsS2
 sNjGpMTFkA4Zm6RUKw8yPM55X6DaBJ0Y6K2wrhwTULEaDxb0vWHlG30iMF2qNg7xsNcYAqqY=
X-Gm-Gg: AZFdTZcysq7rn4JD3lc0xb9QiuKm0IPDvUpc/j4rbUC9Zor4enMEoM/su5EiBdeBvfG
 67gFSJUa53CMAkIIpTRWEPhO4X7m6FTCf6tGE7ou8ek5sIqEaiA4yjDT05c5TJBtHk+b6PvTCd8
 QZCE075+ZvuAmnTAnxAwfcAGEp3KeTn1U2MTMs7t2+06WQ2HJwIqtAdnVx+lORUcfcc6rgPzh1C
 3xWrRNOAzUjqIlsZUOt//090d1Kf0OJ0QmF6yu7xl91RUkpAush8sPnLSAUDLHN8cEjnE63Yq7b
 4z0YSO+ykxjmyR8VAFYCtLOECunONx8GlGBUfIT01CWXPMYNM/Y3XopvLk2CPN4tzlZtK0fUAQP
 i3UaMnJHX5VOegomJD6Utzyy02HvUoD+CZD9tkOxlApEeQNdhB621W/hiIVbphZWWE2GFsGM+i1
 sicWah9CmiGEtzwDID/K/8M/I5Ya61h4S4efMSWBC++uCgdShGU5XNFLQ6SfgL1Rw8z2tFlX9MH
 YQGcH9YYqeNlDg=
X-Received: by 2002:a17:90b:1649:b0:3b7:e593:f98a with SMTP id
 98e67ed59e1d1-3b94ca4183amr1876459a91.57.1797423518747; 
 Wed, 16 Dec 2026 04:18:38 -0800 (PST)
X-Received: by 2002:a17:90b:1649:b0:3b7:e593:f98a with SMTP id
 98e67ed59e1d1-3b94ca4183amr1876417a91.57.1797423518226; 
 Wed, 16 Dec 2026 04:18:38 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm1845012a91.14.2026.12.16.04.18.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:18:37 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:47:54 +0530
Subject: [PATCH v6 7/7] doc: fastboot: Document block device selection syntax
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb_gpt-v6-7-d13d53e8806b@oss.qualcomm.com>
References: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
In-Reply-To: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423470; l=4264;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=jxY1Nh90vF3TuuBsNE3anLWdUT3mmZO/SnjMB0fjCvs=;
 b=mEd//CCRHxBMjGvc7ACYRuaSziZc30fPemA/bZnov3II4Ys1REHUHgtQA2FwxWRpIxtN5cN4k
 Ca9rfHY8YiuBEAi4CnbdEOatMlPLPXqI6wCZ4qLfMcSVjjCYhinHxSi
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22819f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=Wbz6-y2k-5iVeM-TiKsA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: ZvoCyomcymNBW_X1Hv8f_S_0_nrjmttI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX0oFWnlgauAXZ
 lsgtYuFrrfDX9mZhqxt/MsmKMlPmQAGZQkOYgt45+RLlYpkDmlOw8exfDPIjM+xc8SGH3HejFXW
 W3qLC8ThdiSSj1P7JHdiQ3MjvgXKysM=
X-Proofpoint-ORIG-GUID: ZvoCyomcymNBW_X1Hv8f_S_0_nrjmttI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX7S4lLU79TDTl
 IGTkQ3d/aCw/NgAaDVRE4ixEOV1J4UAhC4t24KUCAYi6CF6TzutjGxKWcOQlamR21nC66rOZyH4
 q7rCH7uP9D0Rz/YdkFeT7MGva5IfaeK+xU+VfEB18Z6h9AgOxZiW8rw+enyzwHImWXEug+MLP4v
 0gfs9WfyziKbPIhhl6qtXhmyfANhidRf5gi9DQ+fIrR3zbazJJuDFaMYhTb8WVSylN+PvOblbnV
 Q9hYfSXEPl7EM6vsmmBCfx/iBzo3QRvvQsl3oOieqozJPbjPTigBU1awI9pvpcTV4OwUI1xUSuY
 hLSXwskMBzmKOz7JxbjN1dvmySn+zqMqB0XiZqIyJWQroFaJS6oTXhaQpf9KaxYduFXMt8VBl3L
 jRxc1O2/IntwNPIwr6gmCsiBY2u//bbh0cmw4GBHyJNl46PLxHYts8FGrNLcQl5q3nWwnIh/+nD
 iRsBxet+y8oH3MGLhQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160048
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

