Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2890C606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NNtk/+1y;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6Huk0Bc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEslreax
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF44F40B85;
	Wed, 23 Dec 2026 17:45:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WM6b_JdWcXF6; Wed, 23 Dec 2026 17:45:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EBA5A40B79
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798047927;
	b=nNYAw46RzUtwexn74loIavfUokEwZU4fsJ2kBn7KW8HEOKrPg6niH/KyjRrafYOCMGzm
	 56rsNN3Gejl8HruK8S55o6HlIk8Fyy1cRVwNJSenxB6YRHdrUbRTaHbmhvRp225r0QsUY
	 ouoM+8VIqOrVMnh63UH6Bvf6tW5rsTpUCZ5TzXvDlwbX5/FQWTi1A6jpvsGe74r61awM5
	 LzMOyHadW+GLliHl7OwQ/IveoiXMgxuI/DxnUjWLN/gXCZPp9w1EU4ayByZGFF5Ki+F6r
	 SGAUOdAmrgi+g7yjK40YjP2VG0MSdSiShsYoJ9i5fpWWhvWZd07doiIFBAjmnnNum5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798047927;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KbdGRIdcMqGEqn6JfVuaQoX84BPyEMjWMZhPxwU7FUw=;
	b=msCGk0c7rMbSTwid/w81YjS58xUfUS/CieUYjs7cRxqSWNTltSzhkq9hWv3n5I0d4b/N
	 7hhsai15HbWZINR2nKORgD19cDviiBiHXNmqWgezxWY6bSt8T1V53wMkLlglnnSbKXs6A
	 WnpAIxFtORAG9VruK7oqSFm4dyTQ99CN0sFgiCSbsJ/+T02LWWv2tGUE/l5o6xgnkC4Sr
	 MacOi1khaJB89qc1rgav3Taieb8H+QUO/vIJioQ6P9Q8ErAPhgTpX0nioDuPUW/rxJWc/
	 1VZHc8zIJ4MtQNv3P1P9RLjdeMK6F7jYIyYzW4+llzXCGAvp1WtWznqNNgWbmZLg4Mw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6Huk0Bc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEslreax;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798047927;
	bh=KbdGRIdcMqGEqn6JfVuaQoX84BPyEMjWMZhPxwU7FUw=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NNtk/+1yO+JeHdPwKxx/L3Fzqnnf7+zEVrhYQCceAzmckchpwX/DbhEyh+AyeQYjM
	 Wm7k4bCx/oG6FXzRpzwiiBq12UdDL8mbczeDvubq3Y3o2+khQbIi1MpWyU28Wk2xQB
	 r+Q/u6y9THjrfElPz2/l96jFStWUQDKlXr06BXBmC6A1o6bAVmiEeHvfM+xmwLMh2n
	 wFU3NvshBgykUQCcqTTA4HlwNPc5pspecqoVO9y94hmwDAGj9I2+QBw3EatkFPRrUG
	 +of9HTcDKmAD/cPeE9yp8jrQfL17gna8yqw3HXCo+3INwiCx6ZmDVV1s/sG+fWC/1y
	 sRJef+yuzR/Iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EBA5A40B79;
	Wed, 23 Dec 2026 17:45:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7144B2A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:45:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6345740B79
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:45:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xEFe2euQIMUE for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:45:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD1E640B77
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=h6Huk0Bc; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=UEslreax
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DD1E640B77
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:45:22 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpCGg1592046
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:45:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=KbdGRIdcMqGEqn6JfVuaQoX84BPyEMjWMZh
 PxwU7FUw=; b=h6Huk0BcSmMJnuqEAOikIxerSrJkTBLXdx0CgxdMV/ALCMxaIxw
 lpP822dSaXcqnSjZtbmf/j+qqv4gVdqNQQKXu/xPrny32a6WWBxHsht+pw3Vb6wG
 djaLFGWykxs1gwOoV4614OukS2a2/bVkmcu9YhTrCAT+S78pTaP7JLZaFDgWj1K4
 EXRYsdT6rR7IDAz6HXYg8HB8uCVrPXTD5kREjVFLIOBtgl7M+XknZOQ4ak/rRCM/
 hpjKfoaBnHjfNwBsAC+7lUN9OXNPO8UPAQCH2PSqgHAp6WaMhwgOkh/965PAFjUn
 E43MuK0z7hPX9jO6uloIKwKKv7edzMzO9yg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0sevf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:45:22 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38d15a426ccso542680eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798047922; x=1798652722;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KbdGRIdcMqGEqn6JfVuaQoX84BPyEMjWMZhPxwU7FUw=;
 b=UEslreax/nmdkyyDBTsnchUxk6noFtQQgTzLI6b6V2TOcudq5ooBkPXvBqA0LCDN9p
 yNlyDQN8aKkh4e0widIrsqJBECLqyVhROk5tq3BlJ9ISPJgTeW+DCm6usyVOicMeNHmg
 YB2thk9Rdh2cwnhY72v1pBoAz5jh+W+TiO45S5T28UiWvYY8bNYKOHJvLVTUvcda0Mky
 HgNM281yWc88jaSbTOo2bgSz4aqZzIkUUgLEnjq1Xw1bYFziCzVTVAktJDcIFZ0DzPSL
 U6Z4T04BCj4XuKSX6ziCyO5/9dm5CFUmjIt2mqX6xLkosreB3ie6sN9kfcIgnX2aqXKO
 OzPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798047922; x=1798652722;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KbdGRIdcMqGEqn6JfVuaQoX84BPyEMjWMZhPxwU7FUw=;
 b=owOthyJ4eAp3rcpPtkl4Ra9yWDX1fSUCWLumiqPjV4PeSoCF9+rWoy6lU3y5HrsqMm
 NRsNiqlijOU4/LkhodNSW1ZK4UoaFQVs7b9tg1FFqlgr9GSUXRIHiuUvYCsvHX0beDdH
 BKy5lrIrLpUa71sv2Hvnb+X2OWaBgWFckgawKVp+QWmkGSK5ysZQDjsnyQ1GnbdzwRdl
 4aw6jCUzrT4Ie0er2H6VcWbQQiy0Mk1VHhuqXjWHfrgWB3DMxAh7Xd6FZ1+P16E3sPWN
 LM3bowPTY23dwL2hzOwV7LM5i7JHT2DAN2SOlSI3YDr1zp9TT091frHJbmtGk+mk1MsH
 /fLg==
X-Forwarded-Encrypted: i=1;
 AL+hErHUPiCnbjC+8kpnFaSAlb3mCF9DEZzl16E0Wm3UL8CQ3cZ7Uo9XPUyHOy/l3vhiyp7x8cpDIyE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFFjEYCP/FmqSLCDi4DL/CoZ4jATu7Hp46HhoRmZpj8te6Dlpg9
 IoiR6phb24gelJ8WhnKZ6FJ/06BG2hq/d8x1aCq/mma0k3y5irumTnSXHND2brDUYTZslN6SMsk
 iXo1D3VrdQb9QhzR3wxvIuBe34wgz1W0nu6wd0UMBp7Ec52kuVokkFHaAifAan5tgyjottyo=
X-Gm-Gg: AZFdTZf+5UGmxiaQZHVsj5Q+l23x5UY5icvwLYk9ifZuNkFAJ6tvTvi1TIn6xtTOqhi
 FXd2HkgGMXBwuN5Rv2N0k9cgGpqcU6vTGDX6Lr18EzNMbIEW02igoPPQcyYTlc12IKHcJ3jkr5D
 jdiW8fLG7wsglUuWPamNGCyGw2Vdx7VOe9jwMWtTxay6KxL7XArDBbqAslNtCL4LGirG5W6HLa1
 FmUzP7WJObY4JlwI3uEueVORvn6sC7IdH2H49L19sdzTWe6PmVxEsYM57no/jNOReJN9sTivjfc
 xw6ad9HGXa6eRxaNpSwCLW1Yyl25X1Ovw8W9dJwIqgpvaHD22GJM0nXzGUdD1zfORMDw60vjUqf
 3RNWoAeK5S3n4w8Nsk8Ub0noMDRM3Ox8qWk1NH60/1Te7le3ol3XtlSbAJAiUsQrVL8VWEwhTKL
 CDkC+Wyvu8blm1e6zvYJRCuMpaCB91b0X8BLYKagaUtUz6sOgA0WJNqcEN9sxGjEcNJ5LDC9Cll
 4wEtTw=
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id
 5a478bee46e88-38b277d405fmr8445356eec.31.1798047921665; 
 Wed, 23 Dec 2026 09:45:21 -0800 (PST)
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id
 5a478bee46e88-38b277d405fmr8445332eec.31.1798047921082; 
 Wed, 23 Dec 2026 09:45:21 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d065532a6sm9903916eec.25.2026.12.23.09.45.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:45:20 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2] soc: qcom: smem: clear cached pointer on init failure
Date: Wed, 23 Dec 2026 23:15:07 +0530
Message-Id: <20261223174507.2908306-1-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OCBTYWx0ZWRfX0LnM1nkHcU6B
 dEUv2vVCPH8YY8TE411Cl5MEzjW0wIa99WusI/v7iNSzc5iVZQRvw3alENRDhqWZn4z5y56UYg2
 SicCLLSnd+LMHl53AKYhWvb3qsxLgsfwhNLIhywA9u/wSorMcYdYaLyGY49K+GJ6MSZGXa90yZI
 aPBarC74dDu2F5+aBmqwkPvdRuTpXq2ZiRfv0mcrH7nTbZ3uksc+PEP8CkyNBgK6fFgniXqCtUn
 t29RG7yDMLhYsuXAC5tO7UtxDMw68/JRf/y1n6pt+jBbwF4E0Xomfl+giar0yaPd14VSFdp1CGp
 7DxgCgtnyJ+12iUA3XKU6gSq1TyMaC1W9fLud2XmlNnSmuXWg3NwdQmLsxXG4CGcy/D6MkjlT8a
 cC/4O/MwXwZXtcdFUsubtIPEzEbu+cUTqKUYC47yaoMn3DEaAn1ZbnKXvISmXeFtFMDdl4zPiU1
 NhuEIKveZHvMA1ZO5Ug==
X-Proofpoint-ORIG-GUID: MQj8dsvWZxMjFcwj6e3ljaLrb33Zugd0
X-Proofpoint-GUID: MQj8dsvWZxMjFcwj6e3ljaLrb33Zugd0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OCBTYWx0ZWRfX+sF2u6faw8Ho
 Z5Xyg/rG0AQaRohQ9UQXy/Zrejw5kUrHvHSe/wd9M8cYs1vw23Neu2jWT+jzmzfbV9B4117+37+
 MO5+Vu9HyWSdAPZmYUUVJ6wxye8k2D4=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2c08b2 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yQZky9PSZE92UnRUEI8A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230068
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

qcom_smem_init() caches the SMEM pointer before initialization is
fully validated. If initialization fails, the cached pointer remains
set, causing subsequent calls to return success without retrying the
setup.

Clear the cached pointer on all failure paths so later calls can
retry initialization correctly.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
Changes in v2:
- Consolidated error handling using a common error label to clear the
  cached SMEM pointer on initialization failures.

Link to v1: https://lore.kernel.org/u-boot/20261207123558.3679124-1-aswin.murugan@oss.qualcomm.com/

---
 drivers/soc/qcom/smem.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index 7a5a43e1274..41761cbb11a 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -1041,8 +1041,10 @@ int qcom_smem_init(void)
 	num_regions = 1;
 
 	node = ofnode_by_compatible(ofnode_root(), "qcom,smem");
-	if (!ofnode_valid(node))
-		return -ENODEV;
+	if (!ofnode_valid(node)) {
+		ret = -ENODEV;
+		goto err;
+	}
 
 	if (ofnode_has_property(node, "memory-region")) {
 		ofnode_read_u32(node, "memory-region", &phandle);
@@ -1057,14 +1059,15 @@ int qcom_smem_init(void)
 	reg_size = ofnode_get_size(mem_node);
 	if (smem->regions[0].aux_base == FDT_ADDR_T_NONE) {
 		log_err("Failed to get base address\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err;
 	}
 	smem->regions[0].size = reg_size;
 
 	ret = qcom_smem_map_toc(smem, &smem->regions[0]);
 	if (ret) {
 		log_err("Failed to map toc\n");
-		return ret;
+		goto err;
 	}
 
 	for (i = 1; i < num_regions; i++) {
@@ -1075,7 +1078,8 @@ int qcom_smem_init(void)
 	if (le32_to_cpu(header->initialized) != 1 ||
 	    le32_to_cpu(header->reserved)) {
 		log_err("SMEM is not initialized by SBL\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err;
 	}
 
 	size = readl_relaxed(&header->available) + readl_relaxed(&header->free_offset);
@@ -1085,7 +1089,7 @@ int qcom_smem_init(void)
 	case SMEM_GLOBAL_PART_VERSION:
 		ret = qcom_smem_set_global_partition(smem);
 		if (ret < 0)
-			return ret;
+			goto err;
 		smem->item_count = qcom_smem_get_item_count(smem);
 		break;
 	case SMEM_GLOBAL_HEAP_VERSION:
@@ -1094,15 +1098,20 @@ int qcom_smem_init(void)
 		break;
 	default:
 		log_err("Unsupported SMEM version 0x%x\n", version);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err;
 	}
 
 	BUILD_BUG_ON(SMEM_HOST_APPS >= SMEM_HOST_COUNT);
 	ret = qcom_smem_enumerate_partitions(smem, SMEM_HOST_APPS);
 	if (ret < 0 && ret != -ENOENT) {
 		log_err("Failed to enumerate partitions\n");
-		return ret;
+		goto err;
 	}
 
 	return 0;
+
+err:
+	smem = NULL;
+	return ret;
 }
-- 
2.34.1

