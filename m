Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC64606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 03:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PhO3zqJ0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGpQLhM4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eycrkTxY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 22638810A2;
	Sat, 12 Dec 2026 03:57:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4oZpTqExb2br; Sat, 12 Dec 2026 03:57:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27BEB80FB3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797047849;
	b=r1LthQwVeFBzzOiyqoW5o6NhvA2FzYJuraM3gMXr4TBT3IC2sxbMsGS//3Yumf3unt5M
	 5piy5nMoVRykffEO8ZctiTrBpIdf9qOY+Oas87YYPGyTEhYcVcchXxKd94t8HtJ9HQLEF
	 IvZj1cPLltNrncoRjswF6g8Fh3QxELosUhX9sQBZ2C4EcI448YbqjTbfYSZrxUsAkxlQ4
	 wFzGzUSaQI7o9iRNvdFTKfWwV73Wo7C3Po+8HKGW+llXZkffYEtXM5JpkK2TGFmbCrw0o
	 8ZFhsQyFS7+WcLFk3N/Bgpuc5iYsmWIww2Yns61Xn1ykuFNDRvVEgPVjgK8d8JuO++w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797047849;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4JgZwEsv7buD1sT6DcPhA33gJxlqtwgHSgYX9p0DUKI=;
	b=dwhJZZQ4daPVE8NHMWdS8UH32HaoOOpKLitjiMmjqa0zoxlC7uOv/P+Ve98fVWvWkKhh
	 BTxNy+ssPrm5tHOG2RSj8lkJa3qQ39OTgNAo3EpVe8dSDb0WS58LgjkYX7+5g/E4Ivlcm
	 +g8DSjfZkvShPhzmGK0USbi1UBFo+z7mWg1EyvuIRo4bRCCSU4PopiGS2HtE4hd6y68+2
	 gkBEagvUJ4j5mmK9R3nHBZG5YkXosLnd92q4UclowEenZITZdFx6FvUhEnV7p4oMD6wkZ
	 2vzd5n11AnI07FdylUzba/NDndgqj4B458qrHMLQeibqeTjxKMke2bFfVFg/PiRuJLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGpQLhM4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eycrkTxY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797047849;
	bh=4JgZwEsv7buD1sT6DcPhA33gJxlqtwgHSgYX9p0DUKI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PhO3zqJ0WEknmYJN3Vfhojwqxg0egzTMSF8j666AZLzIr3L/C5/1BNV115RWPXp5V
	 uyPD83rWppoxLGJG9QGlGsUxzlIOCOILG/BiznGxFamppWHzJNvRufYc51qdjSFw9N
	 T3+vYrOTwF993waYEbXWZxWRr4d8mJbln8Ik+TLG17L+JMwTjS+KkiJVnpO0StbtSs
	 i76Tdn8NBhpiMqCtUPnjQHGDdbZqBYhkM2phLO/Kpxi+w1bPz05uCYkDZMTDs1adXr
	 of0yXaa7FB871fOOdAmnh68sguMgSP5nmJFMViYwIW561jqjpV3ZaNshfE9LVcRdEo
	 PMrVr6O4LcoLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27BEB80FB3;
	Sat, 12 Dec 2026 03:57:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B9675750
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9EE0B80FB3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aHu950QoM9ly for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:57:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6DC2C80FA6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=urvashi.sharma@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=OGpQLhM4; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eycrkTxY
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6DC2C80FA6
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:25 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC3YeN11859447
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=4JgZwEsv7buD1sT6DcPhA33gJxlqtwgHSgY
 X9p0DUKI=; b=OGpQLhM4c4iwE3A1L7bEdjf+TCa148Xctx0wNRcAunWz3DMyNty
 hyJ+ov+O5Jkb1CXsVItxPOhD7YVlNDVLBF4FaZucwIwnJme4W3148QhCUCIa2Jwc
 TI1zf37mcK83C24qOrRXJA/bPxcqqwQm7I/1Zo+mWcBNQKuqcsbSxzsep79Z7LU8
 Icbp6AnO32mPO/JXH1GF+6oTMo2XtGrA65CtlPYSObZr8QUVdTj8ab2APBsPuMTf
 3EH4VwZkyCO+6EZfLK0PurqEvHH3+tHjczDPHzDPb+Fn4IsqFwzA7h4FDTAinkMX
 zMvmxqCHT/H7QisVnKYb46a6aSl23Mu5iNQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgxg3g15v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:25 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1383723dfddso2387843c88.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797047845; x=1797652645;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4JgZwEsv7buD1sT6DcPhA33gJxlqtwgHSgYX9p0DUKI=;
 b=eycrkTxY29tdPv2hs6hVEVIXDM28l6cdkqd7TM1+zaNe5GpsO+nAzRzQGOztL0GnxF
 UtvPac7u9ZZ53smc5NCFfTNJGrDTXlF1WZBe56gPK29M7VMTx/uxjls/TJsrAI28fAeb
 PrSsTj4uOdzZ65uqN8h6DoTyS3fXGKet4hTdOCmtGSKiYaYTaFlpl+zvm5UI5EQWyY9X
 pML+KwEqWSV57KIAgdfHF4Qq11kOnoHZ/yKQ3TwV7YSdKxdTBRC10AdGqQsQ2YLb4MFM
 p1lLP/NUEfgI7fdN3nGwmFg+vtiquIcVi7khtMKXcaHMir1tFE/i9mCFEPe9i+L0wDFh
 X3SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797047845; x=1797652645;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4JgZwEsv7buD1sT6DcPhA33gJxlqtwgHSgYX9p0DUKI=;
 b=AaMVLn5Y6yN9cj7dLsjYeRiptsRoeLVL4KqRez+8SSIgS+h9ms5SzUks6vAx0HwvAl
 bXO0jTpR9sCHbun9oF8DXiznpVmqTi+s+2yZ45OfvcJoyXsFZjflVnvkV2I9SK2H8Xdh
 p0824T8eHx32f4//K35RaN0Sre8v+eYe4ck02Fs2mtVL2UYoKCUV3rAHjSo1P0DsyzG1
 qpwLRUOQQk7YYdKn424aYNfO4FhW3pVQLv4pGD2usy1dX44h07ilLaM+J9uuafCJTPAf
 /KgpLlXrSAjQVsfe4SwR222PKeMqr0IG4BnIOMxAfCFa5WMzexDj4hr3S0kSWr1zYOh1
 SpuQ==
X-Gm-Message-State: APuU4Z+uHGwXzqnsoZ0yG7bE6+b+yoFol21UPCGCtm1SgXbYSBGHxBOG
 ri6KLFbjFejCNzWn7E8LITk/GAh4abz2kZxIONSO+NAZtewdSlLutuMjOcWAM8YmRFe1XfZ2lhb
 g2vo86phuHUZ9LvHShyPA0hVr1unGyoyfoRPIVUZEpQoYpE/OHuwAI0mLwFImxMXLdhPtK9XgQA
 Q1xjY=
X-Gm-Gg: AZFdTZfopahFXg7kEjRDdaJaGQv39KfDDncJoT8qlM1L4si7OLeMgJSBKhLmZ3ZnUms
 74tjgrrmHv1uenHSxVKwgFEKuRCDqQIWN3nGdwvndhkxFFWwXLUz0zmEAjtxvIKLZ1ZmsGYbRH4
 Pj3LvGXTDGwmysAD6hMUyPkrftR7T17iaARCq/8tMtYxM4AruRec4A6oFQq3ZBlhwP7J/Ba+5Yx
 lFXB9yEfVM4OsBTcMlr4ScoaSFvrW+NbaglVvSKPuCoeRp2asJLPsmQfQwnisp/YkrYmXfooYYZ
 /iG8LGAX8OuNxmyHUH2m8zIQbT/sPWLD2uUKVu+UJIHVbhgPGF542oG9XtFKb3RVMwwZN00Fxyx
 LdQdKxO84OnCX3etqvfjPiQFKpWNThFZq2jAYyxJKrqm/DsXL43MVhwVIVHFD9Q25NbXHY/hUcf
 OHU+K6IC0MwegZo93E9tletYAnFkzeAw==
X-Received: by 2002:a05:701a:cc91:20b0:1b5:c931:c2e with SMTP id
 a92af1059eb24-1b614ec2d06mr3462550c88.17.1797047844457; 
 Fri, 11 Dec 2026 19:57:24 -0800 (PST)
X-Received: by 2002:a05:701a:cc91:20b0:1b5:c931:c2e with SMTP id
 a92af1059eb24-1b614ec2d06mr3462534c88.17.1797047843853; 
 Fri, 11 Dec 2026 19:57:23 -0800 (PST)
Received: from hu-urvashis-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622068289sm1992282c88.1.2026.12.11.19.57.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 19:57:23 -0800 (PST)
From: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Digant Shah <digant.shah@oss.qualcomm.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Subject: [RFC PATCH 0/3] blk/scsi/ufs: scatter-gather read support
Date: Fri, 11 Dec 2026 19:57:16 -0800
Message-Id: <20261212035719.878297-1-urvashi.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxNSBTYWx0ZWRfX+hkgQJyJgpJ3
 4D4sXMrpH8kZPO1uKhRUGy0R+pGRxPRJHsBbUxqSQUbkhRYS5xaZyRd9/gQKP9w9uWOlmTwLDrH
 CYHvw1m+fg05DR3bgcRFaHkZUF6gJwA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxNSBTYWx0ZWRfX70a7u0/fxu4Q
 Q9VZjKv1PVeCPuCE2ZuPC70VY4/AFinw6+Trm3Haq+CrY6FthLIwsLjnbKzRERC2jA8LT7pyMH0
 1dnIotXrw72zm9FrT+WxyQer+SWEPhrE5944VDNhPZKyIQH5s5PiBz8pROkgL1jO0hGZQrURl7S
 ybLQwF8JKgEJXsnaI9dljojgcN/4pKExUxnx31t59HayKkv6aF6h8Vl5to7G7bayq/GOysTHpcP
 2Y09Qo/RjgMcd9woCBxyOinC+hGE05aP6jkhszPTE6iIhJ5wUY1EYpJZB0E8oMMc5hThJQk1u6X
 mPFC2q8deMopP97iGda9dUoN1F+gt3G6sPNJkjac1IAXugQG6s/U9V/f9edx5As8KXRJNwWUxqd
 Nxbt4FAFUnmzVYv71G/q+8Z5o6lqXjdkHJfbB8bbYwOc9pqd7FV+YYECBp5O+7aJHcyo9M2+eme
 jFG/y3PkCydZeukkkLw==
X-Authority-Analysis: v=2.4 cv=E6BYNqdl c=1 sm=1 tr=0 ts=6b1cc625 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=otcy3WQqAeomPnPpcn4A:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: UangHKqfezZNZa7_dM8qZ5D93ebDtEYa
X-Proofpoint-GUID: UangHKqfezZNZa7_dM8qZ5D93ebDtEYa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 clxscore=1015 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120015
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This implements the scatter-gather read design discussed in [1].

Reading one contiguous block range into several separate buffers
currently takes one read request per buffer, since the block uclass
has no way to pass a list of destination addresses to a driver.
Controllers which accept such a list for a single command, like UFS
with its PRDT, cannot make use of it.

Patch 1 adds the block layer side: an optional read_sg() operation
taking a struct blk_sg_list, and blk_read_sg() to drive it.
blk_read_sg() checks that every entry is a non-zero multiple of the
block size and that the lengths add up to the requested block count,
then either calls the driver or loops blk_read() over the list, so
callers behave the same way regardless of the driver. Patches 2 and 3
implement read_sg() for SCSI and UFS.

Changes from the design posted in [1]:

- addr in struct blk_sg_entry is void * rather than unsigned int,
  and entries carry a byte length rather than a block count.

- The list is still a struct rather than a bare count argument, to
  leave room for flags or alignment hints without changing the
  read_sg() signature or its callers.

- Names are prefixed blk_sg_ / read_sg to keep the storage sense of
  scatter-gather distinct from the DMA one.

- blk_read_sg() falls back to one blk_read() per buffer when the
  driver has no read_sg(), or rejects a list with -ENOSYS or
  -EOPNOTSUPP, instead of returning -ENOSYS to the caller.

- Kconfig symbols are BLK_SCATTER_GATHER_READ and
  UFS_SCATTER_GATHER, as the generic part belongs to the block layer
  rather than SCSI.

There is no in-tree user yet, so both symbols default to off and no
defconfig selects them.

Tested on qemu_arm64 with QEMU's UFS device, reading a block range
into several buffers with blk_read_sg() via UFS_PCI.

[1] https://lore.kernel.org/u-boot/ptmm7jaltdwuyxj5ks26oht2cj6ckp4at6prvra27l4r6idkiz@xzyj2s3spx25/

Urvashi Sharma (3):
  blk: add scatter-gather read support
  scsi: add scatter-gather read support
  ufs: add scatter-gather read support

 drivers/block/Kconfig      | 10 +++++
 drivers/block/blk-uclass.c | 75 ++++++++++++++++++++++++++++++++++++++
 drivers/scsi/scsi.c        | 58 +++++++++++++++++++++++++++++
 drivers/ufs/Kconfig        |  8 ++++
 drivers/ufs/ufs-uclass.c   | 75 ++++++++++++++++++++++++++++++++++++--
 include/blk.h              | 61 +++++++++++++++++++++++++++++++
 include/scsi.h             |  6 +++
 7 files changed, 290 insertions(+), 3 deletions(-)

-- 
2.34.1

