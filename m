Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CB3606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ykvnam5s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DiLMW1Ag;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L6qMvd8b
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 822E8405A2;
	Mon, 30 Nov 2026 07:17:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gp7xlHNUlfxf; Mon, 30 Nov 2026 07:17:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6198405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023069;
	b=Qh3u+/4RIkzrsTaLcQkk5zqIscZ05TZFXTKlhohrqi4EetXo+pAr62xKlJYKZs2aIbsJ
	 V+3R9pXvyvVhFnHxLTUUZRDWCDBnAu+s63oM6V5qMS5N15epWbpCIh1AvoyvHcsC7NceV
	 xJBho6tyBfRiH3LB+VjC8OCAT+Qv4lACNBcqgnJiFqhLv73v8XYNwACpq/84SLMd7nRBr
	 lJfNdqjWNwM+DufwXdUY1d2sRBEMCxl4AAZZts/ut80XxBgW72UtQqegX1wIKBTMohXGx
	 vH4NBQSDzWOeFJB83UCWs52kFOBCy6zIv4YKUPykbW5/6u6y480eWUZJoV+h+3tkOZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023069;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=U+9qjfKIiouYSc31EWraiVePY6EnY7U7Ece62DeG2vQ=;
	b=bQAiq6bEDLwHUeji8h0dKxg9/vWXcNIRIyPy9mDoOvJkpWPhLdhgysrnPvo3ZjHOwkpe
	 yQEchwlc+SRe6G+WptTrz34PX7ynx2DOzDg2Xgg6ZDBCm/fNExAWF+nx4B9lgSFb/CKbJ
	 bPNRKG5LCwfPlTX+S8C9FaQZefVJ3FTXLZ5nUvBcx8WQ4gBdSEKCnb4SlmmaTZY9sRvT1
	 zBnwihQvjI1TBBHbnVIKvr4mYl7hdEMyPIpXTlabXt7rfrB1ChmROm1B3+jgfwL76yHer
	 DaDF0vjP9OSwdwZzcAPXLXtzZYm9arnfb4sgLFLKCr+F02K6zfekDwwFSWkWDSZ0v+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DiLMW1Ag;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L6qMvd8b;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023069;
	bh=U+9qjfKIiouYSc31EWraiVePY6EnY7U7Ece62DeG2vQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ykvnam5stOEFh1I1xDU71EjaIrRO/h10F680xHku49/dFJxQ0J4v7GZGvp2tfUR1N
	 UXnSUjF74CDc6AUGBYR+7aSLzpgdIUEN6XQRF2cowNP9dfoWCoTqWCvZpq1N5WqsfO
	 IVJnRLOBH9U+0R+dl++FY5ClTB3SyT5eGGA3UkOBiuvLxc46yCeUK/3IdwMGSpzdYa
	 pvwSDmfWNeY0aPNlQYpBQQbZw9Pv7gdkngViin/16/VDwgobaZvj30bfHBDUfzHF3R
	 ZTX/fwwO7Rj4Z/5bniTLaJIHa7lhDnxi9x+LxiaNHcWsR9kto9TLgkm6zZyh8pS3rq
	 ijqoez1g0K6UA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6198405A4;
	Mon, 30 Nov 2026 07:17:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DF38AD1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DC461404F8
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CC8lyY2AxoE0 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 09:09:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8929440478
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=DiLMW1Ag; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=L6qMvd8b
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8929440478
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:20 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AT4I96S3797318
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=U+9qjfKIiouYSc31EWraiV
 ePY6EnY7U7Ece62DeG2vQ=; b=DiLMW1AgeTb/PHYjZlLI4XsqT5ffR+KN/MfYM1
 nkKs3jMS7cTVzVgjnTlApnN9jnchJM8omfAMts9kWopEh+PXLp63d1jS7OfKNiV3
 DvnhyfNaKJdnhEf7sxg1cNRVQlDRq620fBvbURyonF7gh87yxBZ8YwM4PAthKYfw
 RuDjOlaYNYLLI1QEDE8QEFC5ZG789Zuzx1PY3t8fBv2Gt7T4OREmIkjrCrCcbQLB
 Fiq6yzsm4MQ5sxVCzsuE0w6s61UGOk+FsR5qFeQIS/w5oo3kE5r+SgC4v+OXdYyR
 p06DveflXiEEcCn28SgVb7/LWhQBaFEEKJWO5sveFOAah6zA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnejw9b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:20 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b58804285aso93187c88.2
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795943360; x=1796548160;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=U+9qjfKIiouYSc31EWraiVePY6EnY7U7Ece62DeG2vQ=;
 b=L6qMvd8bJhiZKIgJbZIBAWmrRkfg6lytoquCVklxsOoYnthLB/DLUY1Q0xSCt2BpVp
 aA4DjOEQRzzoG905cTabtjf9fGZJYh6E1NKZmt5Lkej80Qi4He4tTpvrli3LpO2Of3lX
 PtQ+uFXcExn9M+bupwmTr8CVHYVwdkfAzrti2R6Wd+k+NeeM8ndia1bsTkhpep6dy92N
 ozEqxlMcJpTYtaeS70vDsmBqxSaQs+V7kkyai2dK+oaMCkNo0fC9yUtvVhpTMvmCgCkF
 AVPlc0KU7m8jDllMNloG2ZPoJYGwACaWEkBEWyRvbRPaD+CRn7LrDm4UKNHt66cATpZN
 aQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795943360; x=1796548160;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U+9qjfKIiouYSc31EWraiVePY6EnY7U7Ece62DeG2vQ=;
 b=aWchEFHTF35LVFHfRFNZd5HBUW4BirPb0Yk/igSeJ81iDUfmRlNvE/P/57+kTS9Spf
 dAj+g7VsnoUEYszhYDl3rAPESQA3Cx2in6FRw3O4QsaSeq0oWXxJWvpmzCPBAEcRxoIl
 B1+/jNL21LSkAakuPx74NH6XRnVkifqxwcPQ1cXlSC3StwlC1YC/DUXX9De1Hn/ZFHDO
 15fcydM2JWg5DBWkRvIUzLEiDZm/PJMMC+JzjruVfeJRrxY3U/4e9q7Zj9sjj0oK0avT
 3UVEx1X3xEe5zLhkdHeIpbICyQ1zz4P6iQe4T60wwiBpXP+LdwXBv6f1wGY1pv56Fu9G
 GZoQ==
X-Gm-Message-State: APuU4Z+zAs5UbaSHtZZB2S1wkBqgRSdiKUdj/DARIoEOYFNxnxoH14PA
 mUqMmGJpn90pmDk+TBTY36lKOxGnWUmJPzvk/aONkBFBxypAGJURChfgqxS6Hq3Aa7/T4e5XuHS
 /KQr1a5/QvLhwaM4r62PlhsdKoa1JguCDKVYVnn254J/s3hG7qzDq7NI0PvNDwZhX2HehZ/Y=
X-Gm-Gg: AZFdTZfUNGiCUuVsEI5ITNUyMWF+9Ybf9Tloi8F2kHl4wElInPsgiA9qO49STJBETsJ
 lL2nDb0DF3JoXNSEMQpIb8p2XtAbJT3KKxLA6XPk0fNeFjAsqmXc/06PIAT4sjZAIEqBd/4FnN4
 R1u0aEdtzCd+giMsMgeSoQ4h/oykMWEmPBrl7NmxKf6Q5uQtxlVN5xtBHllAPdtMTWCNFY8DxW4
 egTyg8iMaTP8vtVZox1z5oIiCPag3zYANnw90YZ70CCeni+0601L5YTrxlv29Ux80ABdxCIHpwC
 cG2MVv+julI6FHuOuRYV19BGnTk+tgTVkilBQNASv72J/lWD8GGQUsSLtfOl8dX8VllBjcF20fp
 lXh/L1s9+qvmYA561ELNmqNFqmBmAffpKvIa3DQ8Ii44rOUZrMt9zhw+f4EuVtIManKkfKqkTYJ
 TOUHHsluOcdE8=
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id
 a92af1059eb24-1b5568a1b89mr40885092c88.2.1795943359437; 
 Sun, 29 Nov 2026 01:09:19 -0800 (PST)
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id
 a92af1059eb24-1b5568a1b89mr40885064c88.2.1795943358907; 
 Sun, 29 Nov 2026 01:09:18 -0800 (PST)
Received: from hu-bhaskarv-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm67356910c88.15.2026.11.29.01.09.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 01:09:18 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Subject: [PATCH 0/4] ufs: Add UFSHCI 4.0 Multi-Circular Queue (MCQ) support
Date: Sun, 29 Nov 2026 14:39:02 +0530
Message-Id: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyMz3dK0Yt3c5EJdI8tES2OzJBMLM8s0JaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tANzIiRVrAAAA
X-Change-ID: 20261126-ufs-mcq-29a936b4869f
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
 Federico Amedeo Izzo <federico@izzo.pro>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: xmoHx7ILZZuYATOvJVt5psCai-wbw-68
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0bebc0 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=iMrDFIyVRwNWUMDH1LAA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfX0nZXoqOz0C9N
 +B097X7ivLaiGSAzMpTvR9QpXG0LYuCzOJVv8ijYsE28L2pa0jLWOXKrb4hOZ1YlZwn261eiIcf
 00hrRWUWYzwOJVEJziY/7GpVPF+Z99x8hKXA5w33Uz6iMSZ0HZ2ht3oVIfkslnz0OcQnPHELAS/
 6/Taat2dh8GBv2D/spFmKkp7W7K/wJicAwZhgjsU6An5orBuuUWVUKWN7cWnII3r/6hxm74eM9w
 z7MvTYFidGXUWMfProZYY799Gtd02mN98ZXw1YP/sr4whFMw3LcYyhDBam3xbCd9x9qcrSHSQ2Y
 An2iFv+Qdxf5+LV9KnMEmU1lnqvKlyPuivSae0IUXVl7JSZA5ARpSn1Q3FAcPhpzaPcMncmwWXf
 kzUvFJjEXJs6y2qtFUERZCo12VOMWJpMtEVfUzlOZe6QRNxt08OE/xM3RVKd2CAz9dMvAYn1mI/
 90P9eWI68+VMkOwTA9Q==
X-Proofpoint-GUID: xmoHx7ILZZuYATOvJVt5psCai-wbw-68
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfX36GcESar+EQn
 ZtKHXHtDgX2RfTm1tHAi8vD3EjbUlaDXFPRZ14MQhd+DD+OCn9SL8EcfkrE2zg5fOQxOxkL8ulD
 16ILUicWp/0d3bRPIHegxt59wqmyC+E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290036
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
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

This series adds UFSHCI 4.0 Multi-Circular Queue (MCQ) support to the
U-Boot UFS core driver, with a Qualcomm host-controller implementation
as the first consumer.

MCQ replaces the legacy Single Doorbell (SDB) transfer-request path
with a per-queue submission/completion ring pair. This series adds a
single SQ/CQ pair (queue index 0) driven with a strict submit-then-poll
sequence, since U-Boot only ever has one command outstanding at a time
- there is no need for multiple queues, an outstanding-request
registry, or interrupts.

MCQ is opt-in via a new "enable-mcq" devicetree property, not opt-out:
a board must request it explicitly even on an MCQ-capable controller,
so existing boards/DTs that have never exercised the MCQ path don't
change behavior just by rebuilding with this driver. This property is
U-Boot-only, documented in doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt.

The legacy SDB path is entirely unaffected when "enable-mcq" is absent,
or on a controller that doesn't advertise MCQ support.

Each patch builds standalone; the series has been build-tested against
upstream main with qcom_defconfig (ARCH=arm, aarch64-linux-gnu-) and
boot-tested on Qualcomm hardware with an MCQ-capable UFS controller,
confirming live I/O over the new MCQ path and no change in behavior
when "enable-mcq" is absent.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
Bhaskar Valaboju (4):
      ufs: core: add MCQ state to struct ufs_hba and vendor hook
      ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
      ufs: core: wire MCQ into probe, operational setup, and command path
      ufs: qcom: implement MCQ resource configuration for UFSHCI 4.0

 doc/device-tree-bindings/ufs/u-boot,ufs-mcq.txt |  12 ++
 drivers/ufs/Makefile                            |   2 +-
 drivers/ufs/ufs-qcom.c                          |  19 +++
 drivers/ufs/ufs-qcom.h                          |  25 ++++
 drivers/ufs/ufs-uclass.c                        |  72 ++++++++--
 drivers/ufs/ufs.h                               |  36 +++++
 drivers/ufs/ufshcd-mcq.c                        | 178 ++++++++++++++++++++++++
 drivers/ufs/ufshcd-mcq.h                        |  22 +++
 drivers/ufs/ufshci.h                            |  49 +++++++
 9 files changed, 405 insertions(+), 10 deletions(-)
---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261126-ufs-mcq-29a936b4869f

Best regards,
--  
Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>

