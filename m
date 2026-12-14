Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E487B606A6A4
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sjHmpJLq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HnuSW/Jk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2ZLQMPn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B1511606EE;
	Mon, 14 Dec 2026 11:15:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uX7YcxGRux-b; Mon, 14 Dec 2026 11:15:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C417B606E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797246945;
	b=DLdWKRd3ICSMuAh2rfLiP+DHx9S2uqSNdy9+K8/SaLDf2nNd9fiXfCgSJ7rHOwYb0tbt
	 cW7+qYzgz9OWKWSR7TY65sHkdEWT8tYJpKdRk1Oh9U3C0YisKBxbTlZEPUff5R2ULQfm+
	 x7fkXOPSK6eAgYGVEz6KhpUXSEuLsgXBFu4xQc51wc+7C4bkUPisLh0h6QFEPmLUylUHp
	 WAjuK6Uob7K4uYq/EOy9iFRqQ8lc8TH0evqd5b/32X2MYnKD9rjkjWfT/ycfJBPoUhOQ1
	 ShBUstUfkjsuXv0EfNv1p8UYwc2umnzCL/nrqRKN7r0pF+/otCtzx9nACtzMLL0Y0zA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246945;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nVzQWt+6Spw5rc87I9Uto0Pxl64X2VycjWOZhqyn0SQ=;
	b=h8l6SFakZvkbKvBiMy/vj+xSvSxK3QkmMYSNUAg8t+LTcYrp9xrhonLwxpxNlt4N/EB9
	 Xf2Xq3IlR+H1gQgNQj8LlJdP9FJwnWeEDcCGsjEaefQ0UCHXgZM4sv6+/wCezohJa2FgC
	 wEACZMpCo5pjboqXjz5BU4Qz7j34Y3gJo0vNAKuI79kTK4PCfZYFdvs/C71Kqv05+ifjw
	 h19XI19eKPph9MYPM6O7KJg53PBB9W9pqhuZcl21xIiv94XZNeBUci0VR6H/yeEWHQuLm
	 vhmj4TG7gawD6Vz03Hf8Da6/M9bCtwdmq1EYdjpv32fjacixl7R1B25D4LTPQQEKiFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797246945;
	bh=nVzQWt+6Spw5rc87I9Uto0Pxl64X2VycjWOZhqyn0SQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sjHmpJLqDeJqXCyvfime21ozAaLI0tHKjVN6DD40QdLQPOB/aH78s41R1lM6iYPgD
	 vLrHxr6X5xakEJzzxbPDLgrfpXNRfatU1sfcpP2L8wu3+4mWvGGvu5k2cgRVvSmJvu
	 K+REizjnWF7f2OzFdOBI+JwMVs9NzmWYTsuAutaLQlmj1JpZbtDUfdJnif741Ai8GX
	 5rHSJ4UYV87v1ViutcP9DcgUoGpDMX8oGLx4bM+/hd0TCXRjqehuizlwnEonSjTujV
	 SH9tIFMLKj0T/pjLt5ZjzYEhw7y/fTGF69GhYmTOPRcSSTFW3hhxKqQtVVouE9TDEt
	 rSxQkZFcZ57hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C417B606E0;
	Mon, 14 Dec 2026 11:15:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 96E46111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 88665406DD
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zVfdn57secBp for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:15:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 32CD2406AC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=HnuSW/Jk; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=N2ZLQMPn
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 32CD2406AC
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:41 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEAn42L3280913
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nVzQWt+6Spw5rc87I9Uto0Pxl64X2VycjWOZhqyn0SQ=; b=HnuSW/JkrzUyMjlt
 XMJ4tBzh04jP/zSGcxpcyG1fjGt/kkcItE9B92en9D2rQBwC+IVOOkk9XmRYeZMO
 /0WCOy8ISqtYZgcX1LzT7I4dhS5vckdMIkVgbZFbjBM4Zg7f2x5GEM/TCvRav2Gp
 xfGjJdi6g7QIARpXvC/qeI2izU+WMMdaG2RcgCu04DZvQhO40odbi3mwKFhQ6piZ
 /0r9LzdMEEmu0rB52Ost37On6lvffoansUjPO2TXHqArbTRVfsVTjMRHwMLA2DxA
 8Q8KawJzgUJyAJyNooVV1CWfeT62dmo88au/4Q0MXxSHI6ixUSbX4PSwJBM54TBy
 qiCoqQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr32a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:40 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55f803d850aso20229391cf.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246940; x=1797851740;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nVzQWt+6Spw5rc87I9Uto0Pxl64X2VycjWOZhqyn0SQ=;
 b=N2ZLQMPnEf8tp5TxHUT13/C0Rl9K7XWGBILjBGm++SxI8fHo6BEaZ5Ueav7eHa8EiZ
 lMHsOJaW/Pe6A8nlUsMOS+d3zMKJws+Ccel/SzpLeSGadZZ3skmXSSjpgFO/bEGQVeg1
 j36h2iJjDp2TPxSfL3X/sXAwePqpwJmmsZciigYrYMipzBAA0xRHqJPyl9GIHVKtb0Tm
 Wo+8NLcaUshNakWMRXNIfNEseFXr4/ZYkb9KeLw8vaxoz6TzE+4U+HE6q4NGRPaB2n9O
 6lLTmSKkivGsmKWjyfPpoFqsK+cTzOmNlxfpdlFpOL1s7MBBNAReNa5k0R5GRHrUyqlx
 CDGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246940; x=1797851740;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nVzQWt+6Spw5rc87I9Uto0Pxl64X2VycjWOZhqyn0SQ=;
 b=f4sPlEisVrTzo8YY3wi29qgBLtCzGg8GWx+7hxkGJSeFlyaAK+JQBxV2FgifrKxWkN
 8m7SD7izCQ52M1JRwOSkb8y3YKHmIcrtPN9OAD+UO7kn43DF2rXt4qWszIwu3VeRGldS
 fCGuWT3Yo3/dLCXhIFerBlse4+R+3Dy/0AFYsLrpqqVXISYI/+1WGidFOY3cC0/YIjLT
 ChN61Rhr12YgZc+Dk3KvsFmAClRDvvQE4PEwhw9pmOQNOx74sLHgr+NnpebYzvnXn39p
 e0fXMDVZbWISAuXlC3Rn4sdttx1yhErqK8tunbmXoPydq+5kTzfAExndE/OiQ6Z9Hvu1
 D0Ww==
X-Forwarded-Encrypted: i=1;
 AL+hErG72NHbmc9FQnqkhIZBYPx9zY88mlZy8O+1cBEPaEs2c0+hxn+v/mRpDmYtpvhjoSY5UkKYABk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+HA2Jh4PtV5Cduq+pKnyUTaoSZlwx75lbkRNDx2UzpRlIj4l6c
 0vpH7cYn+CLy3FMAFlJTeOBlN9ze7mVbL7fcwBijVMVCKOBwfd5b08I+sUaysTiTqElI4sqD2RF
 a3JCb/ukUAZ+l9globBwI2gWviQ7tXCImrxvlditwhlz1V+Oq3xg1uDimQNxNMQYQxWhM7tU=
X-Gm-Gg: AZFdTZeTfyJMTYjKPqkFpB7jYOyFszBVJsePjQfZzOvs4BkvcUYn41BhaAAQ8VtivxB
 qu8TinM7IiG8DAVKhrgVXYiGVaHaMuoo3HPeg4nltO6y6go/4x1tqyu7V4ZnL68oLzyzqJ0o4Kv
 qyDiIkOHQLNjPk0zsF0fW8ibevbxKTy4J3P5yXm+W1CIN4Vw8oesXYF3tmU2UjHeYNR4vcMDzwt
 jSjjViP+sCLotOyeT88JtwfErmNdKiKuS1hmZwbbzPKe5r/DOh4xHvoqGfDwGM7OH03Y3CWleFa
 /Gwi0iFNGd90byNJut1MU+06JIdBT7wnMsDuBO99KbcK7l3lXBtCeNNm+G+z+L0Zc2p4limpoa6
 Kc9bgCKZaqyjw7wk20Aj42hwxzc291QvW4qnE3tmRvSKguiem8Rv5ElOmfE+yfoQlwpbaoY5G6h
 xkkxX939UhjU50
X-Received: by 2002:ac8:760e:0:b0:55e:c53e:6b5b with SMTP id
 d75a77b69052e-55ec53e7163mr64089341cf.19.1797246939500; 
 Mon, 14 Dec 2026 03:15:39 -0800 (PST)
X-Received: by 2002:ac8:760e:0:b0:55e:c53e:6b5b with SMTP id
 d75a77b69052e-55ec53e7163mr64088881cf.19.1797246938836; 
 Mon, 14 Dec 2026 03:15:38 -0800 (PST)
Received: from [127.0.1.1] (93-159-22-70.cgnat.inetia.pl. [93.159.22.70])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6d35sm170181766b.52.2026.12.14.03.15.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:15:38 -0800 (PST)
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:15:29 +0100
Subject: [PATCH v3 1/6] mailbox: add the Qualcomm APCS IPC driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-qcom-rpm-glink-v3-1-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
In-Reply-To: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Biswapriyo Nath <nathbappai@gmail.com>,
 Stephan Gerhold <stephan.gerhold@linaro.org>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXwUzrblZLsr54
 E8ZhD63oq+2QyL3/N47kexquoQODtOWdN7boR3Ab5MHTTOAp1rzqb5+ZRnrPrBTx+u1BXyzsRYA
 SZDQ+diIvY5r43+LF9AI6K+DrHLcBjuUdqcrJnxNnDeuNW0hq2al2jEAWfYboSN1rlUbNOeCo/a
 AtXj2xvp9Q+oP19vgyFjs1+AuVp1PDbdrFjWxs599jl58Z5usr0zubrYTcpOyp1aDe9tfQa18CG
 dDyPSTYs7IaA23R47EzhfrfMW14ekK2JGzQrOR47gC2Ii0xvDM1nXpTv473LzAdaqKRx914XRSX
 WhQNvLLTByzt93of6VzMkooPHSDPNqIrtWryqlSAt052yLaMoc/LAdgeMeDZrbrDFdw2S5rZplT
 Aq+c3OdvfPD8qVLs17dMfvVOHO+XKUdMgrPV9Z0/TkZeCdcYwmLlDLnczL08KqeRDiTf66dCgg3
 RF32mvTJ2b/5VUWh+OA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fcfdc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=ySe+0nHqNG5yihRO1pIWsw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=9D0mPIKU8ckUToVstoAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: ujxnFF4YB5QIUObBeAKFbKUcn8ii4ZMd
X-Proofpoint-ORIG-GUID: ujxnFF4YB5QIUObBeAKFbKUcn8ii4ZMd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX5FjyqSulqdl9
 uniMp3+XjTqZ5te6itv6ISyILomPAjJMHrY4TUqoIMK1cAbQk8egtw/9PtiNkf+KKiFlOm3u1r8
 7fOItU8nmYjxqL136FkA1iVIO2AzImw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044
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

The APCS IPC register is a write-only doorbell with one bit per remote
processor. Add a mailbox driver for it, with the register offset per
compatible as in Linux: 8 for QCM2290 and the
qcom,msm8994-apcs-kpss-global fallback, 12 for the SDM845 APSS shared
block.

Tested-by: Biswapriyo Nath <nathbappai@gmail.com>
Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
---
 drivers/mailbox/Kconfig                 |  8 ++++
 drivers/mailbox/Makefile                |  1 +
 drivers/mailbox/qcom-apcs-ipc-mailbox.c | 68 +++++++++++++++++++++++++++++++++
 3 files changed, 77 insertions(+)

diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index 1d9e284cfd1..63d4d5d4ee9 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -38,6 +38,14 @@ config MPFS_MBOX
 	  Enable support for the mailboxes that provide a communication
 	  channel with the system controller integrated on PolarFire SoC.
 
+config QCOM_APCS_IPC
+	bool "Qualcomm APCS IPC mailbox"
+	depends on DM_MAILBOX && ARCH_SNAPDRAGON
+	help
+	  Enable the APCS IPC doorbell, which the application processors
+	  use to interrupt the RPM and the other remote processors on
+	  Qualcomm SoCs.
+
 config SANDBOX_MBOX
 	bool "Enable the sandbox mailbox test driver"
 	depends on DM_MAILBOX && SANDBOX
diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
index b3a36691497..7daf6eaba14 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -7,6 +7,7 @@ obj-$(CONFIG_$(PHASE_)DM_MAILBOX) += mailbox-uclass.o
 obj-$(CONFIG_APPLE_MBOX) += apple-mbox.o
 obj-$(CONFIG_IMX_MU_MBOX) += imx-mailbox.o
 obj-$(CONFIG_MPFS_MBOX) += mpfs-mbox.o
+obj-$(CONFIG_QCOM_APCS_IPC) += qcom-apcs-ipc-mailbox.o
 obj-$(CONFIG_SANDBOX_MBOX) += sandbox-mbox.o
 obj-$(CONFIG_SANDBOX_MBOX) += sandbox-mbox-test.o
 obj-$(CONFIG_STM32_IPCC) += stm32-ipcc.o
diff --git a/drivers/mailbox/qcom-apcs-ipc-mailbox.c b/drivers/mailbox/qcom-apcs-ipc-mailbox.c
new file mode 100644
index 00000000000..acff66a7403
--- /dev/null
+++ b/drivers/mailbox/qcom-apcs-ipc-mailbox.c
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm APCS IPC mailbox: a write-only doorbell register in the APCS
+ * global (or APSS shared) block, one bit per remote processor and channel.
+ *
+ * Based on the Linux qcom-apcs-ipc-mailbox driver:
+ * Copyright (c) 2017, Linaro Ltd
+ */
+
+#include <dm.h>
+#include <mailbox-uclass.h>
+#include <asm/io.h>
+#include <linux/bitops.h>
+
+struct qcom_apcs_ipc {
+	void __iomem *reg;
+};
+
+static int qcom_apcs_ipc_request(struct mbox_chan *chan)
+{
+	return chan->id < 32 ? 0 : -EINVAL;
+}
+
+static int qcom_apcs_ipc_send(struct mbox_chan *chan, const void *data)
+{
+	struct qcom_apcs_ipc *apcs = dev_get_priv(chan->dev);
+
+	writel(BIT(chan->id), apcs->reg);
+
+	return 0;
+}
+
+static int qcom_apcs_ipc_probe(struct udevice *dev)
+{
+	struct qcom_apcs_ipc *apcs = dev_get_priv(dev);
+	fdt_addr_t base;
+
+	base = dev_read_addr(dev);
+	if (base == FDT_ADDR_T_NONE)
+		return -EINVAL;
+
+	apcs->reg = (void __iomem *)(base + dev_get_driver_data(dev));
+
+	return 0;
+}
+
+static const struct mbox_ops qcom_apcs_ipc_ops = {
+	.request = qcom_apcs_ipc_request,
+	.send = qcom_apcs_ipc_send,
+};
+
+/* .data is the offset of the IPC register in the block */
+static const struct udevice_id qcom_apcs_ipc_ids[] = {
+	{ .compatible = "qcom,msm8994-apcs-kpss-global", .data = 8 },
+	{ .compatible = "qcom,qcm2290-apcs-hmss-global", .data = 8 },
+	{ .compatible = "qcom,sdm845-apss-shared", .data = 12 },
+	{ }
+};
+
+U_BOOT_DRIVER(qcom_apcs_ipc) = {
+	.name = "qcom_apcs_ipc",
+	.id = UCLASS_MAILBOX,
+	.of_match = qcom_apcs_ipc_ids,
+	.probe = qcom_apcs_ipc_probe,
+	.priv_auto = sizeof(struct qcom_apcs_ipc),
+	.ops = &qcom_apcs_ipc_ops,
+	.flags = DM_FLAG_DEFAULT_PD_CTRL_OFF,
+};

-- 
2.53.0

