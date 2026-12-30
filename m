Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB24606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 17:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sl+LMzee;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ccp1G0MU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CtUMsWNg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0E45606E8;
	Wed, 30 Dec 2026 17:14:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 26ATWphi_YVg; Wed, 30 Dec 2026 17:14:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D52BE606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798650854;
	b=SgHM7DUObOkfM5MmE6cFJXyJs+uVfbaaihKLdynxUoKt17712Qu8OSaUoc9RTSCCSBOP
	 VHf4pg63LKKmzJMqbugNwWsP5m/njz5yNa/9wLTXJeoMV9OzyvMfhe7pg0kzqZsckjz6X
	 hgR+F9zzyWjoEyndR2BSOc+ny9YalKZLYB9bu+ehwWTTx/8NvBcgdB+cNzPN820Wsq82M
	 M4ycDVmt5In/QadC6q0w2phvsytkcLg0ynsSzLJpUfrRJks3VC2oRMNv6RouySFYSA0hx
	 H2SzmTd2wFePrq9wGTQYY1t2MjKAlFp/qkGTKChKW2SSdB1hZ14aFuqVKIMC/5dZi1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798650854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=py8CsQAcMMtCasciGL4ac99+EXXluiAlzoy8l+P9iAs=;
	b=mxJOIVYguhnkqdc9MV3pxnzQavrbZRMmqxWS0MjoURXHVQbmYSkOBqV8CI/PttiehAgh
	 OJrfVlfCZ4ROecHa95/EbVHfJnOCx0n3RFJXyvII23WZtWxy9vmanIuh5jnBYHet3Hj4K
	 OW7ZiGSHmuGa1ZLcvDutCdRLNfJYNVyd+Vuo2gPZ3RoD0KUNVZgG+Tepnog1oeT4Yzp/v
	 s9qkL5KqiLcF3Wp73C0xfOMvm5bPpytzjUR5G9sdVhw99Q5E5eA817ghtYxRbrTEUfGqJ
	 7g4Ga+IDb3vIyJ57zSzTy0YwT/Ip7H1+Ae0aaBLyDlJ5riM29QzQxLJja4/nv/Vnvog==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798650854;
	bh=py8CsQAcMMtCasciGL4ac99+EXXluiAlzoy8l+P9iAs=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sl+LMzeemzW9Sl0oEKo4ocVtoCieOI6bk6VIAGo+S1pDoLqqePbZw8CPeUPgSEHB6
	 TZOG2X5nwAkZs1Ww0XFllkbtnCnMXxzXd3MnVCOCXrcFZ6TtWogpLX5WE/MGP/WPc+
	 4PRF3rjx/Y/HhicwCpN5sDFeDPov63IdnG3UXGlx5u9zzfnsUbOQ+w3Cio2lWQoxe+
	 Ks0J/2D3YZ4F1DGFoBPnQLBTQ9zpwkU49shstSVzH85doKDQP01Ei4lrMMRLqmCdeb
	 UJ2WBYoi+bR+MqX2caQVOI2nWi3mGQCZCGevklcdqAyce3A3RMFACvhCiUkkyH+d6Q
	 a4ddu+ZX1oTPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D52BE606BD;
	Wed, 30 Dec 2026 17:14:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A2B7DD3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 17:14:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8848440079
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 17:14:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hXAeeDBAdCMN for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 17:14:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EB78B4008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=tyler.baker@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=ccp1G0MU; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CtUMsWNg
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EB78B4008C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 17:14:09 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUGqopA600971
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 17:14:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=py8CsQAcMMtCasciGL4ac9
 9+EXXluiAlzoy8l+P9iAs=; b=ccp1G0MUtvHA3FGpjVRO74x81qAAu2OkO1hix3
 g/p0LUWAXxpV5MfuRfk1t37Di09MJ2G56kaGWU6w4rVfuPKzFjNAApVgH8LUBdul
 p0v+7KbVKGqmstAPkgY/nC6X03OvgVAKxcfASWA8KcNMqc5VZWENfVTdCvdkRmkN
 l6JK6G1ZhvN5J1kjgwMMixjyx3x7kA1l0CEde0TFO6c5I9vSurHPOpJEXdrrmRII
 lh7yw39nKhKfZv2RiARJ5wRcKESwRCopJk2BkrzSz25ULC1jLZmmNnNWgpj8h6AP
 I/rQ4cQpgW8MwOJKBzUvsiDauHYxLazlpiTRImQ6y1l4TNdw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6rewe-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 17:14:08 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b903502fabso103136967b3.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 09:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798650848; x=1799255648;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=py8CsQAcMMtCasciGL4ac99+EXXluiAlzoy8l+P9iAs=;
 b=CtUMsWNgAyKcJ5OygC6YYa2Y1aZ4EWATM5yhbxiXuNcImJOGsl+2VmpY2Gpy3k1hUF
 C++BUEEckm4LwEEPChKQ4poJ/xFc4xUePNQqYLJUsbnT6gN4FCBJhzoWtKb61zUjUmTF
 YkBaQqQ+d20P+n30DbgAbqSLBDhJ79fRaarZ36sssmWuRgGFLSgTkKS/Irwx7eq2iqAq
 D849fTMBg/nVPEPnV+MSw9KVXL0PIqxUU/ygXe3Cc6IB1PTccTQU7gLlWI8P38HFp6mI
 YhyFPbsSp0k5HuEWsXinQ7sltxIPiknep6ORc1rItV8NLMweQN/ZEaKp8jOodZhG0JII
 +vTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798650848; x=1799255648;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=py8CsQAcMMtCasciGL4ac99+EXXluiAlzoy8l+P9iAs=;
 b=UmzK7NgEEfcwpsqFYAxL9azN5iY7bKCaet9KXdgY7y7D7OZrC+K79JEymbwalcejRA
 N1B46AZinZtLXTlI482khkxdcdNU179YJlYPfLr/QzmUJzhST4Mk/M7BCMwU6XTH4ktb
 I6OoWH2xKgu7MNwfYNaLw2ft7SDc+EPoQeieZS5lQvTc2rNmS3hCAt/jYDTf4gu7hqgZ
 0ga8ths74RWdManKnNDtznAKgqa7ffTUUPymzGTmIn0lNWB9FrkOOo8JRPCigHEbdwt9
 bqQEN/UtCyw9nb4N55Ed4txtshiH27/o1Ab/S8vaBB6TaQwyYfUAhhjeuYj+LHoi3XG3
 jujA==
X-Forwarded-Encrypted: i=1;
 AL+hErFPOdC+qbJrJUlAP69Qh4/Daz3XSjAM/Xoq4q9MLaVmvAnA0Cri66cZZdFHBtz2KCfDat+fyMY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG1pWN29XPd2G9QWhVc8T/Q1XcDI2KvESmb7vstCNG0cleKNJuE
 BwVP/yQGc2c+yKprICmhpbC1fNMBn0JbjGEDTm7HOKO3LV2q+6LMPWMTYokKHWTIVYH2BDraNSj
 x2KMIThBmGVxmlNY8Ffsrx8m+6GmXKOSn23d5yblEYJXLIZKoOyU5nbOEGKS9QVbCkGFcef8=
X-Gm-Gg: AZFdTZdrsp0MdibTgexaE4ct/fgZTOJ/6G3gvvhyZrXsZzrhcW0aN/1kX5zpC15uaTR
 z0yYEAHFXYzn3E9nIPBgAGvG3o2WhjoqTg1NhSLKgtCoVsBhvUw0dAkZmJioMADYVUjF6BBQOMN
 cipN4eaAcncYk1lvE95p0QdkpGAf/yAwoxlN086JrdQxHLg3JaTqG2h+6SH+2upTcF5nHKwP09A
 HCzn2+csdp4ICUESyQu0zTnzX1Zz4gDjcWta8evL9IY6UHDCo6SA6tcMi682UVsYFPZBpYmDrsy
 oVDwev29SNXlxF1pO0gQjRZRz5D9CbdKvqRIXDn4mFdkp6/VMSxCypsZMA7Hf3Koc+ujw0WPchx
 /nGCHPXZpsCmsYC2JR29QoaBDx7MSnDFqefI/hZfBF84imejgQW6OdNHT0CuUnn4kO7gymvrTNM
 FIsNStvP7S5fl77PH07RvH+p3FA4JbNaMvnw3WSLP0ReFqk2CSVKs9EEP5iA==
X-Received: by 2002:a05:690c:388:b0:8b5:6a83:5e05 with SMTP id
 00721157ae682-8b9192e8ff0mr87525937b3.62.1798650847601; 
 Wed, 30 Dec 2026 09:14:07 -0800 (PST)
X-Received: by 2002:a05:690c:388:b0:8b5:6a83:5e05 with SMTP id
 00721157ae682-8b9192e8ff0mr87525687b3.62.1798650846954; 
 Wed, 30 Dec 2026 09:14:06 -0800 (PST)
Received: from [100.117.202.52]
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2ef25dbsm151421197b3.34.2026.12.30.09.14.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:14:06 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:14:01 -0500
Subject: [PATCH] gpio: msm_gpio: use dev_read_string for bank name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-b4-msm-gpio-bank-name-v1-1-0cce0a2f67b8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zXM0Q6CMAyF4VchvbYRhlHxVYwX61ahmg2yKiEhv
 Lubxsuv6flXUE7CCpdqhcSzqIwxo9lV4AYbe0bx2WBqc2xMWyMdMGjAfpIRycYnRhsYve/YM7n
 23J0gb6fEd1m+3evtZ33Tg92rxMoHWWWkZKMbyqlw/w/Dtn0AHw27MpkAAAA=
X-Change-ID: 20261230-b4-msm-gpio-bank-name-dd9edebc3897
To: Tom Rini <trini@konsulko.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Sumit Garg <sumit.garg@kernel.org>
Cc: Abhilash V <abhilash.v@oss.qualcomm.com>,
 Michael Srba <Michael.Srba@seznam.cz>, u-boot@lists.u-boot-project.org,
 u-boot-qcom@groups.io, Tyler Baker <tyler.baker@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: _yFaOs4xJH2vklMO7yasoWmhSkjbHLO1
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b353be0 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OHk4LRYtUIVP_iPeGBMA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NiBTYWx0ZWRfX54X/bFTq6u3S
 NSpAaNkhzKvBJXsp7O8EXVImSRxQe3Z12LO5RjcBpaACvVdbD/SYp8ew0soT8rhjBIiJL9Uo9SY
 uPeUjQkzNpTcntBstwqW3Y4ONCQH1qY=
X-Proofpoint-GUID: _yFaOs4xJH2vklMO7yasoWmhSkjbHLO1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NiBTYWx0ZWRfX29MDcweCsvLt
 viiVM8bj/s9UVhqRriMgpY9Hzn2TEBJPAbs4T4ZYilXIRdTXivKBEpQ09H5XNHi57EYMFjTrEYM
 6OwTxAKZdHzSmIZ6HkNkvxkeXhW+kcvbHrEV8Gwzc0dyGguiJQSYYbHGoJuEzkDpFBCGzdKqJsu
 aOFN+jOx/8vC+z5pmKfn5LKMPad7R/SaumnZHCfLyW2eIfkGAMDGmcfqmm/r9J4vIQXG3qMr66e
 TKszwM1Mo6YobyIh3/5oc41PmO9s11Xi2qFqHnU7Vj1ZrI08YictxrL3QVExWBKPubaEck0irJ6
 M6/NwVIMBGFLsQT3lKUU57FIT1p5qrW/qeywsle+6sHDHIyVTcBiezezak8srgjWg31jICp33yj
 sv5/sZ50S6oX+DRJBdSicnNlP6ER2nGmpPfaqRE+zDBQ7BC4Tppvk44oTEdojjhD+tcyuNx2bXB
 weCLn7D+zQEUgAFHQOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300066
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver looks up the bank name with a flat tree offset, which is not
valid when U-Boot uses a live tree. In U-Boot proper the lookup just
fails and the bank is named "soc", but SPL crashes on the first GPIO
probe.

Use dev_read_string, which works with both.

Fixes: c88264b08317 ("mach-snapdragon: Kconfig: changes / additions to support SPL")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Abhilash has the same change inside a DTS patch [1]. It is a driver bug,
so I am sending it on its own. Abhilash, feel free to drop it from your
next version.

Tested in SPL on a Nord board, which is not supported in main yet.

[1] https://lore.kernel.org/u-boot/20261030053824.447668-3-abhilash.v@oss.qualcomm.com/
---
 drivers/gpio/msm_gpio.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/gpio/msm_gpio.c b/drivers/gpio/msm_gpio.c
index 7de332c66ae..56da700191e 100644
--- a/drivers/gpio/msm_gpio.c
+++ b/drivers/gpio/msm_gpio.c
@@ -7,13 +7,10 @@
 
 #include <dm.h>
 #include <errno.h>
-#include <asm/global_data.h>
 #include <asm/gpio.h>
 #include <asm/io.h>
 #include <mach/gpio.h>
 
-DECLARE_GLOBAL_DATA_PTR;
-
 /* OE */
 #define GPIO_OE_DISABLE  (0x0 << 9)
 #define GPIO_OE_ENABLE   (0x1 << 9)
@@ -274,8 +271,7 @@ static int msm_gpio_of_to_plat(struct udevice *dev)
 
 	/* Get the pin count from the pinctrl driver */
 	uc_priv->gpio_count = pin_data->pin_count;
-	uc_priv->bank_name = fdt_getprop(gd->fdt_blob, dev_of_offset(dev),
-					 "gpio-bank-name", NULL);
+	uc_priv->bank_name = dev_read_string(dev, "gpio-bank-name");
 	if (uc_priv->bank_name == NULL)
 		uc_priv->bank_name = "soc";
 

---
base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
change-id: 20261230-b4-msm-gpio-bank-name-dd9edebc3897

Best regards,
--  
Tyler Baker <tyler.baker@oss.qualcomm.com>

