Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719A1606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KBgio1xJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXPvCz30;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hEHiBJiH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C865810AC;
	Wed,  2 Dec 2026 13:30:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x7Qo-GgnT7CV; Wed,  2 Dec 2026 13:30:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A7C358108C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218230;
	b=BwXYYzwbvjTHp+zdz34Sdui4+n3TQuXOw9tZzC/EYmhwxYYGKWhqtRAphoI6pncUisJB
	 D31unrZXoIkxLhpiNXJSrBJKPYW+iTVUTAraJxR0vcZz1oreDFuXgUcs28OHObp3rx/Ov
	 4Dudfr2MEvqnnWgB/i0AXnBQqsAJ7zAdRjvdHFmLbt1IGg/v5we97k4aWsw/ZEuCwwtX+
	 b+LW3gSDa3qTBley3G+cXMJDVQZVYew1KrxyBTuzUNq+x4wD0WuhPDgY+8KWFk64ZDjDv
	 dxdqeosF490mS12HJRJ0MI5r2FL1VYhLaQ0n2UmXPT0cJbFCY8jnJn1+lRYQa5w4hKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218230;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=;
	b=sQQvMpgSfrC4jHSFLu44Vpc7p9B5DtA6K6tERJ2N1z3GzQkEmK6Zb+HQ+Ut4EmtK/4eA
	 2ma13n6+WXUPmX0+P+O+eCIMW+txXOqEgrvJ+f4vbVl4BpfjPXD1OJai4IXV9BcCv18xk
	 Amz1HlaOO3qnrrjU3h5Jsb+nQ76Gk4/OQlZJvBIhjRmqIa7cAEzK/1kOHAmRqvRtXMhFl
	 D+TkEyTIto2v638sZbylJeIWOZGqTvdJLGOowo+3VUQ9hek+KGC2ygUMqy75e3FkN0aVR
	 JYr31JI8XbLuALdB0+Xb139dAsN7yIqWk5a7CroBAgVdFh+jHDOJNCmh0v/El4Wj8Zg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXPvCz30;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hEHiBJiH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218230;
	bh=Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KBgio1xJ0TRA+hJVTSNjp6U3M42XCByRIZV3wWWDnpejpCXwFf8DtzS5lmyv54XJd
	 MnAgDfKTGrnBEY8AqivYyETtiDfh+Lx6+GV/Xr0HnvecNO2ae8qnbPIYmcupWZqK+h
	 5gI1VDfcgsulmUBzQuS906RXntKsVFoqQkbumn07qRIbrXscEPGXWVr0q+dkWHDczO
	 r+n0CJ8iQw9+qX5oC6+DE34HDdhwC5HIEEp0VlomM5/eBIhmZjLb6hqAM/b+J7311H
	 o5pgEdjD1vA+a41j6eH2TFw/vnz0pq5MS5fxkq4VJx2rxIk3z84BnRgjqzG7IWFtZR
	 QFC5nUxK8siLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7C358108C;
	Wed,  2 Dec 2026 13:30:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D5C8C3C0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C7801808D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9tN7oJr-7PWT for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:28:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F2318082F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=ZXPvCz30; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hEHiBJiH
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9F2318082F
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:15 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2BpPxP3684754
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 13:28:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=; b=ZXPvCz30VnkBJREq
 lBNFQW4frXaXBlrGW3z1mK+JCDw/EChvvsHdRYyptZzLIcvJgP4xdEd46kbu33CZ
 ayNe1+xvYdi5FOi/lt2uyvC0HLg6kf9iQ90/2OYpzUPOfE0ah1t3rXMdKNVUbSN/
 iJUq9VZ8sdlFhT82e85kILoM/6miiEW0NAxOuuYtwCuywfsNpQ/SJQWFiamXiZ4w
 VgWT6BHYzhcObqyU50OstBlEVEDqQm36Oz2cMr3hGUDntQgKZiyqGveQytLOa5Me
 lZ7rH6ENTiHfbfdI496EXA1DbzN8gcdSgGQmVwmwUND18CJWMvlvuKuFYIJBHT99
 W0b/pw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1brxt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:28:14 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3869c59c491so957740eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796218093; x=1796822893;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=;
 b=hEHiBJiHHn4HRlFbyu1+ZrER0FzFUzN2I5pAoSdtfT4uhK37kkSNkIcdzbv0pmLkJU
 BmEWWaOtacj1lig/TIy3M3pOA/VdjZU3cc6Ro3w4+zYU4Htr8IFLeXr50JSAq2NlTcXR
 T1kC9LTvZWtsrh6ZHw2i0Ykh2DvZCfc5De6dlaZX1ofYbcvYCt9/vNJqF5ibnGLviekd
 85AUgscL+X9QJAYE2UFvMWeA7PX/gy1VSxke9XOdRUuWLRFOGAV1HC+TwKeu8IS8KDCZ
 VQmtZ+CJbYUJZXWzGwH32HkxEU7r72QlT7Y5ZtNj591BaolcQ5c/pNeFykGdu+pIpNqR
 7wkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218093; x=1796822893;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=;
 b=f2Px5/Dmnf/SeHQTOuYmJ/7E2U0AiG3lDDgFlDBemyqWLKj71HL78cXzPu1421/zjV
 wF4duBKk7z6KctMozprgxaKek30ereQL16nVwBQPr3E9gpF7bsgIR96wypwKpZL3qmt9
 iC1FgFIu604Rm2h0aHgShRNjO8DNMfk2QVxlx7/R5zB3aYcOsVtQU/w3VYrijoJ18XTO
 702qBqPBA4qKj8yqDiwu+M3TNQ/ENplLPJxzm/GD6pmS+c16/V4lHozhfRjnJryQadq/
 BVCXfS4d34b0pWJKFtGKHICaSc1Mo2mE5lc+mmI3sqlpDrSSpzBfU8MOXS58cRjvDK72
 Lk6g==
X-Gm-Message-State: APuU4Z/2kW+E/Ns1cHYcLKxZvBvm8SbOrHObc91f16vdThItJUYBHPj3
 H+zBkHZl29g8Rqlk040QExhsF7SVTQI7c2YgPTOQjAXmeKUNJI7rj+6+SEaNcX92XarRtrSZUzj
 6KDoiavHy0KX0wOqZrprTWmdD8JjjrkKoG43tSHpdSIdGK/NqcnZ1hdkEatzM1BvJ/fF4ka0=
X-Gm-Gg: AZFdTZfSPjnfrnlADt/kWPQBGNtSLP8iPUqmfsXaHm6sMC+0kMv/N9DUTQp1xRhTiAh
 zSXApooF8paYTwmjORDwEnH4NCLFNBpqly3ScfLCWTaFLhgSJMHxCN2fyE5D7wntqZFwL47NUcc
 g+j88kDWm1YxYVGMoj72AinA13HCna/XTgTz91tQGt/2bLHiMqIrr2Xb3c2wERMRenvzfBvCfuQ
 HseWl2uDDxpcI8bw6m7AL+69vAU6JXJHZMu8B/nSGitHVWe67DUQMDhTTGI+mhO918TBtHfxNm0
 MeHPGvgK1OpxvRD7ql0L8KZo5hmslHhewrSe/J5fuNS9DfGXyWAspkWX12AzFcSU6qjKIqDz4qT
 gp3BHmk17arzagoXh/lt0vioTulo6qxInSaIXkNNVLyGzjshIx5+tMYOwB0uIRAu05Bs4cW5l3Q
 mKK6u7OXJBFU0=
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id
 a92af1059eb24-1b556850746mr56404865c88.1.1796218092839; 
 Wed, 02 Dec 2026 05:28:12 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id
 a92af1059eb24-1b556850746mr56404824c88.1.1796218092098; 
 Wed, 02 Dec 2026 05:28:12 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b562a82b3fsm116347684c88.5.2026.12.02.05.28.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:28:11 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:27:44 +0000
Subject: [PATCH v3 1/5] ufs: check ufshcd_send_command() result in
 ufs_scsi_exec()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v3-1-b24e163aa980@oss.qualcomm.com>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
In-Reply-To: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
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
X-Proofpoint-GUID: nctpCisyFw_BArZgUt3_4pj8hvXPvRSX
X-Proofpoint-ORIG-GUID: nctpCisyFw_BArZgUt3_4pj8hvXPvRSX
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b101cee cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=txRQ2qCRjttn7zZgXdoA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX2GIX3M95N3SY
 6TbOY7R+44tpPofX6chuNHj+AqS3KwkciOOO5a2sgHNvm1w+NoFFGA5ZJpZo70P/K3qXTLDBUhs
 MtONJdgXyeTnEOdC9Q3j0ss1OsvMTzlu2bdQmLDJOBdziHLof7HGWG83BeD+gEXOzjsjmnBAhnR
 AEZ9vrwTBYgZqi5nGgAEQKjPomp8IboYs9HxRGM4LACjvdwhd5aE1031bEfdR3NJOji7++Vmwg1
 r6obFyNmpyMQa4aiKP0dhkPgBCU8u/DUflktOP/G3j8J1JBlpgffOO247X70U+Z9woeQsqtQAWV
 h+0d8uFwd3whmLMe1hb9sWerdyejccuqTL9dPlobEPuAKJf0/ni1gxRekKQT7RuJwXIUzYVl4pk
 CwYlLwD4JGIQoiG23Og/QfqAB0ADf1Ja7p59KkxCFVdcYf9sUzPMdB4QWExtuSsuLZ0zM5iXBDw
 VKDLN0GyyOM1ZrV4fKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX7pEdZbg+CBTX
 lphnXoWlA85kpDWGoGtWhSE1BN0b5sYQtBoNiJn5teITNeNjlRdFSlWMpfknW6l4GR+1gHS4Q0j
 yyW6MdJTRBtC+QUXEv0sry5CYGoL1o8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020053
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ufs_scsi_exec() ignores the return value of ufshcd_send_command() and
goes on to decode the OCS and response UPIU of a command that may
have timed out or hit a controller error. The failure then only
surfaces indirectly, as "Unexpected request response code" or as an
OCS error, and the real cause (-ETIMEDOUT or a fatal error status) is
lost.

Return the error from ufshcd_send_command() directly, as
ufshcd_exec_dev_cmd() already does.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/ufs/ufs-uclass.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 2ca4fb2a020..1fb1b4bfae2 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -1679,6 +1679,7 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 	u32 upiu_flags;
 	int ocs, result = 0;
 	u8 scsi_status;
+	int err;
 
 	pccb->status = 0;
 	pccb->sensedatalen = 0;
@@ -1689,7 +1690,9 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 
 	ufshcd_cache_flush(pccb->pdata, pccb->datalen);
 
-	ufshcd_send_command(hba, TASK_TAG);
+	err = ufshcd_send_command(hba, TASK_TAG);
+	if (err)
+		return err;
 
 	ufshcd_cache_invalidate(pccb->pdata, pccb->datalen);
 

-- 
2.53.0

