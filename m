Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5D9606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gQcVauCz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kXmZooFR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jGQrmfNm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5CDC580EC7;
	Wed, 23 Dec 2026 17:57:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6GquIMu7uUCD; Wed, 23 Dec 2026 17:57:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD77B810C2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048628;
	b=oDDJdDy4K7AuZSCXm/HnVZI3Do2NTbq9nEvjmHkz4XEy8LnmwcVkNpgPyFu9Bd3N+LQZ
	 rD9+VcA0YBXUss+08svPKOTaIStitr5qFgNGhEfODOXpiiV4UbEEsiKY6zDH15GEN2C3q
	 ZeyLthxZFzNJr1zqScG/c7qKxTFPOP5bb8qyQODA6n6MAzdMGuFc8cdlu7FCZHVe5lhiq
	 B3564HGEcPIbKgVd4Df5k5FsgNvbOZSxMjCobIUnd42DY7zWTCPcVu3WIl2trO8VPBYIb
	 MhaA4uP/dC4zEiTXGZSc2Oqxu53tI51+e22xG65odeNINbJ30E/MrJ1tq9z2/fsbuaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048628;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CbLsO4EfQcedb2q6UgjrnKL6LqnACjF1IjfYjANtRdc=;
	b=AAZfl24HWpidEhL4jHBAvZm+uoHER7vEen2rbyBUgXFoEdk9LHRF+2e2Z9GnPaN8APK/
	 pH1JcvbKAl2VI7L5mHzHgYSbTgxofb76V9JrgD++jQy8VNtCh/KZ7nrtuL5eT9R8TINFY
	 OaiRlmZp5KKSD9hP/L2Hn0XKeO9EAuxGZ6J51+mDAzsKtKCzB46h07J+9w51Q0eCVv1Fk
	 cYADWMvlUR1bKx3CkhYbckXeeBA3AyfrF+g5pCQZkrv/XAb8vqYBr4idhgG/b9geGV6B6
	 VWcGxzyW8SYU5769ejg+SJhKJggnswgFnte6bW35nOFhzzGHJdqPBewxx1oNwGsjO5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798048628;
	bh=CbLsO4EfQcedb2q6UgjrnKL6LqnACjF1IjfYjANtRdc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gQcVauCzVF12W+pv5ExMu0HqUYghsAbfJV6+jXi95fkMj3vC4ifYBtk3/gT7U+S88
	 y/toxiu+KHxCMbUEBkGVTkpXYJliE8fAKu0oAjJizG13p1GTztYRw2FnnRaL1bmIyJ
	 sGXwBFWLFa1vnCMYIoRJjPWg325pusz710n4pm2JPprgcj6AEllpmPogfCUjlNmaRQ
	 VtlrCYeTiamouO4uB4n1uAVHBPMBQcnO9BoJPaCtlC7WY5sazSlgK6GBaaKsBglB+m
	 TxLlEoRBv1smtzrKaiWMzF8AmWjW7UKZIeluG8B+dhRyFW7rE8urk5Tg75+aqL471f
	 IxqnTA2NmL1ZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD77B810C2;
	Wed, 23 Dec 2026 17:57:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B76932A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A88B840098
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c5rsUh-L-IHz for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:57:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0F4D6400FF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=kXmZooFR; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jGQrmfNm
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0F4D6400FF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:05 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpXg21888759
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=CbLsO4EfQce
 db2q6UgjrnKL6LqnACjF1IjfYjANtRdc=; b=kXmZooFR/5RPAbbqxFWiSWgvKd+
 gsgPQj5A4g0QHaKRPN01dsJX44W85ehS9rb8zxwKQ0ZbvR5gVxLFU7Ly9o2lt4hN
 IwHHRz0hj8Mq4lu83fJPlVAtEHCeYugu/6re7TqeqMo7oU5LmkpobC6YgwZaHea1
 VF6+g1WoBy72gxwMMNiWXLGCoNisD9Ks+VQ30po2K1KANKP+XVXADAduXjenUXlt
 l0vd5Pyp5ydyH6lNcjK3jNHZNYE2zzqUQEhmGR0rsnraNmbsh7ifvCkAXhR22AyK
 SUUYdWeoG6MrJNlRK/XProo0KOIb3cq6n0HbnCufnFh8RIPPqcsVUlji61g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcehq6k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:04 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso2906026eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798048624; x=1798653424;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CbLsO4EfQcedb2q6UgjrnKL6LqnACjF1IjfYjANtRdc=;
 b=jGQrmfNmrv0VZpym87RM5I9vvtNoxeGHgYdUD2X4aRZ/sxqC64djtxlGGHdbVDy2v1
 BRFl1W+44+5blpnFUxQnm7wUnh0PBs9VqfB+jiOJ4jbK2wRpNBu+UY/5JfyCd9DgukK3
 yinzc90ZQdJn6yK1EthAukhJu2K7dvG6Vw9fzTC6C5vfBr5HOqx4eLPjdIPuvyujzi/B
 iHDb/ZPzutYbKrZcGF/J9az9ik+EVNkPCUE6LMzl5u4bFL2m32v1hitHTcE3qdOJ+caH
 t91jQ6wH2sY/WTVGAxgVT0B4fF7/6C95t+YxCuqUAjSMM0CCvJqdDhPq5ePTF9ryN/p/
 OcwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798048624; x=1798653424;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CbLsO4EfQcedb2q6UgjrnKL6LqnACjF1IjfYjANtRdc=;
 b=Gg3BGE99IZRRDNEG2o0DX5JI0jUg/FAtvR8Da92qBwdQF5q2qdGq4kVaVmBOu113/+
 ksAU2FGHmZ6jY8CxfhkIaAIWpIkxJwdzqHMDFJLySBK7ZJILy2f9/onj+SfIw+qJBbo6
 WIHQMx8lsTGXGa7m5eIVNxYOa3FIWkUrsBWZF/zaH5+sdINddQH9kIJOHCKQG5HDvfJ6
 y1lysI5lyjKTsx8zWsTOrlQNM5koMW+jPkpywAaWUSreNfO1VI+VD3BmJKfQZ4cc5M89
 0Gxzz9MphH89MRbgYJYGw+PQ7Tfann6tHInhlQhtWwh2MoA6E53FxL5G8NxxJkVwEV8x
 q0+g==
X-Forwarded-Encrypted: i=1;
 AL+hErHUjTNCFkCdL5pz34i36jLjUUGZyRXToQ3FvpDclkCvyM3Wryov+Zr7OBeLsyVOqb0xGKAee2c=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGcJ9HjCGU7/upWxenrgbezl4zXr4+Gt6HZ2uY7LhJQtbFRyGKN
 l4xnT//HrtP6VaoVvIdIrkywcLdHugK7In1VUJcO8oNEbmSBInYZ2+TBMfY+OeRD8R0/ZvFwdKQ
 wCbGdlfXZhMwpPJpFUsjAeaJVMMWagFxy1mxSdoPyIe3B8WlI7uvbHYuMPO/uUZ06kIuLdM8=
X-Gm-Gg: AZFdTZdJuRXW5M6EqOSmFo2ApXt/QEGFpQZl2Voij9PV/5/68Z2iTiP3rwMhhKphcZv
 Ax8nXHeUcqDnnij84Iff2CtJDHmy3oB23N84SlVOzAk6jbExsp67ag2V+oUQ+UqgDrtgwZ61u8F
 oVOnS6xOfM8E+QIb6xL4y+OWV/+gsfwQdazdM/dJNVN9CNJ9vAVCeyOqUVcIzLe6GL+a0GQeE6N
 jPs1gP968b+p9tRkElmIN6JXw+UkBRvyrARuEIuXFNziOGB0M0JD+Xp/u0efdkHCrwmesW90Fia
 T1jL04hn3CEtQxR0LO/EEIf2eoIgU2ebFMdN9KBEnufrrFZufEg2gtUu0/Qirwh08EUQfh8hV7A
 C0NVsLvxgMbYlBMY6Nj//Xpa/pUg3rVUCpIFbTsJvyBC3DezpeTU5IF30wcZ2yG8T991DImZasL
 zqe3mTpe8qr3i8PASBuFdIhz/YPZvpfRyiSmHBk1pEyawcDiku2BOU0ZJcDK2iRQ3oTtUINFdC4
 cRphiM=
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id
 5a478bee46e88-38b27839b8cmr8599952eec.24.1798048623742; 
 Wed, 23 Dec 2026 09:57:03 -0800 (PST)
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id
 5a478bee46e88-38b27839b8cmr8599736eec.24.1798048621398; 
 Wed, 23 Dec 2026 09:57:01 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38acc1ebbedsm22532321eec.2.2026.12.23.09.56.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:57:01 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 william.bright@imd-tec.com, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v8 6/9] tools: qcom: mkmbn: add Shikra board mappings
Date: Wed, 23 Dec 2026 23:25:39 +0530
Message-Id: <20261223175542.2916764-7-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
References: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2c0b70 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=1LA7DHwFGBrveulqWMoA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Mt5133tzK9B_az7cmXtklH73DQYH-Pzb
X-Proofpoint-GUID: Mt5133tzK9B_az7cmXtklH73DQYH-Pzb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfXweqJY4jpm9uP
 e5HW4jYOAALuY2CeNdMxg6P1KMdt8fwOEYWk80XwRJ23B7rCduglOeRUp/NxPqx76/6EFhs/Zk5
 fIVaCngMRoKrrQxseHLTyjuF9o4rAps=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX/RekaduUbLjZ
 g2TxcQ4JrcekukdvPYXnTSNK1C1eZ8UHJfu3CGHzxrsIh4u6OAfOBSbPtUiLHI9oDNVFPDuFmA+
 041V09VLthA7BGtWUrGX04b4kKD0U1SsES81sfvVCLyBwJah98ODUYZQbf+qTulYaGUqYNwYJpP
 mKDZuMXMoKOgc2/V2QAVKClJinKPRJPCUx5hYTdOOk0OvwkHkFGob8pet4/GmvI2WlE7yKQwK1z
 PLhlE2jmGamNDjQxn1HSluXdMo6zHtwjgd+m8QEI/RkcV2s0lE2M2rVzFukHJBOak9NtQ2kaUcC
 dGgug4XyB853kyxPdLp6+cW1USCG/O4hg9O1kSWR58dtg7ACIiGTEoGCgTJ+ZukKE4MCk01fsSj
 U8fBzH5gqBnFtdRx45xBOPt0WREV5tfnHdC5+K7xewnxXNqPt6TBIuvxQbrHKQu9cvINI3AnMEM
 CaOiEewNk8cUDiNGYRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230069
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

Add mkmbn entries for the Shikra platform using both the board-specific
compatible string ("qcom,shikra-iqs-evk") and the generic platform
compatible string ("qcom,shikra").

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 tools/qcom/mkmbn/mkmbn.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/qcom/mkmbn/mkmbn.py b/tools/qcom/mkmbn/mkmbn.py
index e4484b539b0..704011ed27a 100755
--- a/tools/qcom/mkmbn/mkmbn.py
+++ b/tools/qcom/mkmbn/mkmbn.py
@@ -76,6 +76,7 @@ boards: dict[bytes, MbnData] = {
     b"qcom,qcs9100-ride-r3\0": MbnData(0xAF000000, 6, SwId.uefi),  # Dragonwing IQ9
     b"qcom,qcs8300-ride\0": MbnData(0xAF000000, 6, SwId.uefi),  # Dragonwing IQ8
     b"qcom,qcs615-ride\0": MbnData(0x9FC00000, 6, SwId.uefi),  # Dragonwing IQ6
+    b"qcom,shikra-iqs-evk\0": MbnData(0x9F400000, 6, SwId.uefi),  # Dragonwing IQ2
     # Fallback/generic matches since most boards for a platform will
     # use the same load address
     b"qcom,qcm6490\0": MbnData(0x9FC00000, 6, SwId.uefi),  # rb3gen2, rubikpi3
@@ -87,6 +88,7 @@ boards: dict[bytes, MbnData] = {
     b"qcom,qcs615\0": MbnData(0x9FC00000, 6, SwId.uefi),  # Dragonwing IQ6
     b"qcom,ipq5424\0": MbnData(0x8a380000, 6, SwId.aboot),
     b"qcom,ipq9574\0": MbnData(0x4A240000, 6, SwId.aboot),
+    b"qcom,shikra\0": MbnData(0x9F400000, 6, SwId.uefi),  # Dragonwing IQ2
 
     # msm8916/apq8016 has an "aboot" partition but the process is the same
     # They use header version 3.
-- 
2.34.1

