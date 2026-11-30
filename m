Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4006D606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 10:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U44DJBSu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qu79fBRB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AjNoID8s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0A97405F0;
	Mon, 30 Nov 2026 10:05:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2z0NMFASlBtm; Mon, 30 Nov 2026 10:05:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DCF93405E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033109;
	b=lzSsyF3vFWwCPrsvPB6UAW3ODmqw5GS6Pq03idfjHBhwDmQhpsaE7R8qsCU36+Tdv0cb
	 Y+RDq1hTgopFCfY7yKoHslrDMdrn3Gthp/nwnYfs1hWJr37BwTpuBHp5SyDEBQ34ZSTCc
	 GQV809hcYNFtG67PTiX9LA987aoykwXMa6PYvfEa1WSFPLsNuys0kPtvVTHv9Qt93oT8s
	 MUbTV3muIwuyDDAXBO+DJvMNlg0HC6nbyiEtM+AAFUvQLPPLkJDFnFx8b1rASgO3B4CzL
	 67xmLB0BTmd4SRw2dXJ9p3RLVHQAgO++aaseEKa1fh2cHEYGXDv9t/BfIZASbqPVDDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033109;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YLpcPBM2d80251De4bJHhbEVkIRpYpSKcPBrQ44a7KI=;
	b=s9zn6X+c859v5Ud9Gm3aVoGY0OtuO8ffWJ9WjnqzNS5dxjR97RM4JzLr14I/aiWGtfCd
	 RaJpTp2q4SJXS8UhvnBceJLtZR4QP3gRMNYguRZOhv5vFd4k1G2eVSeQj2x3PzaglQe3x
	 TRFf+HQwSWFAmHDrJbmDYGKzVNvMXDpuTR2fci8gssJUCIIwjwFuj7cMDiiGnP3ctVLLs
	 o7cHZZYavsh67rGXwujifazBevvD7lIAt3DBLLWp/lJfG7zTTYFrNYbiJTzIxzQ9LI854
	 hE6jHVNDgGhRzRA8pW0MIrDRMmKvNTH4FUZedgDusZrQy+uGUoHF/ky7lS14DXs/F2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796033109;
	bh=YLpcPBM2d80251De4bJHhbEVkIRpYpSKcPBrQ44a7KI=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=U44DJBSuiTissVEWZeri142K6k0/EkJ5yMZTfBcrXKCMX0eJmKoWdBH/IuWVwSE7/
	 2X0eMkkPHPrrvm4p/Em3juzVw7833zjuGx5DCstICtq+5jFOTzeOlxdWgr3GOw7Yi1
	 nPU8WvyK7j5NiuVAwh94SR1qD7bqylpQS5o0Q3ODsftI0CjLBdIMLfpIkwQm6dlD6t
	 ocsSddYHRcYgSbAL58PvYkiDyI3rlLoMBGmNBAlByi5Vob1c2LU8Dwx1zftaTGF0Bv
	 FMKNBAx+9WTFOSNymaFyUyKUXXYb/3aHInDMMjbu6w+ZEBtLpIaO/bH7UUzDB9DQ7D
	 kvKY+4SptdIjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCF93405E0;
	Mon, 30 Nov 2026 10:05:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F40C3373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D9FFD40072
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QQ3ZXFM3edC6 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 10:05:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 812C840064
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
 header.b=Qu79fBRB; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=AjNoID8s
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 812C840064
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:03 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9Ut9r576121
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=YLpcPBM2d80251De4bJHhb
 EVkIRpYpSKcPBrQ44a7KI=; b=Qu79fBRBHmnDaMlm1aqvE6BYiPkq1IyTpO74UH
 8c3K3L+T2NOa2ws2+S6in2oefTDke4eixSye2hzbxmsr88wuJy6hbJ5iO81uq9zm
 Q6l95paYFWPnL95vQXwsJlH5+DZr57rw737NuVbHQYhf5JrTbLfMFLcMZXDxAJVr
 iJmRuTiQTEw8RWfG3gWInRPP5HvhqWDn3+WZdaEFHFz7BngL7pBhB5zI4k7xHz2/
 glKT0IvApReX1azCh5dUl0FtR772bIrP5x/ilJeJvngf65mutZ6uXs6B5Kf1t6y5
 WaYmCHidJyZgaQZshG2tsUn02UMHeu7GwmWqZtD6lIHoTQDQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgpmm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:03 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-384c78aa0dbso12774784eec.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796033103; x=1796637903;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YLpcPBM2d80251De4bJHhbEVkIRpYpSKcPBrQ44a7KI=;
 b=AjNoID8sLqdnTtYIGV+bd4ib9rz8lA86ei1U7ShxQ09XtHSUgl/UBpjw8+8pAjHSDX
 uaVaK93R1xQWkK88Vllm/eH4XIgkewr8Ff0nkQxQB8A5uI0Y4KK+IQE2ZD6miJCcCMHM
 v++PCcF8immtT/8fbwMTCkeSoifF223b+C8QglgIm6tiZvHIM2ssBIVCCTJoDpORWg1H
 hBER4R4XXpM6ditsK31yUtGISEZ1rGDwbacbM2VIkm0n6PR/4VB6aHDLOYpO+S09qWA7
 Avjoc63Vri3RHcyO+/eg5pCZ3CHzGLRLYJG3p28nVupFClMfPP7ma0lH0ESB7vsopf65
 6Kyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033103; x=1796637903;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YLpcPBM2d80251De4bJHhbEVkIRpYpSKcPBrQ44a7KI=;
 b=SHs5ZTEWg5lUu7787twgHJ8xqxn918pi/E8tPndrHGZJpew/cuF3znvAKAJ9Yhvx/O
 cOIjWTAVetg/hko5Ux+B/81gbD3z+K3QqE5ugPX7e/XiFxAbmTQ5HGzxx2xJEuLiqCDe
 xW9FMGCoKqg2ZykQ8UKxNcshT4h/SWdixLJOjxbp1ksebWa/uM4b1RAlGK3anoWYHRNS
 Pp5AxJt09s4eBI1zwh9GTwxGCJLSz2u1E0f6oYiw1kATKRz8Anmf7Z+7p9k7cqOBLDwC
 jswlLAqJxz7Ydjx+t3RjCwtz2/BQj5w+mD1cTwKuttXZYabURbkrEwl2ePBJUGekLtqk
 4QEA==
X-Gm-Message-State: APuU4Z+hHhisT91Y5F5NmPgVZqgHtvVKmr6uEY4gw/7RAVT4lvwm7jfr
 3ehwn+mfJbdakpAcPJp0h873L1enRuDn5ZP76KGhTpFqNp9LqZwcvGtEI/MY1MFq3qvhj1MveMI
 6WnOfxMSraITwPfMtj0VhZ+NyOACQ8y9C86l3Yf37UhahUjZRekc9hDbkLcE2JP2DD0EtU8A=
X-Gm-Gg: AZFdTZeRQ/Wf670Ex2PP9mcYOhWPxS7MVVW2CsEQYTBpgej4mU0gNP0yLjFLhsMW1od
 /PvtbhKUds5vBKnpdEZO3PXZVJfDXWUqBj5uunmW/LNdzxmlVzqqhx+WxE/DJaEtnQisPNTHCab
 aI93/6JQ7GNJXtOLS6BpgOHLLo8RiQ46WzJN1ikwT99oKRr6/haza28kZVxh9/Uh1Kk1O5L0ghW
 YoBPlChxnxAXWpFliFBNNu3Tf/Xa82HMZYx+LEpJpiJ5h/R2zCSeetX2d3LQx0ZNAS+1etVK5W3
 g4OFysKMkVatrSryoFZF7lKpImKD7wY42AIvhRV6feizv95Cpg+69tJX8jBqIrTbDtUP1wS8uDG
 8W/i0UeVDm6GBmZ11rShyTEjzVwD7XfP5r88WAClUgiFtvjcLvnQOh09AubPPU5dQWBJu9XKame
 bdj9Ek0HVsO3+M4bVAJeGQmHZoLWqaGwVx72uCDpl0y9u0uvp4S9TfdFlzBzUP/hk6igzckfFkH
 qgTMg==
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id
 5a478bee46e88-3856c9a302amr20199149eec.2.1796033102535; 
 Mon, 30 Nov 2026 02:05:02 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id
 5a478bee46e88-3856c9a302amr20199115eec.2.1796033101947; 
 Mon, 30 Nov 2026 02:05:01 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38707b612cbsm22660137eec.4.2026.11.30.02.04.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:05:01 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: [PATCH 0/2] disk: part_efi: fit a flashed GPT image to the disk
Date: Mon, 30 Nov 2026 15:34:46 +0530
Message-Id: <20261130-gpt-fit-image-to-disk-v1-0-9de516d88948@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAD5KDWsC/x2MWwqAIBAArxL73UJrJNlVoo/KzZbogUoE4d2TP
 odh5oXAXjhAV7zg+ZYg55GBygLmdTwco9jMoCqliZRBd0VcJKLsY5bxRCthw9bYaWqIdK0N5Pb
 yvMjzf/shpQ+eK+G7ZwAAAA==
X-Change-ID: 20261129-gpt-fit-image-to-disk-89dbb5116369
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Denis Mukhin <dmukhin@ford.com>, Carlo Caione <ccaione@baylibre.com>,
 Peng Fan <peng.fan@nxp.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796033098; l=1156;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=PU/3GY4eoSX7jpKB4nbAlLtTReDpQ/q/ZRoOfbXTS+4=;
 b=qqrOPsxT9vRezrpP9DSQPgvPdD+vilbkLuHx0CbuBOIDcfvY/ANcoEZZ85K5Rqk3oCZsFudYV
 XtvWFrwJ6FyA5wCXEUY9sLIy4McHKdv42CjZgVNWShYEBBx5qOjjFF6
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1h0OaRYridF4
 et98GEMxzY/z2UzP8aaVVSYRIXqGC47TjnFWfyjdUucCtbgdJLVIfFjhCsV5EAZp1gwdDJQRU+3
 IdOZWHjgY1/acFtXG6GihJOwavOjbOgQToo03ppY1UGmfi01Q7USRtloHN0CeUxuAQadULEw8bP
 kBEufi8u/VC79I/LDAc2spIbgPuDc9DI8N8eV1pByNj8rDsSee+oC3H04A27fN3F/ivOwt+yvKF
 M3pauDDZIZx8DU3K6K1VPVXT4JswPZ03TTqGHrkqMR6EhKBJx0JMmS8UjJ8BmgX/SiD6AWPZi4V
 07Ww4UtNWTu8xLMu1w5KGKxPVEAscoIintqi6YiS5XIZWZiJtdW6XD9m1YQsguwtGAm5/QoO2pr
 px3WBqdX3d9Te2GA1iUOYI0rtTL79CeVpW/X50w8zxxMH2BjI4GYM7OGp+R/tKCDY++8FryUx39
 1kTtxrpJGtEd9QVQVIQ==
X-Proofpoint-ORIG-GUID: O0JKO3lsbv2-00Nv6MrhhsugvUlfwkRu
X-Proofpoint-GUID: O0JKO3lsbv2-00Nv6MrhhsugvUlfwkRu
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d4a4f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=BfnuRLiirmhRbxkX-PoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8EQQPLdwt88v
 yaXAnFC5pQzZ6hshenKs7QcIp0RS6jx6RrUU8ThJUMqmq+P1NhQR0r/3c6aSrAvZyH5xhsSyPX1
 Ozil0nJq4VAsJWDCNZKmF7/kDom/xcc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300039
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

"fastboot flash gpt" writes a GPT image to the disk as it is. The
image is generated on the host, which does not know the size of the
disk it will be flashed to, so it is laid out for a smaller size that
fits any target disk. When it is written to a larger disk, the backup
GPT lands at the end of that smaller size, which is in the middle of
the real disk. Flashing the partition that starts there overwrites it.

Patch 1 moves the backup GPT to the end of the disk.

Patch 2 adds a test for it.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Balaji Selvanathan (2):
      disk: part_efi: move the backup GPT to the end of the disk
      test: lib: Check writing a GPT image made for another disk size

 disk/part_efi.c     |  73 +++++++++++++++-
 include/part.h      |   5 ++
 test/lib/part_efi.c | 237 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 314 insertions(+), 1 deletion(-)
---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261129-gpt-fit-image-to-disk-89dbb5116369

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

