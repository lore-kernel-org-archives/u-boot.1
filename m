Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BDF606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=R+IFeK34;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vo+rJQfW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJex/W4l
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B091E80E15;
	Mon, 30 Nov 2026 17:00:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xzn1Esu5Dpgr; Mon, 30 Nov 2026 17:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D933F80DEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058053;
	b=qISRcp+ExrntWbqjmAhS1g19m3rzgzYFWC7U94bmB4/88wf1YBZFwhRKIOt/T9bGUMET
	 J5RAfF2b6Hxn5VhneINDRUb7reNCisCUPTUNJKGaFn/U//L9rVCNX6AmKXpQ1ye+qpSbT
	 tVCjkiHcefcD8TMLV8e7AcQCiPu6XEvW/snVlScGmLkOt4IN4ZI5PfJ4MEWHP3fJy6sgJ
	 OvLdzTkJEouekJTyYF5U9dihPf83LA3+JX2p2QEcycz7QfJjV5JJMyLn9ySzXGjpjoXL5
	 A+ZlC4GzwP6e04AKh71egjL+j8ArVQrhWRPOp5dPMMAsmlrciIxxsAANa+g+NAvCm+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058053;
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
	bh=kcGIEIQMaIG8qRk8Nf1ygJhjCaZjEbyloNchWfdXTvk=;
	b=qbtwriCDpMmLXj0Ba11OXmyIME1gmNQRH0cXezhSLXod2MPJX6YUGYzodE0u0KtaOhiE
	 n/HsptH+JSAJuBvCbOTaS/zAhmW+5X58C+hMukr5RrPUr/CTEa4Iwt8HaVWP/QPbmK/as
	 8W6WXc0DNeDDVaF96QKf7rLP0Cz20Nm+ZnIoUqrCneCcYWRnF1nGZYZfe3hq84Zfv1am5
	 GpENaA/8lS5pPupNKQTXl8x17gxo/zVctwLWO652IWEQ525GDXrZGTniqOzrnfG8pS8mG
	 km8flcw0Nagb18R2qRyChmBLiyTAZ7eckWlFDgAGRrlUzXqvYGdq2lHEnBD2HMOogFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058053;
	bh=kcGIEIQMaIG8qRk8Nf1ygJhjCaZjEbyloNchWfdXTvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=R+IFeK34qB6I/vyNNGx/9D2W6OcTbPHe2ni3jMwUMvKdRzkTFlk61PD08UwLzBKx3
	 UXqxCb/9ugmjtH/dv6Ebaq2VVErLSir3poCZ6Ja0YUTJF4rJsbi+Ud5COT0TCRLmtV
	 KB2K/U3rCxXU6oB9tF1xfN/JuaVJZ/eeDhm4Jk+VQZj2LMrs11imxPm/QaRl7O/Doy
	 ERnpkHahLgG8s4gBaEugAKh98DQIBwe3QCaZHY4uOQht4cyWYnY8rZzT6Py+s9ZA5X
	 K73hj9qyXT+Addz9ZVRGJRZkr8qmFfs862xQwnboXXjzNckufpHff3qaf2m0/ZlomM
	 Uora+Svh7f+AA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D933F80DEA;
	Mon, 30 Nov 2026 17:00:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1850649D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2DEF40281
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wEcCyveR7ok5 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:00:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3F7574016D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vo+rJQfW; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=RJex/W4l
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3F7574016D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:50 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjsOs3116170
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kcGIEIQMaIG8qRk8Nf1ygJhjCaZjEbyloNchWfdXTvk=; b=Vo+rJQfWcr3D+3fJ
 5qKYP92DZyANm5dl3+pl5CaCy5VM98z3eYmqNz7WT4B6m4sd6YFvJyAQJrgPXySg
 Pf71LMXSLVz32nKr/XOW6J3qlywJxh/vMeiNy/BA/5SKNkhM8bZTA1iF5N1LAL4u
 e2Yr+kYS+jY6iMZDx1rd4FIzUFHYVEduF+h4eVgehUyibBrfm/chP9N9V6gT81MB
 ySTKIJTHPDhSVTyb84pqg7FFB4RzlczTOwX1x/YP2eFNXtYQnXuYY55GlEIcqwS4
 3RLwdhFXrPOLvwvP39QojRw9j71SOdJSIsyDuCEF7NkoafjGf/4fCA4GwiDwGHhd
 VMLPfA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndt2d5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:36 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b545eed566so2369430c88.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058036; x=1796662836;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kcGIEIQMaIG8qRk8Nf1ygJhjCaZjEbyloNchWfdXTvk=;
 b=RJex/W4lAjWY5HwxTC7moS/PEz7OD9Ux6tPWB7LY6AV4+yLG2/2PAgCjgbp7KNdPe3
 WNIKclLsW68/05+ClcDdGSnjMPfj0y+tZoMw5XfDTXcrA91RqoYMcuBEchyTO35fL1K5
 bOJikkkEZZ4h4d2VqSzphsQ+Jf3jO8qN4lYAu9IcuQa5GiP0R+Wz8oF70uN7cN1BK15t
 BPvhYFMb2JwX/7O6flMmPXd15i8O6enk4kyQ4wda1PLNp7jpDD5xsDraHIOZji6VEeyq
 S13urZE1UGe7MZN5568Dr5BzYvLQ9l5wE2m7MOcFDYR4Ms2sKQCxAKYHw5d87c1IKtJy
 dxgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058036; x=1796662836;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kcGIEIQMaIG8qRk8Nf1ygJhjCaZjEbyloNchWfdXTvk=;
 b=BBkiHm16LUAG7s397hPD9rnnaB3njro/tYjG5ITJwNsb9uHBUAiMMP2q+EuMR5yCug
 xzzRQn5E1tyCr9huLYHfThuLdCfqbp6zTkI/BPNSjx40WuN7QwcwV+Cw0WnSy2eJSBpv
 UinsHz7WvDAmyGf9aewZouTSIy5Y7ua8LKnG8xi9pCVeV7+lJa37lwdC9YbntmMd6kA8
 /4iSd7G8wcTwR0nDcxTnWX52oO68Np8Vcre6JwTCuyquF87RQusT7RY8oJNZY32PEr13
 RcYbv89hQD9rZybOVW18xKj5LJYQ5pNBWuV2tV0oxZmzxvOb+jfXD7mEwqqCazAGN995
 gzWQ==
X-Gm-Message-State: APuU4Z/9tUKH7yEcczCMLHRC0EJQJdV3aE9vgVwAsCy3Eeuf4byE6XOK
 idR0hYV4FoZp+bkaTMCjOqtN1uG9p40Fsr6iE1HTLj9bST/IIBXTX9iQzP5qepy2Ysr8bamlK0Y
 xksYLcrp7npsxNf9wtBe8QmdTlJgCuiVZxzgKO3MleyJRkIDcyBUT6z3Emt1VM2uHSIZnsIk=
X-Gm-Gg: AZFdTZcbflqFbyco95eBGZaf4300zr4s3xjMDQv6f9O70vrlJTgaaqJcUu+xFjsPnid
 GiZGJwlv1XRz7j38FnZBEn2R7uUC0ELTymvjE3GHkWY0KzMP79PL1l10GeFIs6LMrekpF2pnAnh
 tTT1wbU5667+m9wcEUUnm1exmsLHa4P2gYltTpRO9pJr6MZge8xuRBvwBnlxB+M7rHtMdCVvU+/
 wJQVBamXSYCqtRVQsj7q/jyRWrwEBF7jkNabuXq9g5a+dh/g7A//C10Jft9d6RU7CImNsYjyxpM
 416uBAfe+V+GRK+4lM19NJzUKSAtK2ZbgFMqvMkx64o5RRc9FjW61KuW/UN3Yj8KMsrbMdcbWHk
 0W6sGMeqKAbjcZM5wtj1VgzpEd+xHJFxwv83cKDPjF+1+asGkNDILt3wpKpk8ME8hEoNZ8Xfy+b
 Y5YflKV8JYT9GPKiZANIsFfjurLjf6ujTojS6vjqLs8w7lVAN6OGKs3iCx8FlqYHUx16xZa8du6
 eL4
X-Received: by 2002:a05:701b:2214:b0:1b5:b7c8:2607 with SMTP id
 a92af1059eb24-1b5b7c82a66mr1236012c88.15.1796058035302; 
 Mon, 30 Nov 2026 09:00:35 -0800 (PST)
X-Received: by 2002:a05:701b:2214:b0:1b5:b7c8:2607 with SMTP id
 a92af1059eb24-1b5b7c82a66mr1235951c88.15.1796058034563; 
 Mon, 30 Nov 2026 09:00:34 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm128939534c88.9.2026.11.30.09.00.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:00:34 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:29:47 +0530
Subject: [PATCH v11 6/7] configs: add qcom_lemans_snagboot_defconfig for
 Lemans-EVK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-snagboot-v11-6-913401c07698@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057990; l=3320;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=FGtRQTs/aFsaAr0wqlCBtvD9SRLskj1KzVRPWZVWWR8=;
 b=UjOMm+KHgpjd2uDC70VXO3J3eak2uSuzmKgb/gyR4ufrFKUKwHjEbdhJB2KYaruWrdSDF0k7M
 cbz2P2SxgtIDIq0hR70GJGVpBqWAbiu7DkqgscrKaxKPxSyi8Ix1pOV
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dabb4 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=16mbDPLo-jfY_RLAo-EA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: L22lYFQBzLrbBANFs08rosMsP4miEYI-
X-Proofpoint-ORIG-GUID: L22lYFQBzLrbBANFs08rosMsP4miEYI-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX7TZzfpHQ+pp6
 HV2f7ul6dyPp//5+F/DrPl72YZLPIXqjtSCxGufpzs8lPHNmHITp+EZgE6HQy6z6sE26f+oKTbo
 bfpOTSNvagwVTvpwLBIr+gbpdpgSRtM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX7mlOAwKSS0+n
 NnFdhIp5DEQj4YHwUsxyHvKsloSbk3pTEbUk9m5DWGk0QvY+MAv7zXxUpalXzOLG94DxyP6czDP
 8B1KFBIEwhEyMtM5pVUNdIlA5tIZEuEfQz/z6IXHs9RXSu5HopYzFf/0742z1zRZNJ147vegQ3N
 7Cu8lJbLB2Dws53k7mPOhcbXPnytKdcEsRXkxoFvuEs8noCXnuN+RV0r2CjjIyrx+Op1IdTAi2/
 EWJdk+rh+GNX9PmlRmzugo6SoySbS7aA8EvRFoBkwLrITAsd9qc50GNdMC6LhDh+gqHaUcSVZU5
 b5AeiZtqB2CmMcHydDcJIRDdXlS4WXJyiZr6yR8pAGzfcDqoMlEHE8Es5g0mU3WTKnoOijl9eDG
 aZpkMxE82nBcmRwtFJV9z4AtQpKboLsEs2B40OV37SNVtfwgRuIwOj9xCNOz12KwONDd8NrG0j9
 J9YiOyhKkwk5yCken9w==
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

Add defconfig for booting U-Boot in Snagboot mode on Lemans-EVK. In
this mode, XBL loads U-Boot and directly jumps to it. U-Boot then
enters fastboot over USB for device provisioning.

Create a reusable config fragment at configs/qcom-snagboot.config
with common snagboot settings. Platform-specific defconfigs should
include this fragment along with their own settings.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v11:
- Disable EFI_RUNTIME_UPDATE_CAPSULE and EFI_CAPSULE_ON_DISK in
  qcom-snagboot.config, capsule updates are not used in snagboot mode
- Enable PHY_QCOM_QMP_USB for SuperSpeed USB on Lemans-EVK

Changes in v10:
- Drop CONFIG_ENV_IS_NOWHERE, now provided by ENV_IS_DEFAULT
- Disable CONFIG_QCOM_COMMAND_DB

Changes in v9:
- Do not disable CONFIG_IOMMU in qcom-snagboot.config

Changes in v7:
- No changes

Changes in v5:
- Disable I2C configs as its not required in Snagboot mode

Changes in v4:
- Use CONFIG_ENV_IS_NOWHERE
- Place Snagboot related configs in seperate config fragment
  called configs/qcom-snagboot.config
- Include above config fragment in
  configs/qcom_lemans_snagboot_defconfig

Changes in v3:
- Removed enabling QCOM_COMMAND_DB_OPTIONAL, ENABLE_ARM_SOC_BOOT0_HOOK
  and SKIP_RELOCATE as they are now automatically enabled by
  QCOM_SNAGBOOT_SUPPORT selection

Changes in v2:
- Newly introduced in v2
---
 configs/qcom-snagboot.config           | 27 +++++++++++++++++++++++++++
 configs/qcom_lemans_snagboot_defconfig |  9 +++++++++
 2 files changed, 36 insertions(+)

diff --git a/configs/qcom-snagboot.config b/configs/qcom-snagboot.config
new file mode 100644
index 00000000000..68efb599738
--- /dev/null
+++ b/configs/qcom-snagboot.config
@@ -0,0 +1,27 @@
+CONFIG_QCOM_SNAGBOOT_MODE=y
+# CONFIG_PSCI_RESET is not set
+# CONFIG_SAVE_PREV_BL_INITRAMFS_START_ADDR is not set
+# CONFIG_QCOM_COMMAND_DB is not set
+# CONFIG_REBOOT_MODE_ENV_UPDATE is not set
+# CONFIG_CMD_POWEROFF is not set
+# CONFIG_DM_I2C is not set
+# CONFIG_CMD_I2C is not set
+# CONFIG_SYS_I2C_QUP is not set
+# CONFIG_SYS_I2C_GENI is not set
+# CONFIG_I2C_MUX is not set
+# CONFIG_I2C_EEPROM is not set
+# CONFIG_EFI_RUNTIME_UPDATE_CAPSULE is not set
+# CONFIG_EFI_CAPSULE_ON_DISK is not set
+# CONFIG_ENV_IS_IN_SCSI is not set
+# CONFIG_ENV_IS_IN_MMC is not set
+# CONFIG_ENV_IS_IN_FLASH is not set
+# CONFIG_ENV_IS_IN_NAND is not set
+# CONFIG_ENV_USE_DEFAULT_ENV_TEXT_FILE is not set
+CONFIG_USE_BOOTCOMMAND=y
+CONFIG_BOOTCOMMAND="fastboot -l $fastboot_addr_r usb 0"
+CONFIG_BOOTDELAY=0
+CONFIG_FASTBOOT_FLASH_BLOCK=y
+CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME="scsi"
+CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID=4
+CONFIG_FASTBOOT_GPT_NAME="gpt"
+CONFIG_FASTBOOT_MBR_NAME="mbr"
diff --git a/configs/qcom_lemans_snagboot_defconfig b/configs/qcom_lemans_snagboot_defconfig
new file mode 100644
index 00000000000..7435f0fc1c4
--- /dev/null
+++ b/configs/qcom_lemans_snagboot_defconfig
@@ -0,0 +1,9 @@
+#include "qcom_defconfig"
+#include "qcom-snagboot.config"
+
+CONFIG_TEXT_BASE=0x1c100000
+CONFIG_REMAKE_ELF=y
+CONFIG_FASTBOOT_BUF_ADDR=0xdb300000
+CONFIG_DEFAULT_DEVICE_TREE="qcom/lemans-evk"
+CONFIG_COUNTER_FREQUENCY=19200000
+CONFIG_PHY_QCOM_QMP_USB=y

-- 
2.34.1

