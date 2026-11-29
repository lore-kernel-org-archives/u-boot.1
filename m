Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2324D606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gd1QIdax;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ehi1Lfsa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CjypNnKt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1542405CB;
	Mon, 30 Nov 2026 07:18:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jsNTnDzdzDL4; Mon, 30 Nov 2026 07:17:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 77B6A405D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023079;
	b=dC2z2kwkneEqlAB8XW2+tAXluE9h01tsXzfHhweejsBsReCgNn3Uwq/M6czQ8ndKoSp5
	 wq6jbBu5rxbzg+8uXc6IrdY9oRbCoD+n+8ldIlOM8Wf5J6d1CFI5yAFH+6P6rr4QU6wy0
	 ztZtLGXwhol/LYZF6v3LEjuORLkaIDnVeBNTAFRSlsfx2mirWs+TVnkbX9+HopYYgW8d/
	 SvEzoaTYMlNVAC5/8UEevLXKz3yDca+7WrCW+f+qND4UoTWyfp+gR0lckzztgYcEldhHO
	 umXyR0qIqx7okORvVBzVMp6dWZQjxH3WzHyKbU+3Dhzgw9voQ9P5ZbX2fptl1+icLbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aQL0SKA+/+CHIjv41iIYTyUH2e3GYHt6wcnbiKkwl3E=;
	b=QUp9DQBzJ2XSFFPT540GetmFA3e4eCZepC+7NxXQUUAPXAw4xcg6GDxNS9ldRRpNnndU
	 TcmYtTSgNm/iPdiJgLPxdIScuWQICm7144hU6cOkK7pK53ywjITt9+WCykuq3r4d2vTnb
	 GwBTJzSqj6/AKmZ/wyNDbMXqnQn5CiHVlfx5TZKGEU4dRSfJFPyFwQw9/Lhn/8WYwbe2A
	 wU+ZVYwFtwq/BXSW5DzBLaS4RrGMLSDdfIr4OSzZkQ2Mf+DOUNhFKoZeg9wrh7L9FRf6Q
	 H3ruLJWszruU4lOvDyezjDs4xRtSh61km6R1Gez7WqrINDumIFnatebk1kcHR7xkuBQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023079;
	bh=aQL0SKA+/+CHIjv41iIYTyUH2e3GYHt6wcnbiKkwl3E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gd1QIdaxDEvg9k3I9rQJ0HkERlGnQFny2e1of2Fhyo12lipTIFRSazhn+HMCUmX5W
	 2PYFn0MfEtWEts5wkp2IqjX2Xi9IBe05nsuwP9K8saxD46zUR5kcxFOGoNR9cnJM+0
	 9vea91jgyUIc5CGy8yODQVOD9HcAHnWZDmR2wiHAhh6bNOn4avFHFGG6YAuFWFYuHD
	 MJv4kQe9JMD1TryHBTELHwQLvasZNLmf1ZTLoJkSobMDWBPLu15BPEDwEoeZKkd8Oe
	 D2PJHXswv8c160gQCfIJUZMLAju5KeEnI4gEQSgvTvHQrHpHmOrVGrJKzpDsfZSu4Q
	 PGSStitxxSztA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 77B6A405D6;
	Mon, 30 Nov 2026 07:17:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 20274D1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0626880C3D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G2C8rQhR6p8m for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 09:09:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 57E2C809C2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=ehi1Lfsa; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CjypNnKt
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 57E2C809C2
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:32 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AT4J7Q41159238
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 aQL0SKA+/+CHIjv41iIYTyUH2e3GYHt6wcnbiKkwl3E=; b=ehi1Lfsa9DQ3ueIB
 srGbNQQZPttSIGs270T9Ihhie++zhvUACj0PtushOmkQucqhceyzOZ/YB3shXlQN
 eGvX2EPgP15NC1L0dCubf4LE8+c0AMvVoWW0I4doECdEY1SllJ8th9IPvV5p9U2x
 /YA9PdywJU08S8F+p4fKPcoVxKfChyeUyob2qXWGUhyB71CLFESbg1jCyzt0FAx7
 h1V24jP6O3fPU8Pdl85jlfe3BBT++0I0g3d4U1qJXrqY0n3M4Q2TNlEg5eY3tPLd
 VU2Bhbr+ZM0mi7tu/aIQj6uCebLVv0gZPcD2m/gyYpWC5rYXzSwkSiM8cF6sMjTN
 uWlkWw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jaf4f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:31 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1a95c11e1c2so241008c88.3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795943371; x=1796548171;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aQL0SKA+/+CHIjv41iIYTyUH2e3GYHt6wcnbiKkwl3E=;
 b=CjypNnKt2Mj7GctjQ6CCA7D+W6MVjxkmSTxrYncJeIQeylsNonmxOeytDyCyq5rZcr
 9545DAHE8x47TbLS/I9xDkZWYwaCMFdRYnBtQPWwyVZSNeluX6/mL70wnANjMsBwFYeb
 N/qVW5rddrqoiaJxNbiWAd7AY1w497uaapSK2iqdBpRUBeOf60cfs9XiJ1fR6sq1ZJ30
 2mBvMFwGTp6ud37kFnXkLYEoTOekKVsQBRDWMqpfhsmrZgWa9Gixm9v3eRUFC8HZ+T8X
 mvjZpDwGH5pMF17i4ptUYkQohxYVnm5j8+k8COqgR/LoStopUynF00cyGecFvYdTC4R4
 xeaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795943371; x=1796548171;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aQL0SKA+/+CHIjv41iIYTyUH2e3GYHt6wcnbiKkwl3E=;
 b=dW1NYoAEBeKswgAAPdudCsMzQjqESTn6JXoDXSa1m16GCHsTXX+9ReNPwDCfl2HQ7D
 beaBZqE8FOf/64ln1jzzmKnAednNWyCzsoqRS02lTwecHS+Oi+y5+FYkzdPR5m4VkOdh
 bjTR5AldS4Ca+iQ95L/Ymlq5CJeIQtlH/TvpwBdQG+nOIWt/yDiMoQuOxMmUXAi0/TLK
 ZUxyr8V6ii1SlQIdj39Wju6mRvB6w+txs0lXrMtU8TgLOQBeMiZ47QrPCEwVm67HGH7R
 5H/gtBysr4LqpyWCK2F8OFJYuVmxOvbMq0gdLLKwBL8oh2UD/0+Nrnd9pwvKf9dhv9i5
 h7ew==
X-Gm-Message-State: APuU4Z9Lii7LOeFgRJloIS1fLiLUN3gva6qHAHD5YqdwJrpt0NusHtxV
 T3i9d1L8en2dKoacKLhzAZDqL8rPTfO0n5lz0ot67U0vPvQTxwW05iifGl8zCYxdnVN65gCKQNo
 mOH3XA+Pq9T1L2z5/OfR9s6+y8josKboyTO9wvejeTSsEKIitv7jys8RHFveREm+Vup6O7MA=
X-Gm-Gg: AZFdTZdi60+ysZazsYTl1p49fcQKtQbjvQ4g4nKT6PdfWZufpl0jArDine2+A80D9Lr
 CShp3XLskqPXPz83CuPw4yjr+C+YeK7hzfy43mCb0Z+t+/+GpifjTR+LOZ5HDIW3iS2OEZ4vLJw
 u474iVod/nrvpGueHZ3zmA1rQNGG0yIaXOCrnlsF5pD1SB0HIiiJe2ZOCWXxxLlSXJ77prxlrsU
 6i7vQofcqP0kowgzlKhzHbTm0ynwngjUikuiYnBvExbwYfiDBNeQjd0U1MjyCw33VyT9MHcU6tD
 3LsTvlyJnkFSRql+0w06EK3Oup6FNSoRRzgr6wEYLZHsKcpqKlUOnn8mt++7cw8x6jaYytGz9S0
 AxgkzpSzw+vDNMyQ4F7a68GPjDX0OZN7xlQMxYuDG0m1dfuYvrSWdAvM3OCAdLJ262Le3ui0HP5
 QwPQ6Joqw71EA=
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id
 a92af1059eb24-1b556850746mr41468320c88.1.1795943370934; 
 Sun, 29 Nov 2026 01:09:30 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id
 a92af1059eb24-1b556850746mr41468276c88.1.1795943370188; 
 Sun, 29 Nov 2026 01:09:30 -0800 (PST)
Received: from hu-bhaskarv-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm67356910c88.15.2026.11.29.01.09.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 01:09:29 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 14:39:04 +0530
Subject: [PATCH 2/4] ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-ufs-mcq-v1-2-1a9552f4993e@oss.qualcomm.com>
References: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
In-Reply-To: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz_Majewski?= <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: Z75BeoZsI_jA2_AGy2YPZ-BiTyZz3V5e
X-Proofpoint-GUID: Z75BeoZsI_jA2_AGy2YPZ-BiTyZz3V5e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfXz3cTx1hDOgEB
 Jf37thiWVxvVH7kcagjALUYarWWO07d92PV6bc7ALLh/y+EQKiRBhGb4IFEYkfJG8xmSiPL554j
 bpUXhPl8++RzZs7188yFyohz4RXO8SCeOt/n3BjhGDRJClg6mgUbXN6WUzPhAawW9Y3E2Ji3ygM
 Jme5S37gsinhzkXp4Att/hZ8EqKAZd1rGUZnIppC9IU6t5ZT4HzLPiBSC5JCo2jcf/OS9e/H7se
 CNaFmM/Eg8p4jUTAs6E2FzZXxdfkaTPwjGzldtMy+5WDDISfoFxejgtu9jRgwVkq7BrIoNpW46a
 2xwcwaX2IU4FKTPfMUlFkfEalpV4aoAAr6tNK7D78liAmlqhkiLsIy60vYtZBdfsmUa4Fvzdfce
 lHHJocNpgQeheDpHL1zJJwqAtRnFNgoIHBPQnp7zq4iBe8QbCUXRGpEHK+QjxTq68NyoxYZGlzH
 3sMqqlxSFeUq3T4bCig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfX1YzI9VAs61PQ
 bwUk5DnI0nsNsSdQ5WNbIP+ZvnHkcwXUcxJvVGktfGxSNHVuPvAz3ZM1/bAbgy9/vxe9vdFO4e1
 votCQoqgW8QIhoNOVRhgvNOsyerGbNw=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0bebcb cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=sozttTNsAAAA:8 a=EUspDBNiAAAA:8 a=2znsTpKXpb4CSvl4jqoA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1011
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290036
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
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

Add ufshcd-mcq.c/.h implementing the generic MCQ submit/poll/complete
path: ring allocation (ufshcd_mcq_alloc), programming the queue-0
SQ/CQ config and enabling it (ufshcd_mcq_make_operational), submitting
a command and polling the hardware tail/head pointers for completion
(ufshcd_mcq_send_command), and reading back the OCS of the completed
entry (ufshcd_mcq_get_tr_ocs).

Add the struct cq_entry Completion Queue Entry layout and the
SQATTR/CQATTR/MCQCAP register fields this driver programs, and export
ufshcd_cache_flush()/ufshcd_cache_invalidate() so this driver can reuse
the existing cache-maintenance logic for its own SQ/CQ rings instead
of duplicating it.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Reviewed-by: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
---
 drivers/ufs/Makefile     |   2 +-
 drivers/ufs/ufs-uclass.c |   4 +-
 drivers/ufs/ufs.h        |   2 +
 drivers/ufs/ufshcd-mcq.c | 178 +++++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufshcd-mcq.h |  22 ++++++
 drivers/ufs/ufshci.h     |  49 +++++++++++++
 6 files changed, 254 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
index d60440ca119..0aae378f918 100644
--- a/drivers/ufs/Makefile
+++ b/drivers/ufs/Makefile
@@ -3,7 +3,7 @@
 # Copyright (C) 2019 Texas Instruments Incorporated - https://www.ti.com
 #
 
-obj-$(CONFIG_UFS) += ufs-uclass.o
+obj-$(CONFIG_UFS) += ufs-uclass.o ufshcd-mcq.o
 obj-$(CONFIG_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
 obj-$(CONFIG_UFS_CADENCE) += cdns-platform.o
 obj-$(CONFIG_UFS_MEDIATEK) += ufs-mediatek.o
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 2ca4fb2a020..d1c9129dadc 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -757,7 +757,7 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
  *
  * Flush cache in aligned address..address+size range.
  */
-static void ufshcd_cache_flush(void *addr, unsigned long size)
+void ufshcd_cache_flush(void *addr, unsigned long size)
 {
 	uintptr_t start_addr = (uintptr_t)addr & ~(ARCH_DMA_MINALIGN - 1);
 	uintptr_t end_addr = ALIGN((uintptr_t)addr + size, ARCH_DMA_MINALIGN);
@@ -770,7 +770,7 @@ static void ufshcd_cache_flush(void *addr, unsigned long size)
  *
  * Invalidate cache in aligned address..address+size range.
  */
-static void ufshcd_cache_invalidate(void *addr, unsigned long size)
+void ufshcd_cache_invalidate(void *addr, unsigned long size)
 {
 	uintptr_t start_addr = (uintptr_t)addr & ~(ARCH_DMA_MINALIGN - 1);
 	uintptr_t end_addr = ALIGN((uintptr_t)addr + size, ARCH_DMA_MINALIGN);
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index dca12b9cdf7..754b42b0d15 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -845,6 +845,8 @@ static inline void ufshcd_rmwl(struct ufs_hba *hba, u32 mask, u32 val, u32 reg)
 }
 
 int ufshcd_probe(struct udevice *dev, struct ufs_hba_ops *hba_ops);
+void ufshcd_cache_flush(void *addr, unsigned long size);
+void ufshcd_cache_invalidate(void *addr, unsigned long size);
 
 int ufshcd_read_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
 			   int desc_index, u8 param_offset, u8 *param_read_buf,
diff --git a/drivers/ufs/ufshcd-mcq.c b/drivers/ufs/ufshcd-mcq.c
new file mode 100644
index 00000000000..3e12783cd02
--- /dev/null
+++ b/drivers/ufs/ufshcd-mcq.c
@@ -0,0 +1,178 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * ufshcd-mcq.c - UFSHCI 4.0 Multi-Circular Queue (MCQ) support
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Allocates a single SQ/CQ pair (queue index 0) and drives it with a
+ * strict submit-then-poll sequence: at most one command is ever
+ * outstanding, so there is no need to track multiple in-flight
+ * requests or use interrupts - the hardware tail/head pointers are
+ * polled directly, the same way the legacy SDB path does.
+ */
+
+#include <dm.h>
+#include <log.h>
+#include <malloc.h>
+#include <memalign.h>
+#include <phys2bus.h>
+#include <time.h>
+#include <dm/device_compat.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+
+#include "ufs.h"
+#include "ufshcd-mcq.h"
+
+/* Submission/completion poll timeout, ms */
+#define MCQ_POLL_TIMEOUT_MS	1500
+
+bool ufshcd_mcq_capable(struct ufs_hba *hba)
+{
+	return (hba->capabilities & MASK_MCQ_SUPPORT) &&
+	       hba->ops && hba->ops->mcq_config_resource;
+}
+
+int ufshcd_mcq_alloc(struct ufs_hba *hba)
+{
+	hba->mcq_depth = UFSHCD_MCQ_DEPTH;
+
+	hba->mcq_sqe_base = memalign(1024,
+				     ALIGN(sizeof(struct utp_transfer_req_desc) * hba->mcq_depth,
+					   ARCH_DMA_MINALIGN));
+	if (!hba->mcq_sqe_base) {
+		dev_err(hba->dev, "MCQ SQ ring allocation failed\n");
+		return -ENOMEM;
+	}
+
+	hba->mcq_cqe_base = memalign(1024,
+				     ALIGN(sizeof(struct cq_entry) * hba->mcq_depth,
+					   ARCH_DMA_MINALIGN));
+	if (!hba->mcq_cqe_base) {
+		dev_err(hba->dev, "MCQ CQ ring allocation failed\n");
+		return -ENOMEM;
+	}
+
+	memset(hba->mcq_sqe_base, 0,
+	       sizeof(struct utp_transfer_req_desc) * hba->mcq_depth);
+	memset(hba->mcq_cqe_base, 0,
+	       sizeof(struct cq_entry) * hba->mcq_depth);
+	ufshcd_cache_flush(hba->mcq_sqe_base,
+			   sizeof(struct utp_transfer_req_desc) * hba->mcq_depth);
+	ufshcd_cache_flush(hba->mcq_cqe_base,
+			   sizeof(struct cq_entry) * hba->mcq_depth);
+
+	return 0;
+}
+
+int ufshcd_mcq_make_operational(struct ufs_hba *hba)
+{
+	dma_addr_t sqe_dma_addr, cqe_dma_addr;
+	u32 qsize;
+	int err;
+
+	err = ufshcd_vops_mcq_config_resource(hba);
+	if (err) {
+		dev_err(hba->dev, "MCQ resource config failed: %d\n", err);
+		return err;
+	}
+
+	sqe_dma_addr = dev_phys_to_bus(hba->dev,
+				       (phys_addr_t)(uintptr_t)hba->mcq_sqe_base);
+	cqe_dma_addr = dev_phys_to_bus(hba->dev,
+				       (phys_addr_t)(uintptr_t)hba->mcq_cqe_base);
+
+	qsize = hba->mcq_depth * MCQ_ENTRY_SIZE_IN_DWORD - 1;
+
+	/* Submission Queue base address + doorbell/interrupt-status offsets */
+	writel(lower_32_bits(sqe_dma_addr), hba->mcq_cfg_base + REG_SQLBA);
+	writel(upper_32_bits(sqe_dma_addr), hba->mcq_cfg_base + REG_SQUBA);
+	writel((u32)((u8 *)hba->mcq_sqd_base - (u8 *)hba->mmio_base),
+	       hba->mcq_cfg_base + REG_SQDAO);
+	writel((u32)((u8 *)hba->mcq_sqis_base - (u8 *)hba->mmio_base),
+	       hba->mcq_cfg_base + REG_SQISAO);
+
+	/* Completion Queue base address + doorbell/interrupt-status offsets */
+	writel(lower_32_bits(cqe_dma_addr), hba->mcq_cfg_base + REG_CQLBA);
+	writel(upper_32_bits(cqe_dma_addr), hba->mcq_cfg_base + REG_CQUBA);
+	writel((u32)((u8 *)hba->mcq_cqd_base - (u8 *)hba->mmio_base),
+	       hba->mcq_cfg_base + REG_CQDAO);
+	writel((u32)((u8 *)hba->mcq_cqis_base - (u8 *)hba->mmio_base),
+	       hba->mcq_cfg_base + REG_CQISAO);
+
+	hba->mcq_sq_tail_slot = 0;
+	hba->mcq_cq_head_slot = 0;
+
+	/* Enable Completion Queue, then Submission Queue (queue id 0) */
+	writel(MCQ_QUEUE_ENABLE | qsize, hba->mcq_cfg_base + REG_CQATTR);
+	writel(MCQ_QUEUE_ENABLE | qsize, hba->mcq_cfg_base + REG_SQATTR);
+
+	/* Throttle max active commands to the depth we actually allocated */
+	ufshcd_rmwl(hba, MCQ_CFG_MAC_MASK,
+		    FIELD_PREP(MCQ_CFG_MAC_MASK, hba->mcq_depth - 1),
+		    REG_UFS_MCQ_CFG);
+
+	/* Switch the controller's data-command path over to MCQ */
+	ufshcd_rmwl(hba, MCQ_MODE_SELECT, MCQ_MODE_SELECT, REG_UFS_MEM_CFG);
+
+	dev_warn(hba->dev, "ufs: MCQ operational, depth=%d\n", hba->mcq_depth);
+
+	return 0;
+}
+
+int ufshcd_mcq_send_command(struct ufs_hba *hba, unsigned int task_tag)
+{
+	struct utp_transfer_req_desc *sqe =
+		&hba->mcq_sqe_base[hba->mcq_sq_tail_slot];
+	unsigned long start;
+	u32 cq_tail_slot;
+	u32 sq_slot_used = hba->mcq_sq_tail_slot;
+	static bool traced;
+
+	memcpy(sqe, hba->utrdl, sizeof(*sqe));
+	ufshcd_cache_flush(sqe, sizeof(*sqe));
+
+	hba->mcq_sq_tail_slot++;
+	if (hba->mcq_sq_tail_slot == hba->mcq_depth)
+		hba->mcq_sq_tail_slot = 0;
+
+	/* Make sure the SQE write lands before the controller is told to fetch it */
+	wmb();
+	writel(hba->mcq_sq_tail_slot * sizeof(struct utp_transfer_req_desc),
+	       hba->mcq_sqd_base + REG_SQTP);
+
+	start = get_timer(0);
+	do {
+		if (get_timer(start) > MCQ_POLL_TIMEOUT_MS) {
+			dev_err(hba->dev, "MCQ: timed out waiting for completion\n");
+			return -ETIMEDOUT;
+		}
+		cq_tail_slot = readl(hba->mcq_cqd_base + REG_CQTP) /
+				sizeof(struct cq_entry);
+	} while (cq_tail_slot == hba->mcq_cq_head_slot);
+
+	ufshcd_cache_invalidate(&hba->mcq_cqe_base[hba->mcq_cq_head_slot],
+				sizeof(struct cq_entry));
+	hba->mcq_last_ocs = hba->mcq_cqe_base[hba->mcq_cq_head_slot].overall_status;
+
+	/* Log the first completed command once, for bring-up visibility */
+	if (!traced) {
+		dev_warn(hba->dev,
+			 "ufs: MCQ live I/O confirmed: sq_slot=%u -> cq_slot=%u, ocs=0x%x\n",
+			 sq_slot_used, hba->mcq_cq_head_slot, hba->mcq_last_ocs);
+		traced = true;
+	}
+
+	hba->mcq_cq_head_slot++;
+	if (hba->mcq_cq_head_slot == hba->mcq_depth)
+		hba->mcq_cq_head_slot = 0;
+	writel(hba->mcq_cq_head_slot * sizeof(struct cq_entry),
+	       hba->mcq_cqd_base + REG_CQHP);
+
+	return 0;
+}
+
+int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba)
+{
+	return hba->mcq_last_ocs & MASK_OCS;
+}
diff --git a/drivers/ufs/ufshcd-mcq.h b/drivers/ufs/ufshcd-mcq.h
new file mode 100644
index 00000000000..fd1472739d0
--- /dev/null
+++ b/drivers/ufs/ufshcd-mcq.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * ufshcd-mcq.h - UFSHCI 4.0 Multi-Circular Queue (MCQ) support
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __UFSHCD_MCQ_H
+#define __UFSHCD_MCQ_H
+
+struct ufs_hba;
+
+/* Minimum ring depth needed to let the SQ/CQ pointers advance */
+#define UFSHCD_MCQ_DEPTH	2
+
+bool ufshcd_mcq_capable(struct ufs_hba *hba);
+int ufshcd_mcq_alloc(struct ufs_hba *hba);
+int ufshcd_mcq_make_operational(struct ufs_hba *hba);
+int ufshcd_mcq_send_command(struct ufs_hba *hba, unsigned int task_tag);
+int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba);
+
+#endif /* __UFSHCD_MCQ_H */
diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
index 90cbf87a3a4..da5ac7aa7ed 100644
--- a/drivers/ufs/ufshci.h
+++ b/drivers/ufs/ufshci.h
@@ -119,6 +119,19 @@ enum {
 };
 
 #define SQ_ICU_ERR_CODE_MASK		GENMASK(7, 4)
+
+/* MCQ per-queue config bank: REG_SQATTR/REG_CQATTR/etc. above repeat every
+ * MCQ_QCFG_SIZE bytes, one entry per hardware queue.
+ */
+#define MCQ_QCFG_SIZE		0x40
+
+/* SQATTR/CQATTR bit fields */
+#define MCQ_QUEUE_ENABLE	BIT(31)
+#define MCQ_QUEUE_ID_OFFSET	16
+#define MCQ_ENTRY_SIZE_IN_DWORD	8
+
+/* REG_UFS_MCQ_CFG - MCQ global config 380h */
+#define MCQ_CFG_MAC_MASK	GENMASK(16, 8)
 #define UFS_MASK(mask, offset)		((mask) << (offset))
 
 /* UFS Version 08h */
@@ -445,6 +458,42 @@ struct utp_upiu_header {
 	__be32 dword_2;
 };
 
+/**
+ * struct cq_entry - MCQ Completion Queue Entry
+ * @command_desc_base_addr: UCD base address DW 0-1
+ * @response_upiu_length: response UPIU length DW-2
+ * @response_upiu_offset: response UPIU offset DW-2
+ * @prd_table_length: Physical region descriptor length DW-3
+ * @prd_table_offset: Physical region descriptor offset DW-3
+ * @overall_status: Overall Command Status DW-4
+ */
+struct cq_entry {
+	/* DW 0-1 */
+	__le64 command_desc_base_addr;
+
+	/* DW 2 */
+	__le16  response_upiu_length;
+	__le16  response_upiu_offset;
+
+	/* DW 3 */
+	__le16  prd_table_length;
+	__le16  prd_table_offset;
+
+	/* DW 4 */
+	u8 overall_status;
+	u8 extended_error_code;
+	__le16 reserved_1;
+
+	/* DW 5 */
+	u8 task_tag;
+	u8 lun;
+	u8 iid_ext_iid;
+	u8 reserved_2;
+
+	/* DW 6-7 */
+	__le32 reserved_3[2];
+};
+
 /*
  * UTMRD structure.
  */

-- 
2.34.1

