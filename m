Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D983606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 13:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M14MSucy;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZKamGYQ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z9MeDK+y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B56061BAC;
	Fri,  4 Dec 2026 13:01:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ru8MO2NVPTDs; Fri,  4 Dec 2026 13:00:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B9D0608B1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389259;
	b=P2gz7o9kFDtiXwzynIS4l7BTLDXj/VYqxknQHIUCRPbTDb9GURXPov4Wui0cy4FptTOU
	 oHKihqlt53P1ndZa5obRW6uGfDxDeTUy0hGTKseIBKP3WfR3B9XNQo/0vU9JmWS1xnQW4
	 kgwsbW1HAWQsk9/oK25+H3yzQR7fP2vGPZW27JwD1Pj8liVuXC4Acsbn+HFm+NCdXyF+W
	 WgYW4L3XGAT06skRQ3xTHFHdWPb1NYO1WRt8/DKuaIdzsTMUAS+dkY3YHYSDzQJIuixOA
	 mX9cj8DvpHDBW9b9YTwqkmjcDP/I43eYAEljMzOzb4IdP2XdgBGy5Ho8k+eWaE0uOSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fZcBCcj0RD3QprlVPKa+i6tAE27TPc7w6i91rfvra8U=;
	b=rI6zFEEHmGACasecelgHO+7ZVKkOYWpmEb/Nu6be7VwqPwYj8ZNFObXvys+xFMwfKrS9
	 RJDQm5Sux9Va1J2736HhIbRHTjbGXu5SySTioYYkVoW0GkmCn3KlzAoqVdpghY47HOFRg
	 tBGfNfaCJ5yGXva+AWLE49ZXhzITyQ8Cb23ZPhDphOFIEfPaw00a0L0wC4eLRenP91nqP
	 y/rdhZyMWEM7uGh9hiieQvShn1JhW2gXqVWIfOavdRukZ+4oF6AA2UNCkFDMrap99F1/Q
	 gjf7Fq9pgwfovEKowbpooXR41M4nnLgiOa8cdg8AyTqfJeF0ELgceDycGiRl3vtyWVw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZKamGYQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z9MeDK+y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796389259;
	bh=fZcBCcj0RD3QprlVPKa+i6tAE27TPc7w6i91rfvra8U=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M14MSucyzKNNJpH4mjnBTxFm91Qon4u5DN5KUlR6eC7FdVj9L2p+Ei8DiDvBc4rR/
	 itHrz3aJUxH/kPMT+/zS00012QBtsyhrCACrslI2DNWy9IbM7SZ1xdsHwwyHluRkMP
	 RNVhaBrl3u8DpEHm+LKzhpb236X7CUpYjuerpk9WblgK6chBr5YIyZ4cfg4cqDgZjv
	 nFaBf33bX762DcFaSeOm6NMPpWHKX5vvQqSHVHikxBx2SuhPsQbGlWBeSmNRyDMzdg
	 bD8XfOs/GKTH4gbMB1TGFRbfEf5js3tMdANTVkunAyFygSualxoeV4ruyEWfX1B4FI
	 ZO8FYf3Qrgf3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B9D0608B1;
	Fri,  4 Dec 2026 13:00:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 605792A8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:42:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 460A2612B3
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:42:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jaNlF8cHTnid for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 08:42:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2453B60EDE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=YZKamGYQ; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Z9MeDK+y
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2453B60EDE
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:41:59 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B45Gdh21060465
 for <u-boot@lists.u-boot-project.org>; Fri, 4 Dec 2026 08:41:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fZcBCcj0RD3QprlVPKa+i6tAE27TPc7w6i91rfvra8U=; b=YZKamGYQ4KPYx9od
 MtfYr1wc7f7eVQPojAYLHnTr9J79RY/hBcoFXVT2otwn7o24XZgsvzbrBoBR875y
 DKvDeDQC5XJkXbaFiF+nCULSLzgcP2IInjukqA9kAAvnnG+9JxpKwCQZrpAadA6X
 dChglUcPc8V0mBNZG8zkiLcYfsJhbfhj5IRycXuvMkDNKWYmJ6OmhW94j76hL+Fv
 u7D3rbEHlAqoToyDCc/jgo0FQVxwAPZaID3240zFXJSSjXgfRhXa5I6omJskeOCt
 bs6VJXiAZfMMEvWIyiDrOVGaLEcjbVuL0DqZjgaa1r2uyynbx1pai7GsUzRAhGwh
 l0zDFA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0kay-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:41:58 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-30c58d35c0aso145203eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 00:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796373718; x=1796978518;
 darn=lists.u-boot-project.org; 
 h=date:content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fZcBCcj0RD3QprlVPKa+i6tAE27TPc7w6i91rfvra8U=;
 b=Z9MeDK+ybkR6Cl7Ii4fNdVMRnLQNgEUE09js1CEODxoiipH83nrfsu32VCdqLrw6zo
 aUCIPyeNoJUTk8Q/RebjNrpSSeMUoMdJTYBfczieLZvTuOJY0y9neJmmI2K0o2QwTOu7
 fpzFFLhzKG6aTbtePX4eT17DKH8v2JAQMhHupsDieleqMJGBVe8Pvp2OdRCgAW+/b/h2
 AlrqOxm36pPWMHs5qigJ8btXBsSgNdPgPQXCVWK8a5OqDz2m9KFEzMRdHI36ujl7iDEq
 nk62g4OsAhu1vQm8EnGjzq2XFTXnQ9X7DINjfZ7Ns8WX4INwTKlK5uUn7nza8eYJmcUw
 abug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796373718; x=1796978518;
 h=date:content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fZcBCcj0RD3QprlVPKa+i6tAE27TPc7w6i91rfvra8U=;
 b=YQbJHMqhz6HwGhvfI/l7RacK8+f/Dhir4yK0zZdXcnv8qUwQrdkKnza37/RSvNbyWH
 JwMfRFMxR11GXQO6aeHqRNZ9vdrH6ahaAxsBJc6wfoNXS3MliH6dDyQE7ngSf6Wxjub/
 WsDX1MtuEPCqZIO1hLaZgvzlT9OwS32oOx7yWBop5Unw/GnSBBJiwCALKbsWlM0sQzFD
 3Nx90rbv5awEFD/RqXlwC0ufyb2gZdZ9ULCAbn+Ffocny9JZVt49X2401TIj/m5lFGVF
 /RLvT7ueoEkO2ySt3AbYnObHC4499xQiOZShQhiPwAxpquyK0oV710oms0KtkKSl8omh
 VnCQ==
X-Gm-Message-State: APuU4Z+KiJE4hc2Hdr0tAkoko+vxYuXyQJhALgYyvjHK+MGPCpFjvf0J
 +2sfManTahWG2UgNdPJANw0apdfNtITh4/eTv8mM29C5jTJpwrYoUHyp9hMwneid3L6yC33EMh0
 9Q6Z15q/ZLmF2W01myh+/RpzSbh4/xMT1G+Cf4kVg4nRqMNgN5lCGefZLXCClNUkuJdlk2rE=
X-Gm-Gg: AZFdTZdf5Dm2aiJjfF0dglLZEUHpt2wpVEOmYl+bI9q0mm7V40DXguBdAve21pVLjjA
 /WAedVuwgE0abn1+iWu11NFRYKw0s+v0a7LpfuAeXR66ciNACoePFvOYas7ygP31kiSD3TVwvbl
 /ma/Y34eJQ8aeuSrq+s/XYl8wIg/nm+J0tHulHe9KUoL5SwljJJj17hjtRGlJvpL3DHgDc/zqe7
 GXvo03LcH2IYt4sOzqDpwBOTx7FUhXRLH3bPBdfGGM832vA+4kWspJHujj7sws2T9lgQM6XX+Yz
 Pj1KavSbl7Net0nBYKLfn2Kydi3doDa4bbS7Q/34YDnYPufOBO4XwyCswwuXNgAdNrtBYWBRFMS
 uaogEKkhUQQFSfsGxklc+SaO1VwJQIPxkNc4X6HUdCMrJ0sXTpvcQo53juNQoh+/Oz2/gAlB0ep
 RRVvQwkm5C8Fkw
X-Received: by 2002:a05:7301:1a86:b0:387:556f:93a6 with SMTP id
 5a478bee46e88-387556f9411mr978568eec.1.1796373717939; 
 Fri, 04 Dec 2026 00:41:57 -0800 (PST)
X-Received: by 2002:a05:7301:1a86:b0:387:556f:93a6 with SMTP id
 5a478bee46e88-387556f9411mr978534eec.1.1796373717359; 
 Fri, 04 Dec 2026 00:41:57 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.230.144])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm5865823eec.25.2026.12.04.00.41.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:41:56 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz?= Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>
Subject: Re: [PATCH v3 4/5] ufs: core: wire MCQ into probe, operational setup, 
 and command path
In-Reply-To: <31950c89-9ed3-414d-9a14-6edae00d015b@linaro.org>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
 <20261202-ufs-mcq-v3-4-b24e163aa980@oss.qualcomm.com>
 <31950c89-9ed3-414d-9a14-6edae00d015b@linaro.org>
Message-ID: <179637217604.12666.17474046885271572463@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Fri, 04 Dec 2026 08:41:50 +0000
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNCBTYWx0ZWRfX2Nu14YfsRXje
 MYn+4vtck0AXWr0KpjQItUsAPlIFCRgazUjdhTyscN5nZMOvzgqV8LqJ2wc1kb7HeH9ByUdNsci
 8xVZelE8SQnrPL1IHo8BnIbnF46X67cwpkJoA1CvlF8oIP1z1ZB/GybdjQE1ZhcrVpjvugXV0tS
 6yFJgeQmddNuzzvEFE7DnSNdH0ckEk2jJ+aiVa+T5KaLpZ00HeI//w8V2EnR3z5eV3xnlb1H0fp
 yV1lTWDLnCqyG5tge9y8wgTmPVYXqEcp6agzlNdcxf6iObybmnK/kpdmRHEfFhFYYkfkAss1z+6
 6WUNgN8ScMZtqN6S8BATYEQoTiXZ8JdephAH9PtiMhcAVBC3IY6h5VOiQdJrqycCsfWLgaMwdep
 1lGNVAesX8wx9rsFlvpjHxbpqRHFS0Zcq/tTcsw1mgtuCQ721bkOLQdNPMiLDJUbW2YBLBHsQVy
 K3JqyCSQIiOlmsp8bXg==
X-Proofpoint-ORIG-GUID: _lJTUCJ1RXRRAGeU2crwejFSLL23R0S1
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b127cd6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9Goc2DGw7r6NbAdAXxNxgg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=vTNfTfsBZR-kCc5CzVQA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNCBTYWx0ZWRfX/04phlRXIOIl
 AneliPwjcCWTFE12tr5cXqtA+cNRVwAXDpiSB/YMwrbNCzTuw6xh7uO5Y0aUKOs1aW4Wy7ZGP2a
 Csfd8vkhhE38IPB+U+glwz0/STzf5eY=
X-Proofpoint-GUID: _lJTUCJ1RXRRAGeU2crwejFSLL23R0S1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040034
X-Mailman-Approved-At: Fri, 04 Dec 2026 13:00:58 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 09:18:18 +0100, Neil Armstrong wrote:
> On 12/2/26 14:27, Bhaskar Valaboju wrote:
> ...
> > -		      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
> > -	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
> > -		      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
> > +	/*
> > +	 * Configure UTMRL base address register. Task management is
> > +	 * independent of SDB vs. MCQ selection, so this is always needed.
> > +	 */
> >   	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
> >   		      REG_UTP_TASK_REQ_LIST_BASE_L);
> >   	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
> >   		      REG_UTP_TASK_REQ_LIST_BASE_H);
>
> We were not writing the TASK_REQ_LIST before for non-MCQ, is it really needed ?

The UTMRL base writes are not new, ufshcd_make_hba_operational() already
programs them upstream for all controllers. The patch only moves the
UTRL base writes under the non-MCQ branch, since in MCQ mode transfer
requests go through the SQ/CQ instead. Task management is not affected
by the SDB/MCQ selection, so UTMRL is still programmed as before.
For SDB, the same registers are programmed as before; only the UTRL
writes now come after the UTMRL ones, which makes no difference as
both happen before the run-stop bits are set.

The diff makes it look like a change because I split the block. In the
next version I'll restructure it so the UTMRL lines stay untouched in
the diff.

Thanks,
Bhaskar
