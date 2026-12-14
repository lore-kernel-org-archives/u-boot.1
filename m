Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E79606A6A7
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qhe13QF0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IFKPZCIN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sipkz+is
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1421F40720;
	Mon, 14 Dec 2026 11:15:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id km-pvGavntjP; Mon, 14 Dec 2026 11:15:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5560E40712
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797246951;
	b=RBdAD/oaCvgHvoKXN27iOALP1eee47qemyzlW5S+VCR2/RqdNMtHXTeV0V5xe9+EDAhx
	 v1OiWg/hBNEa9x3AI/hCYLdQRpiNDD99rEDfPMNqv6L/MegPapSqbYj+0IcaIAL+K05aM
	 9LoXR8wcENlZQlPEyH9UjbBB4FBk+fwsaMZvFA7p8Fws+5Gp0JpksEhmgcZwTz5OsQwg6
	 4R8CJ5T9YQO3cyZdZXAns44Gl3LjefqzmXLSlXwQyTLJgxgm/ZZyN2DY0W4GwaNzszRoW
	 H5M+klylg9R3twP1l6NX6Q+OQr19ZaS9UXVDzzmlQBPBNBBIhOaqtWHreC1rBaYmscw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=df0o/FnfP5DzYBUC+tdB589lz3YFpA/GzSnqv2SPty8=;
	b=r42N2PJ7nuH3XVBpvHGHlN6SBJmrxYKMYNniTXs66lzXngbYeJX4MoPT8qU9lLnYqwOe
	 DhZ5A+xlQhye+O7B+aLmrH7g6btGmy63gypPnMWuiBTFjo8g03e9A4vtxZyFffrQEnSdr
	 GZIrPsI3tWQIn8/mBUVR3ll1PApFym+5sikO8hymfqXkJ3JzDDiRGoT71uUJMZJKkCjpY
	 JLtfMhhQnCMRflq1UP0FWGPg3hew6cMBp4LIAdLCIQTHzR/9PSAOEX3Yc8CYkfkG4lAn/
	 H0pYkq2ZbezqPwOt657sQp/rHSW/4wg4oaoF21Oi9PRmekT9kOZry8wTFuvTDPFVyEg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797246951;
	bh=df0o/FnfP5DzYBUC+tdB589lz3YFpA/GzSnqv2SPty8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qhe13QF0+LvReur8bg99A+AoHn1tMXNSD7VF/XmzXmOeEGnYT5EB4A0zqKMLlVBnA
	 zHFQjykmuv+OZyslpQKYTTcqkIF5ZJWl6/YcZDEWKNRTLHKj6Qt3lHCq+Wo4uwr8ES
	 vN0twG/6V/qVVBCLD5AvoiCJwAgSwkYTh8I+miouuJdA+J5BfXXwBAiTvBpdZ7CRjt
	 Mt7cuMdSf1ptzqE+A65O4aiWTj5N9g6oV+pc0yUv2PWGvcI/Rgu2RWXDKr7NcHTI3s
	 Qv975JkXm8rlVrr1jn+BCKzPRH+GLdZNQ7RC1YGIhrObV9IVZAKCXKeCDBhfN0nLIq
	 sBRhvVGoOevxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5560E40712;
	Mon, 14 Dec 2026 11:15:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 510534AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 370C080AD6
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gZCGWzojmcsH for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:15:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CECEF80E15
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=IFKPZCIN; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Sipkz+is
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CECEF80E15
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:45 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEAh60j1918461
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 df0o/FnfP5DzYBUC+tdB589lz3YFpA/GzSnqv2SPty8=; b=IFKPZCINg6RwpXXC
 +c/gj+tzAe5ShP81qkvgjC64Zl4Z2GxYx+RAQb6OJuWPKqtEbMyq0eyZFY3tKiWT
 kvo4nXKkm7JvtqB0ikOxtlFYmPgjVFQX+A8FcOHNL9jMHUUg0hww7XVtVneDg/97
 pHL6PypoMxe50cgq5glJC+tic9TCbbkWieof5vKN7WeTX28O7Oef1YLRxR3BaeE2
 jeIWcNyXo4m3ISlg9PgSxS/gVyz2/jdngxGqZvv2yArW4OXz7aVFk3lEXDNUcYqy
 h0AVmBqExG+j1yvIaWw9BDEbY8agm1rUWQEzRcvXCapX8Hr+g5D1MWH6Is8Fc05S
 e7DvDg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0qf3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:44 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5383d650f2dso66371591cf.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246943; x=1797851743;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=df0o/FnfP5DzYBUC+tdB589lz3YFpA/GzSnqv2SPty8=;
 b=Sipkz+isFTkJC9L9lHxla4J2cIpaWrkdm/Wl9lJcNeJvzI6LyT/rsR51SakORr4zd2
 q300QDAjb+7bn51mmeE4Shl9XEGT2ZzFvdFmmjZcKLiSxzEP4FyxfJ6KGRanuKbs3Uuz
 F/3Y4cMSz1ZPNwSNgZpeCzsH8Uq/46TlxJ+WXST1KiJcDJMMy9w2ybcASetTtRFXKUwA
 V1ZRbo98P/rgjPpx9Y0o36kyIXunC7RF+LipOvhGw2qw5siVDM8yI1l433wiYoAo+xXN
 XaM/Kt7U4spg3ekFQ8dox0ZyhinvCYFUynIs9dbzJJfnh7jGS8Pwp3kuNe9LQp3Qu5oi
 Ga1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246943; x=1797851743;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=df0o/FnfP5DzYBUC+tdB589lz3YFpA/GzSnqv2SPty8=;
 b=q/I2i18pkmFduM5Mq8+UlRvpBpzAG1umJiys0XDGkUOGyb8wAiQwQLZcUj/CGx1wIL
 XsTnCXWP/wZYT8RCT9mSGh82YxH/C2wzvp3WYdp+7qjvj3Ym14pHzMF7mIXYk3x2XADF
 ZiODSYSwAlJH3p6z+3izqkH3ExjM3eUS10716yWcC+0m+E9yyEMvCFjXgU3D3lcrVINf
 r/28IXj29y81yIVeFGiBogxM4OW25KbRuZ0GKml0yuvNacisCAVXzfV2UE8m5C/iH6ep
 6Ai1HczmUL3PcHN4wbU0yNrVfKRLhnYJgDqaTMwaXfMxZhqyVvyfCAzhtNaCWpdokO1v
 n43g==
X-Forwarded-Encrypted: i=1;
 AL+hErGOpNjRj/+Zx5Y6y7ohgroHhKypxFiqJc/v5WZzaJzFWeqFdG2qAvaR4C16iLPNGt9TmZ7uLb4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9fcRXe1CUi1AW6HSmAlWzVrVRhFNcuveR0BfjFDqGZ8Zr1cHmk
 Wsl4o2RpxRfYQQkOBZzqZGfQca2318+RgltiWWwsM2co8jLid3OzhEvIXRjQArS0Km/I+gk/2cD
 hCBrBHBWHUfg34/wqHPgNbopW7cNlhVdLJ04ZV/aAJGuqALGoCHyhfhKILpW7/ox1C/jD/bna2g
 mKVpY=
X-Gm-Gg: AZFdTZeT50Le4sVYinYb++dX5tb94bNmM+raql/AIOVfQ4fxeW/dSd39990IOIBXtlG
 6dwRHgmpOgEy/U4/LWEJUbG8UrAghh54YVX4BTJgJ6wmBVdQwzHDBulfqaDaUy6nRuofRACIEvE
 FmaUoimh8agtJ1Z5Jmp4vgGyW2d01oWHVyqfgNC82GsE7JLJwNhjGvJPtEasjfmrwpJ40Skc7F1
 cg/k91Ky681yh3tWp65lXPDpUcNcN/ZQxjXKFUKOZDji40bUeSASxvsxSJJB173oyqwK4Q2i6br
 xB1AGd79VWDAMz4lQuF8BWOpF60VkMnrYbOK16iiVhWQrLeFyv5OCFUKRy+KqdE8nKtlimRc0wb
 kIczCDgKmPkNL8xYMnDdQ3/rrLAUYbpGb7GJn/C7ElTMNawPZtIAShigIONjecRsoL/VE8TdSXr
 Gs6bQsQjQ/jfpy
X-Received: by 2002:ac8:5fc3:0:b0:560:2505:b128 with SMTP id
 d75a77b69052e-5602505b36emr32438411cf.6.1797246943073; 
 Mon, 14 Dec 2026 03:15:43 -0800 (PST)
X-Received: by 2002:ac8:5fc3:0:b0:560:2505:b128 with SMTP id
 d75a77b69052e-5602505b36emr32437801cf.6.1797246942366; 
 Mon, 14 Dec 2026 03:15:42 -0800 (PST)
Received: from [127.0.1.1] (93-159-22-70.cgnat.inetia.pl. [93.159.22.70])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6d35sm170181766b.52.2026.12.14.03.15.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:15:41 -0800 (PST)
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:15:31 +0100
Subject: [PATCH v3 3/6] soc: qcom: add the GLINK RPM transport
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-qcom-rpm-glink-v3-3-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
In-Reply-To: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Biswapriyo Nath <nathbappai@gmail.com>,
 Stephan Gerhold <stephan.gerhold@linaro.org>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: zusUfcv1yQSKjBhP4x77v6hjVwWkmaEn
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fcfe0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=ySe+0nHqNG5yihRO1pIWsw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=STfRqY7MGxDXY9DlZF4A:9 a=yuV95JSK-sauqL0r:21
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: zusUfcv1yQSKjBhP4x77v6hjVwWkmaEn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX5rt7zCoeZ40T
 VJj2594ryRKEa9OX7M0qqoh8kNGWdIycf3wUuXYjDvoCQTVkit2ykRPH+6E8BnYzOLPQfDa6B6Q
 4n+cM9WjKz1DSYA7oaJW/PUSL8Ggesd1tvNxunOcyJUP3mxL73b+IsNbIkE2HP4fu8XzRu4L1aY
 UNq6zFDSpchr4hQAU2dk0FRQNDMOavq6BpRAugGC/xhdiPPcTQYxwCv1XNOMowqcWAs0xEtZqMN
 bPD9BaO5e3WNaiG+MvttkKBDxMXOY94JQncxVJ2hddVH8TukY+PpQhkauJT2ZcMksbSXtaG427K
 DVsPci1CQl9b/E++JKfH8Ri1LfVFsl+QdI8bkT0qFI0dReyhKuEGyiLCguHf9BEbsghj/ytSSWz
 NEYkOAeQMW54e2ri5X/npj4u0UbCWVuagWBHewJ9Iv92SDfXVzdzj/3nSSS1fHkhWnY1B4zJR0B
 AJAjCMGkRUEQsJzityA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXy6JiSAQnAIgC
 7vrCzr485iOeTgrlimk/tC2G2gNpc6u+1J8svxRqQ2VrsENEyTBcQMfLHdz0yIJkIgohO6U6QmJ
 m9R5iFkyDJnIcpFJDUe1saO1JxUJdUI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044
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

The RPM of MSM8996 and later SoCs without RPMh is reached over GLINK,
on two FIFOs in the RPM message RAM and the APCS IPC doorbell. Add this
transport as the driver of the "qcom,glink-rpm" edge.

The services on a remote processor are children of its edge. Give the
edge a small set of operations (open a channel, send, receive) that
their drivers use, so they do not depend on the transport: the same
services sit on an SMD edge on older SoCs.

The link is brought up when a channel is first opened. Before the OS
boots it is handed back: the RPM is asked over its glink_ssr channel
to clean up, which resets the link, so that the kernel sees the RPM
announce its channels again.

Based on the Linux qcom_glink_rpm and qcom_glink_ssr drivers.

Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
---
 drivers/soc/qcom/Kconfig          |  18 ++
 drivers/soc/qcom/Makefile         |   1 +
 drivers/soc/qcom/qcom_glink_rpm.c | 370 ++++++++++++++++++++++++++++++++++++++
 drivers/soc/qcom/qcom_rpmsg.h     |  60 +++++++
 4 files changed, 449 insertions(+)

diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index a2da9a9c163..5d2bb132e37 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -28,6 +28,24 @@ config QCOM_RPMH
 config QCOM_GLINK
 	bool
 
+config QCOM_GLINK_RPM
+	bool "Qualcomm GLINK RPM transport"
+	depends on ARCH_SNAPDRAGON
+	default CLK_STUB
+	select DM_MAILBOX
+	select QCOM_GLINK
+	select QCOM_APCS_IPC
+	help
+	  Say y here to support the GLINK link to the RPM (resource power
+	  manager) of Qualcomm SoCs such as MSM8996 and QCM2290, which runs
+	  over two FIFOs in the RPM message RAM. The link is only used once
+	  a driver opens a channel on it, and is handed back to the RPM
+	  before the OS boots.
+
+	  It is also the driver the GLINK RPM node of the device tree is
+	  bound to, with the RPM clock stub below it, which is why it is
+	  enabled along with CLK_STUB.
+
 config QCOM_SMEM
 	bool "Qualcomm SMEM support"
 	help
diff --git a/drivers/soc/qcom/Makefile b/drivers/soc/qcom/Makefile
index 186998d1bc7..2ceaf9a015e 100644
--- a/drivers/soc/qcom/Makefile
+++ b/drivers/soc/qcom/Makefile
@@ -3,4 +3,5 @@
 obj-$(CONFIG_QCOM_COMMAND_DB) += cmd-db.o
 obj-$(CONFIG_QCOM_RPMH) += rpmh-rsc.o rpmh.o
 obj-$(CONFIG_QCOM_GLINK) += qcom_glink.o
+obj-$(CONFIG_QCOM_GLINK_RPM) += qcom_glink_rpm.o
 obj-$(CONFIG_QCOM_SMEM) += smem.o
diff --git a/drivers/soc/qcom/qcom_glink_rpm.c b/drivers/soc/qcom/qcom_glink_rpm.c
new file mode 100644
index 00000000000..a73ee1fdc42
--- /dev/null
+++ b/drivers/soc/qcom/qcom_glink_rpm.c
@@ -0,0 +1,370 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm GLINK RPM transport.
+ *
+ * The RPM exposes two FIFOs in its message RAM, listed in a table of
+ * contents at the end of that RAM, and is interrupted through the APCS IPC
+ * doorbell. GLINK runs on top of them. The link is only brought up when a
+ * consumer first opens a channel, so a board without one never touches the
+ * RPM state the boot firmware left.
+ *
+ * Based on the Linux qcom_glink_rpm and qcom_glink_ssr drivers:
+ * Copyright (c) 2016-2017, Linaro Ltd
+ */
+
+#include <dm.h>
+#include <mailbox.h>
+#include <time.h>
+#include <asm/io.h>
+#include <dm/device_compat.h>
+#include <dm/ofnode.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/string.h>
+
+#include "qcom_glink.h"
+#include "qcom_rpmsg.h"
+
+#define RPM_TOC_SIZE			256
+#define RPM_TOC_MAGIC			0x67727430 /* grt0 */
+#define RPM_TOC_HDR_SIZE		8
+#define RPM_TOC_ENTRY_SIZE		12
+#define RPM_FIFO_HDR_SIZE		8
+#define RPM_TX_FIFO_ID			0x61703272 /* ap2r */
+#define RPM_RX_FIFO_ID			0x72326170 /* r2ap */
+
+#define SSR_CHANNEL_NAME		"glink_ssr"
+#define GLINK_SSR_DO_CLEANUP		0
+#define GLINK_SSR_APSS			"apss"
+#define RPM_RESET_TIMEOUT_US		(100 * 1000)
+
+struct glink_rpm_pipe {
+	void __iomem *tail;
+	void __iomem *head;
+	void __iomem *fifo;
+	u32 length;
+};
+
+struct glink_rpm {
+	struct qcom_glink glink;
+	struct glink_rpm_pipe rx;
+	struct glink_rpm_pipe tx;
+	struct mbox_chan mbox;
+};
+
+/* The message RAM only takes 32-bit accesses. */
+static u32 glink_rpm_rx_avail(struct udevice *dev)
+{
+	struct glink_rpm_pipe *pipe = &((struct glink_rpm *)dev_get_priv(dev))->rx;
+	u32 head = readl(pipe->head);
+	u32 tail = readl(pipe->tail);
+
+	return head < tail ? pipe->length - tail + head : head - tail;
+}
+
+static void glink_rpm_rx_peek(struct udevice *dev, u32 offset, void *data,
+			      u32 count)
+{
+	struct glink_rpm_pipe *pipe = &((struct glink_rpm *)dev_get_priv(dev))->rx;
+	u32 pos = (readl(pipe->tail) + offset) % pipe->length;
+	u8 *buf = data;
+	u32 word, n;
+
+	while (count) {
+		word = readl(pipe->fifo + pos);
+		n = min_t(u32, count, sizeof(word));
+		memcpy(buf, &word, n);
+		buf += n;
+		count -= n;
+		pos += sizeof(word);
+		if (pos >= pipe->length)
+			pos = 0;
+	}
+}
+
+static void glink_rpm_rx_advance(struct udevice *dev, u32 count)
+{
+	struct glink_rpm_pipe *pipe = &((struct glink_rpm *)dev_get_priv(dev))->rx;
+
+	writel((readl(pipe->tail) + count) % pipe->length, pipe->tail);
+}
+
+static u32 glink_rpm_tx_avail(struct udevice *dev)
+{
+	struct glink_rpm_pipe *pipe = &((struct glink_rpm *)dev_get_priv(dev))->tx;
+	u32 head = readl(pipe->head);
+	u32 tail = readl(pipe->tail);
+
+	return tail <= head ? pipe->length - head + tail : tail - head;
+}
+
+/* @count is a multiple of 8 and smaller than the free space */
+static void glink_rpm_tx_write(struct udevice *dev, const void *data,
+			       u32 count)
+{
+	struct glink_rpm_pipe *pipe = &((struct glink_rpm *)dev_get_priv(dev))->tx;
+	u32 head = readl(pipe->head);
+	u32 word, i;
+
+	for (i = 0; i < count; i += sizeof(word)) {
+		memcpy(&word, data + i, sizeof(word));
+		writel(word, pipe->fifo + head);
+		head += sizeof(word);
+		if (head >= pipe->length)
+			head = 0;
+	}
+	writel(head, pipe->head);
+}
+
+static int glink_rpm_kick(struct udevice *dev)
+{
+	struct glink_rpm *rpm = dev_get_priv(dev);
+
+	return mbox_send(&rpm->mbox, NULL);
+}
+
+static void glink_rpm_reset(struct udevice *dev)
+{
+	struct glink_rpm *rpm = dev_get_priv(dev);
+
+	writel(0, rpm->tx.head);
+	writel(0, rpm->rx.tail);
+}
+
+static const struct qcom_glink_pipe_ops glink_rpm_pipe_ops = {
+	.rx_avail = glink_rpm_rx_avail,
+	.rx_peek = glink_rpm_rx_peek,
+	.rx_advance = glink_rpm_rx_advance,
+	.tx_avail = glink_rpm_tx_avail,
+	.tx_write = glink_rpm_tx_write,
+	.kick = glink_rpm_kick,
+	.reset = glink_rpm_reset,
+};
+
+static int glink_rpm_parse_toc(struct udevice *dev, struct glink_rpm *rpm,
+			       void __iomem *msg_ram, u32 size)
+{
+	void __iomem *toc = msg_ram + size - RPM_TOC_SIZE;
+	struct glink_rpm_pipe *pipe;
+	u32 count, id, offset, len, i;
+
+	if (readl(toc) != RPM_TOC_MAGIC) {
+		dev_dbg(dev, "RPM TOC has invalid magic\n");
+		return -EINVAL;
+	}
+
+	count = readl(toc + 4);
+	if (count > (RPM_TOC_SIZE - RPM_TOC_HDR_SIZE) / RPM_TOC_ENTRY_SIZE) {
+		dev_dbg(dev, "invalid number of RPM TOC entries\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < count; i++) {
+		void __iomem *entry = toc + RPM_TOC_HDR_SIZE +
+				      i * RPM_TOC_ENTRY_SIZE;
+
+		id = readl(entry);
+		offset = readl(entry + 4);
+		len = readl(entry + 8);
+
+		/* the tail and head indices come before the FIFO */
+		if (!len || offset > size ||
+		    size - offset < RPM_FIFO_HDR_SIZE ||
+		    len > size - offset - RPM_FIFO_HDR_SIZE) {
+			dev_dbg(dev, "RPM TOC entry with invalid size\n");
+			continue;
+		}
+
+		if (id == RPM_RX_FIFO_ID)
+			pipe = &rpm->rx;
+		else if (id == RPM_TX_FIFO_ID)
+			pipe = &rpm->tx;
+		else
+			continue;
+
+		/* tail and head indices, then the FIFO itself */
+		pipe->length = len;
+		pipe->tail = msg_ram + offset;
+		pipe->head = msg_ram + offset + 4;
+		pipe->fifo = msg_ram + offset + RPM_FIFO_HDR_SIZE;
+	}
+
+	if (!rpm->rx.fifo || !rpm->tx.fifo) {
+		dev_dbg(dev, "RPM TOC has no rx/tx FIFO\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/*
+ * Only look the link up: an edge U-Boot cannot use (no message RAM, an
+ * unsupported mailbox) must not fail the probe, since the RPM clock stubs
+ * and other children sit below it. The error is reported once a consumer
+ * opens a channel.
+ */
+static int glink_rpm_probe(struct udevice *dev)
+{
+	struct glink_rpm *rpm = dev_get_priv(dev);
+	fdt_addr_t base = FDT_ADDR_T_NONE;
+	fdt_size_t size = 0;
+	ofnode node;
+	int ret;
+
+	node = ofnode_parse_phandle(dev_ofnode(dev), "qcom,rpm-msg-ram", 0);
+	if (ofnode_valid(node))
+		base = ofnode_get_addr_size_index(node, 0, &size);
+	if (base == FDT_ADDR_T_NONE || size < RPM_TOC_SIZE) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	ret = glink_rpm_parse_toc(dev, rpm, (void __iomem *)base, size);
+	if (ret)
+		goto out;
+
+	ret = mbox_get_by_index(dev, 0, &rpm->mbox);
+
+out:
+	if (ret)
+		dev_dbg(dev, "RPM link unusable: %d\n", ret);
+	qcom_glink_init(&rpm->glink, dev, &glink_rpm_pipe_ops, ret);
+	/* opened in glink_rpm_remove(), announced when the link comes up */
+	qcom_glink_reserve(&rpm->glink, SSR_CHANNEL_NAME);
+
+	return 0;
+}
+
+/*
+ * Hand the link over in the state the kernel expects. The RPM announces its
+ * channels once per link, and the kernel's GLINK driver waits for that
+ * announcement before it opens its channels. Ask the RPM, over its
+ * glink_ssr channel as Linux does after a remote processor crash, to clean
+ * up its channels to the application processor: it then resets the whole
+ * link, FIFO indices included, and announces the channels again when the
+ * kernel connects.
+ *
+ * Linux itself never sends this for "apss": it sends DO_CLEANUP on behalf of
+ * a stopped remote processor and waits for CLEANUP_DONE. The RPM answers
+ * the "apss" cleanup by resetting the link instead, so completion is
+ * detected by all four FIFO indices reading 0. Nothing is done if U-Boot
+ * never used the link.
+ */
+static int glink_rpm_remove(struct udevice *dev)
+{
+	struct glink_rpm *rpm = dev_get_priv(dev);
+	struct qcom_glink_channel *ssr;
+	struct {
+		__le32 version;
+		__le32 command;
+		__le32 seq_num;
+		__le32 name_len;
+		char name[32];
+	} cleanup;
+	ulong start;
+	int ret;
+
+	if (!qcom_glink_started(&rpm->glink))
+		return 0;
+
+	if (!qcom_glink_announced(&rpm->glink, SSR_CHANNEL_NAME)) {
+		ret = -ENOENT;
+		goto err;
+	}
+
+	ret = qcom_glink_open(&rpm->glink, SSR_CHANNEL_NAME, &ssr);
+	if (ret)
+		goto err;
+
+	memset(&cleanup, 0, sizeof(cleanup));
+	cleanup.command = cpu_to_le32(GLINK_SSR_DO_CLEANUP);
+	cleanup.seq_num = cpu_to_le32(1);
+	cleanup.name_len = cpu_to_le32(strlen(GLINK_SSR_APSS));
+	strlcpy(cleanup.name, GLINK_SSR_APSS, sizeof(cleanup.name));
+
+	ret = qcom_glink_send(&rpm->glink, ssr, &cleanup, sizeof(cleanup));
+	if (ret)
+		goto err;
+
+	/*
+	 * The RPM answers by resetting the link rather than with
+	 * cleanup_done; do not read the receive FIFO meanwhile, the reset
+	 * discards it.
+	 */
+	start = timer_get_us();
+	while (readl(rpm->tx.head) || readl(rpm->tx.tail) ||
+	       readl(rpm->rx.head) || readl(rpm->rx.tail)) {
+		if (timer_get_us() - start > RPM_RESET_TIMEOUT_US) {
+			ret = -ETIMEDOUT;
+			goto err;
+		}
+		udelay(10);
+	}
+
+	return 0;
+
+err:
+	dev_err(dev, "failed to reset the RPM link, the kernel may not reach the RPM: %d\n",
+		ret);
+	return 0;
+}
+
+static int glink_rpm_edge_open(struct udevice *dev, const char *name,
+			       void **chanp)
+{
+	struct glink_rpm *rpm = dev_get_priv(dev);
+	struct qcom_glink_channel *chan;
+	int ret;
+
+	ret = qcom_glink_open(&rpm->glink, name, &chan);
+	if (!ret)
+		*chanp = chan;
+
+	return ret;
+}
+
+static int glink_rpm_edge_send(struct udevice *dev, void *chan,
+			       const void *data, size_t len)
+{
+	struct glink_rpm *rpm = dev_get_priv(dev);
+
+	return qcom_glink_send(&rpm->glink, chan, data, len);
+}
+
+static int glink_rpm_edge_recv(struct udevice *dev, void *chan,
+			       const void **data, size_t *len)
+{
+	struct glink_rpm *rpm = dev_get_priv(dev);
+	u32 size;
+	int ret;
+
+	ret = qcom_glink_recv(&rpm->glink, chan, data, &size);
+	if (!ret)
+		*len = size;
+
+	return ret;
+}
+
+static const struct qcom_rpmsg_ops glink_rpm_edge_ops = {
+	.open = glink_rpm_edge_open,
+	.send = glink_rpm_edge_send,
+	.recv = glink_rpm_edge_recv,
+};
+
+static const struct udevice_id glink_rpm_ids[] = {
+	{ .compatible = "qcom,glink-rpm" },
+	{ }
+};
+
+U_BOOT_DRIVER(qcom_glink_rpm) = {
+	.name = "qcom_glink_rpm",
+	.id = UCLASS_NOP,
+	.of_match = glink_rpm_ids,
+	.bind = dm_scan_fdt_dev,
+	.probe = glink_rpm_probe,
+	.remove = glink_rpm_remove,
+	.ops = &glink_rpm_edge_ops,
+	.priv_auto = sizeof(struct glink_rpm),
+	.flags = DM_FLAG_DEFAULT_PD_CTRL_OFF | DM_FLAG_OS_PREPARE,
+};
diff --git a/drivers/soc/qcom/qcom_rpmsg.h b/drivers/soc/qcom/qcom_rpmsg.h
new file mode 100644
index 00000000000..2b41799fe25
--- /dev/null
+++ b/drivers/soc/qcom/qcom_rpmsg.h
@@ -0,0 +1,60 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Message channels to a Qualcomm remote processor.
+ *
+ * An edge is the link to one remote processor (the RPM, a DSP, ...). Its
+ * driver implements these operations on top of a transport such as GLINK
+ * or SMD, and the drivers of the services on that processor, which are
+ * the children of the edge in the device tree, use them without knowing
+ * which transport carries their messages.
+ */
+#ifndef __QCOM_RPMSG_H__
+#define __QCOM_RPMSG_H__
+
+#include <dm/device.h>
+#include <linux/errno.h>
+#include <linux/types.h>
+
+/**
+ * struct qcom_rpmsg_ops - driver operations of an edge
+ *
+ * @open:	bring the link up if it is not yet and open the channel @name;
+ *		opening a channel that is open returns the same handle
+ * @send:	send one message on a channel
+ * @recv:	wait for the next message on a channel; @data stays valid
+ *		until the next call for the same channel
+ */
+struct qcom_rpmsg_ops {
+	int (*open)(struct udevice *edge, const char *name, void **chanp);
+	int (*send)(struct udevice *edge, void *chan, const void *data,
+		    size_t len);
+	int (*recv)(struct udevice *edge, void *chan, const void **data,
+		    size_t *len);
+};
+
+static inline const struct qcom_rpmsg_ops *qcom_rpmsg_get_ops(struct udevice *edge)
+{
+	return edge->driver->ops;
+}
+
+static inline int qcom_rpmsg_open(struct udevice *edge, const char *name,
+				  void **chanp)
+{
+	const struct qcom_rpmsg_ops *ops = qcom_rpmsg_get_ops(edge);
+
+	return ops && ops->open ? ops->open(edge, name, chanp) : -ENOSYS;
+}
+
+static inline int qcom_rpmsg_send(struct udevice *edge, void *chan,
+				  const void *data, size_t len)
+{
+	return qcom_rpmsg_get_ops(edge)->send(edge, chan, data, len);
+}
+
+static inline int qcom_rpmsg_recv(struct udevice *edge, void *chan,
+				  const void **data, size_t *len)
+{
+	return qcom_rpmsg_get_ops(edge)->recv(edge, chan, data, len);
+}
+
+#endif /* __QCOM_RPMSG_H__ */

-- 
2.53.0

