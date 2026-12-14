Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E64606A33A
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=diqwBqBF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYNr6cxT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SYdRc/go
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBAB660678;
	Mon, 14 Dec 2026 11:15:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FXTq77-XznMM; Mon, 14 Dec 2026 11:15:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CFDD26072C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797246953;
	b=Pv4RJ5O/PVKMGkhgmUe6wroTA5o8XWhm0vIhklfuQOzgQdOh/Mu00yGgHROPm3HCkKbF
	 ERqKNHiF6Svh2w1xRkyTcCeXkKtreRDXdIwSAu86dtoy0VoyXmN3JBpbJwnrmeB8kTBC1
	 ASPLZmQzOSzKeZB+F27i2iRFBuro4rHyoMH9MJvVu2gQihoF8PNJoFknCt1KClmpQ219l
	 8b0umkG9hgE1BH+nb0hB5L2j9kXYTrKsR8+DxSozuAfi3FIFWk/SdKGD1xlRxNck89AJZ
	 dRTGVybxj5yJD/6VQlxXTOtOVFebxqbnwK9dD59jvy44l2nXG3VFXSN33M5YdibYtMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246953;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PhUtn1fg7HcFfg9ZWZhyfNY5mgXa534TxEt5DB1WKw4=;
	b=Oj5ONqiJGo/DSkSMj+w1jIvSQ11oR/MegTJe14KyDAfseiE+FTt8rQ46QJbDLgQM409l
	 QwGLe4kTWlhhe8wS2oFQgF6EuH4N007xvLIdLs5aYrywSVLMpUivEjRsIJZ947m/GVIgS
	 1u7fnhrWi9H3W0+0InwN0se5qcetVIOeYy1P1kIBFHvoFleaO0eM+yd17Lv/cX2FwbgyF
	 rjP9uTMPAs4ring+vQ2+Qce6fh0S3MavnUW7icau8jiMzQEJ8pwikaXHlzY57cLZ1F3OZ
	 576yYNVgwVm4x5aWaavUzSuLprub5q7xfMpA2hevsTa2VnKOtlWHftXpu/bbbRTe3oA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797246953;
	bh=PhUtn1fg7HcFfg9ZWZhyfNY5mgXa534TxEt5DB1WKw4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=diqwBqBFz8NJk/utdZNRNIa5gHLjqqXoZOoKZTp+9Fl3kD88y5rOHAY2J2MEpfh7C
	 NeHiDM1yqlvcAhjNRnebWEM5mPvqTQQs6PjQ+34pfaJUdQs+QxCBroBP9jtl6C2X/B
	 C42WHzFrnOAbGzOhIiExLb7Iggqsp5S6mc5MIvrfKwu2SILfJr0/99hXJ+gSq8XtG/
	 Siz6+oile0E17cV4a4daI8BIwIDV+pSeUM21oI9QcRoB7CoNy7QmRBKvOB456YpOjn
	 +LMSR3Mrfb/4f3QKGYd0vLY6tLP+f3a1IvPQY4pUKZ/ljOksYwJalLGisUBAjuRFWz
	 6AkF183148f0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CFDD26072C;
	Mon, 14 Dec 2026 11:15:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BB04762
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1DCA380AD6
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cDm43HV2CGMX for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:15:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4A93B80E15
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYNr6cxT; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=SYdRc/go
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4A93B80E15
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:46 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEB3mx91047444
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PhUtn1fg7HcFfg9ZWZhyfNY5mgXa534TxEt5DB1WKw4=; b=pYNr6cxTk11nz+Yc
 H6rvL7p0kDCSvcYuPkTExIkNmEJhCxU8KiJPxp+z1FbJJNGmDHysXvk0ZsGcTkLJ
 UT+hsp/eeI3eJ4SsCWcYdfsAbCvXRCbhyfGLkAIs/k00eTPdnfAp+CQ39D4Lnw1B
 o0aJRZiae+5ahJQYgVOfk7jZpi6BjN/LsQfzom8iTxdhPXRfl5fEEjTaONQvoEXv
 gcXzbA7aRf8Y5xCaWXWX9KtNcKiUptdjaEHvzyZtIUC6Q0w0iC8bHfZ2IrapDizv
 C7SOpJYj3y8Zx0BWotHYmmev+ubqVblyM/I7dYl1eLj7VX9YzL/PplSwRNYcF5IG
 2lyVZA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr1qk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:46 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55db3f05536so79104931cf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246945; x=1797851745;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PhUtn1fg7HcFfg9ZWZhyfNY5mgXa534TxEt5DB1WKw4=;
 b=SYdRc/gocGypW4NOVE9DZupR2AJv430sked53QANQx4OsoiJU0SyFR61/ZVZNHOH0o
 uVrP4w7O/ky1ccsczlkNHoEHI6BJFKvwcX1h/2UCXzTUDJ72TJE6Q76ufe4M8gOY/wIL
 n+hiyxPFUf5kzfyWWBdAn7FrqB2D1u5iDf0/hZIup1B3kmCQ3P8rY/UMWZhbipDH137D
 42Np+fX2sI4ogEVfi3MCbaYjjXaYy+aBkJUDbvLEQEYPExWWMWaQFOQg+LSP6HKDB+WR
 Z4Co2zM1Gcb4Ic8VUIKGQwaII9Qv2KEcieAQ5fgH5JAI3sF9S4SoWn1M3AwJXwy2TC/X
 l0FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246945; x=1797851745;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PhUtn1fg7HcFfg9ZWZhyfNY5mgXa534TxEt5DB1WKw4=;
 b=SkARVRuehozPFagvkYjEMf0rQ9bl3nXznb4i5Lp/Ms9S4wfEG1Rh1CO1JjFhVNrGJW
 jIV+SPPW3T3sXGKgt+ovO19tYXj14RauYyKeEu4AUI2Zz9oe3bmcq97N7iiKf2qfDVrC
 YRTdQTDLRFmRiYLkWrwzgeaqsm+R6pgi/EHlnV0N34rfrEobB8snHHu/yTw51BkCTft7
 uUbXFB0Zrd5eyjeancJeH42kx5ZXZRP2YrgCEVPXJk4ARsO2y1GEZDrZP0qP6xRPCB9X
 aCog6+q9vhOBLUwArzb3tZHUgGNhyTcqN3acNYNR2uH1WBtL5c0jkhvP7oKwkeMpkboJ
 bwAA==
X-Forwarded-Encrypted: i=1;
 AL+hErHhin7Ddms5g3suA+6xa3fVLAXMROfnRRNl91IXOY5ZmJrO3VHz+dpgqRn+BWIOhKMOz7kg6G8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9pBXx40hSzp+PuuntdlEkpf15kub4rT0SETSDcAuAOKsj5Mc3k
 4jxTsY+F5iMIi2q5MSUmwBI4FdsrJTmw+MwT5mUHsw+phl3dG5s1hVVkC5+raXPpMSnjNmwENyD
 Y+nfHONLeRoBG69/HDjgG8zWBYLpbTavKeHpwJcGSK/m9lxCCQ5feLvnwnTFMCPqFgGDcMz0=
X-Gm-Gg: AZFdTZfzwfkWcdA18J2ob+dHAaJ35UfJvxSV6dfJ6CMkbBeHJIABOAJ6O8ixC70dgJm
 1QNSpaU4+njRUMLzbp6NsDJJQDL9i+aaM+FbAbK6L9pe8Ru7vQY3QhCt35d2kXBMMPjUsBnfosK
 bIjgCeH6iNsaQs5QZpiBxsQLZ1kFwtBpTmbNl1NVcVncyzf1rtcICOBvHuyf7AsiOF1tGR98Brl
 NDT99I7X5GFkCchluZs1XQhN9nl9Jm33yfzmLabeS8Si3gX6fOCK/ispI2kwEUm1PJv+U8qSIci
 RDegsgmaMaFEe1oK0T+YUYKC6Yvq2NRijDarerdSyM/jtJNwCVI9PMbeSWG68Ur1TS49/v5nYij
 9FYyVd1+HOYiMFgl/pzR6PZdmzqumyfkI3cv233hqoy4rhJ4KnIGqKVRBQqijvdSTDK/tUfKQXB
 XtA3DZTYNs59FV
X-Received: by 2002:a05:622a:34f:b0:535:a5fc:3b53 with SMTP id
 d75a77b69052e-55ea9dcc3d7mr127496371cf.63.1797246944710; 
 Mon, 14 Dec 2026 03:15:44 -0800 (PST)
X-Received: by 2002:a05:622a:34f:b0:535:a5fc:3b53 with SMTP id
 d75a77b69052e-55ea9dcc3d7mr127495861cf.63.1797246944019; 
 Mon, 14 Dec 2026 03:15:44 -0800 (PST)
Received: from [127.0.1.1] (93-159-22-70.cgnat.inetia.pl. [93.159.22.70])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6d35sm170181766b.52.2026.12.14.03.15.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:15:43 -0800 (PST)
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:15:32 +0100
Subject: [PATCH v3 4/6] soc: qcom: add the RPM resource request driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-qcom-rpm-glink-v3-4-30ae1820a81f@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX1AeLUpqtT9ft
 pEnlETF4earnLSUtlxKbdjY2CighDKIvmNFLD8z2DNHpvBxyTMmzwzksGAQXerSETTroUPWxL0n
 eHVkia/nRBG8TRkhK5slvVvgdB0y+OUv8IUKCGhAsqcchg1uwRgXBED9jlzO0HLouZDDX2NvKL1
 ZRUQW0raglf9bBsg8LaZ1YVLxFQqzugAtJE15mB1THilKC3Rfreaqv1b+A831cU5hF/R1Ck3MlP
 uyNlHMs7rr2vkHUp8QDzhBaM44Ha3FvTlD6E1hoDZaDG9bSCxmSBGWIPtzudk5yIEtw5iEBTy0W
 86/N7ivWq98K58oBzTFOr2dxShzjvO41s+vNiAOr8IMzMdG2zbWhT/WPT/n2VpN5H4otDaMstAS
 XoH9cNlUyZuoJKMes3wxX+r9uqaJjXe0D6ZdIhRk5vgL4NJ364sW7e0kt2ZEwFM+z/qAIz820YJ
 nM7OxEUA+5oM2Rb+xqw==
X-Proofpoint-GUID: Tlu1zWYsUB_cN2jQeTQkz5sI0rgiquEI
X-Proofpoint-ORIG-GUID: Tlu1zWYsUB_cN2jQeTQkz5sI0rgiquEI
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fcfe2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=ySe+0nHqNG5yihRO1pIWsw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=1Ci0ZB-NgpEEVOJOIbkA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX/0kU2R0sJjTQ
 fmZrfb9XIQxzGwuPRnCEUlAV8h6z6MPj6xwwh1sUjUJFcaU0qNkQf1bbCiJ8HIqDB3Ccn0cSyZi
 vmfCnInR59qG6Z60ZHgYxEKeQJa1rnM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043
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

The RPM of the Qualcomm SoCs before RPMh takes resource requests
(power domains, regulators, clocks) as key/value messages on the
"rpm_requests" channel and acknowledges each one. Add the request
layer with the interface of the Linux smd-rpm driver,
qcom_rpm_smd_write().

It only uses the message channel of its parent edge, whichever
transport that edge has. Only "qcom,glink-smd-rpm" is matched for now,
as no SMD transport exists yet.

Based on the Linux smd-rpm driver.

Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
---
 drivers/soc/qcom/Kconfig   |  11 +++
 drivers/soc/qcom/Makefile  |   1 +
 drivers/soc/qcom/smd-rpm.c | 195 +++++++++++++++++++++++++++++++++++++++++++++
 include/soc/qcom/smd-rpm.h |  41 ++++++++++
 4 files changed, 248 insertions(+)

diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index 5d2bb132e37..66d1d6a5437 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -46,6 +46,17 @@ config QCOM_GLINK_RPM
 	  bound to, with the RPM clock stub below it, which is why it is
 	  enabled along with CLK_STUB.
 
+config QCOM_SMD_RPM
+	bool "Qualcomm RPM resource requests"
+	depends on ARCH_SNAPDRAGON
+	default QCOM_GLINK_RPM
+	help
+	  Say y here to send resource requests to the RPM (resource power
+	  manager) of Qualcomm SoCs that have no RPMh, such as QCM2290. The
+	  RPM power domain driver sends its requests through it. It needs
+	  the driver of the link to the RPM as well, QCOM_GLINK_RPM on the
+	  SoCs supported so far.
+
 config QCOM_SMEM
 	bool "Qualcomm SMEM support"
 	help
diff --git a/drivers/soc/qcom/Makefile b/drivers/soc/qcom/Makefile
index 2ceaf9a015e..0f2502db6cf 100644
--- a/drivers/soc/qcom/Makefile
+++ b/drivers/soc/qcom/Makefile
@@ -4,4 +4,5 @@ obj-$(CONFIG_QCOM_COMMAND_DB) += cmd-db.o
 obj-$(CONFIG_QCOM_RPMH) += rpmh-rsc.o rpmh.o
 obj-$(CONFIG_QCOM_GLINK) += qcom_glink.o
 obj-$(CONFIG_QCOM_GLINK_RPM) += qcom_glink_rpm.o
+obj-$(CONFIG_QCOM_SMD_RPM) += smd-rpm.o
 obj-$(CONFIG_QCOM_SMEM) += smem.o
diff --git a/drivers/soc/qcom/smd-rpm.c b/drivers/soc/qcom/smd-rpm.c
new file mode 100644
index 00000000000..d3e8e114103
--- /dev/null
+++ b/drivers/soc/qcom/smd-rpm.c
@@ -0,0 +1,195 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm RPM resource requests ("SMD RPM").
+ *
+ * The RPM of the SoCs between MSM8974 and the RPMh generation takes
+ * resource requests (power domains, regulators, clocks, ...) as key/value
+ * messages on the "rpm_requests" channel and acknowledges each of them.
+ * The channel is carried by SMD on the older and by GLINK on the newer of
+ * these SoCs; this driver only uses the message channel its parent edge
+ * provides. The channel is opened when a consumer first needs the RPM.
+ *
+ * Based on the Linux smd-rpm driver:
+ * Copyright (c) 2015, Sony Mobile Communications AB.
+ * Copyright (c) 2012-2013, The Linux Foundation. All rights reserved.
+ */
+
+#include <dm.h>
+#include <asm/unaligned.h>
+#include <dm/device_compat.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/string.h>
+#include <soc/qcom/smd-rpm.h>
+
+#include "qcom_rpmsg.h"
+
+#define RPM_CHANNEL_NAME		"rpm_requests"
+/* Packets to and from the RPM may not exceed 256 bytes */
+#define RPM_MAX_MSG_SIZE		256
+
+#define RPM_SERVICE_TYPE_REQUEST	0x00716572 /* "req\0" */
+#define RPM_MSG_TYPE_ERR		0x00727265 /* "err\0" */
+#define RPM_MSG_TYPE_MSG_ID		0x2367736d /* "msg#" */
+
+struct qcom_rpm_header {
+	__le32 service_type;
+	__le32 length;
+};
+
+struct qcom_rpm_request {
+	__le32 msg_id;
+	__le32 flags;
+	__le32 type;
+	__le32 id;
+	__le32 data_len;
+};
+
+struct smd_rpm {
+	void *chan;
+	u32 msg_id;
+};
+
+/*
+ * An acknowledgment carries the id of the request ("msg#") and, when the
+ * RPM refused it, an error string. Anything that is not a well-formed
+ * acknowledgment with an id is an error: the caller must not take it for a
+ * granted request.
+ *
+ * Return -EAGAIN for the acknowledgment of an earlier request (one that
+ * timed out), so that the caller keeps waiting for its own.
+ */
+static int smd_rpm_parse_ack(struct udevice *dev, const u8 *data, u32 len,
+			     u32 msg_id)
+{
+	u32 type, mlen, hdr_len, off, end;
+	bool acked = false;
+	char err[32];
+	int status = 0;
+
+	if (len < sizeof(struct qcom_rpm_header))
+		goto invalid;
+
+	hdr_len = get_unaligned_le32(data + 4);
+	if (get_unaligned_le32(data) != RPM_SERVICE_TYPE_REQUEST ||
+	    hdr_len > len - sizeof(struct qcom_rpm_header))
+		goto invalid;
+
+	off = sizeof(struct qcom_rpm_header);
+	end = off + hdr_len;
+	while (off < end) {
+		if (end - off < 8)
+			goto invalid;
+		type = get_unaligned_le32(data + off);
+		mlen = get_unaligned_le32(data + off + 4);
+		if (mlen > end - off - 8)
+			goto invalid;
+
+		if (type == RPM_MSG_TYPE_MSG_ID) {
+			if (mlen < 4)
+				goto invalid;
+			if (get_unaligned_le32(data + off + 8) != msg_id)
+				return -EAGAIN;
+			acked = true;
+		}
+
+		if (type == RPM_MSG_TYPE_ERR) {
+			memset(err, 0, sizeof(err));
+			memcpy(err, data + off + 8,
+			       min_t(u32, mlen, sizeof(err) - 1));
+			dev_dbg(dev, "RPM error: %s\n", err);
+			status = strcmp(err, "resource does not exist") ?
+				 -EIO : -ENXIO;
+		}
+
+		off = ALIGN(off + 8 + mlen, 4);
+	}
+
+	if (!acked)
+		goto invalid;
+
+	return status;
+
+invalid:
+	dev_err(dev, "invalid RPM response\n");
+
+	return -EINVAL;
+}
+
+int qcom_rpm_smd_ready(struct udevice *dev)
+{
+	struct smd_rpm *rpm = dev_get_priv(dev);
+	const char *name;
+
+	name = dev_read_string(dev, "qcom,glink-channels");
+	if (!name)
+		name = dev_read_string(dev, "qcom,smd-channels");
+	if (!name)
+		name = RPM_CHANNEL_NAME;
+
+	return qcom_rpmsg_open(dev_get_parent(dev), name, &rpm->chan);
+}
+
+int qcom_rpm_smd_write(struct udevice *dev, int state, u32 type, u32 id,
+		       void *buf, size_t count)
+{
+	struct udevice *edge = dev_get_parent(dev);
+	struct smd_rpm *rpm = dev_get_priv(dev);
+	struct {
+		struct qcom_rpm_header hdr;
+		struct qcom_rpm_request req;
+		u8 payload[RPM_MAX_MSG_SIZE];
+	} pkt;
+	u32 size = sizeof(pkt.hdr) + sizeof(pkt.req) + count;
+	const void *ack;
+	size_t ack_len;
+	u32 msg_id;
+	int ret;
+
+	if (size >= RPM_MAX_MSG_SIZE)
+		return -EINVAL;
+
+	ret = qcom_rpm_smd_ready(dev);
+	if (ret)
+		return ret;
+
+	pkt.hdr.service_type = cpu_to_le32(RPM_SERVICE_TYPE_REQUEST);
+	pkt.hdr.length = cpu_to_le32(sizeof(pkt.req) + count);
+	msg_id = ++rpm->msg_id;
+	pkt.req.msg_id = cpu_to_le32(msg_id);
+	pkt.req.flags = cpu_to_le32(state);
+	pkt.req.type = cpu_to_le32(type);
+	pkt.req.id = cpu_to_le32(id);
+	pkt.req.data_len = cpu_to_le32(count);
+	memcpy(pkt.payload, buf, count);
+
+	ret = qcom_rpmsg_send(edge, rpm->chan, &pkt, size);
+	if (ret)
+		return ret;
+
+	for (;;) {
+		ret = qcom_rpmsg_recv(edge, rpm->chan, &ack, &ack_len);
+		if (ret) {
+			dev_err(dev, "no RPM response: %d\n", ret);
+			return ret;
+		}
+
+		ret = smd_rpm_parse_ack(dev, ack, ack_len, msg_id);
+		if (ret != -EAGAIN)
+			return ret;
+	}
+}
+
+static const struct udevice_id smd_rpm_ids[] = {
+	{ .compatible = "qcom,glink-smd-rpm" },
+	{ }
+};
+
+U_BOOT_DRIVER(qcom_smd_rpm) = {
+	.name = "qcom_smd_rpm",
+	.id = UCLASS_NOP,
+	.of_match = smd_rpm_ids,
+	.bind = dm_scan_fdt_dev,
+	.priv_auto = sizeof(struct smd_rpm),
+	.flags = DM_FLAG_DEFAULT_PD_CTRL_OFF,
+};
diff --git a/include/soc/qcom/smd-rpm.h b/include/soc/qcom/smd-rpm.h
new file mode 100644
index 00000000000..10d2f188b61
--- /dev/null
+++ b/include/soc/qcom/smd-rpm.h
@@ -0,0 +1,41 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Qualcomm SMD RPM interface, after Linux include/linux/soc/qcom/smd-rpm.h.
+ */
+#ifndef __QCOM_SMD_RPM_H__
+#define __QCOM_SMD_RPM_H__
+
+#include <linux/types.h>
+
+struct udevice;
+
+#define QCOM_SMD_RPM_ACTIVE_STATE	0
+#define QCOM_SMD_RPM_SLEEP_STATE	1
+
+/**
+ * qcom_rpm_smd_write() - send a resource request to the RPM and wait for
+ *			  its acknowledgment
+ *
+ * @rpm:	the rpm-requests device (the parent of the RPM consumers)
+ * @state:	QCOM_SMD_RPM_ACTIVE_STATE or QCOM_SMD_RPM_SLEEP_STATE
+ * @type:	resource type, e.g. "rwcx" as a little-endian u32
+ * @id:		resource id
+ * @buf:	key/length/value triplets
+ * @count:	size of @buf in bytes
+ *
+ * Return: 0 on success, -ENXIO if the RPM does not know the resource, -EIO
+ * if it rejects the request, another negative errno on failure.
+ */
+int qcom_rpm_smd_write(struct udevice *rpm, int state, u32 type, u32 id,
+		       void *buf, size_t count);
+
+/**
+ * qcom_rpm_smd_ready() - bring the link to the RPM up if it is not yet
+ *
+ * @rpm:	the rpm-requests device
+ *
+ * Return: 0 when requests can be sent, a negative errno otherwise.
+ */
+int qcom_rpm_smd_ready(struct udevice *rpm);
+
+#endif /* __QCOM_SMD_RPM_H__ */

-- 
2.53.0

