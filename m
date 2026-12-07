Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A89606A321
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tNoWvQsT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LfEggDE0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c4eY23Vd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 28FA6405F9;
	Mon,  7 Dec 2026 17:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RjJyhQl2FOmT; Mon,  7 Dec 2026 17:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DA103405AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796664621;
	b=SVkSccMF7oRp8l1cICGpngp1qXoi8eIqMaJbN/ygHi5msIJldGWf+O6J3YzMe0wcXEaY
	 DvDsj8E7T5p4KP/ePbB3ovtdAX3Zme+lNkFuBwDNvYV43VwOh51WUJgpnXtjQqslp8rR/
	 ir8SFKfknThuzobzQ8rpqyBCHCmUHwxIEojE2wC4mBguJIjIcfRoKyjl08G8rHILIKFLJ
	 Q0AqNV2Q1ruodeH4au6iMnjCH2K8AmL65smTfhu4PYwOnhtsEHzZdieGPArHBL/TZI3n0
	 zPeOjiUJ7kt1JCfJDltJt7FrwuykwqHeF8Sa/L78yZwk+xUjytojNjtu5YEoHsI3HgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796664621;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=47QidaXSHPepUSnlFuUR+2P0H5QBQ4EF9DB80mP/pcg=;
	b=bfkFVoN6SpEbFDowA6av9pXMUEaAg60/VebAVVIwYLSNMqfqmzVhFx4QRN3Rc+y1+1X3
	 Q5t9fCsONz6z1GF+zuo/GV8p47xiv7fGBq0WFX8ASlnEp8MzQ1uSket7Y2lQNnXvW36Ht
	 bI46l+5HWXwnLNyWjsyQu4ObkOLk8DiZ7QzXV4JinldwcbIm6XKdqetAgL6049Jata4QC
	 WAtxFfzkyATRmwY43TCT2aNkVt7Tj7/SCPlz8uNTXmvYB2aOmdOYNFZ4dT/WgLh4iQOoh
	 9+z1X7f3y9SHR3uIezO6xhSP1YphbGKq7P56LEzkPjaYbUVhAfzpzWvbHvKywlB8ZLw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796664621;
	bh=47QidaXSHPepUSnlFuUR+2P0H5QBQ4EF9DB80mP/pcg=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tNoWvQsTCQ0GvPDO/K6FhFxCl0x6QJXh4mB5yVmI1L2gVLl7iy4D35O0qvP973YFK
	 fUnuPYbMLKjcKRUCK2Mko95ajUCM4ontacPiPnX9ebyO2sSprXMSmQosQ35poSfFB8
	 mXFXLJad6aI+tCT9WI/Wkgc85p8HCy/QQLBNZAPC2WphiWoIrH8WZMDUmZicXwg+wQ
	 N/90UNoyom0cJrZxooi85ZUhxKk/JcUBj1dJXmb2w6oTkjj/aov6pRY6zdnQnEhnI5
	 wgmGLnM0XxWMwji3Pi036/IZ+PM/BvWe9go1P8iXaM1bI1sR3zsvSrjqUuL/OW+VaZ
	 7jgkFeh+m3+nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA103405AA;
	Mon,  7 Dec 2026 17:30:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 35D8F25C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:30:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1E91C80ECC
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:30:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oKVfNQcrecgy for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:30:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D4E980EA9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=lorenzo.bianconi@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=LfEggDE0; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=c4eY23Vd
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2D4E980EA9
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:30:16 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7GV7Vm3215896
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 17:29:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=47QidaXSHPepUSnlFuUR+2
 P0H5QBQ4EF9DB80mP/pcg=; b=LfEggDE0PJvLSf1xIxH6vTTZPeZYymNofRsSMz
 /eL/m0qcOQeSoKjd00sVEyyjEedW0OJLiq9EodBkXg/D5M4fCWO++4Kl7UyauaiZ
 nBiBNpRTjIJ9xl7mqHQnb379PIlw2w4uCY9IMY1yA1D01I4GohJF0lFtHC0Ggise
 ZiER3t0pXHoQg6ZcnQ5yHIDc023w0SEG93Z0acYYd5ywhkPhZdxhLPcwcqyAip72
 BDCfHPFVgQ4Xl6klHB/wfDCjQ53GX89UUf7lECtuXe0m0MlfE+DbEtPF4951MB+d
 gr8LqOQ+4QnGfDg5JmUu4mVOu+LoGckhzlwyoyHyiylFPr/Q==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0u43x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 17:29:51 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7d27e34c97dso633555137.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796664590; x=1797269390;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=47QidaXSHPepUSnlFuUR+2P0H5QBQ4EF9DB80mP/pcg=;
 b=c4eY23VdK7ocV+eYanZQaj/p8n2Djj8EWs7GQjw2zDR8KsgbWGtCdVEyT55mKr9TIh
 JfosbljCz52DV65YD4Kea4G55gs8umG+6cOTs7oJsz+ZJN1uh99iHTEPoI0sQ0QOPi1B
 2qJwYfZHfiJvo5tt4y2pBSctn/FdiECZRl55fyiR90ihPqSieSm9HP1tFVVmlnAIxoDJ
 i8Ivecj5bLjAbQXDeOe4lxz6hJ/DLT5vjN84QLLgE3FHwjgEX4nkSOC9tyFF34v3QrPx
 5ilHdLYZG/rVYaY7X8rdd/ulpTsCu6ngOFt0xkVaQOTbRBpwStu5147TnYo/mr2uo6p0
 VKlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796664590; x=1797269390;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=47QidaXSHPepUSnlFuUR+2P0H5QBQ4EF9DB80mP/pcg=;
 b=XNvPMUlSV0otM37c6zxBHjzF4e1GZ083CLk/NpmmaTQl80IMCXNa+tbiTCl9+nIyG9
 xuUAxP0oOjhENR/+4Rhvre4d+I3ylV+KriBaGHGJcV76GCfMWPw8+GszbnLc6l5CVIjx
 Ur5s5MUN1WE7CnaT1vvqrav0yhDpVShbtjqmkzeL0rd4opiWstVF9QBuadMsEl18QvOh
 xavsR3p30FCJ2lWEQOiAHRFSvcYtmjw9VBtNDmnsDWMam1TN4uq23Rtj58RKuFvDFs/j
 5cVaAdhmEYbUngZtv8MwCCHu7x8l5OSaq3jEXIYcCG4KvF10nfFI+xOXxaFr9AduqDfL
 9RXw==
X-Gm-Message-State: AB4q+uFkp7KpSD5a1Co9RJVTKBc7P47bhjtixrRfH97hrK6OrwCHXdfj
 BHC7OqN7h4nBO92za+PRGODzUXMM5ovq7VBsgwK5JhJWTbwKiLHuv5MBMRFMIco0YMsAWL2eX0c
 d1tJjseIaWSybrX7jZQZGOYeZk6Cum3PDVCiOABKZt/GfMa1ClaTz49FuTCCh058KpBI7elQ=
X-Gm-Gg: AZFdTZf/NfDq851ewVCGVjFdFIgy5vvLAZduxp5C40TVy8QcpcsN8L5wFjCfFWut0x1
 CUrE17mvFvPrQAALRI1Ihpp6Eq4WO2ojDpKGn8z2JSxZbXbeB/AKIwagIzYNDjIVQFMonaVh8Wl
 YLqMpFFhrMgLeliD1cpz32Qziq34KTvB9FMf2NIWJ3k4f2n4OgPdEpUr7dgHiFMuXJZpbHWeTqz
 x4QVa1LM2RXfMXjgY8ycuNimvKErliISD+lUV5zqWnAqPrt2IKztXfk2F6usOzyI5JOFJIX4pMq
 kulPGbpcHCD+95bigBSQWY+D4UnVHvaadTpO2VJw58PJtxkmRXKl1H8E/yNbK1X4YfwMM7vb+MI
 jsPlZc0pP9TS5Qgy0nE9870IgYFjftVnPgnvmOjIGygY/nI2u1pIw3BMZLzW45vo=
X-Received: by 2002:a05:6102:e09:b0:7db:251b:2605 with SMTP id
 ada2fe7eead31-7db251b2848mr1938964137.26.1796664589680; 
 Mon, 07 Dec 2026 09:29:49 -0800 (PST)
X-Received: by 2002:a05:6102:e09:b0:7db:251b:2605 with SMTP id
 ada2fe7eead31-7db251b2848mr1938920137.26.1796664588811; 
 Mon, 07 Dec 2026 09:29:48 -0800 (PST)
Received: from localhost ([130.25.105.85]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174c08b17sm25127613f8f.54.2026.12.07.09.29.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:29:48 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:29:40 +0100
Subject: [PATCH] net: phy: atheros: add QCA8081 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-qcom-8081-phy-v1-1-b813b2413464@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMsQ6DIBAA0F8hN3vGI1bByf9oHAyclaSIQmtqD
 P/e1L3rG94JiaPjBJ04IfLukgsLdIIKAWYelwejs9AJkJVsiKTGzQSPqlKE63xgY7WsWI22ti0
 UAtbIk/tc330oBMwuvUI8rn6nn/6bdkJCXetWala3up36kFK5vcenCd6XJngYcs5f3wPgF7EAA
 AA=
X-Change-ID: 20261129-qcom-8081-phy-6d920e8ad4d7
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>,
 Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX/9yT4bfOT1VP
 LW9REIUtr8gbZdJcjXVGHUWKm9K8f4FoBjFwWJeJBabhusCN04MAfblJn+XAaxMGXG0tYChDm/E
 djVuRu8QzwSisvk37TbuJu4qiHn/mRxuzH3rh8eKSqkX5BLHmCFtKrsIOv6o1NyX78gH6tqmWtP
 WwbVcMpUd7Q6z6s0vHf22Q/BK/0Wntzv2mqTNvykTrlDaA/OMLzovk1MDz0z29awpKyNpIlOVxO
 Do74MkxmxfNeSPqesUF4O//qKKjtWfycRtnhoHnohwhN7lLnTpOv46mvDfj2WzbVovK+PhR6tT1
 npsyX0R/2SkHNKUxha9UPXcSWZrBsXBKRh0N3GJSkz3RON9W5QZb9RbucnbMeGVdzluHrpIdsYW
 scIzAhK2wAzCMyL/+3kACXw4EvoCGTYHUzOP7lMZuORBaPnsmp/bB3rTwuUl2aM2HRktlAZZUHD
 tiNteoawUqq+BtwaIFg==
X-Proofpoint-ORIG-GUID: DGTh1gvLvx2Kun3lYZ78mkQII5Q3B-Ns
X-Proofpoint-GUID: DGTh1gvLvx2Kun3lYZ78mkQII5Q3B-Ns
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16ed0f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=shMsJTnpZ387Lf5ASCAA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX8FJ21jmd936s
 TSmKCDonbL7ypAqb94pSfq47IlM+ci/vKdRrru+GGpSvlsJf7LHJukoHbjFF7zOb4/Jo5l/03JG
 HoIRUxFhetVOU1J0glODdJPP1MdBGvc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070059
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

The VENTUNO Q and the Lemans EVK connect their EMAC to a Qualcomm
QCA8081 (PHY ID 0x004dd101), a 2.5G copper PHY. U-Boot has no driver
for it; the generic driver neither advertises 2.5G nor reads the
resolved speed, and it does not know that the host interface follows
the copper speed.

Add a driver after the Linux qca808x one: advertise 2.5G in the AN
10GBASE-T control register unless the chip is the 1G variant, take
speed and duplex from the PHY specific status register, and report
2500BASE-X at 2.5G and SGMII below. The 1G variant is detected at
probe time and re-checked when configuring.

The SerDes FIFO reset is released on link up and held on link down. It
is also asserted when the PHY is shut down, so a link change missed
between two U-Boot commands still triggers a reset pulse on the next
startup, since U-Boot has no link_change_notify() callback. Register
writes are skipped when the reset state is already correct; failures to
access it are only logged. The SerDes is a clause 45 device at the PHY
address plus one, so a C45-capable MDIO controller is required. Forcing
2.5G is not supported and is rejected; 2.5G requires autonegotiation.

Tested on VENTUNO Q (QCS8300) and the IQ-9075 EVK (QCS9075), with this
patch applied unchanged on u-boot main d1caced3a43, on top of
Manikanta's SA8775P EQOS series (1/6 to 4/6, 6/6), Deepak's EMAC0 clock
and pmm8654au GPIO patches, Balaji's qcom_geni lazy firmware load and
vdda-0p9-supply made optional in the SerDes driver, with
CONFIG_PHY_ATHEROS and CONFIG_PHY_QCOM_SGMII_ETH enabled: QCA8081 probes
and links at 1000/full, and DHCP, ping and TFTP (crc32 checked) work on
both boards. Without this patch the generic driver binds and
eqos_set_tx_clk_speed fails with -22. 2.5G was not covered (the lab
switches are 1G).

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
Changes in v1:
- keep FIFO RSTN asserted when the device has the cable unplugged or
  when the interface is stopped
- fix autoneg configuration
- Link to rfc: https://lore.kernel.org/r/20261129-qcom-8081-phy-v1-1-949729e8547f@oss.qualcomm.com
---
 drivers/net/phy/atheros.c | 210 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 210 insertions(+)

diff --git a/drivers/net/phy/atheros.c b/drivers/net/phy/atheros.c
index 61525f68c35..139bc562341 100644
--- a/drivers/net/phy/atheros.c
+++ b/drivers/net/phy/atheros.c
@@ -48,6 +48,24 @@
 #define AR8021_PHY_ID 0x004dd040
 #define AR8031_PHY_ID 0x004dd074
 #define AR8035_PHY_ID 0x004dd072
+#define QCA8081_PHY_ID 0x004dd101
+
+#define AT803X_SPECIFIC_STATUS		0x11
+#define AT803X_SS_DUPLEX		BIT(13)
+#define AT803X_SS_SPEED_DUPLEX_RESOLVED	BIT(11)
+#define QCA808X_SS_SPEED_MASK		GENMASK(9, 7)
+#define QCA808X_SS_SPEED_10		0
+#define QCA808X_SS_SPEED_100		1
+#define QCA808X_SS_SPEED_1000		2
+#define QCA808X_SS_SPEED_2500		4
+
+/* MMD 7 */
+#define QCA808X_PHY_MMD7_CHIP_TYPE	0x901d
+#define QCA808X_PHY_CHIP_TYPE_1G	BIT(0)
+
+/* MMD 1 of the SerDes, at the PHY address plus one (clause 45 device) */
+#define QCA8081_PHY_SERDES_MMD1_FIFO_CTRL	0x9072
+#define QCA8081_PHY_FIFO_RSTN			BIT(11)
 
 struct ar803x_priv {
 	int flags;
@@ -332,6 +350,187 @@ static int ar803x_config(struct phy_device *phydev)
 	return 0;
 }
 
+/*
+ * The 1G variant reports 2.5G in its PMA abilities too. Treat an unreadable
+ * chip-type register as 1G-only so we never advertise 2.5G on a part we
+ * cannot confirm supports it.
+ */
+static bool qca8081_is_1g_only(struct phy_device *phydev)
+{
+	int val;
+
+	val = phy_read_mmd(phydev, MDIO_MMD_AN, QCA808X_PHY_MMD7_CHIP_TYPE);
+	if (val < 0)
+		return true;
+
+	return val & QCA808X_PHY_CHIP_TYPE_1G;
+}
+
+/*
+ * Detect the 1G-only variant early so phydev->supported/advertising do not
+ * claim 2.5G before .config() runs. The check is repeated in .config() since
+ * phy_set_supported() may have rewritten supported in the meantime.
+ */
+static int qca8081_probe(struct phy_device *phydev)
+{
+	if (qca8081_is_1g_only(phydev)) {
+		phydev->supported &= ~SUPPORTED_2500baseX_Full;
+		phydev->advertising &= ~SUPPORTED_2500baseX_Full;
+	}
+
+	return 0;
+}
+
+static int qca8081_config(struct phy_device *phydev)
+{
+	bool adv_2500 = phydev->advertising & phydev->supported &
+			SUPPORTED_2500baseX_Full;
+	int changed, ret;
+
+	/*
+	 * genphy_setup_forced() can only encode 10/100/1000 in MII_BMCR,
+	 * so a forced 2.5G request would silently be programmed as 10M.
+	 * U-Boot has no C45/PMA forced-mode helper to do better.
+	 */
+	if (phydev->autoneg != AUTONEG_ENABLE &&
+	    phydev->speed == SPEED_2500)
+		return -EOPNOTSUPP;
+
+	/* The 1G variant of the chip reports 2.5G in its PMA abilities too */
+	if (qca8081_is_1g_only(phydev)) {
+		phydev->supported &= ~SUPPORTED_2500baseX_Full;
+		phydev->advertising &= ~SUPPORTED_2500baseX_Full;
+		adv_2500 = false;
+	}
+
+	changed = phy_modify_mmd_changed(phydev, MDIO_MMD_AN,
+					 MDIO_AN_10GBT_CTRL,
+					 MDIO_AN_10GBT_CTRL_ADV2_5G,
+					 adv_2500 ? MDIO_AN_10GBT_CTRL_ADV2_5G : 0);
+	if (changed < 0)
+		return changed;
+
+	ret = genphy_config_aneg(phydev);
+	if (ret)
+		return ret;
+
+	/*
+	 * genphy_config_aneg() does not know about the 2.5G advertisement
+	 * bit, so restart autonegotiation if that bit changed.
+	 */
+	if (changed && phydev->autoneg == AUTONEG_ENABLE)
+		return genphy_restart_aneg(phydev);
+
+	return 0;
+}
+
+/*
+ * The SerDes is a clause 45 device at the PHY address + 1; this register
+ * lives in its MMD1. The access below is a direct C45 transaction and
+ * therefore requires a C45-capable MDIO controller (the Qualcomm EQoS
+ * MDIO is). Buses that only implement clause 22 cannot reach it and must
+ * not be used with this PHY for the FIFO workaround.
+ */
+static void qca8081_serdes_fifo_set(struct phy_device *phydev, bool release)
+{
+	struct mii_dev *bus = phydev->bus;
+	int val, new;
+
+	val = bus->read(bus, phydev->addr + 1, MDIO_MMD_PMAPMD,
+			QCA8081_PHY_SERDES_MMD1_FIFO_CTRL);
+	if (val < 0) {
+		dev_warn(phydev->dev,
+			 "failed to read SerDes FIFO ctrl: %d\n", val);
+		return;
+	}
+
+	if (release)
+		new = val | QCA8081_PHY_FIFO_RSTN;
+	else
+		new = val & ~QCA8081_PHY_FIFO_RSTN;
+
+	/*
+	 * Only write on a real state change. On buses that ignore the C45
+	 * devad (e.g. macb) this access lands on a clause 22 register at
+	 * addr + 1, so avoid gratuitous writes.
+	 */
+	if (new == val)
+		return;
+
+	new = bus->write(bus, phydev->addr + 1, MDIO_MMD_PMAPMD,
+			 QCA8081_PHY_SERDES_MMD1_FIFO_CTRL, new);
+	if (new < 0)
+		dev_warn(phydev->dev,
+			 "failed to write SerDes FIFO ctrl: %d\n", new);
+}
+
+/*
+ * The host interface follows the copper speed: 2500BASE-X at 2.5G, SGMII
+ * below. The FIFO between the PHY and its SerDes is held in reset while
+ * the link is down and while the interface is shut down, and released on
+ * startup when the link is up.
+ */
+static int qca8081_startup(struct phy_device *phydev)
+{
+	int ss, ret;
+
+	phydev->speed  = 0;
+	phydev->duplex = -1;
+
+	ret = genphy_update_link(phydev);
+	if (ret)
+		goto out;
+
+	ss = phy_read(phydev, MDIO_DEVAD_NONE, AT803X_SPECIFIC_STATUS);
+	if (ss < 0) {
+		ret = ss;
+		goto out;
+	}
+
+	if (ss & AT803X_SS_SPEED_DUPLEX_RESOLVED) {
+		switch (FIELD_GET(QCA808X_SS_SPEED_MASK, ss)) {
+		case QCA808X_SS_SPEED_10:
+			phydev->speed = SPEED_10;
+			break;
+		case QCA808X_SS_SPEED_100:
+			phydev->speed = SPEED_100;
+			break;
+		case QCA808X_SS_SPEED_1000:
+			phydev->speed = SPEED_1000;
+			break;
+		case QCA808X_SS_SPEED_2500:
+			phydev->speed = SPEED_2500;
+			break;
+		default:
+			debug("%s: unknown speed code %lu\n",
+			      __func__, FIELD_GET(QCA808X_SS_SPEED_MASK, ss));
+			phydev->link = 0;
+			break;
+		}
+		phydev->duplex = ss & AT803X_SS_DUPLEX ? DUPLEX_FULL
+						       : DUPLEX_HALF;
+	} else {
+		phydev->link = 0;
+	}
+
+	if (phydev->link)
+		phydev->interface = phydev->speed == SPEED_2500
+				    ? PHY_INTERFACE_MODE_2500BASEX
+				    : PHY_INTERFACE_MODE_SGMII;
+
+out:
+	qca8081_serdes_fifo_set(phydev, phydev->link);
+
+	return ret;
+}
+
+static int qca8081_shutdown(struct phy_device *phydev)
+{
+	qca8081_serdes_fifo_set(phydev, false);
+
+	return 0;
+}
+
 U_BOOT_PHY_DRIVER(AR8021) = {
 	.name = "AR8021",
 	.uid = AR8021_PHY_ID,
@@ -361,3 +560,14 @@ U_BOOT_PHY_DRIVER(AR8035) = {
 	.startup = genphy_startup,
 	.shutdown = genphy_shutdown,
 };
+
+U_BOOT_PHY_DRIVER(QCA8081) = {
+	.name = "QCA8081",
+	.uid = QCA8081_PHY_ID,
+	.mask = 0xffffffff,
+	.features = PHY_GBIT_FEATURES | SUPPORTED_2500baseX_Full,
+	.probe = qca8081_probe,
+	.config = qca8081_config,
+	.startup = qca8081_startup,
+	.shutdown = qca8081_shutdown,
+};

---
base-commit: 2f48c5cfa2097a19a7c1073afaac3ccb9a8c50ad
change-id: 20261129-qcom-8081-phy-6d920e8ad4d7

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

