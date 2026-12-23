Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF54B606A336
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zH4UP31f;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BUsJgO3g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWYDUOx3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84CE640B8F;
	Wed, 23 Dec 2026 17:56:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pEO_rLXlYaTW; Wed, 23 Dec 2026 17:56:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CBD7340B91
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048614;
	b=Ur1BecCw5zeCdOuoV2sEnPwFAmAH/B9q0Cj8D4tclRUVNTgd0Tv9bgyBc/WUEHCGAxxh
	 LWs7wAPMmTPf+YTrWGo3qPzzBr0Op6w1X28ZeB4qxjYXcPUzM9gd1+LE+ZNOlInYw1Q4c
	 wUUEn9wS4aIINr2sOOzO58VWcjLtEcbiKV9I55p6np3iyr2VXTQxEtSX5FRplidl7n5Le
	 6/qSZ+lOC4PIvlVR7koU06VqNX7jrWMqqbRoC0F+zMG1UtdRg2rqKJUiXEenWwUw4IfJp
	 1hVAbs1rW6dXbsxmO2JewmsVX1DQmmyBRz7jK6uGOEucf15rMj6KxoVuAPCZPfvvE8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048614;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2Q29pJS7EPRZGzK7YLsfFjjcgthQOna3/HIBl4TW8CM=;
	b=BcaK9gjTQOF6VyN1KjUl4pAxyIan+LkYgMOsrPw8r9yPvfBdEA1Bt2SMDxSkEgQpj5zF
	 U8z5P9GsB7MEldp8zcShGwoLvqWKzKLrqWVfxYt+g30Ym+W3hOkXGN0s1MqN54u8cabTu
	 QEijq+XtIExrc5Bq/EeuPcyuGta8GtbebjHRo88y0cB/R/i7d3xaHoZ0ZAcB+/fQBHXk+
	 MtvLgwTRm4IVFFLjI6iXg+GtbaE8tv2NudbIjNpzVKhRhWA/FptBt9zYRlec8/ULY8gKr
	 P/g+BM8B1kfmSAkTogbsKaI7WAyYjrQiahVEbhOCdT87m1Oo69XF3R2KwQ5SEpddkHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798048613;
	bh=2Q29pJS7EPRZGzK7YLsfFjjcgthQOna3/HIBl4TW8CM=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zH4UP31fCWEdESU1dsIMAAAYN79BD55Mc/mIXs6UFyyrIFxR0pZHcxkGz4MHAasDx
	 7g8AINzXcssFoevACGmP0H5z+IhAjy5TgS/pzRkJ/0kmc4GRuZvgg+toJy+RKdgym9
	 0OBOI+ZKIFRhACjV2rgDfFtZJuzWGj/miAZUlu7mLgoIZLFaXLEQ9iH3aZeDAb3MLW
	 xbAZg3gauXWGRpyRCjProWKT9iPkxAZk2fWXGC8XAvPi69A0s9bL4YJzFyTB/M2sL3
	 AFkGgkORjA9k3AtEZMADRvk0rqdG2wmpypMaiTkZmkWf1P4ZJFcp00HfZt/DwnImbi
	 +3zJBU5OsorBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CBD7340B91;
	Wed, 23 Dec 2026 17:56:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DB0E8D3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CD61880C04
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m9mrxZiSnzEK for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:56:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5BCD880B49
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=BUsJgO3g; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eWYDUOx3
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5BCD880B49
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:48 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFq5a02702288
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=2Q29pJS7EPR
 ZGzK7YLsfFjjcgthQOna3/HIBl4TW8CM=; b=BUsJgO3gnLXnL8rppcA1diK1gCs
 TlY+N2iNvtBED1giAVNVPijC9iz3kj8YPKo2HBuCcJZflkCECSUkoXRAbDEXCQeI
 ULrPy3RYjm+Xigy8KDGt8o8krisZF3yzLEJB9r69qhKrsln8bIXZselrnuV64sR2
 glLqIwrpSveGpXyfReB9k7aUmzor3uV+6SK4G+tl5gWy8OdVkyv2z92U3pv/7ZQ2
 IfhO6K3GQgH5KHpJ7bYMnVOeTWeMDTe7HShe9FXLJYm+TKf0fpVF2+1ipiO1peTI
 S3zH5XCfUAIhgqRlngKAwNikLh7ANr6TxYQgBxdyRUEHvNsbPq6xzPT3rRA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax9pmh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:47 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso2905698eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798048606; x=1798653406;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2Q29pJS7EPRZGzK7YLsfFjjcgthQOna3/HIBl4TW8CM=;
 b=eWYDUOx3+lR3qjm6bLVvhEfcx+8YErOzA45a1yjfS0JRJie/O0NH6O1/arh1xqnZbs
 mkgIlJXOWCgQuhWeRCGFgB+ERUgp9dbCQ/Yhz06YlFtuFAIsBlC5VxpILS1z/WgEXJWB
 ByMLX7u9FlxTSI7dPnUMg/lSYRif5IO1H4P38HlpmeeTEr6gVh8hfjWEDIZI2MBw2dN3
 mw2SdkKbx3jKGAHWA7vMED1PLDU3Q8RUqTK+ljmMF5VQ1Udf2NVnjqChxg4CzMwwEX2N
 /o6x9hYMaQ2sHjD/6HZN/mTbWDYhK43bJKij3aIwKVwnBdVgPg4v+VrKwdL/PuNMGLpF
 nINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798048606; x=1798653406;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2Q29pJS7EPRZGzK7YLsfFjjcgthQOna3/HIBl4TW8CM=;
 b=GaRoU9GWJG8+xHswQsowwoqGFxHFkILJlTTlkf1Jz+MHd9wZwJgLtR+lLtJirmqyWw
 zLto4JqMRHueaFEeWEIvesSySaOOuFNFVv2OmIgFvIRWOnU8GQIsfWFu6vE7VM2B2eWh
 utNjMwT9qElTfkokjBttoyFlrgkze/NgeZkxKEpad243mtOQ0Fjz1TgucXnaw96LxoRR
 l3IFTGz02BxEJX0ghoDRRXAHmZXQPU57LQ5qqaoUBF4jXkXs7f/EpBvSLjwZ9GBTWani
 J5R/pav0uRBjBqt6KfRpatB02p5Ywzsy7QpYNeSpBwGEuoFauk10Fex6rR2ixzWOSfsZ
 JRgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGHfwBX69MLEIQf5kqussAF1ALA1FDwbty8EHCIzJiuFz2rDfIlZ+a3hkGxA60kdrYNsgbUGpo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uExfxz4cAYTf3B5sKV2XXKmVsRGjfiIHu/Tj4psS8+462BCRvai
 gMW8C2D60LBq7CxWptBcAxx/rPBbJWCRqGUUdlDov4S6uT6xxMh/SFq/Mtk2NJDa43KbyHsxw0p
 zy0TtHwKiEcvt8F64N+iKVL6R+iKNiHDlKzSZUM3Z3ttA4dR15V737VP4IB++XxkE0gThKxE=
X-Gm-Gg: AZFdTZf+/yLy3zUIOHcIFDNrQ84ECPIfJeST3FSyycmUtcKjBOUDbAr/NOcnGd1Rvuu
 YfzZvoR7eGwKnin3HSsYndAaKDKgW7hlFO4XzH2mbGRixw5fPhBA1GbGjhQRb6Da0vxlxy0XnqM
 8kQ1ca1WszGZLKOS+h3dFCPbxBadtgexCPRDErVB/gm3O4MkI5NCqSdFzpdPJoaLuyF3SFpjNSm
 90bAwvL2+THX3b1JRuetNMOfNJ25xgVJsum3y7rDz49mgpuyH9jBuXH5RMZJZOxM5UONUrnjDva
 cp9lAabSyLTnSHe5f/V88pmhb5zDZR4Mt6uoFOfWwhD9LyQPGXsWACe1znh8CrbUbq4bJgw0U6y
 r2088CTMJUwGiXo1JNJlWZ28f9HJCtJ/SMKQFMqseTAjnpLmlR+59ZEmXzReMAVD+KtCQ+thic1
 IrfsdbHsSbVxkyYCSNk0wAcN//U+Hr5jsUigO5LVUOCN2/cxGmHaFBFJt7F7ebLxVS9Y/lpkgF2
 gAgDyg=
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id
 5a478bee46e88-38b27880f0dmr8112594eec.31.1798048605992; 
 Wed, 23 Dec 2026 09:56:45 -0800 (PST)
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id
 5a478bee46e88-38b27880f0dmr8112533eec.31.1798048605321; 
 Wed, 23 Dec 2026 09:56:45 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38acc1ebbedsm22532321eec.2.2026.12.23.09.56.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:56:44 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 william.bright@imd-tec.com, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
Subject: [PATCH v8 3/9] phy: qcom: qusb2: add Shikra PHY configuration
Date: Wed, 23 Dec 2026 23:25:36 +0530
Message-Id: <20261223175542.2916764-4-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
References: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: RGMqaIg__oj-er_y2YoDYAD_FmN5sJMb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX5Q8r8WUWeawP
 AM5utreECY8k3VhuJk6lMponNbIgZDDn6U1uhdSb1yW6m6EUMIFhhVVJBbEfiVfcQAE886vfI+G
 Gabmz+JMYcqWfUe52rn+H7gMpCDgFz8=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2c0b5f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=qtZHeC2-AEtKh8AW8voA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: RGMqaIg__oj-er_y2YoDYAD_FmN5sJMb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX0VMj9iyVwdE2
 xiNHBVvM+YTrmp4XxiDDx+otZA6x1wt3ukRVCOxK3t1Uy5yEDCsmDTSpidjuzsGvOpMwT7rnPAh
 9l0Ne6w7/SlZ6n3CxQHNSMzKe1mYunAHhvRsFvhHM1DW6+O5LdhWToEnSS+dsJsIuamcjhmd/tt
 xSgMILoM9hG6sCSpydAoseFzendxMOEuDbNH8tz/inAAwt2paValW05d3o2A08L7E73qOwu5EVj
 nt9mm4bdEDnwEiWP8+zrwX17RoNoBg+6AInddllnfaANQxX5BXkol8RDYG1a46tUjUPtLXMCRaO
 6pVH/NfuPbnNHVEeC5gxxmslHp2m6Oq5Sd2cMejskG9+RY0jOWkvR62PBt1SKu5dNBT+sVvUvUr
 ZPNUJnuo6v91GLgIZe5JFV4brtyDgUMNsd9YnIuq1YFt0Y7qhx5rGS5gllhFu0gLbz+gIwzYGyl
 4jGazB9twgc6NQEtMHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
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

Add support for the "qcom,shikra-qusb2-phy" compatible by introducing
the required PHY configuration data and binding it to the QUSB2 PHY
driver.

This allows USB2 PHY initialization on Qualcomm Shikra platforms.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 drivers/phy/qcom/phy-qcom-qusb2.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/phy/qcom/phy-qcom-qusb2.c b/drivers/phy/qcom/phy-qcom-qusb2.c
index 6278171b100..62178250b22 100644
--- a/drivers/phy/qcom/phy-qcom-qusb2.c
+++ b/drivers/phy/qcom/phy-qcom-qusb2.c
@@ -310,6 +310,17 @@ static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {
 	.update_tune1_with_efuse = true,
 };
 
+static const struct qusb2_phy_cfg shikra_phy_cfg = {
+	.tbl = qcs615_init_tbl,
+	.tbl_num = ARRAY_SIZE(qcs615_init_tbl),
+	.regs = sm6115_regs_layout,
+
+	.has_pll_test = true,
+	.se_clk_scheme_default = true,
+	.disable_ctrl = (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
+	.mask_core_ready = PLL_LOCKED,
+};
+
 /**
  * struct qusb2_phy - structure holding qusb2 phy attributes
  *
@@ -505,6 +516,8 @@ static const struct udevice_id qusb2phy_ids[] = {
 	  .data = (ulong)&sm6115_phy_cfg },
 	{ .compatible = "qcom,qcs615-qusb2-phy",
 	  .data = (ulong)&qcs615_phy_cfg },
+	{ .compatible = "qcom,shikra-qusb2-phy",
+	  .data = (ulong)&shikra_phy_cfg },
 	{ .compatible = "qcom,sdm660-qusb2-phy",
 	  .data = (ulong)&sdm660_phy_cfg },
 	{ .compatible = "qcom,sm6115-qusb2-phy",
-- 
2.34.1

