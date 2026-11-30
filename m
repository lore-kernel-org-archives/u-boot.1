Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB2D606A325
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dXnFGy6w;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Roj7hiQz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RDxCR1xr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4FF160754;
	Mon, 30 Nov 2026 17:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DIrXI6UAaIpy; Mon, 30 Nov 2026 17:00:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 25EEA60760
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058017;
	b=A38AtHCpICTO/AQrjam/QnaPxhHFcGj+iZkH9cbnOZ4OesTzQChEz9hreAbDXMHlSlgm
	 CJBDMkEAywzFb92u1L1qrsqe9tBfe4iByf+5QL7KX5rp7JkUUvENOSgTwX9b3rJXEDLAQ
	 paKU/4mOufKyu1X4v0LZOJJ/pmV/AoskiOwvFf0VuA+pITITCH3cmOxQyjvwyGGjnhybC
	 7aLawi2WwwHSFddk5zNLEQFuM2WvIE/kwnvz2YlxBW+EOOGLsGivPU98H2IH8HmDVlq7U
	 5lLPKBLcF8yhowboG1ep0bsBXF8X2saAlV4FHUFpaNd177+bP68o1NSBOtGw2NYOJLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058017;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uL0IDeP2uCgZhbpATV3J/7+iE9JMEv3bFUK2kbD/veg=;
	b=am7kHnfEqM9k0gtkjEDjM43b04sI2qyyQ4QrU5rkwRf6JiriANHD4Uyi1O7SZxS4Ivfg
	 GZPKvAXCJqZsYi5VEu+J54x08hS95iq/yfA/L3PW6RjaELW/7mGtqVcCZt2MUrGw00sdg
	 Ym1ic130nUlZAjsXF9dhjT8ZUFJa05Cvo6+a5nh+44OapABJIe0tOYMyN9+wyd1UkwvCL
	 vc4lIqHBQQdJQz00kcPTkAqZ3Id1MQV7/x7SnR7+krQFuiZWdK7s1hj4qogCjwFeYdexJ
	 MSP3Dbtm/gfxf7RQS+Ls90mkF7AkBxxMx4Xy7obu+GcwUG3fvlag/9c0imMw6XtF8Fw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058017;
	bh=uL0IDeP2uCgZhbpATV3J/7+iE9JMEv3bFUK2kbD/veg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dXnFGy6wTngavZ80pX9O9OnYcX6NhCizldJUDYwEO9gq5rEJEOI9k4ddxm3N9zgtZ
	 MkjWxj86ecNJvbcpgyn/RbV8xfRDFw7xjmkhY5jS3YAeEerOykK0/2bSmE1DQ6CPyW
	 aVybD3DXOLnC33oMxZsYdzen3J/GUbvFsNcRyHo8uOmKDNMZpMNNQ2U9wSsy+SHl/J
	 yS+tfbtZmK0D79Tw4KolBIEdTp6G6ko4I2IABEbrQa2VJIuyqt3KjlfJpORDpsOVU1
	 0i8TCpKf1MqOV4MnOUBaxmrC6z2w+GiE73nQfOL9j92XSDEK/qoP9Wp7Lq4p+goCVx
	 BAFlxF9cNqUnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25EEA60760;
	Mon, 30 Nov 2026 17:00:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 70481D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6DA7A40281
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LtNl2JSznRUI for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1CE6B4016D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=Roj7hiQz; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=RDxCR1xr
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1CE6B4016D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:10 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjtNU2190772
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 uL0IDeP2uCgZhbpATV3J/7+iE9JMEv3bFUK2kbD/veg=; b=Roj7hiQzJDF8yYJr
 fMCwzPeWdid9zJe+0cAQQJnKabqBQPo+P1YVRRVOVccRU4iWNByHycCJxdM4Ai6Z
 q/c7DbRCwtcX9+XqVuuqC7Ow0moDQZk+6aKQE2WHSTQ9VAN3WgMtqbfyVXNc9MJT
 mqwftfXvAazstAlrcCGXP0TdtHWeILUiWj/LqAa9xWUHfTs1NfH4nIC12+1vOOPc
 +8LU4sM0TgCQBaEYC6vSkSXTzcpR1d1T4sLLjrLHZOdInTKv18c0/AKLdLOgVboE
 a+cijHoHx36P6E243/bhwHH2Cp/c9I5nPlVNVRwJ2ycWHEM4oE8mZy5O+oPTf8ky
 r0atXw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsn87-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:09 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b56c696405so1918469c88.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058009; x=1796662809;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uL0IDeP2uCgZhbpATV3J/7+iE9JMEv3bFUK2kbD/veg=;
 b=RDxCR1xrDiw6dU7BEGe+7/H1jBiWLGglf94j6IT1f9nMm+kqr2KI9+03LEjCkv0RiP
 biNCJO1S61OAjn39JorNO0+2fApavF10mmT9YH3/zQyc4zYVJ1Scj173dCRWfbaZexiN
 dL58zWlJnRGtUzGVZpkOMBxrmvh+lKmmFph1PZwjrMKy8Ksh7p6uyBtQ4pR+kePbCHAM
 WXLHv85zuph5K7mUZChbRbiKPlczihmj5/hOdJYBnVy2GxHARH5qEzrJioGkYr51aSMg
 pJ8GJbDf+DFfLD8Xoh8nc2i4BZM3F02QYk2SwqA7meaFdTD4su7o9zpEkSQgu7jMMAJb
 p35g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058009; x=1796662809;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uL0IDeP2uCgZhbpATV3J/7+iE9JMEv3bFUK2kbD/veg=;
 b=z6lPWUBeBIsX6xQVhoidOcYALOh7GpALM6Nj7GwQixa677KV9m6KYMr6Z/q3xtOUEM
 Wr4vjDwGnwd/5lZoo2MJsEoUFjGc7C14TRLGDEEnAWRIutvx2EuPQbffKLaQj+4v3kaF
 Kux1We6PbWdPApOFUTaAzo+28BLNtY/3s+wvcsVqONDqQVfWwrUqK4nSVA44uJytNXFu
 WKhgQnDg2TOopKkqhvdCTcgen7vEcGuqZsPO1H0SmIfM7mzQo10c3/9759aNGq2ILwRz
 iUYEOiwZsh9D4555ke/UNH2OofaT9Vz9lwEMKh/p1kkbOueTx8qMP2Rr3N1c/h1UiSj7
 h6qQ==
X-Gm-Message-State: APuU4Z94mxpycdKO982Vx55mEod2Tdiq75gdnSyrvJy2lR1IEJfOZgjo
 YmOHX6WjjwHb2u7Aew0V4WPzZREWqNo1Ki9BCofUez+HDcMabh8qAK7LbYYhw0nhpfb00IKQlTw
 R5hQdqscqjhzoHt/g/sga7ERS07PqeswkIbmpK8GDoqnVyUHoDj396ElLK4OHfB0LTiZU/xk=
X-Gm-Gg: AZFdTZcnoWc1zp2RlUeVeGuxSrWWnSGMtgbk2EAHtLzyKp7qUSbXlvO8GPJEdmqph/q
 4OGp7aX+70M6q1VfgMkrkzjMNnJz1+DbwXc9fh/zt9ftIK6q8IQJBslI76u/FgJy1siuNs4Rhi5
 0FHeiaam5IbuWR4yg3EdHC1xNgoPqDA6UeRYVRyZBvptPhP+/FM4dmpSFYgKd3DYOM+tk3IDqU6
 Dev3GdtkRLwROTVWZPLuUAlqstr6awh7eameYkUKrp5YQc13KGnhacaJFdRJmacZu6buNL1cbXA
 4Y0VymivmAwwL4CB0hytA+F5ajYGsp/75WgDnalKxPQYhGWCl9yesmfwvXbOz4NIUH/XeU0NUCq
 ChnraT3BgstTCwFUE3WzaM/JNE7mDCfYQ4PNW7+4MZAB96ThDDC8Opz4klpcqS6mS4wqG95xeaG
 4pm01UiGmClf0OYesKNsBZMUv0pUt5tQZtGS0WCDxYpI4Xn8MZxCx5zf6z1Xr79gjwT8lI44iTa
 oXM
X-Received: by 2002:a05:7022:5f08:b0:144:c112:5f24 with SMTP id
 a92af1059eb24-1b5568f9e24mr33903199c88.25.1796058008938; 
 Mon, 30 Nov 2026 09:00:08 -0800 (PST)
X-Received: by 2002:a05:7022:5f08:b0:144:c112:5f24 with SMTP id
 a92af1059eb24-1b5568f9e24mr33903158c88.25.1796058008398; 
 Mon, 30 Nov 2026 09:00:08 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm128939534c88.9.2026.11.30.09.00.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:00:08 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:29:43 +0530
Subject: [PATCH v11 2/7] arm: snapdragon: Disable MMU early before U-Boot
 reset vector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-snagboot-v11-2-913401c07698@oss.qualcomm.com>
References: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
In-Reply-To: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>,
 Hongyang Zhao <hongyang.zhao@thundersoft.com>,
 Linus Walleij <linusw@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057990; l=2747;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=b2MZNvbz8+ULKdUaGCWt92X71yqfoatohCj+7IFSRxw=;
 b=+dj3Nz9ue/0ANZfJA+YeBghOcUfvNtBAiJsthulGqzM7f69uAOumSVjdljQqNhURFTrT7X/D2
 jqQKCkEhKOtCBX+U91WiDFlnxx248OrRfoeN6IbIx2+ubLnQmttbiXn
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-ORIG-GUID: R705yCwklXvL1YSLgommVWDrZii9vFFk
X-Proofpoint-GUID: R705yCwklXvL1YSLgommVWDrZii9vFFk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX6GyBIgEe3vwS
 7Wp3pVgWdZ8+tIuiGBJuW6j/KO/0OsxnnLJGr+O0oQkDaQCu5CMWLtYEQXVWHBPwRTWjp+0eriB
 scD3P0NvyugipANgB89XTq7URnYkliJ9DMg+EeuEZpnSm4lqiENN7/7zf4Y1MYSpUCLTgK5cywU
 vB8kkTklcK3nIzCCPcp06H8Ur6CxSA6whp3wezt7auUTaQXD72cGAm2LVSRTf2KI5kUmawiuBOp
 jqheEzKPC6PhGdTMAucLa62c24rC2HHXeYlNTsw8ELGLbJeq/Xsz5Xe0c9MFwvxE1iTOW17T1sp
 9wA/hukEWVS0VJld+QF8KW5MVjbvqH7Hn6/rMooS4GM8f9krHw6u5Ria52ujgc4IVvrxYWNighn
 p6FML5717YqdUDT6sUFQ6Hm84AEn1hz+xeT1WmJNgc1K7176ziB2ANPGRNB4oy1VNInBw3FA2w6
 0f8/m8h2h1KnEnIzVDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX0qWbknc6W7dc
 EK7O4H3etC7aVi+01oKyh6mPD0toFbSUmkypav1Du1jOuq8Lggm9aMvi2lNLP+WAUZl1DIqQHtl
 5xFzub6XOgMX81XHLi2TzZ5P7pk3jVk=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0dab99 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Q-CY8eKHVbgcYtpEucYA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067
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

When U-Boot is loaded by XBL in Snagboot mode, XBL leaves the MMU
enabled with its own page tables. This causes stale TLB entries and
incorrect memory mappings when U-Boot initializes its own MMU.

Disable the MMU and invalidate TLBs before branching to the
reset vector. This ensures a clean MMU state for U-Boot initialization
in Snagboot mode.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v10:
- Rebase to latest boot0.h file
- Add missing newline at end of snagboot_boot0.h

Changes in v7:
- No changes

Changes iv v5:
- Clear C bit (Dcache enable) also during MMU disable

Changes iv v4:
- Remove handling for EL1 or EL2 entry as for Snagboot we would
  only enter U-Boot in EL3 from previous bootloader

Changes in v3:
- Brought the MMU disable logic under CONFIG_QCOM_SNAGBOOT_SUPPORT
  ifdef condition
- Moved the MMU disable codes to a new seperate file

Changes in v2:
- Newly introduced in v2
---
 arch/arm/mach-snapdragon/include/mach/boot0.h      |  2 ++
 .../mach-snapdragon/include/mach/snagboot_boot0.h  | 27 ++++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/arch/arm/mach-snapdragon/include/mach/boot0.h b/arch/arm/mach-snapdragon/include/mach/boot0.h
index c34627cf62c..0e199b973a9 100644
--- a/arch/arm/mach-snapdragon/include/mach/boot0.h
+++ b/arch/arm/mach-snapdragon/include/mach/boot0.h
@@ -10,6 +10,8 @@
 #include "msm8916_boot0.h"
 #elif defined(CONFIG_QCOM_EL2_GUNYAH_EXIT_SUPPORT)
 #include "gunyah_exit_boot0.h"
+#elif defined(CONFIG_QCOM_BOOT0_SNAGBOOT_MODE)
+#include "snagboot_boot0.h"
 #else
 	b	reset
 #endif
diff --git a/arch/arm/mach-snapdragon/include/mach/snagboot_boot0.h b/arch/arm/mach-snapdragon/include/mach/snagboot_boot0.h
new file mode 100644
index 00000000000..899a37092f8
--- /dev/null
+++ b/arch/arm/mach-snapdragon/include/mach/snagboot_boot0.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Early MMU Disable for Snagboot Mode
+ *
+ * Disable MMU at the earliest possible point for EL3 entry.
+ * Snagboot mode always enters U-Boot at EL3.
+ *
+ * After disabling MMU, invalidate TLB to clear any stale entries that might
+ * cause issues when MMU is re-enabled later.
+ */
+
+	mrs	x0, CurrentEL
+	cmp	x0, #(3 << 2)	/* Verify EL3 entry */
+	b.ne	reset		/* Unexpected: not at EL3 */
+
+	/* Disable MMU at EL3 */
+	mrs	x0, sctlr_el3
+	bic	x0, x0, #1	/* Clear M bit (MMU enable) */
+	bic	x0, x0, #(1 << 2)   /* Clear C bit (Dcache enable) */
+	bic	x0, x0, #(1 << 19)  /* Clear WXN bit (Write XOR Execute) */
+	msr	sctlr_el3, x0
+	isb
+	/* Invalidate entire TLB for all ELs */
+	tlbi	alle3
+	dsb	sy
+	isb
+	b	reset

-- 
2.34.1

