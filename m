Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAE8606A327
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=op2kKUqT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S0vSkDJm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MFr/tSg7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 47AA58208F;
	Thu, 10 Dec 2026 16:53:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BX8M6IClOkSW; Thu, 10 Dec 2026 16:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EBFB9820A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921603;
	b=XCIsyCwxhMOZBcStIOZZjOfHqWD1qO04c8B8BH+pcPEIIzowMi8eekztwdA6U/p1q892
	 TP0jdAVYhtgElOhCJ5KoHyA8XVood8d7Lnwx2rLkmzvSWPB+vCCGrfmrRYQEAr44LZiWV
	 dGYEA4xowJoCcC/OgvFK/T6wB128NoIf8GN1zzHpWY44fyZEdMghGwgMZ3hUqso16gGby
	 V4sZ1ywa+Ga9sqVa5xcdbtq07DAGsxBZfR1IoCb2caiVMNQ2g3m5Rta1hfMsz/cOLpKH9
	 QuLZ6Kz4fx+WrtcCZITLRppZMVeIzEaAIBkq8hIPFwXohjDAs25W0a5svXThXyKYFYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921603;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Og+Ftw++7b9fBwCgxPkfcTVs27p02WG4CFVujtjzDu4=;
	b=qQ0HYOyz9yMIk2S1x2tKXyR8b4dTvoYEgnRg5Lk4aZn5HXZ4uCESVw95o7tFhYseR0R2
	 lY3kBOXRU9+kIM/ieJBXjcUKl/zz5Nm3XM2AFtciAraQm/Ktg62lgxFRTjAhUy+MReZuW
	 ysggyfNJ8sZWHPxCPKHxe4U9ZE/3Dbecn/wTMUjE7PA+pdRq6UQWY2DKMPao9IfkGqCA/
	 WqAEkRBM8PyILf9SPMted1DR4GwscuYoiVLQKtJJY8r/saNCXfPXcS/xwpVVMbhlXsh+e
	 Gitv7g24n4KgSXEoM+Ctymr4+vcWBRPKfidWTWUfrctfYHTFLMTuGvdFAXtL1YDxNBg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921603;
	bh=Og+Ftw++7b9fBwCgxPkfcTVs27p02WG4CFVujtjzDu4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=op2kKUqT+LdS4nMQOaqLsGxpvbpNPpTiFqPCOXfBy2s3Gj1L6FHyVQwBaRdDQj7FU
	 3pBHFZDKQZ9pv17px9GnqZAgGGWn/XdHjgPdCK5kSClceZRwm+Dtt2R8U+eQP8A7zS
	 OlhvB71v9jELjwUEITfAbS+AnqhU81CBUIHyW2S4hobi6/Z0bb2mP5sP0REBXbXSmK
	 rlOlhe7O4cdr4Fpnr6EQtoSo9K1Q3ckOlJvsDvaV1nq0CqtiXbZ5CAPzA6lCylFcki
	 ZtGwozrZi671NXGfpwoy/zMKqzKB389v2u8Uq/m1/sqi6KOPE/+a3D0Rtf05jho2rR
	 HzPDNyiuFtlYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EBFB9820A0;
	Thu, 10 Dec 2026 16:53:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BB26D325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AD111606A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HbEft04L_Epl for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:42:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 66E6260684
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=S0vSkDJm; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MFr/tSg7
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 66E6260684
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:41 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAD4hkU097729
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Og+Ftw++7b9fBwCgxPkfcTVs27p02WG4CFVujtjzDu4=; b=S0vSkDJmGjzSRP6u
 iFeSewI+U2Q3d2Weu93ytEl3oeuHE5eWrow9bB9Rjk7wzjOx2HEfAXc4bQMiaD0o
 EBGwbsOoqa1uahiD02r3xSOvNeC+UUTqubL5vkrwF26xQBOUWGXccmjxe9TciugV
 UJQ5wvB0DfpuINj+jf1QTWuVWMJcQYMUHz6fx7pWQEvrwMaz6S/cMkTtD271MHvD
 kK5TaSnWpj7yk+vkuNErc0adlEnrtBxlggeWD+t9eOB4g0HcM7Sgq49DTBVqtsSu
 49Nv4eAAFSDkEkT6Vylma7/SANcsa9R0ubmzWUH2Fs2ceXJqOch2Sygg86eIpW2c
 UbGI/w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghnj1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:40 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-339628f2bbaso330996eec.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796913759; x=1797518559;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Og+Ftw++7b9fBwCgxPkfcTVs27p02WG4CFVujtjzDu4=;
 b=MFr/tSg7r1ZZcaEwyfwnGsBrBhGINBFboJ2rXEoRDiX81IuEC/VOgRegalnpvyUO+1
 Z3fTbY1cpkvtOlswsfX76pkYogPLu+XbczF8v2ooI5xR90IFY1M4QqrRuZR6ooDILWmf
 yj+KnV7L6TFAAHOKRR8pri6GxB/sRYZOS2/NnWaCzEir2NtodMRbbtLHv0dneLgR42wh
 007hoLV+TMu+3RfqkukR1Gmj2hQqr6YZTmfIA9stoeUxAFyN7M2K+8JTYQZpFFxJKjU/
 CvgNbBZ0OQy3oFBeRhifdjHK81NojoA1ccCkQ+4i5cS5Zow51KTRvYpNosJtRGel+iAo
 sLOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913759; x=1797518559;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Og+Ftw++7b9fBwCgxPkfcTVs27p02WG4CFVujtjzDu4=;
 b=bjJD8B/4torR6VLHQ3ymts2ifJfECL6yz0qvsoyaAbwRIaqjjlxwT1vifr8V3Mir3L
 Iv7gzq41xbWbFhB0Q5iD5i6dHGJ1DhqjdGRxvgLEpmYQgVTxsgqAxVuq8EeucH/t3Ts8
 9VN/LPDaV/QZRdz4QAy50Q8X/xMw5yh4AlLI59RJS7IUUL5fGye9NKipjSayazxVcFth
 urzhpJsgehz4j21GLfCbvnCUt0qPN7VPtgRsxVIfjB6oBkAvKYsPDOZb+dxD2FF6gfy6
 BUZbaIefoIsnrUpNTAN98L0qkS3DygMKNEfenhynGsuUP8E2Nzahse4FgbH3J3LpEXf6
 V9jg==
X-Gm-Message-State: AB4q+uGrDcgdRBoIo8yVmygarBXY40U5ip095xefYOf25Lw2w87yIigb
 34LVws7LBtAKB8B0x/tI3xhjsGVvC2bLXM8PlQc/0F1JibGT3jXvxwsUz+AVFavxKNgSMzMawo7
 ZKSzSDW07TIwJMHx8GYdbm4sIg0yNPxGjW040lJ090PRgtMyx9cnEhxbgTJW4sM3mR2teymitdl
 vRdP0=
X-Gm-Gg: AZFdTZfgal/GXaNFuLA11lRze43RGVbtqtwpkuhv4Db/YueihK/e4FR1HFHQwvciFar
 bzTQO2nw6DjiW+mBxCu8oNUbFEUQqJXAQUn9AS3rz5nWa8y258UlmgCdMHqGe/L4oSXGhDOHRaQ
 nYDh9NL/JY46zOMfW1M9/DjtjvOG+96m+T1/FdZ5pveK3IdE0V6ofHzbQK2HPYSjo//96SoT9f/
 LCMTPKvt2opmW1PiysSRXrckpZ0ytLtvQ7PTQlT9i7DRzCTUvdBGkDVPm38lrnxvKt6eRC/mPg6
 mFx2DGv9fV8UmdeJ4/uHJgEO4+Qhno8IRhN2mzUN3ENGyaxHN3s0yVdTHGJ+vifYutzY+jKp8FA
 35KaKvLK3+ohJLoL05jnazyEIThISc0zvMv6VmSrgnDeDjk3DF4VG6OfgIm2A5h0GajitqdECJa
 dZ11s8A0hSK+o=
X-Received: by 2002:a05:693c:87c5:20b0:385:1a45:47b3 with SMTP id
 5a478bee46e88-389c3a4a3femr7042522eec.1.1796913758709; 
 Thu, 10 Dec 2026 06:42:38 -0800 (PST)
X-Received: by 2002:a05:693c:87c5:20b0:385:1a45:47b3 with SMTP id
 5a478bee46e88-389c3a4a3femr7042464eec.1.1796913757936; 
 Thu, 10 Dec 2026 06:42:37 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.76])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc8e83sm17714876eec.26.2026.12.10.06.42.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:42:37 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:42:14 +0000
Subject: [PATCH v4 3/5] ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ufs-mcq-v4-3-65b56cb79cf3@oss.qualcomm.com>
References: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
In-Reply-To: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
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
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: 10g0-1G0KXQqES8TmQxRQpn6Gi1mv-xj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX1u4EiB5wrqxr
 DjUtvnOt80P9mA2FotqmwT2rs26UBWiCg3xhuf9b1bGuIZVHEuqpTMcBr81fVfZo4pmC6oGLLFJ
 X0fFGcmeVD9kB6Nh7i0l++XBvWCpp3eLdzQFXW0UA8wFaQ0r5iBNPIt3mPPEJDT3XVwc1vNB7fN
 F2ej1ObcmrX7BIuKmdsk0UuQJK00i7HJ+CIEeYYq2UzHivFosQN6ecyTG7UVdwDUwshcZExufDI
 DTHgOAmtaRyVlTKypm4IwOe+v9AKfHlZFwy2jT4QE+UzCPTq8G0VEykb7oupzVrArb+94/yXjhG
 SRQPUaSzxEIJKrKOY2xMRZ1W2H8t75/Z1D7zBtmbBW9sKGvr1GeZ/bFjFRqXomhRTmGUbY2sSjJ
 WHA8Wc3WpIoK/1LEd5/OBkhaUgryqQahO7KkN/L4SZwo3KJHxU2xfVMiV+jKvw9GCe5B/laugk0
 aglbiM6F1ZstTrJ+QIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX89tVkqr5Z3bb
 w8M48yeZl1lT9nNXk5D4/RIedIRxuW4kaIRVlmS7ZvTRXIQSO0t6YBAVInBR0brvNisMtmpoDTD
 /+v/ZTG5YRG6HDG6mH5u+MnAu6j6hpE=
X-Proofpoint-GUID: 10g0-1G0KXQqES8TmQxRQpn6Gi1mv-xj
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1aba60 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouec130AJoygNlaUURN6KQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=66b3Vx0zeeMMWPJgu4gA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058
X-Mailman-Approved-At: Thu, 10 Dec 2026 16:53:15 +0000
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

Add ufshcd-mcq.c/.h implementing the generic MCQ submit/poll/complete
path: ring allocation (ufshcd_mcq_alloc), programming the queue-0
SQ/CQ config and enabling it (ufshcd_mcq_make_operational), submitting
a command and polling the hardware tail/head pointers for completion
(ufshcd_mcq_send_command), and reading back the OCS of the completed
entry (ufshcd_mcq_get_tr_ocs).

Like the SDB path, the completion poll watches the interrupt status
for UFSHCD_ERROR_MASK and fails the command at once on a fatal error.
After a timeout or such an error the command's CQ slot is left
unconsumed, so a late completion would be matched to the next
command. Instead of risking that, stop SQ fetching and fail every
later command with -EIO. The OCS is reset to
OCS_INVALID_COMMAND_STATUS before each submission, so a command that
did not complete never reports the previous command's status.

Add the SQATTR/CQATTR/MCQCAP register fields this driver programs, and
export ufshcd_cache_flush()/ufshcd_cache_invalidate() so this driver
can reuse the existing cache-maintenance logic for its own SQ/CQ rings
instead of duplicating it.

The driver is built only with the new CONFIG_UFS_MCQ option; without
it, ufshcd-mcq.h provides stubs and the core keeps using SDB.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/Kconfig      |  10 +++
 drivers/ufs/Makefile     |   1 +
 drivers/ufs/ufs-uclass.c |   4 +-
 drivers/ufs/ufs.h        |   2 +
 drivers/ufs/ufshcd-mcq.c | 210 +++++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufshcd-mcq.h |  52 ++++++++++++
 drivers/ufs/ufshci.h     |   7 ++
 7 files changed, 284 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index f174ca0841d..c7aa1b9984c 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -8,6 +8,16 @@ config UFS
 	  This selects support for Universal Flash Subsystem (UFS).
 	  Say Y here if you want UFS Support.
 
+config UFS_MCQ
+	bool "UFSHCI 4.0 Multi-Circular Queue (MCQ) support"
+	depends on UFS
+	help
+	  This enables the UFSHCI 4.0 Multi-Circular Queue (MCQ) transfer
+	  request path, as Linux does by default. It is only used on a
+	  controller that advertises MCQ support and whose vendor glue
+	  can locate the MCQ register banks; all other controllers keep
+	  using the legacy Single Doorbell (SDB) path.
+
 config UFS_AMD_VERSAL2
 	bool "AMD Versal Gen 2 UFS controller platform driver"
 	depends on UFS && ARCH_VERSAL2
diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
index d60440ca119..d78798a1c2f 100644
--- a/drivers/ufs/Makefile
+++ b/drivers/ufs/Makefile
@@ -4,6 +4,7 @@
 #
 
 obj-$(CONFIG_UFS) += ufs-uclass.o
+obj-$(CONFIG_UFS_MCQ) += ufshcd-mcq.o
 obj-$(CONFIG_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
 obj-$(CONFIG_UFS_CADENCE) += cdns-platform.o
 obj-$(CONFIG_UFS_MEDIATEK) += ufs-mediatek.o
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 1fb1b4bfae2..b922012b740 100644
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
index 8f95b88ccdf..0be25506511 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -848,6 +848,8 @@ static inline void ufshcd_rmwl(struct ufs_hba *hba, u32 mask, u32 val, u32 reg)
 }
 
 int ufshcd_probe(struct udevice *dev, struct ufs_hba_ops *hba_ops);
+void ufshcd_cache_flush(void *addr, unsigned long size);
+void ufshcd_cache_invalidate(void *addr, unsigned long size);
 
 int ufshcd_read_desc_param(struct ufs_hba *hba, enum desc_idn desc_id,
 			   int desc_index, u8 param_offset, u8 *param_read_buf,
diff --git a/drivers/ufs/ufshcd-mcq.c b/drivers/ufs/ufshcd-mcq.c
new file mode 100644
index 00000000000..8af830769ab
--- /dev/null
+++ b/drivers/ufs/ufshcd-mcq.c
@@ -0,0 +1,210 @@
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
+#include <linux/iopoll.h>
+
+#include "ufs.h"
+#include "ufshcd-mcq.h"
+
+/*
+ * Submission/completion poll timeout, ms. Unlike the SDB path, this
+ * applies in every power mode, including SLOWAUTO during early init:
+ * a command that never completes must not hang the boot.
+ */
+#define MCQ_POLL_TIMEOUT_MS	1500
+
+/* SQ stop poll timeout, us */
+#define MCQ_SQ_STOP_TIMEOUT_US	100000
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
+		free(hba->mcq_sqe_base);
+		hba->mcq_sqe_base = NULL;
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
+	hba->mcq_failed = false;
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
+	dev_dbg(hba->dev, "MCQ operational, depth=%u\n", hba->mcq_depth);
+
+	return 0;
+}
+
+/*
+ * A command did not complete: its SQ entry has been consumed but its CQ
+ * slot has not, so a late completion would be taken for the next
+ * command's. Stop SQ fetching and refuse all further commands rather
+ * than risk matching a command to the wrong completion.
+ */
+static void ufshcd_mcq_fail(struct ufs_hba *hba)
+{
+	u32 val;
+
+	writel(SQ_STOP, hba->mcq_sqd_base + REG_SQRTC);
+	if (readl_poll_timeout(hba->mcq_sqd_base + REG_SQRTS, val,
+			       val & SQ_STS, MCQ_SQ_STOP_TIMEOUT_US))
+		dev_err(hba->dev, "MCQ: SQ stop timed out\n");
+
+	hba->mcq_failed = true;
+	dev_err(hba->dev, "MCQ: queue disabled, further commands will fail\n");
+}
+
+int ufshcd_mcq_send_command(struct ufs_hba *hba)
+{
+	struct utp_transfer_req_desc *sqe;
+	unsigned long start;
+	u32 cq_tail_slot;
+	u32 intr_status;
+
+	if (hba->mcq_failed)
+		return -EIO;
+
+	/* Never report a previous command's status for this one */
+	hba->mcq_last_ocs = OCS_INVALID_COMMAND_STATUS;
+
+	sqe = &hba->mcq_sqe_base[hba->mcq_sq_tail_slot];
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
+		intr_status = ufshcd_readl(hba, REG_INTERRUPT_STATUS);
+		ufshcd_writel(hba, intr_status, REG_INTERRUPT_STATUS);
+
+		if (intr_status & hba->intr_mask & UFSHCD_ERROR_MASK) {
+			dev_err(hba->dev, "MCQ: error in status:%08x\n",
+				intr_status);
+			ufshcd_mcq_fail(hba);
+			return -EIO;
+		}
+
+		if (get_timer(start) > MCQ_POLL_TIMEOUT_MS) {
+			dev_err(hba->dev, "MCQ: timed out waiting for completion\n");
+			ufshcd_mcq_fail(hba);
+			return -ETIMEDOUT;
+		}
+
+		cq_tail_slot = readl(hba->mcq_cqd_base + REG_CQTP) /
+				sizeof(struct cq_entry);
+	} while (cq_tail_slot == hba->mcq_cq_head_slot);
+
+	ufshcd_cache_invalidate(&hba->mcq_cqe_base[hba->mcq_cq_head_slot],
+				sizeof(struct cq_entry));
+	hba->mcq_last_ocs = hba->mcq_cqe_base[hba->mcq_cq_head_slot].overall_status;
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
index 00000000000..1525a21d6c9
--- /dev/null
+++ b/drivers/ufs/ufshcd-mcq.h
@@ -0,0 +1,52 @@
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
+#include <linux/errno.h>
+#include <linux/types.h>
+
+struct ufs_hba;
+
+/* Minimum ring depth needed to let the SQ/CQ pointers advance */
+#define UFSHCD_MCQ_DEPTH	2
+
+#if IS_ENABLED(CONFIG_UFS_MCQ)
+bool ufshcd_mcq_capable(struct ufs_hba *hba);
+int ufshcd_mcq_alloc(struct ufs_hba *hba);
+int ufshcd_mcq_make_operational(struct ufs_hba *hba);
+int ufshcd_mcq_send_command(struct ufs_hba *hba);
+int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba);
+#else
+static inline bool ufshcd_mcq_capable(struct ufs_hba *hba)
+{
+	return false;
+}
+
+static inline int ufshcd_mcq_alloc(struct ufs_hba *hba)
+{
+	return -ENOSYS;
+}
+
+static inline int ufshcd_mcq_make_operational(struct ufs_hba *hba)
+{
+	return -ENOSYS;
+}
+
+static inline int ufshcd_mcq_send_command(struct ufs_hba *hba)
+{
+	return -ENOSYS;
+}
+
+static inline int ufshcd_mcq_get_tr_ocs(struct ufs_hba *hba)
+{
+	return -ENOSYS;
+}
+#endif
+
+#endif /* __UFSHCD_MCQ_H */
diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
index e06911f292f..6453464b043 100644
--- a/drivers/ufs/ufshci.h
+++ b/drivers/ufs/ufshci.h
@@ -119,6 +119,13 @@ enum {
 };
 
 #define SQ_ICU_ERR_CODE_MASK		GENMASK(7, 4)
+
+/* SQATTR/CQATTR bit fields */
+#define MCQ_QUEUE_ENABLE	BIT(31)
+#define MCQ_ENTRY_SIZE_IN_DWORD	8
+
+/* REG_UFS_MCQ_CFG - MCQ global config 380h */
+#define MCQ_CFG_MAC_MASK	GENMASK(16, 8)
 #define UFS_MASK(mask, offset)		((mask) << (offset))
 
 /* UFS Version 08h */

-- 
2.53.0

