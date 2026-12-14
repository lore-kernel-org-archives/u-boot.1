Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAAF606A6B1
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YJ6oCiB4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nnf0tvCg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FAcyaoZP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CE23406ED;
	Mon, 14 Dec 2026 11:15:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i4wudGxnfqXx; Mon, 14 Dec 2026 11:15:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2F2D7406DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797246944;
	b=iHFa44KeaOaqEHfN2Cc8sC5STqojzFjAjiJVetAOG49VtOlV8JRyHHcnQzLzn4J0VjsV
	 ROgGkEdNRioAyQw7otcoYzbwosZDgU6baNr7kT5pcRWDuzpEwqttDUIqdVYPaTMdbyvZy
	 v0VEFyqVuf5QPB509JCF4+bsbLRCmfwZLnpCMTSVG7ikkrkMAWHe0zosQ6MloIngd3Wbp
	 VNczcfMwjZGQt2phySm8e6ghhQ90+zpqpCs9sWYrGoTjuZhP3RYdjUfp5AEqMgju8uEjt
	 SB5YvADMoYNZJosyeeOaYuK7IQ53bHax4rf8Fcfaia7h/peXnBYexQrw7HbXjm7mqpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246944;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5jfVlkFaXaUSTfyvFj3kslbamF5UcxmEfjgibjvLyBQ=;
	b=E0mzqLm8s2aUZ0cyp1hSVxcgbtyH50czHO1lb6dl0geXun6KrrbnYaOQBlOxM49W8bhC
	 882yP+7uusJgFNnFNvL1kSIr32cLPlDYzEVgkHJvb6feG5HgdwmwBv6ZOz6kxie14LTtL
	 vEaoFn0A4oC7FrK3PdXKAcLS5eOhI26wbaHkqGQKbByOI4AfNSF0GV/7JZK8csU3kTBB8
	 z8xSpxAVCXZXNVNHj+RurrpLnm4weFEpELTvFA3xWJNHeBJ9GYm9nkckCTZiP+PH9Jj85
	 dWjSnhj3m8gzBZf+pazn5OzOcG1r4NEZI7lxvZ+Yrm9XIPaJ7JvCTTjVcCEE1FvBg5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797246944;
	bh=5jfVlkFaXaUSTfyvFj3kslbamF5UcxmEfjgibjvLyBQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YJ6oCiB4bCqTQ8TKGyYauR3NiNd4TQfXyvvgK0HPFsTnQ+bTNCvHTho85TlOGu6d8
	 WgiCtprPKJAo0XEWSJIRvpP0KkXhrtSOMSXRK3ZEWKHNbGABjPTIWQZU0fl8+S29e2
	 k1pSq+ELsmUIKClJ9C4pBRzRTYqbCbrlxSaodaCTC37UxiDcNKQA/WVC3Go69dicTY
	 7hgKM9fNPWAbMZLwfRUffc3zaCUZMBh5SkH/1SmAQWQDPfns2QW4EQZYOvfBPQngMq
	 t/igELpddjqrvSnfnxBJ1sLZKxSG6hkWOpAOz3D6idjO6aujBvKgkfhRLWU7CoZ7bO
	 J+7UzSfzBiIXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F2D7406DD;
	Mon, 14 Dec 2026 11:15:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 183C8762
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F2779606E0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OzPUWE-DCzQQ for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:15:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D17460678
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=Nnf0tvCg; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=FAcyaoZP
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8D17460678
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:39 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEB3eNe1047370
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=5jfVlkFaXaUSTfyvFj3ksl
 bamF5UcxmEfjgibjvLyBQ=; b=Nnf0tvCgfgM0aKfAcezsXBXAG1K7tua9ALnExV
 Z2oUPxqBS9xXvF+g4aiGGu2yIbwArk3/gAgAa5aOhkAMFo0ZD+bD2yTw6UvqI7wy
 Qeex1QRGtQBvK9qVB07rpYz9MFG+UcZV2dr1my9C/GlZw+5kSip7fR4/ogjT+OML
 4J0KW+lK7Of1PmNAZJI306iqPV5C9q0mWycTTji9+qLsMqEME7yoeL0y8OhNDIj1
 x3Lq0+AiWRL8C4X4JkYvD3YwmItrM3qQupoGYq/HBX2LNaj6vqB2lbVPaq40yvDO
 w7dYXxl9XGT3mkefhIC8sSGTrZB/EDyvdL2vREgBLN2ZAsAA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr1q5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:15:39 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923b512be02so46506526d6.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246938; x=1797851738;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5jfVlkFaXaUSTfyvFj3kslbamF5UcxmEfjgibjvLyBQ=;
 b=FAcyaoZPSmpFIK+IuCE5HP+TvBI901yE+EzrWmiHtwQhpfr8sPbZZ/79NB1ixsKWyX
 0FnH3JocyvHdwXNm0WD7eHe8NXOZiJnALMGZnaWpNCa7fRxv4v+GqtFIcJkoqKUmyWyN
 3juntH6ZJvtas373NKb3aC2y78/IQmYriwP+1cfIZi+RIvkZ5QyFCNlRjkmC40ZCuSX1
 qUbT/uR5jVQKuydJbqdTLy1Q9D3dOFWZoRptECN7+3GNkW9MtcJwr5F0ig5q9ANOkGt1
 7ywNltuJwc9GnEUUNCoA6aoWH3i6+HlYMQWZlM2ZHvgbG0eO60+x+ZJ7uFaKC1PWGCaG
 DlPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246938; x=1797851738;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5jfVlkFaXaUSTfyvFj3kslbamF5UcxmEfjgibjvLyBQ=;
 b=qPS6dmDY37BJzg70wsSWumQmOR+5IzMGUDYzz3AYN6XhjfBz+OSmzVooAlgmDXlTeP
 n84f7838e+iy/U9k2j2R3WxGSTk94ZwCRwXknIa+0N85Nwqz3KUuaMyAI/JCO3JiY/l4
 oACRTaIxGURlsRWa//bBDSrgQ2DLwdjU9VgyKbqeuwSorkHlkFrpAlQZQWqrc1dkboue
 vH5Z7pakEMeT1+wltLHxq1S/y+KZFPFxFPHb1P3Fz7xbWkaO6zz0czdKF8m5Wi2dUdsu
 /+e51vyurp98z3LWX06zeft87ui3GgEiQQBhMvZH/m7NBdPU9rT4K2Ex5JRT7ljC2qA7
 G6Ig==
X-Forwarded-Encrypted: i=1;
 AL+hErEK/nCoQLCs1irmv0GVMUvebhYMB+0E3uObDVM3A2d0AYBh1Bf6dI9ksebQLVxrBFWHAQURDdI=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+rV4VHGqvTjoVJEJL6dXPrJpwPJmbUHHa5rOioX3y6YIAK3TZv
 D3IanvMDNV8jteqHR7U6ACE33EVmXwfYDEKvTWMJHBE9aX8EX3BzdQMmz0rEWMY2S9q61h3bt5f
 kepEbnzrglcxkhMxhg9By42bJwJcRCtmgdKZP1tHk4Kc0eW0RxjnDBr6t98nu/QgupN6mhss=
X-Gm-Gg: AZFdTZfCCCmmxiZTcb7WmM/Txjv8FzReFRo8oCRWdhmryttdVoqUcG13I6FKPKVr+C5
 GiZk/pFbQSiZMpgll0CMnwsRKlGl+PiZZHTqIgG6sMjWURdSKJzdAG0lmK7FYYpwf9QxyKtEDoX
 u8o9AqkYs3RL+WC/dEEvmEx08RzbbdEyNKxKx2pWuYFTbBCZCfkmWKIQ0bCv+n2xEz3gQHQfiYP
 z7nXHsnIa4fSkQMj0OJsna1I9Fz+t0wRMJZdw9gQuU7kukD8BKUsp0Eco4k/8wqMdopuLmIE/Qv
 UwTBxHfQoQSfht5srlmrSurT391e7qShWyYX+uRmJA5XvCEec11DfQxaZXG+kXcJ2qUtsrhDx/k
 n4aTGxBS+Bwr0qFMV3LyGwBSPo40EAanJqNC2NA4xYYz3aK66Jb25coUJqH/94lWfYuFJduGzmc
 0NTB7wSwtLwgJz
X-Received: by 2002:a05:622a:3d4:b0:532:abc9:8f4f with SMTP id
 d75a77b69052e-55eab59c0a9mr118581401cf.37.1797246937926; 
 Mon, 14 Dec 2026 03:15:37 -0800 (PST)
X-Received: by 2002:a05:622a:3d4:b0:532:abc9:8f4f with SMTP id
 d75a77b69052e-55eab59c0a9mr118580961cf.37.1797246937287; 
 Mon, 14 Dec 2026 03:15:37 -0800 (PST)
Received: from [127.0.1.1] (93-159-22-70.cgnat.inetia.pl. [93.159.22.70])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6d35sm170181766b.52.2026.12.14.03.15.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:15:36 -0800 (PST)
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Subject: [PATCH v3 0/6] qcom: RPM power domains over GLINK
Date: Mon, 14 Dec 2026 12:15:28 +0100
Message-Id: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XMwQ6CMAyA4VchOzuyDjcyT76H8TDGgEVgsOmiI
 by7hZOJemnyN+23kGiDs5GcsoUEm1x0fsQoDhkxnR5bS12NTTjjEgAEnY0faJgG2vZuvFEBR1Y
 prTTTNcGnKdjGPXfwcsXuXLz78Nr9BNv2L5WAMiq5EJXVxqiiOvsY8/mhe7wbchxkExP/ULj8U
 jgqIEpW1kY2hZI/lHVd3x8dVRH5AAAA
X-Change-ID: 20261115-qcom-rpm-glink-5140b9a9a0ad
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX2axQ/gY8CXEr
 q7eR0oThHR6nx84U60k34i9g7Hbo/q6sisDYIimCnyZtEkqg7fQQgmLIUBAGzWliHp6li0veIKH
 P+sd0nUONdFIZLhcWRn91eEUy//FWXQGos5qBdUECivIKH/7Jb2MlQ+98dd/EZavXggoJ5yrZaC
 TJnx/obZRrmHal5gqB4A3vHxdzjcGwRBJ3hUXkZIN8PhcJ+6wyBQG07mlTMhdfUSNQJJijxdM7f
 bt9lhcCcnPPyvmhLwxx5S8uneZyDBp93WUAgeMkjarBEx07Lpl13JahZZUeYhL0cgaMt6WFc8T3
 lFd7GqcDywMlrnmVJCIREKyvcRuYRaVMXDggArDyAmCmpBPDrCWTHZRgSt1M3sw03sAkD5aNiqE
 D8nDYJLM7WIVAh8s8IvF3Uw7J7BvWfkOFV+IukIA4furbWe9fwmhURscKZTofOTX7bB5hKcG17k
 Bz3hTE9gFB48ZTXl1kg==
X-Proofpoint-GUID: bnfB-uYSKR3G8HHrJFQAZmzU-ugH5491
X-Proofpoint-ORIG-GUID: bnfB-uYSKR3G8HHrJFQAZmzU-ugH5491
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fcfdb cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ySe+0nHqNG5yihRO1pIWsw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iyuXYBwH-j8yeX-xmQoA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX1+JFckdJpSli
 rsxT0KMKSwuzWSA0iET8m0WOPitR+oCRCnGTEMl9MmE1rDaa0z85S1o2zmyJMCgAroHPrq11r5f
 CG9Z0m+4dkiUk1s/mvFeoOqC8doxXP4=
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RPM-based Qualcomm SoCs (QCM2290, SM6115, SM6125, SDM630, MSM8998)
vote for their rails through the RPM, which U-Boot only stubs today.
On QCM2290 the eMMC therefore probes with "power-domain driver not
found".

This series adds the APCS IPC mailbox, the GLINK protocol, the GLINK
RPM transport, the RPM request driver and the rpmpd power domain
driver. The link is brought up only when a consumer needs it and is
handed back to the RPM before the OS boots.

Since v2 the RPM driver is split in three, as Stephan asked:
- qcom_glink.c: the GLINK protocol, on pipe operations a transport
  provides;
- qcom_glink_rpm.c: the GLINK RPM transport (message RAM FIFOs, APCS
  doorbell, hand-over before the OS), the driver of the edge;
- smd-rpm.c: the RPM requests, on the open/send/receive operations of
  its parent edge (qcom_rpmsg.h), with no knowledge of the transport.
An SMD transport or a GLINK SMEM edge can be added next to them. Only
GLINK RPM is implemented and "qcom,glink-smd-rpm" is the only
compatible matched, as nothing else can be tested here.
qcom_rpm_smd_write() and qcom_rpm_smd_ready() are unchanged.

The transport and the request driver default to y with CLK_STUB,
because patch 6 takes the GLINK RPM nodes out of the clock stub: a
configuration with the stub, an existing .config included, then keeps
a driver on those nodes and its RPM clock stub keeps probing. The
defconfigs need no entries for them; qcom_defconfig only gains the
power domain driver.

Testing of v3, on the Arduino UNO Q (QRB2210) with Linux next-20261211:
- dm tree shows qcom_glink_rpm, qcom_smd_rpm, qcom_rpmpd and
  qcom_apcs_ipc probed; the eMMC runs in HS400;
- Linux then binds rpm_requests, rpmpd and the RPM regulators, without
  "Invalid open ack packet";
- with QCOM_RPM_POWER_DOMAIN off, which is what olddefconfig makes of
  the current qcom_defconfig, the clock stub sits below the request
  driver, the eMMC works with the old "power-domain driver not found"
  warning and Linux boots.
Not repeated from v1 and v2: the link forced unusable and 10
power-cycle boots. The error paths (a channel that does not open, a
malformed table of contents or acknowledgment) were not exercised.

Biswapriyo Nath tested v1 on a Xiaomi Redmi Note 8 (SM6125), including
a regulator driver of his own on top. His Tested-by is kept on the two
patches that did not change (1 and 5) and dropped from the split ones.

Not tested: the other glink-rpm SoCs (SM6115, SDM630, MSM8998) and
Shikra. DragonBoard 820c (MSM8996) is build-tested only; a boot test
there would be welcome.

---
Changes in v3:
- Split the RPM driver into the GLINK protocol (new patch 2), the GLINK
  RPM transport (patch 3) and the RPM request driver (patch 4), with a
  transport-independent edge interface between the last two (Stephan).
- The hand-over of the link before the OS moved from the request driver
  to the transport.
- The request driver takes the channel name from qcom,glink-channels.
- New Kconfig symbols QCOM_GLINK and QCOM_GLINK_RPM. QCOM_GLINK_RPM and
  QCOM_SMD_RPM default to y with CLK_STUB, so patch 6 no longer touches
  qcom_dragonboard820c_defconfig and an old .config keeps working.
- A channel that fails to open no longer blocks the other channels, so
  the link is still handed back before the OS.
- Only reserved channels take a slot; glink_ssr is reserved at probe.
- The FIFO bounds check covers the index words and rejects an empty
  FIFO.
- An acknowledgment must be well formed and carry the request id.
- Link to v2: https://lore.kernel.org/r/20261126-qcom-rpm-glink-v2-0-15707dc6f396@oss.qualcomm.com

Changes in v2:
- Patch 2: no #if around the GLINK RPM nodes in the clock stub (Sumit).
- Patch 4: drops those nodes from the clock stub in the same patch that
  enables the drivers, and enables the transport in
  qcom_dragonboard820c_defconfig; retitled. Tested-by not carried on
  this patch.
- Collected Tested-by from Biswapriyo on patches 1-3.
- Link to v1: https://lore.kernel.org/r/20261115-qcom-rpm-glink-v1-0-6255beacc93b@oss.qualcomm.com

---
Igor Opaniuk (6):
      mailbox: add the Qualcomm APCS IPC driver
      soc: qcom: add the GLINK protocol
      soc: qcom: add the GLINK RPM transport
      soc: qcom: add the RPM resource request driver
      power: domain: add the Qualcomm RPM power domain driver
      qcom: bind the RPM nodes to the RPM drivers

 configs/qcom_defconfig                  |   1 +
 drivers/clk/clk-stub.c                  |   2 -
 drivers/mailbox/Kconfig                 |   8 +
 drivers/mailbox/Makefile                |   1 +
 drivers/mailbox/qcom-apcs-ipc-mailbox.c |  68 +++++
 drivers/power/domain/Kconfig            |   7 +
 drivers/power/domain/Makefile           |   1 +
 drivers/power/domain/qcom-rpmpd.c       | 169 ++++++++++++
 drivers/soc/qcom/Kconfig                |  32 +++
 drivers/soc/qcom/Makefile               |   3 +
 drivers/soc/qcom/qcom_glink.c           | 458 ++++++++++++++++++++++++++++++++
 drivers/soc/qcom/qcom_glink.h           | 118 ++++++++
 drivers/soc/qcom/qcom_glink_rpm.c       | 370 ++++++++++++++++++++++++++
 drivers/soc/qcom/qcom_rpmsg.h           |  60 +++++
 drivers/soc/qcom/smd-rpm.c              | 195 ++++++++++++++
 include/soc/qcom/smd-rpm.h              |  41 +++
 16 files changed, 1532 insertions(+), 2 deletions(-)
---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261115-qcom-rpm-glink-5140b9a9a0ad

Best regards,
-- 
Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

