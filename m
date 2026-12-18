Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C638606A31D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 05:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c91oTntB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dPxPi1q/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9ioJG5t
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 392EC410CA;
	Fri, 18 Dec 2026 05:55:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IMEXU8ePD4eP; Fri, 18 Dec 2026 05:55:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5BF93410C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797573356;
	b=NloQsjkJOXjMH6FqvrinEo9jEHz+ym0mY6N+803N0n+fZtqywReDLGyCyf4g6GL+IWCR
	 QGxbaXeqXhMVo17MiiiLABWMBAmbPlAqSKwP+i1befoV/BEsLKO6FBtMQT6KvAVgna+Sq
	 n/W99/Ih1MBImlZNpDrsMIw7y2qRQrsbnNAkhFbIeJHNBVOLeil88OO6zX1s1HA05HSgL
	 Azf5Y7RXzuZHaTBDJsAkvqec/c4j0btmxDyzYfQKiXtCWFUgJksZ1wIKXwaLfqVhW2zyC
	 cAhndDG8sEQUTqZhuj+1P8GqIjjfcaD2F/nqgGahTASrDvOphMfYOhDOWEU0DxecfJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797573356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=puKnMXZypOexU1z6Fe9hTUurDa4jdlihKq6mlCTcv/o=;
	b=BxUqtH+ySf573P78OCeFWcVBG9do5sgsF0hnYuv+SUk+dFIawTs1aiXLPSFL6GGnS8ix
	 30mcFx0cSG+Ai1jV1GhXqx3Jv0VTEDgIYrsxxTUaBtQanDIDyrGUIpr0RKVVjU0lCcdd3
	 wXf86G2H2ZjjWfAUNLVv7Jj0kntZAs6dByMZb5ohs9ubrJLg8E5PqeKiBTevFoL1XX+nR
	 Rfng5kVQUwkeSgqmrEmr7WtK7+Usoci65mcogOswcSwj9ix4hPQa39z/x5jFrMnD+HDEr
	 bvpZkzLUj/zp/btEO4kLX8/+lQOMjP+jXelU4m5lhaekPxDcn8KChNn0461MvpWkEpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797573356;
	bh=puKnMXZypOexU1z6Fe9hTUurDa4jdlihKq6mlCTcv/o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c91oTntBkp8zxKTIPtONfKDGUcGfUbmDjitauUTzzx31PyLl63S/f3wcfDvtIGUWL
	 +XxXT38z0qUgFD4WqrYkK3pirt+I6QYlm7zAhQrrO1EBfiae1HAKo159lbkIdiwSaw
	 p5C7re2Xnl+zKeTI1CeatAspfyWPQ1MQostd5mMkYF6pQmMQOETLcd2F/It1esj9a9
	 6r4eWJB27d2TgtxEdmchWbjbUmdIGsilTV8N/bZ2Z4yXW+CBupJZ89H5TsPIboIuue
	 iREGD9PeOAopzqYMARKfuc6g1YrM1oTFRBl9gI1Wr5Y5XUChmE5mYyb3wwnQQgwWwn
	 u43BX5o6i9vKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BF93410C4;
	Fri, 18 Dec 2026 05:55:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B4743F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9A264402D5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jYqkfdYHMxR4 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 05:55:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 66E3E40286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=vandhiadevan.karunamoorthy@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=dPxPi1q/; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=O9ioJG5t
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 66E3E40286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:50 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3bLtP1305366
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 puKnMXZypOexU1z6Fe9hTUurDa4jdlihKq6mlCTcv/o=; b=dPxPi1q/BMZ78Bfv
 OX3CSflbssym2JwNC5Ia+9A559gxQcOqUPGD4VF1RgZtrt1eN8sab83w/XapQQ5x
 H5aOE4L0eKGOXyyZPNTIT3EMQD+w6QGbKmf5jn+KlU3LYNWpr8JSsEm1MopZTZdl
 UovEZkrAGhNZ5LOn1r+yj97J9ok9kAxs9CUWNUDLlpPTlwqm5n1HJ++qgO35afEo
 uPtoNSVGrYo5xxQeZp3rIVfkQCK8ENH7+l6CGnVaDTJ3WwJw6bJAqHDYR6vv3k6S
 tgO5MyLgLmkYw+nXMt8ejRPPNcGx+VgkmrLngnZ7u8Q9Yxkq5JN9T/1d803UNGMs
 7MZ4zg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a11xr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:55:50 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f51aeea895so22276915ad.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 21:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797573349; x=1798178149;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=puKnMXZypOexU1z6Fe9hTUurDa4jdlihKq6mlCTcv/o=;
 b=O9ioJG5tS5sPYLvt+GjJN7OjcDBAGcw/n4I9QZsewSrRcq7DYXRx8W+sGSRAgolZ91
 FXQz4cJYNwNCoaSy3LEUDWypuHuD1vO1p+yOGJuDbsGt2XiH/YyDpT2qpPg9zEk8GPgi
 88RfLHPNh/vVtpXhr1ggXRSFfVlci4LtbzmIETCtbp+mEjUEpIurfbtMQI5gL/mtoQ94
 eiwhSi5WsFaW5Dfh0Pt/knC9x2kDQztG67m0B7X+s89yHU2GDfTJL6O0lra/FE7wBawe
 BI4fFwYY7XjKEcFUQ+mvBeHZbOeGmURwdW7MLGwaDv9MP4n/T3Q0BMu9bn5v1TZ/dPrn
 WiIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797573349; x=1798178149;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=puKnMXZypOexU1z6Fe9hTUurDa4jdlihKq6mlCTcv/o=;
 b=f+cd6TtW8+bg5zeLvDe0ijL2mSM7CUGIPlCE10NEP2WmsOcCP7f9qeg5j7kPxkGmFb
 820avvCUH4d3a52LHdP/zzqnWOjui5ilrxqKh4TsflcH1V5yxjchnse9WziPDZwphWrt
 R553lV3V30bDqcNUCXr1SZvfbPy2Q9Uj3ii7uO/rpGowJsetZtNJ+tM7VMU8siVeAHrP
 YS2upBhzu1N+IB0tXG8WAMrHGeYkIHdBtEolGdlBK3IgA8uMfiVRPfJghN/PKzr+mgjT
 2xwJpPk1rwcYROlMFRbQC8beJrvfDP9RUM9QpZpMsphldlMtdzzF1uH3vKxC5qTiAhrb
 VP6g==
X-Forwarded-Encrypted: i=1;
 AL+hErEcmm01gppgYqDsV4dL8fF+imvWpLLZ40R1uZLgRLKYnGIte5HyO8XGOIO8ZRaNML+cG1Aclg0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEDWop8rsUZ7bYf0/fwWymqligVCpGdOgwnYgZwxUaIvIoiOCy+
 Net1zhbJDM+AjpwJtu5myqIjEPv/Kr3ffgfjYN2P10jO82CwkNvY+6GPQVFUP9F3YtspGLafVrp
 fhuYhgsktQpLWbx8ePfPJLALbqx3JOlV7xAsgs9jeM1pkAug7patPSvbFX9XCQBWP+XCMhiE=
X-Gm-Gg: AZFdTZfLG7HS9FxomDNHup/NxwZWtefLsg501Tpt1gnWDd/2gDFxKSebZT1dz33upY5
 o3cnl2pTWoinyo/w2yulpoUVG19qw7U3YPgbXdH7MPiH3ap37+xvW/9twBT4HwEfh3THAoZsOrE
 4iKhAHUIpuX1px+4ozMoCH+pX17Z8IN05zRzSXFIp065Bs/6DYwscYk3cj0MAL9YDcmQ5GjvlAZ
 jx/aRLtJz21XhBMxf4QU41w2FyXPHf0ohIe+y25vO8rGNuDDZcO5+MhODRCodJUCwn8aIkZfz1V
 sKLGfcXByhICcbfuK8A4YJSrbPDGtF8ZVu2Wm/oo78lIgtRwWIEUaT6WefmSUh05LKwKPMMSKYX
 CDsw1cCTfZnqcgGt88CIEGyVRhyrXYBPZJS3QMqcMA8HNlg4ApzQTEmBXNPXPJcM4VFJ5wA6Q6R
 VG64ZJ6/wAbf16rhBsP+zU1xXhQC40Eo91SnJXpxbrB5WbaBe5d1sWb0WG217M58ByQ3jiQUxjZ
 llt7BhmejTccAlGUqAmTarc1sM=
X-Received: by 2002:a17:903:985:b0:2f0:6a92:721d with SMTP id
 d9443c01a7336-2f548cc55bemr37023585ad.36.1797573349483; 
 Thu, 17 Dec 2026 21:55:49 -0800 (PST)
X-Received: by 2002:a17:903:985:b0:2f0:6a92:721d with SMTP id
 d9443c01a7336-2f548cc55bemr37023475ad.36.1797573349063; 
 Thu, 17 Dec 2026 21:55:49 -0800 (PST)
Received: from hu-vkarunam-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a59c3esm87496785ad.35.2026.12.17.21.55.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 21:55:48 -0800 (PST)
From: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:25:37 +0530
Subject: [PATCH 2/3] qcom: ipq9574: enable standard boot in the eMMC defconfig
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-ipq9574-mmc-bootstd-v1-2-c19a0aea5136@oss.qualcomm.com>
References: <20261218-ipq9574-mmc-bootstd-v1-0-c19a0aea5136@oss.qualcomm.com>
In-Reply-To: <20261218-ipq9574-mmc-bootstd-v1-0-c19a0aea5136@oss.qualcomm.com>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797573337; l=1623;
 i=vandhiadevan.karunamoorthy@oss.qualcomm.com; s=20260817;
 h=from:subject:message-id; bh=cyza/xjvrtF4IG9TSTmvSZtOjDNvAYf2FHhErH9gFsQ=;
 b=FPLDqFKesOrVtu3Dur58l9i+QVF4oA3t0VwjAn4PnDfABC42xgWjF9vQp/UkO8dRDw1G15SAz
 L20U4sbF92SBfNuebPDbax7CywRrwAIzLHRB+3JoD+2VQS1kKsbbyKS
X-Developer-Key: i=vandhiadevan.karunamoorthy@oss.qualcomm.com; a=ed25519;
 pk=2EVV7DmKqYX4wxSlXPB5QBt44JjomLlz/wTW2AL4H6I=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24cae6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RCQ5HOuFA8OsTV8n9eEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX5w+rZAll5upm
 qzfz8nTFAPpB0B+7GQS8xZgB0jVanVyddC+3JBvmPExZd5yFChPEgq72Wmef9UrKvGycXlin2dU
 LWy6JIaRISYF4szJD3d2JX4TwbC+NbP9cvSHi3gl82Ls1KZxQVQvhWSCnfEZ3CVBBYv8kJhw599
 3I2uHfSWCkIfih8PELbzGJ3UIdfZw+EIOdM18xx+hv6YiA2IXimQcNGeX+tIbwM6q/ghQG4OeCL
 G9oThngX68fhK5eBwxc7P4nlJW2IVCX0ay92hZ2ZbflNw9piJW0/9gbuH26UOCfeO3WdR3hDI/E
 RJyLLdxA9fj4Fc34f1FqCbrBlbyGX+jNq4r6QNIlXPvT+CnwZLAmknmicBT7kh6D5CijWsUCzni
 dVkmGOR0ni5DfvC4hZuPo0x0cJDcRBAEA4fYfFM7jHHjxdU58QwMp/40iPd0JfBO12NTJyTg8un
 O5WFcNr1NCjOl0yKBzA==
X-Proofpoint-ORIG-GUID: z2cWX9JTbfX9OiQEul0vHV3p0sBMTiQO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXwt6LGJX9smIr
 BtzDw1xLEi+z1oahMi7djiNl8i7OAq4pcNLYQNQuUDoojfv1hFXGSdrg4hmTvtuTJpVlt7alwyA
 z4WTjkZlkZ8FAAFs5WXsafuUFmt2fh8=
X-Proofpoint-GUID: z2cWX9JTbfX9OiQEul0vHV3p0sBMTiQO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023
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

The eMMC defconfig has no default boot flow, so U-Boot stops at the
prompt after it loads the environment. Kernel images and root
filesystems on the eMMC live in GPT partitions, which standard boot can
locate without any board specific boot command.

Enable BOOTSTD_FULL, as qcom_defconfig does. This provides the default
"bootflow scan -lb" boot command with the extlinux and script boot
methods; the FAT and ext4 support they need is enabled by default. A
boot partition is found by scanning the bootable GPT partitions, so no
partition name is hard-coded and any board built from this defconfig can
use it.

HUSH_PARSER and CMD_PART are now selected by the standard boot
defaults, so drop them from the defconfig as savedefconfig does.

Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
---
 configs/qcom_ipq9574_mmc_defconfig | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/configs/qcom_ipq9574_mmc_defconfig b/configs/qcom_ipq9574_mmc_defconfig
index b7a20e7e1b9..28c5bf78953 100644
--- a/configs/qcom_ipq9574_mmc_defconfig
+++ b/configs/qcom_ipq9574_mmc_defconfig
@@ -16,14 +16,12 @@ CONFIG_DEBUG_UART=y
 # CONFIG_EFI_LOADER is not set
 CONFIG_FIT=y
 CONFIG_FIT_VERBOSE=y
-# CONFIG_BOOTSTD is not set
+CONFIG_BOOTSTD_FULL=y
 CONFIG_USE_PREBOOT=y
 CONFIG_SYS_PBSIZE=1024
 # CONFIG_DISPLAY_CPUINFO is not set
 CONFIG_DISPLAY_BOARDINFO_LATE=y
-CONFIG_HUSH_PARSER=y
 CONFIG_CMD_MMC=y
-CONFIG_CMD_PART=y
 CONFIG_ENV_IS_IN_MMC=y
 CONFIG_ENV_MMC_USE_SW_PARTITION=y
 CONFIG_ENV_MMC_SW_PARTITION="0:APPSBLENV"

-- 
2.34.1

