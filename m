Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9D4606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kRoDKReC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqAUlYvx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIidsoEZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0485660770;
	Mon, 30 Nov 2026 17:00:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PsoNGj6-8YEg; Mon, 30 Nov 2026 17:00:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4486460766
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058033;
	b=UX/1QrvejcI/BnZFF3mQ9prKs6SgzwezblPKx7sbs7MpE3SiCQvS8gzQYOuUOK3mFF4C
	 FiUSxI/gNbl7uHAicrLJNsocc44ZlQnn0X9+b8cngXDf0NW27L7F2IL2eRJ1LcoQHrU6F
	 YPsdQdDLTgruFMN7JyJafsV948i5qUR71nxdm6w1FP5q+As05Ea7fs9V8qyMmY8QmvNeg
	 5oqNyyCRT9Sw5iZI+EubjVQXiOGMgdODoqTmJk+4IGGDoKTjH9GgLldZrfqSDQXGi3gVz
	 B9bdu42vs3udOojbA92KeABYIBHtWV7KVH/g6PIPl/J9O3jOiOVaaTF/nXumBLKzKSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058033;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=;
	b=dKjDJGuuPo5c8NdBRYREUN1mQgGSWVro4vElFATqu5v8Wm6XauQJXlpkcIuN9BkyOyAm
	 jw9gd/ayu3RyniDkDkNZp0+QmG6P8i1xhBtKLucOsj0uJ8ylCcnZlZtTxoUiD+4jMhpzP
	 LTd+6l82pUbM7iMDSdwRHgdpg/IFuU53WBy98xcceD3ZCEo6cjvJTRs0b76mnwsSl0JM9
	 1dteEsPhojyR+hA7qjq2rsiSabhlpAEhwvWPKxe+nCtLS2UyiiQE+xOiBbD7KomPXqg0d
	 TBtRvvWiusJo2gymsoopmOPKLkISdVeEuEIEbsYOxd3H3VgNL2JVLKBKjbFrMW+4a8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058033;
	bh=kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kRoDKReC8tncynrYp33t3bl6d6PgJMSDeedUO0IweBCokGf1GtClEQ0BNim92KTKb
	 p2MS2M9zGZW0ishZ4o06B2rsqt/aT4oVU4Ii0N/RkFIueM4LMPUaMzsh98F/JzdGfV
	 Q+U7YhAr3IjZGhQwmXUlPDOoVWq/1zA/RgYcd9AkU5PGV1ItAD/6KPSw6hiJii/pct
	 pTi3SS7ObcS5ozf/eRbQTixd/OyAKxxeKdLU9MQ61O+ZESCqbL7OjkPjq+VZ+BR1nO
	 GCDbdQ4XhW5LcZMTVI/UCpNUIvjv+azZhmnWxGWIIXwTCZ5a3Va1vCbNNBhwC37u4U
	 WV7wQYX3LNDkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4486460766;
	Mon, 30 Nov 2026 17:00:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D4CA26D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 036A980BC0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0W8-nUvE88v0 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:00:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 65F2A80E18
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqAUlYvx; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hIidsoEZ
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 65F2A80E18
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:30 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjvUY3116362
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=; b=nqAUlYvxAOcK31xO
 RcwrCmKU6gAQEm2GK8EwjUctKofEUv3rUXJY76fEVmHQsVWNljK5N46JPzaDhNwZ
 +H+KygTE2rqQp8X1U3kkbKpZMpi5DG4QAeyA5+4oogHBLU3jhGntt8mec6ALD2U6
 eaaH00bPsetwkDgsSKSA0td8JAgsvVOdN+r+84Y7aooFf5ug4kWD+LWXsDZYcifQ
 HeVQgCrmyeGymcgsgs6KWhjAJJhmdGFwtCwllBxha3ed3vOnkLgiTPBBUwok205r
 sdYwoH5tYY+qgtyJF0vl54UNttpZE6A5m4zB+kwHzejVXX5hE26yHh/XDEs5DqTx
 TTzVcw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndt2ca-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:29 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b587df8d13so264489c88.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058029; x=1796662829;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=;
 b=hIidsoEZpPjL4PksBc486lBwngeSdg3glQWmMpcZNt5y767HNtOnHLQJWYABKvk7XD
 /7p5BmQXto86NNQHFL5DIuVoFSivexTzlk2MEKH/Mfos3Z7QELWfVbFe33nTHQ40hNOV
 vEN8lUJtNoT2MSUtGQLaPWVpKHW2Jm16FWX33XuSIc47Yfms2CH2W3wYUv7KlaRP3rST
 FlC6Rpxz6Hjkj4QTOGlQEQWBo2tZWS9K8QQJBqLh6+nvcUqOlSYLjR4spqpU+SGdo3/A
 pmuuOnuMNIY0X3iY6AgRXDetmhqghNzjGgpfacG6B0j23VKLm9drIaMFA2co6FuaSpYq
 y+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058029; x=1796662829;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=;
 b=BETkmBhe4ce46rkFiJr/1MCcaLz8mNQCF61MUQVZqO/b6apbjtei9KWLGTrkGTBA+m
 PQE+4wZg2Q/CEH5ZBgeVuAh4+wLzacQryvOPXUwZ2VT2EWS9LVPU1iEuK1bQGr5wLYjg
 ymcSgFiTzQ54DMrthiupui2NIBhf3HMqydBqeBH8xr7v36HLAgIF4Dy1zvYQ3hTow2Nk
 ATFUPVWKXkXCvoCbp74ChV5Gr+7dtnF0Lzlk0fx0c14xlSrhRUrrGkx9YtoS+6BHfBgH
 jTD3HPcGTVaVjKW3uSoP9F+nz+l7l4XrYdi9DdxCGOIt2RXLnf1bpXbpksbvg3xllQS+
 QCqA==
X-Gm-Message-State: APuU4Z85Naqk4UI4v0gO1dzxNsMSAw0xzTZz5P1uitNZy+9xlAMBC6fm
 9haYOUHAPixOQq7kPAYqUN878IRFE6O2T6rYd78/2yPQu+j6tmhbkTcZiARMwguUcGqH7josfeO
 X3ouXZwVO4yjqadeJMxXNT19c2vBxNOvudBDW7Ri0e+5FokOeO3JpNVYNAKgrQOhVKUI9WkY=
X-Gm-Gg: AZFdTZcvoicAkXjsKu7epXFopNQKmHjvOxQrTL2NlwuA8tDys7IWkBkHC3xQVjZGWPF
 ZQ37rHDUb5vkYzWXCcQafLIEPP7NtuAK6KXH1G3Rz7qSUSWIeNFc7L0I2NeqCgvIuF5L2/Qybtr
 y/iLGrnnG6c/kX+herUz1mMPUE5oXS5Cqgy+5aKnO0CC3SVJnHQRnnGhLSJloRx3m2jCucdOyY3
 Q52Gf9C6iO5yczAFXX4ygrT4K1c1zdu61GhM3uKoAvjLEKukKl8TL7o3U40qmAluDTgeAfvTKrz
 12IIJtTSeaNowiIarVyDBeHZc9y6F2Qy5eFCBAX+ot78g1ocDcno94lyNUBLh3ym9WQX85ESfEA
 IM30RVvx4cdRyqt13xTB/NMVl0jsbwTXLiVkAD/tQPtaqnwAyt/sORzzpoS8ddGenpkWaRFaj8s
 xOiO0i/vjOXQwerbGQdRNKyyCHxi4syAAkHmadnLcuY1IAH4THh9Dj+X69sRiZ2OjIfhIDYERJi
 PTj
X-Received: by 2002:a05:7022:1114:b0:190:716:4822 with SMTP id
 a92af1059eb24-1b5568c17fdmr29492719c88.8.1796058028967; 
 Mon, 30 Nov 2026 09:00:28 -0800 (PST)
X-Received: by 2002:a05:7022:1114:b0:190:716:4822 with SMTP id
 a92af1059eb24-1b5568c17fdmr29492663c88.8.1796058028310; 
 Mon, 30 Nov 2026 09:00:28 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm128939534c88.9.2026.11.30.09.00.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:00:27 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:29:46 +0530
Subject: [PATCH v11 5/7] arch: arm: dts: remove Lemans EVK override DTS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-snagboot-v11-5-913401c07698@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057990; l=1338;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=GM7e+hKlcoJXfn6OgxQ0cxZG3AGbFqYdzicz1CMYx3w=;
 b=BhGj8vEClRnbqMTB72Xz5k2tfd2jnDaVn7aM0xNCXQX3M5IZ7Zv+8VqYw3VlQy5U0p42UdkYM
 8TFYm82XU7UAgo2kGLZ+fbtx+47qf6bsjWkjWkpOCASkmhdFl4sDXtm
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dabad cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ctXGKKDM2EbYtGMECBwA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: KXv6v-ZbEmn2nc0klYJNJeo_NukBYNKZ
X-Proofpoint-ORIG-GUID: KXv6v-ZbEmn2nc0klYJNJeo_NukBYNKZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXxUWpfHgTX96Z
 3t3iuoQIv43xlVcVShjHj2vwXiyPgnmubU4h3KkdcwxEo/bdoxhZyy+lSeDq7A8I5JefXI17HvX
 5k5bijSp91mB2RrcO75fqr6gZo7lvhs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX3xtr7c4dq9qE
 ZgjJHfgQSTJK138jvzvpvfCYh6OSMofc7+gdK2D3tcbKDvjQiMUQ1KsQdNNK3HKARfDhYxB6xK6
 PIr7aOgU6q1EirbOWndCmjzk5lcUHq/aO0wXbclYZ1mq98rDJS4ib2pSK5RHlOfh/Y2G1bN9yDN
 kQoddves6MNW++W/Nh/5UR6SuLLHb6UNPyxyAR/sNE4xRTud1BPn7K2EoxnPNkxMsExJ/WYXAuW
 lrozw+qkdIZCePuCYy16BLPwsi963JK/+R2op/uajBKETEK1Yr+Dk8aWQhotuYBbPmHQZHGm3Sr
 /bhrdvjew10CJ1VvW7IgkB1nZzxKva7qrEMyWNC9tLfX8Y5QmqwpEa9N5/lgUhqA8QU+VTKsgdT
 kbRS3uQNXC/XCLBVc0oB/1XLaczegdz5g5zbDIeXXoyPopGGjadAzt6wduu7HxeZ3AxFXeAchGl
 Fd4wSu2UzU7Av+JRJXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove Lemans EVK override dtsi: arch/arm/dts/lemans-evk-u-boot.dtsi

Memory node is not required as we can read the memory info from SMEM.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v10:
- Drop the SMEM series dependency, it is now merged

Changes in v7:
- No changes

Changes in v5:
- No changes

Changes in v4:
- Newly added in v4
---
 arch/arm/dts/lemans-evk-u-boot.dtsi | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/arch/arm/dts/lemans-evk-u-boot.dtsi b/arch/arm/dts/lemans-evk-u-boot.dtsi
deleted file mode 100644
index cdd3d32f61a..00000000000
--- a/arch/arm/dts/lemans-evk-u-boot.dtsi
+++ /dev/null
@@ -1,19 +0,0 @@
-// SPDX-License-Identifier: BSD-3-Clause
-/*
- * Copyright (c) 2026, Qualcomm Innovation Center, Inc. All rights reserved.
- */
-
-/ {
-	/* Will be removed when bootloader updates later */
-	memory@80000000 {
-		device_type = "memory";
-		reg = <0x0 0x80000000 0x0 0x3ee00000>,
-		      <0x0 0xc0000000 0x0 0x0fd00000>,
-		      <0xD 0x00000000 0x2 0x54100000>,
-		      <0xA 0x80000000 0x1 0x80000000>,
-		      <0x9 0x00000000 0x1 0x80000000>,
-		      <0x1 0x00000000 0x3 0x00000000>,
-		      <0x0 0xd0000000 0x0 0x01900000>,
-		      <0x0 0xd3500000 0x0 0x2cb00000>;
-	};
-};

-- 
2.34.1

