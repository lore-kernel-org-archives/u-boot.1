Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4349606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 04:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SbvjjU7h;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6HPwAAO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ObS7M0HI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A161560618;
	Wed,  2 Dec 2026 04:59:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3qjp8Tcjc_2Y; Wed,  2 Dec 2026 04:59:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C966460740
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796187578;
	b=UoLM+wqRNl/eObtLEp3+3MZeG6VU3/YV/g3qjGFuhjKSNtFR+oo8QYFaGUGq8SbYBVa2
	 FLBNU4+Uu4a0OZxEV//IiAENDKzXUXTcp3cx4RU+JmGKVbvp4aEQ1m8QKCst8qwSu5nrg
	 Km8EQOhxdvgKJQBJnoAvfQGaMgpa4+IduLV40gXrnDktIh05ZBbZXpGJXPo268VospK/Q
	 vPyH3V0PG0YBwqvIDieRRKQ/VhMPR5CqlfZNS9bXEZ0FdsSlSK4QKaoXuObhQ6nv+fB1v
	 zUf5T86YqAMlCtCYaOQwzOUTOZItBILiC23BCVVQtFMm6dHk+oXLEWCziygnATLmuzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796187578;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Axo+8KwOjpjHdJo2+++hkMiUHVZwFFl0SNnHGLwRXoY=;
	b=VTotqyiDWG+yJwCjOTz14aDe+l7D6Tn5zJGkaUmAC86sKixM7obZ3dOWqP1Yw3qEYEZx
	 LGRRXcaB/tlQLw7JZS6AdEweMWk2yIjCpYcKqlPOMkCUH2VfhV+Xby6B6QMigmY5DiQke
	 Y1VVZMQ9/qu3eLbLmKbACYSXymoRnoX3GqKMPesc9rfvcB+6qDnxXK8w2QokWpOjczs41
	 A+mihyvKn85xzhChh6oKlu3JNSiFCYXL8R9WvkxjmnyGhGQwIGpVDxNxp0KZdC7Z1XJWR
	 gEnfnkdun13RPEW2gLOWEHGmABckGNSM0+aKuTbiDsbHk6ezKhXxRzKur8c+xPAgSLw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796187577;
	bh=Axo+8KwOjpjHdJo2+++hkMiUHVZwFFl0SNnHGLwRXoY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SbvjjU7h3qQ5VhV/wH6Z7wn87104HvPJi+eFob67bJSfx6EKZ3LVF4PSqfzEjvEzM
	 o4Ed+xXl3iGjp9xIg1Tdr+cnTP7EW6PgmAM+Q6PpUUvXucl+nT4JVH2pzApMT+XZ7n
	 jpvf3Hc0Bf+v+ByDMKaf6+DBK6QyqkpZT3Odk03I7rec1Ywd234T+aTVokXTtdHdaI
	 KyoSuCaSWIXIxDQWYzg0FO3pUej2yNicnjXM2aa0xio931cYzi6Q1yIX9OvPM3U2+W
	 9yy6NRxvpn37oCP4OSQha8n2tIWdKUUGbRtI3L5GCBKYQANkQov7X8iTvG3NjBALNO
	 J0o61rRMWJzyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C966460740;
	Wed,  2 Dec 2026 04:59:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F1C9325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4525940179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jkdz-7MoV9HL for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 04:59:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8B7DD40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6HPwAAO; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=ObS7M0HI
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8B7DD40082
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:36 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22uiA23049998
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 04:59:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Axo+8KwOjpjHdJo2+++hkMiUHVZwFFl0SNnHGLwRXoY=; b=N6HPwAAOqhVlliNE
 kTrno4SKeMPae3tUccXsj70/WySgTDQHxThvUIKAFE5HyqwQRmNIwfe0vSOZjzPO
 dEeRn+v/5KQr6Aro8zDOxBDCcQjH7rgU/1qTkTSTjW1hysZ0FvOE10sXuMDGod0Z
 CI6QNq0xY2hOUNvBMhzOeHpstPxh+BUdO/yxEjZ+p/tHsAkkYWncAwVEzdkgAmVf
 FMxjS94obELMhQnqyz6YCoLtd/l2VtsFrlAjWPsNT1EIMsPsCr+WUHk4fbWcfNbC
 ipnysR9N4aTy4IuTbC87diyMB01UVbY9dXSU8XWZrS+vNGcrN99jF+9HCquuPEci
 c2DvpQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj24uq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 04:59:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38355b03cb8so11723575eec.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 20:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796187575; x=1796792375;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Axo+8KwOjpjHdJo2+++hkMiUHVZwFFl0SNnHGLwRXoY=;
 b=ObS7M0HIHhpHgSlYZyiTrPAjkVoLsNGOGH/HoCJ4dqn/L2JTHlzhqTbZPn/YOPiPzM
 1xeyR+v0PQji8rmtN9GVG1xU43NXO2q6CJgObpG1AFVxSAnrx+17HETZfQRJNHXdcEUV
 aQ9OHkgp/h7D1k6+yHqYSy0fTeMEEQaIdeoRUgT7mV+yCkkSl6hmVLE74z40YH7K38PB
 CIXmDnKY27iDHtQQyU66r/b/PTAcHCiP/Gui0ztYajv8jjjJiczY9rWj1HDwrXd+y9AI
 eXIX/FDa6PhZ6t0v4smT7SRvYUYDEgbGkEjnPqlL9QIP0M5moB/rWm+5vNZwMXx6aH0S
 LN2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796187575; x=1796792375;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Axo+8KwOjpjHdJo2+++hkMiUHVZwFFl0SNnHGLwRXoY=;
 b=oLKTkBAINh0WORDuLh7gZi0f29POplVa6iopsJMzzNs7B935BHYjoSXguY7FfAF/Ze
 9P2LQ0J8bX14945tN4ifMgzyY9sbaEfYevIyGPYVByIaJKy5xhBIH8G1z4k7W9REH2eb
 5JaxOY5wFnmEOCEynZE+XKyTg/X3fOt73xTCVFeUFvJmmMch1KwltWYccv+y+3/e74Oh
 aYh2rWKqQiZthpcgeHTgWG6dKmzVG/Uyvm9y/fy2/q2XfQeWOsNmyv444jLDnYLYHqdO
 OpY4UMaGpaRcSiHg3qcBFifSb2/X3C/Z0XqIdLNImv93hZfPm8WOzlSKqv724fy3Uoui
 ywWA==
X-Gm-Message-State: APuU4Z8h/KC5vcGs+ONaxv4vNmCixWFEqIhidcqctPVE91fSKe0QPLI8
 uTDjodSuWGqyR4lhw+4qgyNwUSww0aCRypKqIvGrXZx+11haFTOBJSbWe4qkpqdyfF0QK+E6dMo
 fgYDcmvYlTd9aORIbwBesyOId3xhVwjY2u1+5Tw0OL8Gf0vTN2JxPT0gsl37A3gubd+JASXg=
X-Gm-Gg: AZFdTZcZCPoqY2bRB1svEeRIgxZ7Pk5RsdUbDEOvxEWMKV94jWkdOjkv6VO8ly1gtKA
 2+GG+DRjfBxxd+vFTrliGJSk6GyXT4lg41QHIp2TyspCUPU/VBtSpBEMSoHhneApw0vHO4/4M85
 XVGXvl9ze5Ub6goOvuJKLgjQI23zGfTYb/4F8XZtaMwBmRTqXpYymlCzYKhd7NmbYnEqC5Yhn7s
 +xGoJp254+C+ZnQW7ivXwFc2F+nTJOV8SqvpsHu9dlI9QpoX6ietl7/q6dFHv3AID6SHcf3dZ0F
 BKdjkuTB7xjURiuN62Kytnf03D6n76RAna5kXrHiAnt1Yo/Xt29GIv0DREHcUTw8DU0zuLZjUyY
 aiwkXfPhBJr19eBYe5HOp94juz+HKsbNvYjSJ8NVadUtWdzUbiwrfkxUgd6beMpkQpewMBqwJdI
 5BOwQdElET95EVrT2uYrWygCmXBz8FgSR0HdPWCPZ3JMVWQkLHPOzwWCA2/iMUFGPqmnw4d5W13
 g05UA==
X-Received: by 2002:a05:693c:65cb:b0:386:b12f:c693 with SMTP id
 5a478bee46e88-386b12fcaabmr26014903eec.39.1796187575127; 
 Tue, 01 Dec 2026 20:59:35 -0800 (PST)
X-Received: by 2002:a05:693c:65cb:b0:386:b12f:c693 with SMTP id
 5a478bee46e88-386b12fcaabmr26014875eec.39.1796187574623; 
 Tue, 01 Dec 2026 20:59:34 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566fdce48sm121634180eec.14.2026.12.01.20.59.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 20:59:34 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 10:28:52 +0530
Subject: [PATCH v12 6/7] configs: add qcom_lemans_snagboot_defconfig for
 Lemans-EVK
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-snagboot-v12-6-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
In-Reply-To: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>,
 Hongyang Zhao <hongyang.zhao@thundersoft.com>,
 Linus Walleij <linusw@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796187532; l=3496;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=If/ThPDIT8A1N4wz8A43s3jQJnMJ1FTKIgWeBrStVko=;
 b=sBjvlaW8yvI4fZgKkYrQWhR3AEtmx5D7hVWa0qTNEW7CZcaC+Rs2AxehCvWXJfre5WxqBbfMe
 mbRWYu2X3PwCPHewKO/FqWv8KxDaYBQgL1HugsyZwKoGT0tx+M/gOFb
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fa5b7 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=16mbDPLo-jfY_RLAo-EA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: QD0GGijFoZQg6x4yAFYNkN7hS14WlW1l
X-Proofpoint-ORIG-GUID: QD0GGijFoZQg6x4yAFYNkN7hS14WlW1l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOSBTYWx0ZWRfXzCyyh/8InZfm
 8zaqvtHqiiR4aFIBk3AyONhB9g7vhwuM63d1EcpqgjTwkCu+hRiJkMu8i2N9v4cg4pDfzZRBcY3
 qO4J0X2SJ1jd0TtSgErQXG79vH1tSnA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOSBTYWx0ZWRfX/U4/pvP+H6Gb
 QfAvT4unimlKJn8XVqgoFaMtfxkmfIyACrNqmSekhKrGH7NspZwd8lIstRRIV8fo8U+H8l6ToBd
 a3g3dWxToG1T2JsCG1U/W6baAQ9l6rnM6o2BEXXmGolN9JtqB77fT+Wt2xxM8yxf6hiLOCM0N3F
 kWt/npGRjVC58kbEU5CDNgtTfq6RfnZoSWl+/6oI9IimYRFca8Kwhw/SQcxE7PAXtYoZqFs0snY
 WZDB44aZwBGHunzUiycwVy2ttPPwwSPZy15IT7uZnUvV9szbOhO2kdiK/PxuZ9dIIY3xuUcZUij
 irgJy2CD4lXpQtk/+qiSUSvQsfNkW2/HQGM4FH6Be0tQIlyktHcBTeXYA0VZAnDiZlI99Z/oCIm
 xWWoWA0pHRd7xwWEKlEbQGykRWtRELiMvYhXvl6iZVypNaiuupEb5zAexQaot/dYrI/CsSW0fy7
 65PmJIrLpRon+W4DklQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020019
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

Add defconfig for booting U-Boot in Snagboot mode on Lemans-EVK. In
this mode, XBL loads U-Boot and directly jumps to it. U-Boot then
enters fastboot over USB for device provisioning.

Create a reusable config fragment at configs/qcom-snagboot.config
with common snagboot settings. Platform-specific defconfigs should
include this fragment along with their own settings.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v12:
- Disable MMC_SDHCI_MSM in qcom_lemans_snagboot_defconfig, the SD host
  controller is not required in snagboot mode

Changes in v11:
- Disable EFI_RUNTIME_UPDATE_CAPSULE and EFI_CAPSULE_ON_DISK in
  qcom-snagboot.config, capsule updates are not used in snagboot mode
- Enable PHY_QCOM_QMP_USB for SuperSpeed USB on Lemans-EVK

Changes in v10:
- Drop CONFIG_ENV_IS_NOWHERE, now provided by ENV_IS_DEFAULT
- Disable CONFIG_QCOM_COMMAND_DB

Changes in v9:
- Do not disable CONFIG_IOMMU in qcom-snagboot.config

Changes in v7:
- No changes

Changes in v5:
- Disable I2C configs as its not required in Snagboot mode

Changes in v4:
- Use CONFIG_ENV_IS_NOWHERE
- Place Snagboot related configs in seperate config fragment
  called configs/qcom-snagboot.config
- Include above config fragment in
  configs/qcom_lemans_snagboot_defconfig

Changes in v3:
- Removed enabling QCOM_COMMAND_DB_OPTIONAL, ENABLE_ARM_SOC_BOOT0_HOOK
  and SKIP_RELOCATE as they are now automatically enabled by
  QCOM_SNAGBOOT_SUPPORT selection

Changes in v2:
- Newly introduced in v2
---
 configs/qcom-snagboot.config           | 27 +++++++++++++++++++++++++++
 configs/qcom_lemans_snagboot_defconfig | 10 ++++++++++
 2 files changed, 37 insertions(+)

diff --git a/configs/qcom-snagboot.config b/configs/qcom-snagboot.config
new file mode 100644
index 00000000000..68efb599738
--- /dev/null
+++ b/configs/qcom-snagboot.config
@@ -0,0 +1,27 @@
+CONFIG_QCOM_SNAGBOOT_MODE=y
+# CONFIG_PSCI_RESET is not set
+# CONFIG_SAVE_PREV_BL_INITRAMFS_START_ADDR is not set
+# CONFIG_QCOM_COMMAND_DB is not set
+# CONFIG_REBOOT_MODE_ENV_UPDATE is not set
+# CONFIG_CMD_POWEROFF is not set
+# CONFIG_DM_I2C is not set
+# CONFIG_CMD_I2C is not set
+# CONFIG_SYS_I2C_QUP is not set
+# CONFIG_SYS_I2C_GENI is not set
+# CONFIG_I2C_MUX is not set
+# CONFIG_I2C_EEPROM is not set
+# CONFIG_EFI_RUNTIME_UPDATE_CAPSULE is not set
+# CONFIG_EFI_CAPSULE_ON_DISK is not set
+# CONFIG_ENV_IS_IN_SCSI is not set
+# CONFIG_ENV_IS_IN_MMC is not set
+# CONFIG_ENV_IS_IN_FLASH is not set
+# CONFIG_ENV_IS_IN_NAND is not set
+# CONFIG_ENV_USE_DEFAULT_ENV_TEXT_FILE is not set
+CONFIG_USE_BOOTCOMMAND=y
+CONFIG_BOOTCOMMAND="fastboot -l $fastboot_addr_r usb 0"
+CONFIG_BOOTDELAY=0
+CONFIG_FASTBOOT_FLASH_BLOCK=y
+CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME="scsi"
+CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID=4
+CONFIG_FASTBOOT_GPT_NAME="gpt"
+CONFIG_FASTBOOT_MBR_NAME="mbr"
diff --git a/configs/qcom_lemans_snagboot_defconfig b/configs/qcom_lemans_snagboot_defconfig
new file mode 100644
index 00000000000..4919e750148
--- /dev/null
+++ b/configs/qcom_lemans_snagboot_defconfig
@@ -0,0 +1,10 @@
+#include "qcom_defconfig"
+#include "qcom-snagboot.config"
+
+CONFIG_TEXT_BASE=0x1c100000
+CONFIG_REMAKE_ELF=y
+CONFIG_FASTBOOT_BUF_ADDR=0xdb300000
+CONFIG_DEFAULT_DEVICE_TREE="qcom/lemans-evk"
+CONFIG_COUNTER_FREQUENCY=19200000
+CONFIG_PHY_QCOM_QMP_USB=y
+# CONFIG_MMC_SDHCI_MSM is not set

-- 
2.34.1

