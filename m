Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEBC606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gnC2YW1a;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aiy4tfGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWhPfHPw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 999DB407A3;
	Mon, 14 Dec 2026 17:07:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nUatyXyGf_QO; Mon, 14 Dec 2026 17:07:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7D19E406F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268075;
	b=rUci69ItAVrNwCMGMSU2CqrSEY2SJiOlhehdti72O/6CXWqjBjFJUkZ5k2zuU28hvpV/
	 SMxZim0XApiDhlE8lMNRL3czkyS42e/5IoaX2yr5oqF0MdpgotOIQxiJqbbaqmvOaRnpL
	 Qbg8Nqj3bScUbjtKI6E8QgC2pglUFUZgTsZVIT5qNMbEDw5k21QAC1RayqNoGkLQpNXiW
	 dBNRIxDgLaeWqRDz/OTl3D/OlCRd1dHp9vrkzjOHs6c5vVDOlcDbueyEat7CH6SbEPwRc
	 X3wTxTpbTCJf8GKU54ee+3d3TiNAZY6q+tg2C1lvZ/1gcgJnoXwytIKpwoq82KLOKSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qAVWQxkJzw+VK2WyAseXH9w8xsKc3rIl/Vk1w5fdStA=;
	b=i1kaFkauo02qy4p0ifTNpsOcVyHkMV0G3RtdUNeKNO4zShA4AezfM1fvBLGal+fP7zzs
	 17kV5elQMv2eWv46YfBYs3QnAyiOzjIWEaDsViTgXhMgPV+7QEGKP8y3UqvG7rR4zHgPx
	 pUd6pLcyYoYJjODqLFgT2iNSd52ocgTMhlnzdpEA5ED2Jry3YD65nMk2J1xOeBDyAuTAC
	 wni9Fo/fDWHrJtT3KmUXKDzcljIUza5ib5MruCwPytutmT/RlTSgHJjGtcJZO/ZwKjRcu
	 G2YaeSmM/UGeLXC0h6mIaN57gT8T6D6eKGKD3zS464167E2+odUC8ws6H5gK8aki5Rw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aiy4tfGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWhPfHPw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268075;
	bh=qAVWQxkJzw+VK2WyAseXH9w8xsKc3rIl/Vk1w5fdStA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gnC2YW1aYF9c6Dygzo8iPzIZNcORP/qD2oWtNIAOWXGNPT277srBFoQjWMc8NgeN0
	 +iOTsw1fbiFOIrW1gdqqkOXlSXE3i2q+imQRyYsJDE5wf8KNMgnhxx08jY7tDerNiW
	 v01UQy862Xvve54j63Y70iEs0SIPrOy+pfgF2b1FWi41Q2K7ToUNWYCKZCGF0Mqop3
	 7JTa96Bv3PV/36JCGwP3yT62bqgJkonoMrNUx6DIQ1vzw6WW758XnLxGQCoxuljEFQ
	 6xees+03dLkWvWHi9X9RYmuIxDCYZDteQGWKU14XDac7ZCW5XJHV9vvuYv3xYXgnFz
	 sDXyo9A6cOTdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D19E406F2;
	Mon, 14 Dec 2026 17:07:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A9E4D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 98406406F2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6u0bSibWnJ_i for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:07:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC2E8406CB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aiy4tfGQ; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hWhPfHPw
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AC2E8406CB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:51 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBEXx4010026
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qAVWQxkJzw+VK2WyAseXH9w8xsKc3rIl/Vk1w5fdStA=; b=Aiy4tfGQeSy41O4X
 c7GsIvuP2mtAq9uHFMRaOxMaaRbskwOc+WGY0H+pS6z8hFYihpEeBLVNzEI2f8oT
 NwA1Pq4E26a22N+JhxQlCzUCF101GR/RDNo+XhLqKJao9DUpNvBugZj5hC9+zDrN
 lsMwHDZp1MLiik+LaHpr8W0AgjGy+yMhyWgxF9Jig7z0cyabnc6NOoIlyh7GjRV8
 jVMbYKvs6e5toDvzWdFjhD0HYgWckJBU2O2V4S/CGNKt0X6hGlAw8ShYPKXKKafR
 lkja2hP2m3oHgh+seZdnJCea6mjMfPydFaVQ6Kk+uYFxhCW/i1uWPKcivH6FpiFJ
 f+Aimw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ksgjv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b45655b428so4418354a91.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268069; x=1797872869;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qAVWQxkJzw+VK2WyAseXH9w8xsKc3rIl/Vk1w5fdStA=;
 b=hWhPfHPw2ugYRHic6HG99uM7V2F62XtERdmNuxj9nFZGWFttXHtpjlpp3/JVM1nmPK
 +xgV+72CGCC2LM9auW7QkB7y7KSttF5JHLv7ZAcXkAbW6gkKwDtA2vc0V8uQuKG+gQZD
 6+Fz6iNIVZSIdDqe7PEROCjp2o6gEub+uwEbi3Y/EZNPox4nuTx4MHPlMZbz8nyuyUmc
 yXYHFOHqUrQEGLfPVQsWCxN4VUW/LCe3tI//cL5Qyt2Mn5m+dN2mDPPWPnKf0I80YB7r
 SDYlNoNfoa21v3l02GmZ37mSrVLtvGz37kiiQZ28IzkR9OR3nnMEFSXzYp6QvqGgP08j
 ZUWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268069; x=1797872869;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qAVWQxkJzw+VK2WyAseXH9w8xsKc3rIl/Vk1w5fdStA=;
 b=vDH0pDiUjtupyYPKtNWgEI6nVCgZfPCKL4peGcZfcyd0e6OXFH+tunej3xK0qm5PPJ
 onCUbfEMhom3RkRo6qGpmhHPdoI6IndwyYrwd4cZubtV2hknCiZpXI8ifSsOGaO2xx6z
 m+VMMrx3nMlgwsheZpIW852CQmDB+Mgz30aMKIgIbCDLvDelmesCNDpoK1G+yXWWiU38
 bAYYk0dgXnZNB7kdmiyunlO69G1kDHAEfk7W4H1cpFfcZHqtxOvaghMoIP6gmhK20Qh0
 t62wburK+tiCj7/CZiR+NFZH9X1BiF6ywlzJZagMEog9Os91Me9l8oU1TVfUwzj1w16S
 AHLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHnI3zFTXsmGIRaXN2tDw/sxae+ZjhfRzKttmI/epXuMNPpfIuJZkZnCL/tvfbw3Ulpi2LZ7Zg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG0k8vFZWP90M9VCdZg3rMr7rmdlYMeDj3ggr6oAqxbKLaHhEPS
 bsUTYsSSFuUugU+cIJ5zrS4eb8ci1T6ZDtAGSBalt/EAN5BHzOIJ0D3Qg0BjVvWgSjtzGebiv1Q
 Dbb7Vii5Lyi3fDPL4ptyHrn9uQdS+rbSCJKzkdItGSkkrG6+vWIWwuqD19yKhKyLx9znqxxg=
X-Gm-Gg: AZFdTZeByk04iGVkArWSVrIRzRR2ljkOimLzfJyi52dOdsakEro1JQB3bQRTnsSFynk
 OoJiLEZw3Wo5pFMLAPDf90vERiwuc5P8wVAhj372HjSz4SOUuhQUqbUQK0oDyWZb2yhZL+N0brM
 8m4fOwf431chhj9yCabKFj4WZxuijdcYGktqdE418Y+QpoTg1tEwrMlfkjwsb9OgaXCLtpLOGNF
 xRYTXaatNHFfSrTIHL+HBPfPwBhn/qWNu8cVmRZcU776rSpA8xNXfc90q49MY3hkoO2wW7/0R5q
 7VymPgaFN++BLEcTrETYvHt7C5dluqc7R2F4al4hsFaSB63KnK1/mKdiKuQ4QdRAU5/O934PXOr
 nCJsApqDAfPpwGe/dNj2usbRLfKeHdjZJ+n7ahtjSHe2vjAW7zdjYonVpJN+VDP3BKGa2ZkEBHZ
 1dGd0T+bvi/Ec6b3Pxges24o1muUa7tu1Z3U1t1yMJL+j34iDXwb5JgXao50Gz+iOX+eLagxUti
 1mA
X-Received: by 2002:a17:90b:5303:b0:3b4:1ada:3c89 with SMTP id
 98e67ed59e1d1-3b8ea01c434mr5898756a91.43.1797268069474; 
 Mon, 14 Dec 2026 09:07:49 -0800 (PST)
X-Received: by 2002:a17:90b:5303:b0:3b4:1ada:3c89 with SMTP id
 98e67ed59e1d1-3b8ea01c434mr5898719a91.43.1797268068975; 
 Mon, 14 Dec 2026 09:07:48 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5e5543sm822691a91.3.2026.12.14.09.07.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:07:48 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:37:15 +0530
Subject: [PATCH v4 5/7] fastboot: block: Add GPT/MBR partition table
 flashing support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fb_gpt-v4-5-645c4b448c2b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268033; l=7475;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=1xfVfXNzKHF0dzGlJUgUel3XBvggJnLXQWneGKUoydo=;
 b=FBr8u16eJZklMvC4s0e2KQyRxZpoXikfk5YtwfkhrScyboTgDNwjrR06Kaah9gwJzcKV3ctkd
 BjmPkyA3M5+BlQACPHTqrSMe4XImpDgtnMFlnV1ovJ9qkKz37Gr1ez8
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX/eMqhRjuOYDp
 llIFoHocCX4+6oVxjWwrSMC3CtavR2Q7ak+eDUVsjFzXJoyglhUK1wbv4WcL5p51Zd/MNTvM+ja
 3Pd0q+aGN4QRvZxWcvdvbnnkXD4/55Py6FfQbTe00b/iTo6YLNevxzgr4UtJoJ8j7A37q6ksFvb
 Bx/wKgB10qLs089mGJ5vyG7lWcY7ei7RzGQygl0MHopzmHEH5Q8ccWC0ew71A5iHpmpWUK39tpc
 oz9gCG8sxEgvxT9iwjmvqiRB5iOudTXPdWeE3rJnSUZFfY8HCclzKLxnEWjCRdvOsc25uhEpxZ4
 +DeHIL/dtX68SDPF9pw9eFwk7VrJQX+Qoc/PglL0lq1USHjgPA0WsATXYQD+o5/KGX846Lt2Uzb
 wDpro0gFMN8PEfPT3SbOrY4JqBeowHUOpQmNsglhqG16zMbNRg+9JK2mv6U4idKIdUAvbfaRcBJ
 HGzDEDezJ2LMUA+aDdQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b202266 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8
 a=0W74bpSa6lur7EE__KIA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-GUID: h0kyd-q3xKZX4NcPu-cUT_9MBTQ7MmPZ
X-Proofpoint-ORIG-GUID: h0kyd-q3xKZX4NcPu-cUT_9MBTQ7MmPZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXy2N/V0y9R4Mo
 ytJ+9NE1mYHBrfLxPqjM4ii+NexTe5n9c1xSM14aIWzF4AudtP7E2EvPdiGMMdAqRWpDSBYvhUY
 81fRmf/VZDUwijuH/34wFPz2Db94i00=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for flashing GPT and MBR partition tables to the
fastboot block backend. This enables operations like "fastboot flash
gpt gpt.img" and "fastboot flash mbr mbr.img" for block devices.

A device can be selected with "<dev>#gpt" or "<dev>#mbr", matching the
"<dev>#<partname>" form used for partitions. The device is parsed by
blk_get_device_by_str(). A missing device number, as in "#gpt",
is rejected. Without a prefix, the default device is switched back to
hardware partition 0 first, as for partition lookups.

Update Kconfig dependencies to allow FASTBOOT_GPT_NAME and
FASTBOOT_MBR_NAME to work with both MMC and block backends.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- Switch the default device back to hardware partition 0, as
  fastboot_block_get_part_info() now does

Changes in v3:
- Use "<dev>#gpt" instead of "<dev>:gpt"
- Merge is_partition_table_name() and the device lookup into
  fastboot_block_get_table_dev(), which reports an invalid prefix
  instead of ignoring the parse result
- Share the interface and default device lookup with
  fastboot_block_get_part_info()
- Drop stray backtick in the commit message

Changes in v2:
- Newly created in v2
- Adds GPT and MBR flash support to fastboot block codes
---
 drivers/fastboot/Kconfig    |  4 +--
 drivers/fastboot/fb_block.c | 82 +++++++++++++++++++++++++++++++++++++++++----
 include/fb_block.h          | 23 +++++++++++++
 3 files changed, 101 insertions(+), 8 deletions(-)

diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index 9a5251d4b60..9099db33907 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -261,7 +261,7 @@ config FASTBOOT_FLASH_BLOCK_DEVICE_ID
 
 config FASTBOOT_GPT_NAME
 	string "Target name for updating GPT"
-	depends on FASTBOOT_FLASH_MMC && EFI_PARTITION
+	depends on (FASTBOOT_FLASH_MMC || FASTBOOT_FLASH_BLOCK) && EFI_PARTITION
 	default "gpt"
 	help
 	  The fastboot "flash" command supports writing the downloaded
@@ -274,7 +274,7 @@ config FASTBOOT_GPT_NAME
 
 config FASTBOOT_MBR_NAME
 	string "Target name for updating MBR"
-	depends on FASTBOOT_FLASH_MMC && DOS_PARTITION
+	depends on (FASTBOOT_FLASH_MMC || FASTBOOT_FLASH_BLOCK) && DOS_PARTITION
 	default "mbr"
 	help
 	  The fastboot "flash" command allows to write the downloaded image
diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
index 8f76dfe40df..b384a82eb8e 100644
--- a/drivers/fastboot/fb_block.c
+++ b/drivers/fastboot/fb_block.c
@@ -28,6 +28,13 @@
  */
 #define FASTBOOT_MAX_BLOCKS_WRITE 65536
 
+#define FB_BLOCK_INTERFACE \
+	CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK, \
+			  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_INTERFACE_NAME)), (NULL))
+#define FB_BLOCK_DEVICE \
+	CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK, \
+			  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_DEVICE_ID)), (-1))
+
 __weak lbaint_t fb_mmc_get_boot_offset(void)
 {
 	return 0;
@@ -154,12 +161,8 @@ int fastboot_block_get_part_info(const char *part_name,
 				 char *response)
 {
 	int ret;
-	const char *interface = CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK,
-						  (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_INTERFACE_NAME)),
-						  (NULL));
-	const int device = CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK,
-						     (CONFIG_VAL(FASTBOOT_FLASH_BLOCK_DEVICE_ID)),
-						     (-1));
+	const char *interface = FB_BLOCK_INTERFACE;
+	const int device = FB_BLOCK_DEVICE;
 
 	if (!part_name || !strcmp(part_name, "")) {
 		fastboot_fail("partition not given", response);
@@ -187,6 +190,50 @@ int fastboot_block_get_part_info(const char *part_name,
 	return ret;
 }
 
+int fastboot_block_get_table_dev(const char *interface, int default_dev,
+				 const char *part_name, const char *table_name,
+				 struct blk_desc **dev_desc, char *response)
+{
+	char dev_str[16];
+	const char *sep;
+	size_t len;
+
+	if (!strcmp(part_name, table_name)) {
+		len = 0;
+	} else {
+		sep = strchr(part_name, '#');
+		if (!sep || strcmp(sep + 1, table_name))
+			return 0;
+		len = sep - part_name;
+		if (!len || len >= sizeof(dev_str)) {
+			fastboot_fail("invalid device", response);
+			return -EINVAL;
+		}
+	}
+
+	if (!interface || !strcmp(interface, "")) {
+		fastboot_fail("block interface isn't provided", response);
+		return -EINVAL;
+	}
+
+	if (!len) {
+		*dev_desc = fb_block_get_default_dev(interface, default_dev);
+		if (!*dev_desc || (*dev_desc)->type == DEV_TYPE_UNKNOWN) {
+			fastboot_fail("no such device", response);
+			return -ENODEV;
+		}
+		return 1;
+	}
+
+	strlcpy(dev_str, part_name, len + 1);
+	if (blk_get_device_by_str(interface, dev_str, dev_desc) < 0) {
+		fastboot_fail("no such device", response);
+		return -ENODEV;
+	}
+
+	return 1;
+}
+
 void fastboot_block_raw_erase_disk(struct blk_desc *dev_desc, const char *disk_name,
 				   char *response)
 {
@@ -408,6 +455,29 @@ void fastboot_block_flash_write(const char *part_name, void *download_buffer,
 {
 	struct blk_desc *dev_desc;
 	struct disk_partition part_info;
+	int __maybe_unused ret;
+
+#if CONFIG_IS_ENABLED(EFI_PARTITION)
+	ret = fastboot_block_get_table_dev(FB_BLOCK_INTERFACE, FB_BLOCK_DEVICE,
+					   part_name,
+					   CONFIG_VAL(FASTBOOT_GPT_NAME),
+					   &dev_desc, response);
+	if (ret > 0)
+		fastboot_block_flash_gpt(dev_desc, download_buffer, response);
+	if (ret)
+		return;
+#endif
+
+#if CONFIG_IS_ENABLED(DOS_PARTITION)
+	ret = fastboot_block_get_table_dev(FB_BLOCK_INTERFACE, FB_BLOCK_DEVICE,
+					   part_name,
+					   CONFIG_VAL(FASTBOOT_MBR_NAME),
+					   &dev_desc, response);
+	if (ret > 0)
+		fastboot_block_flash_mbr(dev_desc, download_buffer, response);
+	if (ret)
+		return;
+#endif
 
 	if (fastboot_block_get_part_info(part_name, &dev_desc, &part_info, response) < 0)
 		return;
diff --git a/include/fb_block.h b/include/fb_block.h
index 8f5b29a8f8f..08c4f248cfd 100644
--- a/include/fb_block.h
+++ b/include/fb_block.h
@@ -29,6 +29,29 @@ int fastboot_block_get_part_info(const char *part_name,
 				 struct disk_partition *part_info,
 				 char *response);
 
+/**
+ * fastboot_block_get_table_dev() - Look up the device for a partition table
+ *
+ * Checks whether @part_name names the partition table target @table_name,
+ * either as "<table>" for the default device or as "<dev>#<table>". The
+ * device is parsed by blk_get_device_by_str(), so it is a hex number with an
+ * optional ".<hwpart>" suffix, as elsewhere in the disk layer. An empty
+ * device, as in "#gpt", is rejected. The default device is switched back to
+ * hardware partition 0.
+ *
+ * @interface: Block interface name, e.g. "scsi"
+ * @default_dev: Device to use when @part_name has no device prefix
+ * @part_name: Name sent by the host
+ * @table_name: Partition table target name, e.g. "gpt"
+ * @dev_desc: Returns the block device
+ * @response: Pointer to fastboot response buffer, set on error
+ * Return: 1 if @part_name names @table_name and @dev_desc is set, 0 if it
+ *	does not name @table_name, -ve on error
+ */
+int fastboot_block_get_table_dev(const char *interface, int default_dev,
+				 const char *part_name, const char *table_name,
+				 struct blk_desc **dev_desc, char *response);
+
 /**
  * fastboot_block_raw_erase() - Erase raw block device partition
  *

-- 
2.34.1

