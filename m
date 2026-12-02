Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6270606A325
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yMGQH/tg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XVwT6o5W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrzg8kJC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E9A580EA0;
	Wed,  2 Dec 2026 13:30:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g8LKflXJtBxM; Wed,  2 Dec 2026 13:30:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 799A180E83
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218214;
	b=QHoiiIh4pDLMf+JQSPbw1ud7MeAdP3vVF7CbMmEAv0pnndf3CtBxNSBDhhHwL5I98dmD
	 jQTRdUAEeQx6KuUgtukscf+s6pWzo5kAWIbS3VhNN2ZI2wdn8PCQ0Tx5YTv2y0FKR86nk
	 5NdSA3aWzrphwDNUWSx8O0uUc75XhfGVlPWGNHrkvkr1vthqSvalQosDm1SaABXdWiVkh
	 TKrZGz5rzkjk4Bd+LAnm6xL3WNVMelulD7ra3yaJVj8VXO4sLcFLwZO1t/9BQxc1wbwhu
	 wE0hP7p1boImiGlW8QGaWqk3kT0pgSWkDYlqkuz+9K/qcUYiZw+ISmBUKeV/wqZKXGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=88tHvxvSDe7LmkCuI8+13H5q8cZF8yUauxNmfCEvsCQ=;
	b=aRBGKZ4l0wkd/noDZP5nLXAj8srb1w4/m+Z8nv7DZmihc4sBSleC5B0AfefNBqMbiAAi
	 /55wutRXKCeiEhlNsm+jfO4AQF7khHe4ix/5O7El4XJTUkFycvmq0qNVzGv6G2ZvH4XSE
	 PhF8m6ymq9o6VS5A4SePD5mIlr9ke7vX3IkqU/hGma5l7zkC6VbZ6NtTU9vIiFDGMkmK4
	 mlsleH5aON+Sczrl7chjCV+JF8GSqZQP79ObkAwyoj4pWzTm0mUUk0hMhqOZE7VSb9TeN
	 jcoXl/WtqmKYkzFDquQAg2vasKxusJVaT7+1VCosdlaYlyilwg8m7GYXlI24pZBTaNw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218214;
	bh=88tHvxvSDe7LmkCuI8+13H5q8cZF8yUauxNmfCEvsCQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yMGQH/tgqPCm1CB1fLNcmCGDkvYiF6udVvuFsy1XKaEmzQnOt7rG3xCRCtF5xdZw3
	 zVv1dzOmYCiO3o0z7tn06k4+JqW5XQOhJxt/BhN2quRXyNS4YkvYdojNDtFiVw9IQK
	 icIxB++ttR8gUgjVHHp2IMARbIQdEKh7+thpppWHbVguPvg/VGLCyKb9XzfkIm290/
	 mAZfFiXcnRwDXKiuBh+NYm6GYKxi3xBJIfbiXtiRnmVi1lf5g5shthAy0K6vm48v1d
	 701XYLO/fn/ILVY0vyxvGyt9jMy3TRdinle/wIX27s2Y7xzLORTSAKZMqSTERar+AS
	 5K7ftkqLeoOhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 799A180E83;
	Wed,  2 Dec 2026 13:30:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DAC0325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:30:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 83D1E408A3
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:30:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YYgyFyoM70ZT for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 05:30:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9433B40486
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=XVwT6o5W; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Lrzg8kJC
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9433B40486
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 05:30:54 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22uc0J1859040
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 05:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=88tHvxvSDe7LmkCuI8+13H
 5q8cZF8yUauxNmfCEvsCQ=; b=XVwT6o5W51DYBMK9sJfx9WjxQPt/BnWfPk4Pru
 M/nG8PHiY4It1WGbia7olv1NihrXw4MGFWMGpbCbcHl+qE/SmEymaCq8ogZQiRFH
 Qf/tpwJi/y6vKev3X322n+2OdS39SaLN52uhlU5Uuvfm/dllgsmLWnVqDooaqt08
 RS7l/9tIm4NV0MBnT3a0QQKlUiSiIgwoOigpuCySnIWQcliFN5I8R0N51NYA19jc
 JLwiJLhJl/PcBQJH6z3yt0E5mueAyaNJ0hAdyl2qs+oGWwQyNBcaYsGDPE4uoLrc
 NzEX0nlltG0JW8VNk8kzanNAWfOUH256kZ9I2CQMIe3sFV2w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9hmwe-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:30:53 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-384c1cdccaaso903713eec.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 21:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796189453; x=1796794253;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=88tHvxvSDe7LmkCuI8+13H5q8cZF8yUauxNmfCEvsCQ=;
 b=Lrzg8kJCugiBuLHZRgogun/J6hnOq5l55Ms5dzTp0tmsnuOwZ9xvjegkZl4YSSjBJE
 +tJXFg7dwgHSE0T/zDr5PfNKNDFgOPSjh3inY++qZHDiYp1ijhO9gVu/J4VlAq3Fgh/7
 4KCmvQTU9zmkvHsXSdNPF/BDqnQB8ijFlJLM93ErVVkzdr5no0icSkEYkgcq9VASBCqd
 2msTv0VYMrtA3i7WBTnv7sKWLQoXHs5mSD2qRJwQ2e7LOF2S0xVWkKbDtHEAsu04xmG7
 RsGvYE+MXVpU6jpUCmwGgG5NBtaHU5+fScsQnbjySQvPFpjYsX4BldwgI8iylO4o9r1v
 8N8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796189453; x=1796794253;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=88tHvxvSDe7LmkCuI8+13H5q8cZF8yUauxNmfCEvsCQ=;
 b=DZqZnSkvYkHrxXyzmIs446C3kVjwW8aWA2HpuObPvKT0oIOi/nQoG5XC9ICy9ThRaR
 lrdO07tOFBlgiNKepL/Lci32OHmJJyZaAjG/lZ9AQEQIBqtvB1NkoLKUzV6EUnJWNHQP
 hDMke8haYqCazGgoAC9c2KC9j/edRAac7+nAy3WXX9F7xLs8KK9M30obb2K4z+Iqerwi
 +ZBEepVHquvAb5T//3ixhp0BswR0tAsORuKWL/rfF88hF2PiqY4seO246u9AofJnDy+j
 zl+kN553WGoLNieio9j6aD4jf3NxcACsj6nREvwOQWrmbzZlBjDQw/Trp4rwYKDcDrvh
 lc1g==
X-Gm-Message-State: APuU4Z/czBQkRkryqqUeqvEse1RAYG+qGBANwyd/7ealKBCJILSSszH6
 t5FkfwxOoMNJ3H7OY8riFetd60gc2Q8bFk05fYXIfVoCdo+VtoI9hYXntaZaohagiZlDemfvUNQ
 AvhXRQOjdnKucXCpTVPNovWpbG9TuRlPiqEml6UCwVvS9C7Ep8P6VcMtaGl4YRJZgE4hsz6s=
X-Gm-Gg: AZFdTZe3N6D4xoCmpPV8Z70w3QJbyJDCTXmO1c0K0vMvwUcBSO6//h9RTEbA+xBTSQh
 QYzCRb8zdUG2/Pmcpx6mi84gj4SfyxyH/XT9mTsCts0LjODAyiXwunTer7di+3vQ03ajpncHIC/
 /jEJ6rJP6gBsq7kI+k8N2fhmdDt+rEeKuh1CXroxRthKuEJ1ucBBo0gx3yVkwrljPBCfUUM4AwB
 x46FJOxipOVA3hea97k3XeL9qsPIASnE8+llYFqumrCmM3oLn+pHOpskzw+qKI4BvdZKnYmFflL
 v8xsZWEwG5/AR3nZw8m4QESuh9qn2evSXS4mFvGcvjdx/XZ4eVx76i8o/kf1np5wrD9bDJys3T3
 +hLlNjBTuCRCw3/5wC/aVwrlixnhsH0Asvzo41resHfR3/IPQ6RvDDlVB4W2FiAhAQAfP9Zrf7d
 XYWiJTehdkPyI=
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id
 5a478bee46e88-386a69868cbmr48232795eec.0.1796189452553; 
 Tue, 01 Dec 2026 21:30:52 -0800 (PST)
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id
 5a478bee46e88-386a69868cbmr48232749eec.0.1796189451916; 
 Tue, 01 Dec 2026 21:30:51 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm126872261eec.26.2026.12.01.21.30.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 21:30:51 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Subject: [PATCH v2 0/5] ufs: Add UFSHCI 4.0 Multi-Circular Queue (MCQ) support
Date: Wed, 02 Dec 2026 05:30:42 +0000
Message-Id: <20261202-ufs-mcq-v2-0-f46da4733bcb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NQQ6CMBBFr0JmbQkt0FhX3sOwKHUqNUKlQ4mGc
 HcLRjeTvOT9NwsQBocEp2yBgLMj54cE4pCB6fRwQ+auiUEUQnIuJIuWWG9GJpRWpWyro1QWkv0
 MaN1rL12aL1Ns72imbb4ZnaPJh/f+auab96uqf3XmrGBcq7oWtlKqxLMnyseoH8b3fZ4ONOu6f
 gATXr8ktwAAAA==
X-Change-ID: 20261126-ufs-mcq-29a936b4869f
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fad0d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0hAvzw_WgAjhRHJQrkIA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX5qMjbrpBIGgO
 dw8a/NBqd0ixdRNjopGHFDiW1Irrc+beSwa8oDVNoBEV1Qj4CQ/Uq+KIWKlcczMfPkzZzgGbcW9
 jp1TK771QLlTqoCxOwrIQg7kBDmnsPY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfXzmZt0JMIy04U
 DpNE/jrqkLVnhDhVyW9bSYRE72gAnXGJ1ZY4W3Jp1Zx0zLB9IPxr4xVafb8xrhOJaIKFGCIpSsb
 Ui+tSySZfJgEWLFKLu11Eo0zEQVx7tjKSIebIG8BzxvfqK0r+FKkm720OuBkoJvstFO+oPaXrKg
 nMfyTDznelm1/aaV6OBr5xKr+jSMQpR1skWzRUoPuJjLotb+aodIEB6zUML4Iu4jHTYYoGs5c49
 xO0afcl2NnazJZ6Xx+m9f7PLnC5+b39u8YtqSZ114aLgvDcp1k4hxf0pjVrw2+k63hTIsurAZjF
 CL6USDmwT/Mc48XPeHiy+2rJPXyEOliOkBk9kjl848wolsLPXh6tQ+L5JC/gVoQlRADhXkSVN8e
 d65nKsU7ZF6arvkQDlWBV9kAeVOYgXAqiLTgPl7xQmXv9eNYx2FG9v6gbYh5p0I1QE38KAP0V0P
 Gfr08Aq4ozqVQ5D/T2g==
X-Proofpoint-ORIG-GUID: PkqVii4BrqclMscyjlQwh9g_CjqwuBVu
X-Proofpoint-GUID: PkqVii4BrqclMscyjlQwh9g_CjqwuBVu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020021
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:13 +0000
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

This series adds UFSHCI 4.0 Multi-Circular Queue (MCQ) support to the
U-Boot UFS core driver, with a Qualcomm host-controller implementation
as the first consumer.

MCQ replaces the legacy Single Doorbell (SDB) transfer-request path
with a per-queue submission/completion ring pair. This series adds a
single SQ/CQ pair (queue index 0) driven with a strict submit-then-poll
sequence, since U-Boot only ever has one command outstanding at a time
- there is no need for multiple queues, an outstanding-request
registry, or interrupts.

As in Linux, MCQ is used when the controller advertises it in its
capabilities register and the vendor glue can locate the MCQ register
banks. For Qualcomm, that is the "mcq" reg region of the existing
qcom,sm8650-ufshc binding. Every other controller, or a Qualcomm
controller whose DT has no "mcq" region, keeps using the legacy SDB
path. The MCQ path is built with CONFIG_UFS_MCQ, which UFS_QCOM
implies.

Patch 1 is a standalone fix found while testing: ufs_scsi_exec() now
returns the error from ufshcd_send_command() instead of decoding the
response of a command that failed.

Testing
-------
Each patch builds standalone against upstream main with
qcom_defconfig (ARCH=arm64, aarch64-linux-gnu-), with and without
CONFIG_UFS_MCQ=y.

Tested on the Qualcomm Nord SoC with CONFIG_UFS_MCQ=y; its UFS
controller is MCQ-capable and its DT describes the "mcq" reg region:
live I/O over the MCQ path, and the SDB path when MCQ is not
available.

Nord support is not in upstream U-Boot yet. Testing was done with the
Nord enablement series (v4) applied on top:
https://lore.kernel.org/u-boot/20261105182614.2405482-1-aswin.murugan@oss.qualcomm.com/
This series does not depend on it and applies to upstream main on its
own.

Changes in v2:
- Drop the U-Boot-specific "enable-mcq" property and its binding doc;
  detect MCQ as Linux does (capability bit plus the vendor's MCQ
  resources) and follow the Linux bindings (Neil)
- qcom: read QCFGPTR from MCQCAP and take the Operation/Runtime banks
  from the "mcq" reg region; return -EOPNOTSUPP without it, so MCQ is
  only used on controllers that describe it (Neil)
- Free mcq_sqe_base on the error path (Neil)
- Add CONFIG_UFS_MCQ, implied by UFS_QCOM
- New patch 1: check the ufshcd_send_command() result in
  ufs_scsi_exec()

Link to v1: https://lore.kernel.org/u-boot/20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com/

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
Bhaskar Valaboju (5):
      ufs: check ufshcd_send_command() result in ufs_scsi_exec()
      ufs: core: add MCQ state to struct ufs_hba and vendor hook
      ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
      ufs: core: wire MCQ into probe, operational setup, and command path
      ufs: qcom: implement MCQ resource configuration for UFSHCI 4.0

 drivers/ufs/Kconfig      |  11 +++
 drivers/ufs/Makefile     |   1 +
 drivers/ufs/ufs-qcom.c   |  31 +++++++
 drivers/ufs/ufs-qcom.h   |  10 +++
 drivers/ufs/ufs-uclass.c |  90 +++++++++++++++++---
 drivers/ufs/ufs.h        |  39 +++++++++
 drivers/ufs/ufshcd-mcq.c | 210 +++++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufshcd-mcq.h |  52 ++++++++++++
 drivers/ufs/ufshci.h     |  47 +++++++++++
 9 files changed, 481 insertions(+), 10 deletions(-)
---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261126-ufs-mcq-29a936b4869f

Best regards,
--  
Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>

