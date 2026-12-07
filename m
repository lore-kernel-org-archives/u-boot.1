Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4509606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n+TxbAiw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0mfOPaa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eSx3Py7j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5978480EA9;
	Mon,  7 Dec 2026 12:38:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D_HnpOG6ZZOl; Mon,  7 Dec 2026 12:38:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8867280DAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796647081;
	b=lXEp56htIogemqiFfQHZe2sQMa31hvZsV9HoSyfRUOh7451EzBQvB7jYsZwIm78CU42G
	 2kIY4IjOlF4v/J+eGIZ/7A/8Ih0ZDSOFYbGxMwR6ZNVDrjtMaxf1biWWsQmwACUhwZzaO
	 0tP1A5acnu/rd135zCVJiGeseWgrPynR9SqVMg1Teu7OIPTl6HtLb+jraljaQtGVqTzX2
	 35ioneBEAQR/x3Wz5wug+nv5Pr717rmAGj2Ne6sCj30KOMb1ojYJdCprR1FiFOn8PfxjB
	 gaAbs/PprHZMyOqa8FrHkElhdzaqmE49Q1eQW6ZxFsrFDhUcwdFAt6Rp5W91vNiA1SA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647081;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oKp7+l6s2daQkV3JqcVnTZuS2H3QXRqeemkl5UlAfxk=;
	b=tGlkCcRVx0pXj6WcBmxmGoWLmsRShtDv/VgFgaw2DHgpWPGZysVs16GXyvriaujei3HJ
	 5Q/D52yQ3Q+61V3e+ZTYte309Oo5QYGeEomcaYcPlBY+zfPm/ZUY9gXWuW/lOvcYB/GId
	 u4wIpR3r8FfbZIuvH9RlWKRjrRcyynTfprLkwcr8KL06+IuksaXIml0T9nKAz2k8Mqknb
	 jYEDX9fwQ/oqLEsRWww2PIfUt6k3mu7JOX43WSxVJais011/5mO3tQ8/oocEKiXPZcwYp
	 OgCtqGcVauZKKfq6jfleClu4Lwg7BCNQKBAROCLgUSf3ngLUnVOU1DM+vlwZZ2opsLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796647081;
	bh=oKp7+l6s2daQkV3JqcVnTZuS2H3QXRqeemkl5UlAfxk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n+TxbAiwCkl+GePnG9DXHq2fP+c5SHAghqYDc3bU+abe/qCF/Sj5LkQP0mFrZC0hz
	 4ws2hywYzU5YKczP0u1ITZw0s+hRtAdKUPi1XeyDooTr16sdR98knvKeXhmUQmam2t
	 m6usRc3OwPj7xwUzA1T9sUgEUAAGr6rm8JlX2TjkU+S0wx4F2+QeN0Cp9uEF4Xzlc6
	 3zeKsOiC/FwBGDe41eb+DdeHVCjencxVZpQdotPdxODxVbuMX5yOgMloct7cCZr/G3
	 z/biiU/N6coBlHw4nmpNQbTSeURz7G4VoXjIR5GvK2PIyqo9od5OwCiskljEggUZpt
	 CHJhTiitAV/Lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8867280DAC;
	Mon,  7 Dec 2026 12:38:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B4D5F2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:38:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A6B594010C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:38:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5aw-VOMZYcU7 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EFFED40085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=badhrinath.s@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0mfOPaa; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eSx3Py7j
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EFFED40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:37:58 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APp4C069097
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:37:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oKp7+l6s2daQkV3JqcVnTZuS2H3QXRqeemkl5UlAfxk=; b=f0mfOPaaCQ/7gqgJ
 I2RD8fe6zEJym76XiGkTWq4NnMs5gjDQvw3nXGzh2Q+VIKmT6ngWGdhj9JQGxVcx
 uK/dROl7AUnJ2XD0L/BBr1ckSy6E6Dw/EkuRR+83S4IZ0Qq6Q9mEjTnBNnWjT2/E
 azsMTkVzRrB1IDLVWtdw2XrXi0urXwEoKvl89h7TTigRdcxxqbT/xnbNh8XlkJ3a
 vBl3weNkWuoDS5iC9b2Ysxs45V7J9f/OgaZ6O42ieX6kg/F2E/ZDOhrsavObvg0U
 Xv9dr9ix5E2lMaSspkK2OEPm+dRBPQNnVehgNmIHhn90lr/Q3VVMIU6J2/oI56Pq
 T6tvFw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gtvb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:37:57 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f17334f36fso31732815ad.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647077; x=1797251877;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oKp7+l6s2daQkV3JqcVnTZuS2H3QXRqeemkl5UlAfxk=;
 b=eSx3Py7jzBLOb93Wyh1iKNWpEtXeOTAVAoc9ti780/8RaX+P+QMqkb7LGHpXUyI02C
 cwWNzip2lsdCCEriJZDX9wq1WTqxTRwKySzGTnwaMOcHsZZtvJ5xEMw031dEtJPQ5OfA
 jquGOEWyw8TTyKjW/vfhAbQ8qSyLIr6flDJQlCEZi3mteq6syoZYK4oxqKhOSNcMOvcv
 /79IwO6qvLUIBylMtIb4ywkG7P13RG4nHfiio0OMxjDswiUODY9NssDdOLzRpIqkvu9y
 VbZb86V0MmC9qIrhbFkrA903Z/L66Gg1TEJbejLYHIJmFImc87vI3Cp64cW2rN1RYmg4
 6qEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647077; x=1797251877;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oKp7+l6s2daQkV3JqcVnTZuS2H3QXRqeemkl5UlAfxk=;
 b=GJTQIHinp5jqlbLSL+NsqglL5sspdL5FpJBwge5UOOia/hXwpzs1OMJYOmOvM88qmT
 8MQCrx2CkE/Xa+GwfSu0EI8Z9MgBIVvTr0oiovILB55TWq5eBdcupn9U0hSCXcFOg2pE
 PuJTru0s+YV+aRjGAPAgsYpIR01KtQL6Dj6wUlfimBFUYYyqG6jl1AobnTT5Hl5jOvi6
 g2cQREQe8XzZLrX4cEJ3qrWCgoZ+2lpunp3r4sLDneKTkl+I4yKe0wZKHSWxF12RoMOG
 94cQZVltlq5XQDszOd3pciFJAoiHL8Pkv2Y0v2pG4kEDK11nNG3/Cvku3XgeCVU//LO1
 jkKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHeabzDe9M06m+VQGxiKde35v4bmWPKGKs4KSdbE1lBqdgW4ybFJ2/VJf/sI0FLD3dkBGhY3iI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHsAKt0Rmejc4/11FfsGHafPXMVpq1VAGxu4rXLZuxVDsFwpmso
 uHmfAy28z1CknTOMPJg1M9wzE4h1vh3t/AsMAljKgX1pPIK0WGZjrdIEjqqkvtEmwlUVPpmukUJ
 s4L7ymT1DmI+xrwls/nDlUncnd8qzWLkeEPJULYF95X8tLJzBkpOreVkZuLz28Z0rhc6jO7E=
X-Gm-Gg: AZFdTZdjbcUcmEH5X1swAc1K6PKD2xYsaUit7UJARcXgf9sFAuriYYrNO+tivwwcXF3
 YZqyutEmQvmIO2c+pGlAIGmjzDUKY9/zdFw7fjALXgWnU9hhiwt+Ta+nALU62/DbGXfzuS4HPxt
 ZEHm4MMcI559Gr2PWr3MkBZ0LUEHmJ5vvf/E8sZHhVFGZBXyx3S+jmXa6w7lZQoHRhOIxkKj4Cm
 wYSsMBKCzY2NJOw2EFKfRz1Mi4CgaN0QlBMOA/oAVlCH4p/3ecxBTiVxQSJS2e9hRQLA8UhtV/I
 EkYILmrTkaep29yG7lqA3p4z9jrzo6n14VKIuBjQSxjLfltQed6RMuDg96ZGc4VktVJjUYmXJZd
 0zQzxhOcwtY8DQbFYl2EOBQarr6DZpW5cV3hE6WZOTMT4zGaMoRPLJrE/NBQs2QG4JBYNcoN4P5
 GkEOiMj22jN20nwIBbJ9KDRuOwth1xhI7DiyhOkjY6qorXXeijmcYvLZ4Oo0rwMNj5spKmyw==
X-Received: by 2002:a17:902:ec8c:b0:2f0:7707:22a0 with SMTP id
 d9443c01a7336-2f1ba0c8428mr90391315ad.16.1796647076894; 
 Mon, 07 Dec 2026 04:37:56 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f0:7707:22a0 with SMTP id
 d9443c01a7336-2f1ba0c8428mr90391045ad.16.1796647076451; 
 Mon, 07 Dec 2026 04:37:56 -0800 (PST)
Received: from hu-badhrina-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e830sm50129815ad.3.2026.12.07.04.37.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:37:56 -0800 (PST)
From: Badhrinath S <badhrinath.s@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:07:35 +0530
Subject: [PATCH v10 3/3] configs: Add defconfig for ipq9650 RDP488
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-ipq9650-v8-v10-3-29f1e63cb1d7@oss.qualcomm.com>
References: <20261207-ipq9650-v8-v10-0-29f1e63cb1d7@oss.qualcomm.com>
In-Reply-To: <20261207-ipq9650-v8-v10-0-29f1e63cb1d7@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org,
 u-boot-qcom@groups.io, Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Biswapriyo Nath <nathbappai@gmail.com>,
 Vitalii Skorkin <nikroks@mainlining.org>,
 Johan Jonker <jbx6244@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Badhrinath S <badhrinath.s@oss.qualcomm.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Erikas Bitovtas <xerikasxx@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647054; l=873;
 i=badhrinath.s@oss.qualcomm.com; s=20261106; h=from:subject:message-id;
 bh=sRJGjZh++MDuRpj2DdYHxSjiN0xauNt+sLRFTcX7qeE=;
 b=GI6ertqLlE360rVmXuEtUZZ6jGCjJyuNmVtB1t1dexI3znC3TMFo0Z4xXZxYvuDTum+tIUnNq
 8jwePtnndavDPRvQQYdiOXLqJ1jTpAWS8RTWoLKk+w4YLWdw9f7e4RX
X-Developer-Key: i=badhrinath.s@oss.qualcomm.com; a=ed25519;
 pk=ZJCDwDnSPTkkqcC32xlBRlzhvdSO5FnWlOjVr6IVBGQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX2VSt6ApYx5QD
 xDJllbluQd4w1FvWXChJPCEa8BkzqrDcpQ8y3AdwpHg3FuE+j3BLMhPhMRuR4sZluQKtBU0f3ui
 WzDj8r0o2brVjRc0FmzGrBXmd8LB52E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX7bUMlvTQIKuL
 akYG97/YS4MSJy0T6X4Cb9UcNlu/gKRsCnAHrGzzFGTiHzwYdcGVp4HNWcNmUIIz+SZgQw+3rnv
 0XLwABCZgQznVJ15d0z6pt28b3LdVatBort8vXycDSqLGevDYb/IfuZZgaa4Ay/uAh1uUrBZb+L
 5TqiUjq53IZyRJXuW0NgMJJ2Ct+kllnjEJj+XeO/3kagHlVDi2lNVc39aIa+Wz45bt+qjF1BXOB
 W9XOBuDlpJC5edqcrnLFkrU2W4Muc7So+4zi5ItTanpSjy8jKbOm2uUxjkthMok8YiGY9R5kx/Q
 c4e05MISY9C+x/s9Vj2+KE/TAHIqdkDycUx1gQEEe/T6SlgxyHXC42bgFx7iOAE3o4yfJizd7wN
 y/GPnCcA893+KD8qwC62kZlqQ+yG7cQXMeFC1svzLw56V3HY2T1Q/lXK5tuTY4iUhwsoPppYWmL
 IUYRUo5Kaz2HsOsn0IA==
X-Proofpoint-GUID: rnZ8i99BeydH9E9XDHVfC6oUUnyBqusJ
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16a8a5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=mQc7bITJZTUyZwZ8QxgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: rnZ8i99BeydH9E9XDHVfC6oUUnyBqusJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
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

Add default configuration for the IPQ9650 RDP488 board with eMMC boot
support.

Signed-off-by: Badhrinath S <badhrinath.s@oss.qualcomm.com>
---
 configs/qcom_ipq9650_mmc_defconfig | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/configs/qcom_ipq9650_mmc_defconfig b/configs/qcom_ipq9650_mmc_defconfig
new file mode 100644
index 000000000000..eb72b06bafe0
--- /dev/null
+++ b/configs/qcom_ipq9650_mmc_defconfig
@@ -0,0 +1,15 @@
+#include "qcom_defconfig"
+
+CONFIG_REMAKE_ELF=y
+# CONFIG_EFI_LOADER is not set
+CONFIG_HUSH_PARSER=y
+CONFIG_CMD_PART=y
+CONFIG_SOC_QCOM=y
+CONFIG_TEXT_BASE=0x80280000
+CONFIG_ENV_SIZE=0x40000
+CONFIG_ENV_OFFSET=0
+CONFIG_DEFAULT_DEVICE_TREE="qcom/ipq9650-rdp488"
+CONFIG_SYS_LOAD_ADDR=0x90000000
+CONFIG_CLK_QCOM_IPQ9650=y
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_SYS_MALLOC_LEN=0xC0000

-- 
2.34.1

