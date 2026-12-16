Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F101F606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P5zbig5J;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=brpKNQB3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VJxJ0B9r
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C35A2820CB;
	Wed, 16 Dec 2026 12:18:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mQjaWDCjTPBA; Wed, 16 Dec 2026 12:18:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD927820C0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423483;
	b=EqreV2VsTYOgQfcsJGZeKY3tWTE3m9jToJngjnQdbyKaLabaORjudNakIIVu9Q4TxcsR
	 YXMJURlzlpPAm7diuwnHvBe6+gw8ZoFHcGv4JYF5DZkUtjkExFnA5MSXtdI1NiTU2Lz0+
	 AVa9lu97iRV9lFmhXgGdTQfVZvcNwMA5P3sJegC7G9TqoiAFYQX6wifhk7tKdMl4nunED
	 /iUjAnWwNhoUcKXlCk0Bff5Kc1o+ccWM3DfoGnqtDspEtQRrGoQetGpifSa0IYhutGGTZ
	 Vw9ToGUkXaljdq4T6Mnmb/2ZJ1vtQzSPOR+7lYWHwaVjeTnCld594+O88VbmZWts0fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NQfSdNSqRObZRg45mPvYcAd5IEfLOLaBKwl9yLs36Rk=;
	b=hcBYZ+khkUxf9bs15z0pr73yvIceALeGkqYx0ZSCzzDRHHjtQXDhkfpfp8zmrHjwrM99
	 6GkJaO7MxX5kkhA1yWtY9aSKCnX8xqO+zApcGcaM6XfCc8uGyrWjDNX5LhXDHMKYhyM8s
	 pf41PgD/srCKl3j5dBCyg3xh192zoBFGayOZ2LNWi9c0SHAVR+POBkwYZ+XmOnwzB5ZP2
	 YjDljFE8vav2TYypSp1gUu/OLdhGvFUkRyL8dH+qpMZk54hLv94KBKBJKTX59O5Ogue1N
	 gnFyQuTA29kLee2jpIs0LaGO4DVN9yLDo22tWDZ/2NV84EhDd2rx+e8hosupuZD2loQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797423482;
	bh=NQfSdNSqRObZRg45mPvYcAd5IEfLOLaBKwl9yLs36Rk=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=P5zbig5JtEzfLtmG2aCPyhcecl/z7FTtkDeqbKnasC3MYQa92gdmiLkLNzj/YIaub
	 IT22xWfGC7szEfDbWDFtjYOxCPH+hA7+1fV1qBebW3fzr9NnD19RFdWULvnvCoJQNG
	 c/5bodkOTrAEC9W5rmweydECtTyRoL8/Cfu4sK/2C+XQQbkWb9Tlhv18WFs9DYUK42
	 UyDzpjTQcl9ApI2mc9jTrXqoRcnQfSyYDkpi3F/fyHnhCmYWJ9o+Uu+j9iH0qN3CBe
	 pkOGIoyDgBrACntkyP/o22chFk5iXk3hn7GWUJlYvfOH4jewfZQBJWxNZyL1QCgQMQ
	 xqZo4Mn8fyxeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD927820C0;
	Wed, 16 Dec 2026 12:18:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BE2024AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BB59740E28
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:18:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id COfb-mqKtn0S for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:17:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 36DED40E24
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=brpKNQB3; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=VJxJ0B9r
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 36DED40E24
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:17:58 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbE5a2331025
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:17:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=NQfSdNSqRObZRg45mPvYcA
 d5IEfLOLaBKwl9yLs36Rk=; b=brpKNQB3dNe9WwRcVN6ZUPJ/3Zg3uV8XOqpGu+
 Zap+C/GvubLHUqYOyJyr+sG6MjXIkkvgZTNoCktNp4vB+v9ge9/v5MQnGZDF7SOQ
 aumYU+zfD5HLaQd5a4D7IGTwpirgh9Nx5KRV7QU5t+Mi5VERa9iBjh3UHyeN2QZl
 IUuGLzQ9Ap/itDLlKgO0yJIqZkt/cGQH237UDTmC8VaM0e/VCcfUS/4tQvhWI7BB
 hY2mRG/6N8ZByZlaW49hBqbrAVRSuUMUhAhqSsofTbfIFhz/W1N8CkmvX+GF6K59
 v9vJLef2pmT4jcm1Al1G+Lpd97HbFZ4STLcKAvHBR0Yx69TA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53q54-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:17:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b626b43b1dso1888087a91.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797423477; x=1798028277;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NQfSdNSqRObZRg45mPvYcAd5IEfLOLaBKwl9yLs36Rk=;
 b=VJxJ0B9r2q0gRDaGObJel7d90zeLZRX0mfkj7c2WTNNpvxfeEuKAyxaYrr5fHqtNbL
 3I38QQ1TQ9QyuiMAA81qbK6SEOhdo+M8dSMP80nSN2sAsAumxpVSJr5w4Dih+gLxSkxr
 R2e3h7lNf5pia086azVBABxHu6470kI3U9QXsmXI1MAtd5nX+9grQAVFu+RV2QhATWVL
 7nRWXLwWa42N45UqP3eYbeBgHKX/7S5he23VmfFDa/QZI/4A8a1dCE/Hz++P13ngLO0W
 JKjJaVbgU+9gU4782KUqm0cLVWkHzbiLjzWDclmgus8t4L7ldgB+MDyoObvQ5hkP99ba
 guYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423477; x=1798028277;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NQfSdNSqRObZRg45mPvYcAd5IEfLOLaBKwl9yLs36Rk=;
 b=bAGrEBzUvdKj/r+bUkzqjvz3VEe5+N9gyR8RwLRmCgB0LueESjT5/qAoTaGVAghpFb
 8c8VQycjt8Y1h7CEAtQJQ1BeQKrz81G2gpS8pmkjw3zYVoXRdB5FPGjtXPlxsXI9LGhD
 mBYh+YMh67rSEza7WqC9NtoL6iP96Kgss6mU185fToWGxbg0b4Iw51hFqHLUJvUSnrC7
 27IrTnR92IU6wl+tE313SfVHc+/cej5nKLcFmVu+dsNrfirx+Yuw27BYQVWK53SToSqx
 GZ+B9QSNm6Skni6mNG39iBSmYgfj+5Es27stNa1jDV0wvo6HR2ImUgDZ+0dxlfRTExZW
 hWSA==
X-Forwarded-Encrypted: i=1;
 AL+hErHBzm4wT4NDlZq7gad0jopJE+pjLTJhxA4EGX+Z2jH3INEVSygsYJGyzV5Y5X4lMGOpeIrAasA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFxq64cc4AHxKIm05rusPS6Gb/cq8nCcd3XCLIrpjwgPpkbO5Uh
 wYguHpFQzh39uWOa2r2XVfMBPVbQKXehRXRhpKfKNEmY7f1xS50/piF7yP5jaAlMjOlYADjJdv/
 Y3SanFcfgN0qsKAj4SYt6NSRza+KyjtjjdDeFjHF5SWQjrdLAUqzwmB/uYUSBjd5psFkWgFPlZ6
 5MZq0=
X-Gm-Gg: AZFdTZerw00oB4AkEvLUnGwiDyKY/lOD95y28ZX+9jCHkZKeGXTcyAOtk/GuuW8TrEK
 F9+9D5X5CpxTwhZ2+3mBmy7SeawmR6dU9sek6wsK6cIPW78RFNi7PH0Y/4fKttHMgwUeH4KW28a
 K7M7i+mmm4V08c9vqgGM89F7Ov/haEs6OYFeNSVDD6xgm+QZuw+SNVJPC3H4T1zWwZ54yLBOSBt
 mWTaLTpJTx7wF2hIWnQgSNa4OE55UbJ3hSEk+rqE8lmx3zUvMo3NMOnbUzatfhdArCMabpW4MQI
 gyNudD/u9fKAWjzQbHZaUBjVkoCZYF0iZvX0DTaw2Jqw9FcHo4xsD1f8ZyeCi9PsFj/qxd/W9IH
 6bkMv1rN6naj6r2kyZZCwQIq4y/jUrYvIXHfERBpfyDzzV1OFG7gdRKORhuUWLXxjv4C6JQRP1W
 +Pf1nr97FLg7++onQlXkXXOHl1qbRQF0Bx4phN4mEdE+6PEqJGq64dpz2VZxK7+oP1Y9O17c3Fj
 9nnFaDjm18OAAw=
X-Received: by 2002:a17:90b:4a43:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b94d17a6f2mr1227246a91.27.1797423476637; 
 Wed, 16 Dec 2026 04:17:56 -0800 (PST)
X-Received: by 2002:a17:90b:4a43:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b94d17a6f2mr1227205a91.27.1797423476096; 
 Wed, 16 Dec 2026 04:17:56 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957a58032sm1845012a91.14.2026.12.16.04.17.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:17:55 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: [PATCH v6 0/7] fastboot: block: Add GPT/MBR and device selection
Date: Wed, 16 Dec 2026 17:47:47 +0530
Message-Id: <20261216-fb_gpt-v6-0-d13d53e8806b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGuBImsC/3WNQQ6CMBBFr0K6tgTKtEVX3sMYA50WmghFikRDu
 LuFRHGhm0n+5L/3J+J1b7Unh2givR6tt64NQewiouqirTS1GDJhCRMJMElNeam6geYCJQq+51g
 gCeWu18Y+VtHpHHJt/eD65+ods+W7KtI05W/FmNGESkSU2uQZM+LovI9v9+KqXNPE4ZDFNMJGs
 xQ+NARaAFdQAuSKlX9o/k1v23zZLkxuEFUiNfyg53l+AaiNaasfAQAA
X-Change-ID: 20260427-fb_gpt-86d7d6595dad
To: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797423470; l=4329;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=x73YG6/A69nb2EhiKwoznliXLY75V55+bA0rBsFY1yQ=;
 b=72sHFbrjwKSw7kLfnlQccqoehQPbm7YJbyZJ+I8lsb591Wu9tMz5Of7nWyfWTlfqhxRRzIn93
 TjHB5l9YBeLAz5H4iF4g6jGjYkddg/bjdN0wFq0QSvY6heUEuPQpVRM
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: G3kbyKk8wLtsl0JymDowd0KH1sKkC9G8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX7Qdrtzpw0CTD
 VQTdA0KukFq9gBzd9Tzl9juxTNy72fOFbbi8woB09Wm2lk0KDgyCuiINwuvBs787t4PNaMHv22z
 ETxk3B5bnFhfl9snroggmPknUxEyn7Y=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228175 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=wsYwsNcuOGaYxUrR6zcA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX3i0uYPGdVMv8
 Qa6C7/7sdzyOzLiuOuKv7UdyBOoXshN/o+B5A5C1Lvy1ntx4jBoT31o6i69MODLusohFdc56QBm
 i+gzwU5VVfLOZ/axAaL6BPR2AKFlkfu7lLu9X+cm5AhhBUM+GQWLr44OUqqg05UyPWDp10MwoaR
 ve+3GGhD9c+dMR9NQiodf48W6ndxlsY6wI19DRwfwz6kjRuNZUCj5YCGAszEBqOI+g0pd1hiYA9
 P7d7XkkiS7aqfYW3Ib92DTIPLWL+l5zNg2XZR063rBd4NFgpFIEG2m5sm/Kv1BiRDNF5EKOt6t8
 mbPSu640KOTOcAty616rEibdpQxMHy7IZ72F5w55jNOvzn2GE0nSGlFq9xQ1vgtHEvSiJDXHQ5P
 /mK2geHTxz9Q8zuVq+/Zj3EApdQJDLSc5UBAny+YILlTJFJmJtH4pz1RAhVDVmPXAApK7LqdrG3
 98VbXL4m+uImBOkq7/w==
X-Proofpoint-ORIG-GUID: G3kbyKk8wLtsl0JymDowd0KH1sKkC9G8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048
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

This series adds GPT and MBR partition table flashing to the fastboot
block backend and lets the host select which device on the configured
interface to use. For example, with FASTBOOT_FLASH_BLOCK:

  fastboot flash gpt gpt.img        # GPT on the default device
  fastboot flash 1#gpt gpt.img      # GPT on device 1
  fastboot flash 1#mbr mbr.img      # MBR on device 1
  fastboot flash 1#boot boot.img    # partition "boot" on device 1
  fastboot erase 1:3                # partition 3 on device 1

A name without a device prefix, such as "fastboot flash boot boot.img",
works as before with CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

---
Changes in v6:
- Add Mattijs's Reviewed-by to patch 1
- Link to v5: https://lore.kernel.org/r/20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com

Changes in v5:
- Drop the switch back to hardware partition 0 added in v4, as
  blk_get_dev() already selects it
- Only parse a name as a device spec if it contains '#' or ':' or
  starts with a digit, so names that aren't found no longer print
  "Bad device specification"
- Test fastboot_is_dev_spec()
- Document that a name starting with a letter needs '#' or ':'
- Link to v4: https://lore.kernel.org/r/20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com

Changes in v4:
- Switch the default block device back to hardware partition 0 before
  looking up a partition or partition table on it
- Split the GPT/MBR helper patch into a pure move and a patch that
  shares the code and changes the messages
- Document that "<dev>:0" selects the whole device, that the device and
  partition numbers are hexadecimal, and which interface each backend
  uses
- Link to v3: https://lore.kernel.org/r/20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com

Changes in v3:
- Rebase on master, which now has SPL fastboot support
- Split the blk_get_dev() NULL check fix into its own patch
- Use '#' to select a partition by name, as the rest of the disk layer
  does, and reuse part_get_info_by_dev_and_name_or_num() instead of a
  local parser. This also fixes "foo:boot" being taken as device 0
- Pass a block descriptor to the GPT/MBR helpers, so fb_mmc.c keeps
  its DEV_TYPE_UNKNOWN check, and share the validate/write code between
  them. Move them to fb_block.c
- Check the interface name and the device prefix in the block caller,
  and report an invalid prefix instead of ignoring it
- Add a sandbox test for the partition table target lookup
- Doc: use sentence case headings, cut the duplicated GPT/MBR text down
  to one example and mention erase and partition-size
- Link to v2: https://lore.kernel.org/u-boot/20260427-fb_gpt-v2-0-9e7fe3c1649a@oss.qualcomm.com/

Changes in v2:
- Separate adding device selection syntax and GPT/MBR flashing support
  into separate patches.
- Introduce common helper functions such as
  fastboot_flash_gpt_partition_table and
  fastboot_flash_mbr_partition_table functions that can be used both
  in fb_mmc.c and fb_block.c for GPT and MBR flashing.
- Link to v1: https://lore.kernel.org/u-boot/20260410-fb_block-v1-0-68f0c976fe0e@oss.qualcomm.com/

---
Balaji Selvanathan (7):
      fastboot: block: Fix NULL check on blk_get_dev() result
      fastboot: block: Add device selection syntax
      fastboot: Add GPT/MBR partition table flashing helper functions
      fastboot: block: Share the GPT and MBR flashing code
      fastboot: block: Add GPT/MBR partition table flashing support
      test: fastboot: Add test for block partition table targets
      doc: fastboot: Document block device selection syntax

 doc/android/fastboot.rst     |  41 ++++++++++-
 drivers/fastboot/Kconfig     |   4 +-
 drivers/fastboot/fb_block.c  | 163 ++++++++++++++++++++++++++++++++++++++++---
 drivers/fastboot/fb_common.c |   8 +++
 drivers/fastboot/fb_mmc.c    |  45 ++----------
 include/fastboot-internal.h  |  18 +++++
 include/fb_block.h           |  54 ++++++++++++++
 test/dm/fastboot.c           |  82 ++++++++++++++++++++++
 8 files changed, 363 insertions(+), 52 deletions(-)
---
base-commit: 6487c50b8a40f2668ab98a892b9300ad5c181f38
change-id: 20260427-fb_gpt-86d7d6595dad

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

