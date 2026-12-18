Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE169606A32C
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 05:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jEIqWSbk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5FmnKUH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpdd1BGm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87A8C410A5;
	Fri, 18 Dec 2026 05:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 16vP3F1c9Bu0; Fri, 18 Dec 2026 05:55:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAC964107D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797573352;
	b=jBe2NnAyXjfhzhRyTuffnoCSisx8cyijvwPymPzC0pKH/i2jq55y3qWpuaMQ6AN7L2zB
	 Rhg4U8GV9L5K+a2HdAy2txpMr343uf378XwvkVdc9eI7qjXbb5M1Ee+6os2BJH23aYjbp
	 i8Pou/Uj8a6SMbNLKeN8MjRUJRenipYJ2uwJz2+sizsi8PTGmQHGT6i0Jtp3HXh6Ix4b7
	 CgpWN7eaYp2HM9AJtnvnB+NCXzmTxOPNbVV6Yp4Uk3CRCbJHNhfuvg8nhmXLST8lNeheT
	 WVvcsRISj+t5k6133myJzpcw/igsjIaVRVsM5cXjvR5KglWec09yK7RpOAgTWtVp7LA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797573352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nHU7/TemnJVmrfXOhJQ4nZbHfSvmkHWgpkLu9YAATRM=;
	b=i1xsBJWKdPQc3H8c6/L4R/f2QJstVAEY0TOTcZeDfiHV48rnSuhfjQanLPflBVmuRpQC
	 mkU138jVKvBD1iIUQ9tXHf/qMx8X44tdGhFCqIm3QUb0ifUlLVM/hbTgu306x9S8lsuiD
	 pY4YPFuonnd3kWL0kWzYMqiBFdUntIubg69ZVb/u8mqSbfu1kx7t2qyUGKD9QQkvCnqdE
	 thGB8HTJACHAWCq+fdmyjNtyRr2RVfn9AUabb4jS0lKcZytOAjUj6w98pu46RSs2N1EJI
	 yAMgQJe2vfhD+gzt4nEzivPlKA/I0a5BppxlPV3R11lwUQMwWGDeoQ4DULqNlmfjV8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797573352;
	bh=nHU7/TemnJVmrfXOhJQ4nZbHfSvmkHWgpkLu9YAATRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jEIqWSbkayKju2lYhD+pLxy0zPZUAWjtti/uumg5v08+ZSMqm0CWZKQYT+s8Sp5wn
	 iU2vj+QbruBBVzsSQY+ZTg3lJO45unZOab585/2j8/fWyt7fRx2vzlnOciq6iJ4wal
	 3Mj/kCwAdLOva2HC2uNJ0SfvjaLmK436Jmi2ai/4P1WdRj4/yiCx10/A4YOuhAbnqz
	 yR2xHw/ZZlbtRXTXwhDmBT3DvW6JwuRlCcsE5eFZbP6J7fZUagfwT/kJWxzOJY6fab
	 r3GMfZw7kA071nr3wZDPBX6qOiNtqQpYVTwFsMzBhVwPBXrNws/Xy2UQeTtrHMHrOt
	 3knpuhyTHWCKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAC964107D;
	Fri, 18 Dec 2026 05:55:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE3BD2A8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C069C60FA5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l_z8OtzR74S3 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 05:55:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93BC560B56
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=vandhiadevan.karunamoorthy@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5FmnKUH; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hpdd1BGm
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 93BC560B56
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:48 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3cHfr2106984
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nHU7/TemnJVmrfXOhJQ4nZbHfSvmkHWgpkLu9YAATRM=; b=O5FmnKUH2pKGKw/A
 8MtscsstxvP6hE5PTlF5eM30X5DU9QD6naI1wfq0xjt71dPZXvZyURoIduCBkLHA
 nhQ9ny4V/p6fV7B7lICaENgTSBBny9V7G/z66Ad/v6AZir5TdBGwRQrCYtNb3tCz
 ld7jDqVci9RGrXHuTKcjf51FvWhvQud2BSNQo3gUMvob1PBp7ip67atHCObeBwu6
 134Cr98jZH0NgERGlEedqk7/tvEH6PyETcneq09zQUpSy+3dbERVY+EczJwe4hH6
 /MueH1xNHib2XdfMArXBT11z1c+scWz99OtCuae4CjUz/hXOApAjmy0D4TVe9/KR
 L6T9Yg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8822h5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b958aea9f9so398977a91.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 21:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797573346; x=1798178146;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nHU7/TemnJVmrfXOhJQ4nZbHfSvmkHWgpkLu9YAATRM=;
 b=hpdd1BGmYMqLCDGMelzi13Xcm2A/avWhRDK/3Tj6eInQhAo+UfXkF3Vn7FJDfMrkgV
 Sswx5mGj/YAW9i0p67v3iwq/XHr7UoSWNxbxTqWrbhZeoP26LYOIss6NCAOAaVoLervE
 rBgI67S5WnRps6nLrTVt41+/lBu94WPZwqrjJiyKTAJ4ADhT2+gz1781X5/g3qohRkF1
 oEGIjU/6+xdqLf3ZzxhqvOe83tLuOs/14GZq1jDvGIwtukbQQhCBu0lb2W4HcajqjuAA
 RM2oHIsgPy8G1hB8M73X/UBFcBC7eRCttNBgUl/4H1mZHycxS4drjZZhkgH/6RzIuiyW
 0t/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797573346; x=1798178146;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nHU7/TemnJVmrfXOhJQ4nZbHfSvmkHWgpkLu9YAATRM=;
 b=bbgVxiMMHwRPtC/wp8bcyaqAfrPRlrpm16GwmarKBcWRQkrwC+JQ0SM3riUkYN1oGt
 lAov491mw5i0a70J0rsoaTmMgvwZA6UxSNNFmTelIi9E56TlRmQwrg9u+CwZYmeVKX7c
 1/0v6M1y+9Ma/5Xa4Gr3twrlFEGrqPYM+O8imvnTKNWDmzyJTQoAhvEMALj/FxRs2w5g
 z5zBm5JH7F74XyDnOVrnDTIYybtLeTu+tbx9SQw+TPGFvryIoHq+EoXlOCtQDSi4GgWA
 rdRjMtq13sb46YTJzarK4PiYlEVNNKEq0JQbjwCXuDQaceZsRThw9KWmu6Ls67WyMM1r
 JMFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGAVT4VD85Yo9wTSuMT/nK817+MDHXv8xRRq+gnNObkg7byKvUhGUeb7YxqACSKNiXvbdE/tP8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEBEEtGQGV7WWG0ZDPgJ5HWF9DSoNs1VQkmsUrU51e1nBGh1j9p
 wwXwSXT2VgNc3kI8C29WO0iRcsaUW4XoQDyJCrBSlSZ4KkJ6OMX4/94gqq3foCpYVtOboDBUbph
 apJJUoj/VfUB0d1w/iMdalw1amFTIjvygjatlPGj8BaDigGLUPvz3EiAQkS5hszYa5qlNWsw=
X-Gm-Gg: AZFdTZdw9VuHzqrp6ztLmtbnLhP/euzucQBrpV/Vo2uXf8gjCpyhLMxrrsFDOWj67E1
 Yqg74vZlplXgu5GvYu6PLoKkP0Qh2yCmQ5Xtk1Qov9GR7ycI8LelZtDQaI1TwPA/CIe6GBaq35f
 cjmUEU2giYn4hdbNFfv9l2ujTJJ0gfWuy1eDYS0OMDLq8JoODwV/mKJ4w7/WAGBR18fzRActwl1
 fOImc69be+EPhzjaA7eyBLvlzeu2CnSFCnfAp3psIJvFSc63P18ZfmfAvBgphwpTlOtHWyFhJSU
 yMrHWs0QwTMAjYZk6aQw9opX096vcfGBMD6ejV3dxFRlKkC6w86EN+Lw91Ktrr8z5Ie3HYxYeP3
 xvDGZj29uTYMcRp3qvRioB6zPHLf6vQk4hLie9YIjZvAkGGUE0l7zAsCRyBmYNfRvfrOosUjXpk
 64LDcIg23/OWfm0WSStdVNM9EBh1UlWFgVNPnst5MowT9HXGKhN8qPJlRYsPzJWgbDVVrwXaItG
 s4FH9hzKxIpuvSU9IBMRr8XX/c=
X-Received: by 2002:a17:90b:3e8b:b0:3b5:9101:4e4d with SMTP id
 98e67ed59e1d1-3b95e5f818emr4014674a91.50.1797573345718; 
 Thu, 17 Dec 2026 21:55:45 -0800 (PST)
X-Received: by 2002:a17:90b:3e8b:b0:3b5:9101:4e4d with SMTP id
 98e67ed59e1d1-3b95e5f818emr4014653a91.50.1797573345269; 
 Thu, 17 Dec 2026 21:55:45 -0800 (PST)
Received: from hu-vkarunam-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a59c3esm87496785ad.35.2026.12.17.21.55.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 21:55:44 -0800 (PST)
From: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:25:36 +0530
Subject: [PATCH 1/3] qcom: ipq9574: keep the environment in the APPSBLENV
 partition
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-ipq9574-mmc-bootstd-v1-1-c19a0aea5136@oss.qualcomm.com>
References: <20261218-ipq9574-mmc-bootstd-v1-0-c19a0aea5136@oss.qualcomm.com>
In-Reply-To: <20261218-ipq9574-mmc-bootstd-v1-0-c19a0aea5136@oss.qualcomm.com>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797573337; l=1237;
 i=vandhiadevan.karunamoorthy@oss.qualcomm.com; s=20260817;
 h=from:subject:message-id; bh=s0r9qHbcVe63es32QsagQkx2PxqbSAjsecNj922j/KM=;
 b=43Zu4zDZI6oBOeNGUxACQ0/fgWzUarjv/yxHhTHpq+arH2UMZC3YAW2LYBCTc7qo+48IHPMNa
 8qerzfChtpjBZdtnwXZcS1O3Xo9v5CQMBmkK5b3/DZzdAILzyXqH1bf
X-Developer-Key: i=vandhiadevan.karunamoorthy@oss.qualcomm.com; a=ed25519;
 pk=2EVV7DmKqYX4wxSlXPB5QBt44JjomLlz/wTW2AL4H6I=
X-Proofpoint-ORIG-GUID: oIwtsvfXe0NW5hZGHwWpcN2AjalF59xA
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24cae2 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=LQsC28qThwLV8tn3YB4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXzUkS3XUCbph5
 Qxt1+aQpabIstLoFC2H8gJpghfb5wsy21WlofKKPPc/cVUvZlMiF2+pXp9wvCJyNccBqmB/3kYV
 T9JmYUGRRAdgedkG+u8SCTJpEKrv93+ZEYD/xm7zIAuAKTII9XZy3KVw3vSqYuiuKEWL5BGyRGD
 PXgOkfMNp/h/57Dw/HwQ1h5VL0aWiqWWWUdeLIrgh79QYvq72d5Z/dz7wlWmsJKC2O/5LiYq11Y
 qmZFBSC2uhaE37kO2/GeQW71pFrh9wQBaMRwnmmNygna0wk7Gxlrc7W5htDMbYtPFeFHJlcEa9L
 ervZ1FKJc/HwZ1N8nwICWRwxRXPDmxS7F8Xu7vJCyhBEkAZkKr/9SEb0527iIl9N/1m/T5cROrD
 4h2D0VXgp/zt3sPVVp+zantsKH9qrhdvTZemq3jWeXYEOCJBQQPvwPg0QqYfx5VFRWwYWA1vB/K
 r+/HPNVMbf8Qm9G4+Gg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX85UE0+DMMGHY
 QsoCVgiK/2E7UGONWITFH0Z6rgo7tz60lusoIcMu1a9rbO6+5A3dZpXmES+j7QZlKWBxuIyqb1z
 RZOfuagTcnwU+McCz8kstNcrq9FjalM=
X-Proofpoint-GUID: oIwtsvfXe0NW5hZGHwWpcN2AjalF59xA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023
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

The eMMC defconfig stores the environment with CONFIG_ENV_OFFSET=0, the
start of the device where the protective MBR and the primary GPT are
located. Saving the environment would therefore overwrite the partition
table.

Boards using this defconfig have a GPT with a dedicated 0:APPSBLENV
partition, sized for CONFIG_ENV_SIZE. Select it by name through the
software partition option, so that the environment is loaded from and
saved to that partition wherever it is placed. CONFIG_ENV_OFFSET stays
defined as the value the environment code uses when that partition is
not found.

Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
---
 configs/qcom_ipq9574_mmc_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/qcom_ipq9574_mmc_defconfig b/configs/qcom_ipq9574_mmc_defconfig
index 429a17755d7..b7a20e7e1b9 100644
--- a/configs/qcom_ipq9574_mmc_defconfig
+++ b/configs/qcom_ipq9574_mmc_defconfig
@@ -25,6 +25,8 @@ CONFIG_HUSH_PARSER=y
 CONFIG_CMD_MMC=y
 CONFIG_CMD_PART=y
 CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_MMC_USE_SW_PARTITION=y
+CONFIG_ENV_MMC_SW_PARTITION="0:APPSBLENV"
 CONFIG_CLK=y
 CONFIG_CLK_QCOM_IPQ9574=y
 CONFIG_MSM_GPIO=y

-- 
2.34.1

