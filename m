Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C72606A32E
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 10:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JWGlevHU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+h+xEqS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjl/v8rZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8E89605EA;
	Mon, 30 Nov 2026 10:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xi4lkBD2ipD6; Mon, 30 Nov 2026 10:56:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3384C605EE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796036193;
	b=DpnDiC6dNALY6SvKNSq2Nka6t2QgrLC6Q7Zo4NZKHx9Iq24CHGsrxJtu/dT4DWwBh6EY
	 KQQDbJ8dT/bFSK7/EymviZ8FMqsds7pduDW+q9sGWazPiuLFt4jyCmS0XItWOW9Kwnjay
	 XZPpcCRXXVAgJ/2QibPN0uf3NZFAQVLA42mtPk2LIoS9lCoQdw2IH3eE7s4jkdZQgvQeJ
	 K9NUQCouVfhArT/ktgzcOKC5YUEs46PQohzfXHmMYgd7K91dQQwCrXbO5UsoXAUtKv9m7
	 jSdXWV5JahKdbMoeOvDew9i3sn9gaons6WumfZT9+LxtTYkeT0QGmK2sjceBdtiujog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796036193;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mKMUpVEKqQVVNU6JWUIZywZ+8SAq9aVuLnPZcz0t9sw=;
	b=n67nMbCsx7AnOqzZefLfULXn+xe1oHnQXATlngQTyRwJQwOA5sRnpfWvUdrDR4g0RWiz
	 Z3/oNjD8iStz38mAaHGF02sNOuD9EYK5WmsjGHPodfNrT0FX5ct0znt7Md56arj9kNRK3
	 v8Lr3uM45a2s21qn90RfGz4V1J4ZOoH53mE3emMZOOr0MA1i8ofxoNF6XcGMY/lgD7zVo
	 iJ3nfx1Qf7XTB6v2cEFkOYbt2eEujuwKFpHXM3HH8ikBtkQ3arplBNnjmQE9X65v/iIsT
	 DKj+c5eGJnKHmbzFMvxvHGgDA/M2Drypa/X1BqkloBMPlOqs4ROxxk7rM7P1S9fEXTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796036193;
	bh=mKMUpVEKqQVVNU6JWUIZywZ+8SAq9aVuLnPZcz0t9sw=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JWGlevHUKdXehTaPL4tLJpnIQViPmbJzRJfa1V+SWLJ/lCGXAi4gPe1Hzioe3pN02
	 ptZuxSjAhO71Y2xQCr0ZRTKXrnPdspShNw8zqI5gBE6FqF/Jp38YZNvc0H3AMx/ECY
	 g1+Ec/tqzosll83Yn2fjO7OmO5IEeDVrpAyANy7zLg8bGR+fRvyK1i3L7P8I8Ewy5p
	 aOhHDhGPLy/+xXWGA8f7iEefKjiIS28zlF3d2VC+p65PybHfVEplDN1wYoucgafJUp
	 WUb+bzgcW7DXCY2SWZ0zO1Zx8+JZWc6OGkwL6kTe5hDuvlEZW1oO34IVcSVDcsFi+k
	 iw96Ktuwcad0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3384C605EE;
	Mon, 30 Nov 2026 10:56:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2928926D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:56:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1A87540602
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:56:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vYX275wdKYWy for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 10:56:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 22EC7405FF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+h+xEqS; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cjl/v8rZ
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 22EC7405FF
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:56:29 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9V5FR3018066
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=mKMUpVEKqQVVNU6JWUIZyw
 Z+8SAq9aVuLnPZcz0t9sw=; b=Y+h+xEqS9UjsrwND7dKG6hxFvqAHlT9cpEbg7o
 bKAcWnhKy+U+Xn5mnsFH7xc4uSkR3ReWPiyi09QCTNcQLdv7DiGq8Ab9WKJeAhXm
 cUI9u7hdwJD1/xAItdHxlSUdcDJ26m25XxgTiRgrXqFN+AKso0utZ8VwEp425qgl
 21JFklMjMzhbPqkavc7FVqvlIk1z9crDhHnrkUIjrudDnEdqaCjdrrNU8GVHStMp
 FFxnrOFPNOzD+Ab96XZOYeTXCGbMzSGHP+7+0WH6BQggqNci4/biR5Ty6L+pEIrh
 zS0X+12c/XOrWBJS6unjvze9xKwHY8r8VwtwG5NA2N++E3Qw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpha1x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:56:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38531c1a566so9308474eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796036188; x=1796640988;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mKMUpVEKqQVVNU6JWUIZywZ+8SAq9aVuLnPZcz0t9sw=;
 b=cjl/v8rZVmPJ/Y5XiVUGExYBelq7l2+Oy2r8xqTSSdHUroa3GuOHOqnsxkMUg/Inhh
 4YWkgM75CqrXbjyiMT5/niHFrFeiUC/iJq5qJhvLuTHP3ec3FwR9SDJ0DcU4MPtrSBlb
 8Fk85FOSdRSnYgenganQAX3X46HidLm0GS+4nZpve3cUZxLAewZOKamlss4FGTJCfIO0
 1LpwjA2iQAOypwXQHY1k95Y3SCzfwl4DYw+YdWPZJ4pjJqWuxOYKpbdoIPMFyuyUDJWE
 2ynQvZQYsubFw64K5qctj3MGqYoL2dfSX+11NLMeoGmXHt3LMil4ZHqw4hUM0cIj2AW9
 2TdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796036188; x=1796640988;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mKMUpVEKqQVVNU6JWUIZywZ+8SAq9aVuLnPZcz0t9sw=;
 b=sFzRpuWkwzi1FNQk1GnQpW6IadDutMJCxdqRRLpPCzP3g7nq1ue7EsFWf55umkq79D
 ViYGVy2dXpqbDWE7ysbI8tjyD6iOXLKkRoMeR3QLW/F8NmG8JKVqzAyYvsZvL5A9SKnu
 xvBXVC3BAFJjKPXZ9QrMQnCMykOfd/f9IBaFSdOWsBL22ODBTUQO6M0PkXH0EVPPKXBG
 Y1z5J7IT7XpeZ3/c8pji80EUpNRK2pBGj2KK7jNiSV1Es5ZxBz4X7CRDRMb8PlATlca8
 1Zs7cjPw0b6X1F9TG/TQPoIBLQJ2nVgrqLLZlRVtP+Rhsu6L2uXIyDyb0AngvccEdKnp
 CnHA==
X-Forwarded-Encrypted: i=1;
 AL+hErEeqEuaL4kk/uCDML7Oxec56HwdhCDTc4Tuswi8VkAvPtYRHOXNPwiuPjx1mzDuD9IpRDYwj0s=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/22zJBgXsehDcXMoad7xxMEuWx8AQx7fDek/lZIpBToCpdMow0
 nx5vfprKltohl8ZHdQVKsR5+4rzoTC+1PtTqIbb8MC56BfUl/7Ozr7IsPdu2CnjSpnWTr7ieOEv
 0Cgu8Asvb6/ANc+0nWA/CophurTyGbnVG2gOuqlSfOlYoOekvxFqtNsMYYJWzagmouvlsDAssYu
 H+Jb4=
X-Gm-Gg: AZFdTZfAod1Qj32sl/h8rwuN3xXAe4ubRIlXjMWvHj1udUoi2a7jdM6TmF4YzmObIT4
 ZmqzJMLSQCpRjFSMRYKk/vja3yx8852oUJVLBFCTufYfpClVt73OO0hsesU5y20nX3rprXYMVOy
 i7/+n7k3MNgQew4zNsvpMft4vNfvcAX1GS3FldG6qpbv07TmbKwBuBBg4HIQpvHpOc2XXch6O35
 h9D7vJkbaRXAp+j67b/fIhbpR9ZAYECz0vC3v++OERxbk1MYUy6WYb6xpPKtbcz2ZjSy8kNnNZS
 2lHwKmbXPSagzrrXKVWUCLs08qafbAMnLDUT04sF2JQa4OpeEl/RNosw76jyGeTIgUw6yCoa1AE
 7ExOy4dqYL8EKgZPP3ReO8HWH0pE6EL86FFxYOL+GV5kf/7aEvm0L+vHCCKiuEXU6gvPYVA6ym6
 FceZEeAQjd+M+RsLQUT7ClfdKibTMmAdcF8gVRPC1W23YidGyhQKJ8RixqbhRijx1SAkrdPgIFO
 y+GuA==
X-Received: by 2002:a05:701a:cc88:10b0:1b2:60ab:1e9d with SMTP id
 a92af1059eb24-1b55690cf1bmr32995673c88.37.1796036187399; 
 Mon, 30 Nov 2026 02:56:27 -0800 (PST)
X-Received: by 2002:a05:701a:cc88:10b0:1b2:60ab:1e9d with SMTP id
 a92af1059eb24-1b55690cf1bmr32995650c88.37.1796036186859; 
 Mon, 30 Nov 2026 02:56:26 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b56ef9fd16sm72104132c88.4.2026.11.30.02.56.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:56:26 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:26:13 +0530
Subject: [PATCH] mach-snapdragon: of_fixup: enable APSS watchdog at EL2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-qcom-enable-apss-wdt-el2-v1-1-1f9a94ae321e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAExWDWsC/x3MQQqDMBBA0avIrB1IJqK0VykuYpzYARttRlpBv
 LvB5Vv8f4ByFlZ4Vgdk/onKkgpsXUF4+zQxylgMZKi1ljr8huWDnPwwM/pVFf/jhjwTxs60JsS
 G3MNBydfMUfZ7/erP8wI9FGNMagAAAA==
X-Change-ID: 20261127-qcom-enable-apss-wdt-el2-f7060cf42393
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036183; l=2649;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=fCgsJfdW8nA0gcgi3sYQ5bE2WmD0J922GTzOdMWkC+o=;
 b=ygGPY+wdM4e/93kyblHqwL/Ocz2rv5YTtx76tBlv384cxN/yJdb94M0vFFNUb2cwByV+TyIke
 NSrM8+gAj6uC3IRFO84/a0zy0q/3BGolAa7ZfcM75DPBvwzrc5CMv9D
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-ORIG-GUID: 2H7GWcQOwH5Epau0XyfXdd6Q_53YQQ3z
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d565c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=tQLgAoiN4WRmvE7R3dYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX02db6s5K6UG0
 pjIYIBmlvVsvkD8H07CRKWcfmJkaq9bBzhpZwNOwQPwpZQM+3djsrMKq0qb1dpxixGUyIFNv877
 mFmYlB7tzy+pvFcsei3JQS1eeX+tcPk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfXwstsaO2/FROM
 hHBvZulUe9he7r052oqhhFeduXbeczCbXEIp6S6ih5wcwpGJxsjSMhe9FRbgcgGQNiia1CHJIfm
 5iLzCqW5A4gNaAeGbAiNKeXexcrG5N+5U4R/WopK55lyXACVOYUEZjyaVtwIbLxN9dwfxPjkpTF
 gLeWcVmytfliRwst2QilwqGzjrx0qhsfUqXj9/+L+IMaWZlC2ptSIT3ZQWACmMsL0aMWdSan8kQ
 eRYOSwgPzRDNvvZqWZKaG12V1Qq5Za4H5tlOSbQIm89p9jKCyWAJTQZdtM/I89w2J6lXia86PYl
 IlrCCxQWzlLl6uh/N8FujI7I7wQkQ1CZRZ9oqdWl65P3lSHzcqYrNwIOc2WBxYYMCDDW+KJPpdu
 3xmekLLvYvit2jhaC5DIKDy3NhVC0vjaIxzwwdVVHcVeAYrtsrzNEQVpf7fbfh71SUjNhTdNVKW
 yEKhFdZYEdMx6Wyi36A==
X-Proofpoint-GUID: 2H7GWcQOwH5Epau0XyfXdd6Q_53YQQ3z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300043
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

On Qualcomm SoCs where Gunyah Hypervisor owns the APSS watchdog, such as
SC7280/QCM6490, the node is marked status = "reserved", so U-Boot
never binds qcom_wdt and "wdt list" is empty.

With QCOM_EL2_GUNYAH_EXIT_SUPPORT, U-Boot exits Gunyah early and runs
at EL2 (from EL1), and the watchdog is free to use. In that case set
any reserved "qcom,kpss-wdt" node to "okay" in the live tree. SoCs
whose watchdog is not reserved are left untouched.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
 arch/arm/mach-snapdragon/of_fixup.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm/mach-snapdragon/of_fixup.c b/arch/arm/mach-snapdragon/of_fixup.c
index 586a5f4d553..5bc3b8ed4b6 100644
--- a/arch/arm/mach-snapdragon/of_fixup.c
+++ b/arch/arm/mach-snapdragon/of_fixup.c
@@ -18,6 +18,7 @@
 
 #define pr_fmt(fmt) "of_fixup: " fmt
 
+#include <asm/system.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dm/of_access.h>
 #include <dm/of.h>
@@ -260,6 +261,38 @@ static void add_optee_node(struct device_node *root)
 	}
 }
 
+/*
+ * The APSS watchdog is marked "reserved" on SoCs where Gunyah hypervisor owns it.
+ * Once Gunyah has been exited it is free for U-Boot to use.
+ */
+static void fixup_wdt_node(struct device_node *root)
+{
+	struct device_node *np = NULL;
+	const char *status;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_QCOM_EL2_GUNYAH_EXIT_SUPPORT))
+		return;
+
+	while ((np = of_find_compatible_node(np, NULL, "qcom,kpss-wdt"))) {
+		status = of_get_property(np, "status", NULL);
+		if (!status || strcmp(status, "reserved"))
+			continue;
+
+		if (current_el() != 2) {
+			log_warning("Gunyah exit failed, %s left reserved\n",
+				    np->name);
+			return;
+		}
+
+		ret = of_write_prop(np, "status", strlen("okay") + 1, "okay");
+		if (ret)
+			log_warning("Failed to enable %s: %d\n", np->name, ret);
+		else
+			debug("Enabled %s (running at EL2)\n", np->full_name);
+	}
+}
+
 #define time_call(func, ...) \
 	do { \
 		u64 start = timer_get_us(); \
@@ -272,6 +305,7 @@ static int qcom_of_fixup_nodes(void * __maybe_unused ctx, struct event *event)
 	struct device_node *root = event->data.of_live_built.root;
 
 	time_call(fixup_usb_nodes, root);
+	time_call(fixup_wdt_node, root);
 
 	if (IS_ENABLED(CONFIG_OPTEE) && is_optee_smc_api())
 		time_call(add_optee_node, root);

---
base-commit: 9d67454e920b3908529c9fc642a8c911db040896
change-id: 20261127-qcom-enable-apss-wdt-el2-f7060cf42393

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

