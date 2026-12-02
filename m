Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9544B606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ApBOm47s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+mWbf7/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUevZWJA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7390C4054E;
	Wed,  2 Dec 2026 13:30:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n-WqVgZTbM4u; Wed,  2 Dec 2026 13:30:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9CC87409C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218237;
	b=kDeWuw4x/jZzf+z8fcnInX8qKC6Es2p/0MJZiFeyux5I8Tcb8PtQvoKk1CqdkWJ19Ees
	 ajlM0pR3lEdJGwovBXl0hCGiaSs83BzFpR7Z9Vo0Era5kLQs1boueQHLuvyAUcbqBDkQI
	 2JdmshlMgz/V3g7TsH4SvZ/sv2UHNGsC7MRufycZfreheM3C3GbjDdEqyRhSSc0lJLDxY
	 MpHo2Eho1CVXXxaPGoz0E12qovOy/SPuD13WXKIhxfpQGNlmddIMpWit+wfA8iPDqCPoQ
	 wqQ2hIJ0cU2HpZdxnF16Y9p5Ma/GJAB54VrxtH3KxAgvkDPbPWfqtppJRWSEiV79xKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218237;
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
	bh=JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=;
	b=bABbId/Agg77JDYFnNTMCbS3SS5Ce+rJaISyaqXZHQj8393m7Ozk12gxNwHGtQXG4x4N
	 zbdFFy/sHRlo+npG1VrNN9CMz7yJUY7OEcJCd47b7pQdEVoLIjoWTz/RBwtbZh3iJ8qbZ
	 j5oX0hdHieh/ErUJbK8dQnnFf6tuy0Y2aQVQkiy04bBvdS8AImg47fYqNI1c58sl+jqTw
	 IkQAQekIGdlfv4B2Or4OReKs4ZEzQpRoQfA6o+ntJJoEBERim2UWDLXfrrISyrWo/8ANS
	 iL4t4moE2hkow3LFKC+apN2HHtrBy8oexzRHQE8HJRXSky1NNFSZijgYjjAn8V5U6Fg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n+mWbf7/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUevZWJA;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218237;
	bh=JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ApBOm47sIXAINOQXV+hmDdvhPksLmf07pBFAv8UQOXzwptCDYidc/5kAoyqrMWif4
	 JyLJqATNHAHhDDdKI6zuJJpa2Yt+/iXgVKd9NMdjd3KiM5bTQKKCrvEgRFOp+EhXUe
	 Jtichn/cNNfEsCg+FchwkQVVBbAwbIiYVyhj6Fs9K3Gdc2GQMPN9o5podUEtPBrEk3
	 VdLk/UMTuT3VYaRValxDRp2i11RELVAYBR/2xMe7nbI0hP2PBX0a4ypYrlO0v8lmAx
	 joUGe9f0qMo9vBHmfTzDY+Yvy+jE5+Jma26Unu0S7z+HfbQle/mHrwGhwfR/IAA8nF
	 DW/irdjpR5Qvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9CC87409C4;
	Wed,  2 Dec 2026 13:30:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EDA102BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D444B408AC
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UO7zLQj-XfPF for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:28:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6BC8840881
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=n+mWbf7/; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=WUevZWJA
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6BC8840881
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:40 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2BpPxZ3684754
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 13:28:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=; b=n+mWbf7/v2oF8oNI
 pgiG/1dFL970Y7jNq13Abu+lTu67rLsjFnmrUmVcLy68ROV5i/VP93MaXeTy1yLL
 EPF4xoKfM7whO4+pRBERxWwxpVpMVTvhi+wrBxdnhRrmqlEsiAOGycDcFrpNDCQI
 Maj9/oMr+XTQScJZz8t0TpFrCb6K6ltOOoOCOe1WZQWPfdNv+IqidQE6gbm7IKAC
 M87mG4fXBXp4IGj7SdtmNeVSVjnAylITlajnG+Ng+x0vX3JfD9b81ldZYpECKl1N
 kS46fpU6c9Uwj7ZTImWiSPbdY+qFXvM5JEzQbw/nl6y0jzDVj3dOfbkj2G7emI9g
 vG3sFA==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bs16-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:28:39 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-716f3d38655so535865eaf.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796218118; x=1796822918;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=;
 b=WUevZWJAF+aDEE6ja3NxaLjUgFFWqQyp6tlAi29qBh4ZzuYoh41zD9riUvk5y1i43w
 Os9IEaaNlSYpvzMOBPXeV4zMtOWonJLbZVSNg56RFSGGBLW+1/mKi6ylLA5cStmO5ZX2
 7jxgL26QgupBtRSZHPnRfvfq+JS7Kb6zAAeExhEDpybqkUyBj3uHz0/cu2m3gfV9gIOh
 fKIlrA+vmdt+ke17Yha8Mut7S6ZEUsjbdEBY8nJM7qHDYV5fcNW0lQ5sLDk8cAlfrCPG
 430zhMd/h8mdk8K8DHg9SvaQttGXCi5unrbHAZoxRm2zMelGGhSvRXOXtMF04RBYxkVV
 aQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218118; x=1796822918;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=;
 b=zCka5itV9RcaVtcVDryKYPKuGfX8Z+uXwH6831vOpwt4y3tfW3kWAjquRUGahCvPPO
 8ogb035F7xE4ZzDZHBpXJM7peWQApajVvBmEpyIs3bvImGGNydGPqpJvULSqbAAXSuuj
 bYrfNtvgI0CD0JIg0n4xIXuVIo9LR8ZKoXY12Gg8KGyGEaC5KeAwjDvamwXSwVk7DmG0
 Y9AL+rqZkgk9BLHWv9YIEV8vAe9G+wD3V706vqocZZEXnXh7TxWCILaCPi+g5ddgtaWe
 AyGuuA/V3ioBYQTsosHx12pJ3mkK/uVSDWpD73IhNz4yHNejVTehE840RuEq+5Ibo76q
 m7Pg==
X-Gm-Message-State: APuU4Z+Jjy4vRGWpI2wME7cB1BqbwgezOSPSzRe2x1v7YNDMpzLdtYp1
 F+hg/9OpxIAtxtHDBilxDPpMHz5r9bunsoVheB2DGx0X/klp6UoDMy62kwqZids/6N8ZLIU9sHn
 AidKI5/1gWQZix/1dh8c8BdGW+nMOi2YePpFKI4ULI99sw8KgZzhgR5k4+OR8fST1zbr4NE4=
X-Gm-Gg: AZFdTZd49femdBalKaG+wGskbHUQwzqQB+XNKuERJD/cZYXKpr4O2qlDOgf23T379/K
 qshRIULGzwYBFR1NQw5ADTGVlFr3MIL6uiR8RCMgvZy5cvyIuFshmc6spWSL2cokcbM6tkfIxvm
 xqaLQiDUWUtJYSGm/EQ2UOEmUYGYNKh1pKe7RHQOp7+s3CpgO/9tmtf3ykjXSzzigjLgwdgbaGF
 7AFxN+jIOoK4RSmxsT1Fu5MozJvkiBQJlh6jzWbB5i9vyQPMA8ucLWLPofUzHHNEijPDMxM/xQf
 ATXB4Tez37N5YQUKvIFNUA3vP1FaJIcvLPmuK1uuFaM0Bv9xZP869rEeMj4yuuR3L0LKA63LxzE
 ZsOMoL4NxJmSrZI3nU5dlUviIoGmK94lfcNqdtvPucasO2rte7+ZC3r+VnApRiShOTJv5Y58Y26
 7Rx0S1J6hHYUs=
X-Received: by 2002:a05:6808:1910:b0:53a:5618:af49 with SMTP id
 5614622812f47-57a068166bcmr60307245b6e.1.1796218118340; 
 Wed, 02 Dec 2026 05:28:38 -0800 (PST)
X-Received: by 2002:a05:6808:1910:b0:53a:5618:af49 with SMTP id
 5614622812f47-57a068166bcmr60307165b6e.1.1796218117700; 
 Wed, 02 Dec 2026 05:28:37 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b562a82b3fsm116347684c88.5.2026.12.02.05.28.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:28:37 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:27:48 +0000
Subject: [PATCH v3 5/5] ufs: qcom: implement MCQ resource configuration for
 UFSHCI 4.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ufs-mcq-v3-5-b24e163aa980@oss.qualcomm.com>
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
X-Proofpoint-GUID: cCFM-NiGz0BKhFsTeI3pdHIhlKLq9TGW
X-Proofpoint-ORIG-GUID: cCFM-NiGz0BKhFsTeI3pdHIhlKLq9TGW
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b101d07 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=ubpR4IuRfpw5QprlBjAA:9 a=QEXdDO2ut3YA:10
 a=-UhsvdU3ccFDOXFxFb4l:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfXzP1dBoZCwY6B
 PxRpgVE/IMi89apGuTFuuk8WZxegbejTSrnw2MTWqmK2Kqc026asjWWisJgUC7HOrucgWTumKHi
 2iTYSOt36yGfIBL7YBJuizTv0DRcQ1BkEZmI81fV0ZxqW0wBAfdwEo8BFuKcmg0tmQdxThgsL+N
 pcH7z2o/OLqSgTM8QmzSyiDV8QnId2MkPYpWUs3hmZ/7aTJIYPvUgZh4D6asBc3k+jdEngPdrVU
 Ii3j9PibQ9y2wHB63sxWcH6cE7jOwjQPfd1fBNaEAR89WfAHRxcEbrqDAypkuaVozVXaYbGdvCV
 LiQH2qKeK7liVJUe8fuXMNv75Lwd9CVzHfE6jvl+FRUgAf0C5V3R+3EbwT2URBeHl/Bzryiumj9
 yF0YJLY5p3YDN1xqUsKKcDPuNBWx/tdHrZYFG6wQ4hU9H6Q+hzs5S23rFBlR1KKIbrtawnPyaZI
 oJC9CsqzHLCgOw+ilsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfXwG53edp9uyjz
 jHdsJeQK8WnGXh1n+7Tdi7l+7zjzjT0S5K9kJnwsHUqsXCaGpeAFN6vNJjb0fgRNwrmZorXwCkN
 gq804phiF7d5IMerNGjilUhXKFbPqfA=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement ufs_qcom_mcq_config_resource(), wired into
ufs_qcom_hba_ops.mcq_config_resource, to locate the queue-0 config
bank and its doorbell/interrupt-status register banks on Qualcomm
UFSHCI 4.0 controllers.

The queue config bank is found through MCQCAP.QCFGPTR, as the UFSHCI
spec defines, rather than being hardcoded per SoC; add the QCFGPTR
field to ufshci.h for that. The Operation/Runtime bank offsets are
vendor-specific placement within the controller's "mcq" reg region,
which the qcom,sm8650-ufshc binding allows for eliza, kaanapali,
sm8650 and sm8750 (and requires for eliza). A node without an "mcq"
region returns -EOPNOTSUPP, so older Qualcomm controllers, and
UFSHCI 4.0 ones whose DT does not describe the region, keep using
SDB.

Let UFS_QCOM imply UFS_MCQ so Qualcomm builds get the MCQ path by
default.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/ufs/Kconfig    |  1 +
 drivers/ufs/ufs-qcom.c | 31 +++++++++++++++++++++++++++++++
 drivers/ufs/ufs-qcom.h | 10 ++++++++++
 drivers/ufs/ufshci.h   |  4 ++++
 4 files changed, 46 insertions(+)

diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index c7aa1b9984c..2c0f8f5c662 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -61,6 +61,7 @@ config UFS_PCI
 config UFS_QCOM
 	bool "Qualcomm Host Controller driver for UFS"
 	depends on UFS && ARCH_SNAPDRAGON
+	imply UFS_MCQ
 	help
 	  This selects the platform driver for the UFS host
 	  controller present on Qualcomm Snapdragon SoCs.
diff --git a/drivers/ufs/ufs-qcom.c b/drivers/ufs/ufs-qcom.c
index 6357fd82e12..584033ece4f 100644
--- a/drivers/ufs/ufs-qcom.c
+++ b/drivers/ufs/ufs-qcom.c
@@ -18,6 +18,7 @@
 #include <interconnect.h>
 #include <power/regulator.h>
 
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -649,12 +650,42 @@ static int ufs_qcom_device_reset(struct ufs_hba *hba)
 	return 0;
 }
 
+/**
+ * ufs_qcom_mcq_config_resource() - locate the MCQ register banks
+ *
+ * The queue config bank is found through MCQCAP.QCFGPTR, as the UFSHCI
+ * spec defines. The Operation/Runtime banks are vendor-placed inside
+ * the "mcq" reg region; without that region, MCQ is not available and
+ * the core falls back to SDB.
+ */
+static int ufs_qcom_mcq_config_resource(struct ufs_hba *hba)
+{
+	void __iomem *mcq_base;
+	u32 mcqcap;
+
+	mcq_base = dev_read_addr_name_ptr(hba->dev, "mcq");
+	if (!mcq_base) {
+		dev_dbg(hba->dev, "no \"mcq\" reg region\n");
+		return -EOPNOTSUPP;
+	}
+
+	mcqcap = ufshcd_readl(hba, REG_MCQCAP);
+	hba->mcq_cfg_base = hba->mmio_base + MCQ_QCFG_OFFSET(mcqcap);
+	hba->mcq_sqd_base = mcq_base + UFS_QCOM_MCQ_SQD_OFFSET;
+	hba->mcq_sqis_base = mcq_base + UFS_QCOM_MCQ_SQIS_OFFSET;
+	hba->mcq_cqd_base = mcq_base + UFS_QCOM_MCQ_CQD_OFFSET;
+	hba->mcq_cqis_base = mcq_base + UFS_QCOM_MCQ_CQIS_OFFSET;
+
+	return 0;
+}
+
 static struct ufs_hba_ops ufs_qcom_hba_ops = {
 	.init			= ufs_qcom_init,
 	.get_max_pwr_mode	= ufs_get_max_pwr_mode,
 	.hce_enable_notify	= ufs_qcom_hce_enable_notify,
 	.link_startup_notify	= ufs_qcom_link_startup_notify,
 	.device_reset		= ufs_qcom_device_reset,
+	.mcq_config_resource	= ufs_qcom_mcq_config_resource,
 };
 
 static int ufs_qcom_probe(struct udevice *dev)
diff --git a/drivers/ufs/ufs-qcom.h b/drivers/ufs/ufs-qcom.h
index 115565db7e9..70f39a8dc9d 100644
--- a/drivers/ufs/ufs-qcom.h
+++ b/drivers/ufs/ufs-qcom.h
@@ -107,6 +107,16 @@ enum {
 #define UNIPRO_CORE_CLK_FREQ_201_5_MHZ         202
 #define UNIPRO_CORE_CLK_FREQ_403_MHZ           403
 
+/*
+ * MCQ Operation/Runtime (doorbell + interrupt-status) bank offsets
+ * within the "mcq" reg region - vendor-specific placement, not fixed
+ * by the UFSHCI spec.
+ */
+#define UFS_QCOM_MCQ_SQD_OFFSET		0x5000
+#define UFS_QCOM_MCQ_SQIS_OFFSET	0x5040
+#define UFS_QCOM_MCQ_CQD_OFFSET		0x5080
+#define UFS_QCOM_MCQ_CQIS_OFFSET	0x50C0
+
 static inline void
 ufs_qcom_get_controller_revision(struct ufs_hba *hba,
 				 u8 *major, u16 *minor, u16 *step)
diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
index 6453464b043..ea3340b7886 100644
--- a/drivers/ufs/ufshci.h
+++ b/drivers/ufs/ufshci.h
@@ -75,6 +75,10 @@ enum {
 	MASK_EXT_IID_SUPPORT = 0x00000400,
 };
 
+/* MCQCAP - Queue Configuration Pointer, in units of 0x200 bytes */
+#define MCQ_QCFGPTR_MASK	GENMASK(23, 16)
+#define MCQ_QCFG_OFFSET(c)	(FIELD_GET(MCQ_QCFGPTR_MASK, (c)) * 0x200)
+
 enum {
 	REG_SQATTR		= 0x0,
 	REG_SQLBA		= 0x4,

-- 
2.53.0

